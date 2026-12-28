package personal;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.AtomicFile;
import android.util.Log;
import greatnotes.SettingsStorage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

public final class SettingsArchive {
    private static final String FORMAT = "great-notes-settings";
    private static final int VERSION = 1;
    private static final int MAX_ARCHIVE = 8 * 1024 * 1024;
    private static final int MAX_FILE = 512 * 1024;
    private static final String[] CONFIGS = {"pen.list", "shapeList.list", "figurepreset.list"};
    private static final String[] PLATFORM = {
        "flexcilapp.config.nosync", "filem.config.nosync", "pdfopt.config.nosync",
        "writinguisetting.list.nosync", "writingviewsetting.list.nosync",
        "eraser.config.nosync", "laser.config.nosync", "lasso.config.nosync",
        "toolmanagement.config.nosync", "audiorecording.config.nosync", "flxWritingLandingUI.config.nosync",
        "recentcolor.list.nosync", "recenttxtstyle.config.nosync", "template.favorite.list.nosync"
    };
    private static final String[] PREFERENCES = {
        "personal_stylus", "xiaomi_pen_prefs", "personal_toolbar", ThemeMode.PREFERENCES, FloatingPenDock.PREFERENCES,
        "laser_pointer", "xiaomi_page_prefs", "personal_paper"
    };

    private SettingsArchive() {}

    static byte[] export(Context context) throws IOException, JSONException {
        JSONObject settings = capture(context);
        byte[] output = settings.toString().getBytes(StandardCharsets.UTF_8);
        validate(output);
        return output;
    }

    static void stage(Context context, InputStream stream) throws IOException, JSONException {
        byte[] contents = read(stream, MAX_ARCHIVE);
        validate(contents);
        write(pending(context), contents);
    }

    /** Runs after the native data directories are known and before settings are loaded. */
    public static synchronized void applyPending(Context context) {
        AtomicFile pending = pending(context);
        if (!pending.getBaseFile().isFile()) return;
        try {
            JSONObject requested;
            try (InputStream source = pending.openRead()) {
                requested = validate(read(source, MAX_ARCHIVE));
            }
            JSONObject previous = capture(context);
            try {
                apply(context, requested);
                ThemeMode.restorePalette(context);
                pending.delete();
            } catch (IOException | JSONException | RuntimeException failure) {
                try {
                    apply(context, previous);
                    pending.delete();
                } catch (IOException | JSONException | RuntimeException rollback) {
                    failure.addSuppressed(rollback);
                }
                throw failure;
            }
        } catch (IOException | JSONException | RuntimeException failure) {
            Log.w("GreatNotesSettings", "Settings import could not be completed", failure);
            context.getSharedPreferences("great_notes_import_status", Context.MODE_PRIVATE)
                    .edit().putBoolean("failed", true).apply();
        }
    }

    private static JSONObject capture(Context context) throws IOException, JSONException {
        JSONObject result = new JSONObject();
        JSONObject preferences = new JSONObject();
        for (String group : PREFERENCES) {
            JSONObject values = new JSONObject();
            for (Map.Entry<String, ?> item : preferences(context, group).getAll().entrySet()) {
                values.put(item.getKey(), pack(item.getValue()));
            }
            preferences.put(group, values);
        }
        return result.put("format", FORMAT).put("version", VERSION)
                .put("appIcon", AppIconChoice.current(context))
                .put("presets", captureFiles(SettingsStorage.configDirectory(), CONFIGS))
                .put("tools", captureFiles(SettingsStorage.platformDirectory(), PLATFORM))
                .put("preferences", preferences);
    }

    private static JSONObject captureFiles(String directory, String[] names) throws IOException, JSONException {
        JSONObject result = new JSONObject();
        for (String name : names) {
            File file = new File(directory, name);
            if (file.isFile()) {
                try (InputStream input = new FileInputStream(file)) {
                    result.put(name, new String(read(input, MAX_FILE), StandardCharsets.UTF_8));
                }
            } else {
                result.put(name, JSONObject.NULL);
            }
        }
        return result;
    }

    private static JSONObject validate(byte[] bytes) throws IOException, JSONException {
        if (bytes.length > MAX_ARCHIVE) throw new IOException("Settings archive is too large");
        String text = new String(bytes, StandardCharsets.UTF_8);
        if (!text.isEmpty() && text.charAt(0) == '\ufeff') text = text.substring(1);
        Object parsed = parse(text);
        if (!(parsed instanceof JSONObject)) throw new JSONException("Expected a Great Notes settings object");
        JSONObject document = (JSONObject) parsed;
        if (!FORMAT.equals(document.optString("format")) || document.optInt("version") != VERSION) {
            throw new JSONException("Unsupported Great Notes settings format");
        }
        if (document.has("appIcon") && !AppIconChoice.isColor(document.get("appIcon"))) {
            throw new JSONException("Invalid app icon color");
        }
        if (!document.has("presets") && !document.has("tools") && !document.has("preferences")) {
            throw new JSONException("Empty Great Notes settings archive");
        }
        validateFiles(section(document, "presets"), CONFIGS);
        validateFiles(section(document, "tools"), PLATFORM);
        JSONObject preferences = section(document, "preferences");
        for (String group : PREFERENCES) {
            JSONObject fields = section(preferences, group);
            if (fields == null) continue;
            if (fields.length() > 256) throw new JSONException("Too many preference values");
            Iterator<String> keys = fields.keys();
            while (keys.hasNext()) {
                String key = keys.next();
                if (key.length() > 160) throw new JSONException("Invalid preference key");
                JSONArray value = fields.getJSONArray(key);
                if (!expectedPreferenceType(group, key).equals(value.getString(0))) {
                    throw new JSONException("Invalid preference type in " + group + "/" + key);
                }
                unpack(value, null, key);
                if ("personal_toolbar".equals(group) && MinimumZoom.KEY.equals(key)) {
                    long limit = value.getLong(1);
                    if (limit < MinimumZoom.MIN || limit > MinimumZoom.MAX) throw new JSONException("Invalid zoom limit");
                }
            }
        }
        JSONObject dock = section(preferences, FloatingPenDock.PREFERENCES);
        if (dock != null && dock.has("side")) {
            JSONArray side = dock.getJSONArray("side");
            if (!"int".equals(side.getString(0)) || Math.abs((long) side.getInt(1)) > 1) {
                throw new JSONException("Invalid dock edge");
            }
        }
        if (dock != null && dock.has("offset")) {
            JSONArray offset = dock.getJSONArray("offset");
            double value = offset.getDouble(1);
            if (!"float".equals(offset.getString(0)) || value < 0d || value > 1d) {
                throw new JSONException("Invalid dock position");
            }
        }
        return document;
    }

    private static JSONObject section(JSONObject parent, String name) throws JSONException {
        return parent != null && parent.has(name) ? parent.getJSONObject(name) : null;
    }

    private static String expectedPreferenceType(String group, String key) {
        switch (group) {
            case "personal_toolbar":
                return (MinimumZoom.KEY.equals(key) || LiquidGlass.STRENGTH.equals(key)) ? "int" : "boolean";
            case ThemeMode.PREFERENCES:
            case "laser_pointer":
            case "personal_paper":
                return "int";
            case "xiaomi_page_prefs":
                return "string";
            case "xiaomi_pen_prefs":
                return "longpress_erase_enabled".equals(key) ? "boolean" : "int";
            case "personal_stylus":
                if ("hold_tip_eraser".equals(key)) return "boolean";
                return "squeeze_event_device".equals(key) ? "string" : "int";
            case FloatingPenDock.PREFERENCES:
                return "offset".equals(key) ? "float" : "int";
            default:
                throw new IllegalArgumentException("Unexpected preference group");
        }
    }

    private static void validateFiles(JSONObject files, String[] allowed) throws IOException, JSONException {
        if (files == null) return;
        for (String name : allowed) {
            if (!files.has(name)) continue;
            Object value = files.get(name);
            if (value == JSONObject.NULL) continue;
            if (!(value instanceof String)) throw new JSONException("Invalid settings file " + name);
            String text = (String) value;
            if (text.getBytes(StandardCharsets.UTF_8).length > MAX_FILE) throw new IOException("Settings file is too large");
            Object data = parse(text);
            if (!(data instanceof JSONObject || data instanceof JSONArray)) {
                throw new JSONException("Invalid settings data in " + name);
            }
            if ("pen.list".equals(name)) {
                if (!(data instanceof JSONObject)) throw new JSONException("Invalid pen preset file");
                validatePens((JSONObject) data);
            }
        }
    }

    private static void validatePens(JSONObject data) throws JSONException {
        JSONArray pens = data.getJSONArray("pens");
        if (pens.length() > 2048) throw new JSONException("Too many pen presets");
        for (int i = 0; i < pens.length(); i++) {
            JSONObject pen = pens.getJSONObject(i);
            double width = pen.getDouble("width");
            long color = pen.getLong("color");
            if (!(width > 0 && width <= 500) || color < Integer.MIN_VALUE || color > 0xffffffffL
                    || !(pen.get("type") instanceof Number)) {
                throw new JSONException("Invalid pen preset");
            }
        }
    }

    private static Object parse(String source) throws JSONException {
        int depth = 0;
        boolean inString = false;
        boolean escaped = false;
        for (int i = 0; i < source.length(); i++) {
            char ch = source.charAt(i);
            if (inString) {
                if (escaped) escaped = false;
                else if (ch == '\\') escaped = true;
                else if (ch == '"') inString = false;
            } else if (ch == '"') {
                inString = true;
            } else if (ch == '{' || ch == '[') {
                if (++depth > 48) throw new JSONException("Settings file is too deeply nested");
            } else if (ch == '}' || ch == ']') {
                depth--;
            }
        }
        JSONTokener tokener = new JSONTokener(source);
        Object value = tokener.nextValue();
        if (tokener.nextClean() != 0) throw new JSONException("Unexpected data after settings");
        return value;
    }

    private static void apply(Context context, JSONObject document) throws IOException, JSONException {
        applyFiles(SettingsStorage.configDirectory(), section(document, "presets"), CONFIGS);
        applyFiles(SettingsStorage.platformDirectory(), section(document, "tools"), PLATFORM);
        JSONObject preferences = section(document, "preferences");
        for (String group : PREFERENCES) {
            JSONObject values = section(preferences, group);
            if (values == null) continue;
            SharedPreferences.Editor editor = preferences(context, group).edit().clear();
            Iterator<String> keys = values.keys();
            while (keys.hasNext()) {
                String key = keys.next();
                unpack(values.getJSONArray(key), editor, key);
            }
            if (!editor.commit()) throw new IOException("Could not write preferences");
        }
        if (document.has("appIcon")) AppIconChoice.restore(context, document.getString("appIcon"));
    }

    private static void applyFiles(String directory, JSONObject files, String[] names) throws IOException, JSONException {
        if (files == null) return;
        for (String name : names) {
            if (!files.has(name)) continue;
            AtomicFile target = new AtomicFile(new File(directory, name));
            if (files.isNull(name)) {
                target.delete();
            } else {
                write(target, files.getString(name).getBytes(StandardCharsets.UTF_8));
            }
        }
    }

    private static SharedPreferences preferences(Context context, String group) {
        return context.getSharedPreferences(group, Context.MODE_PRIVATE);
    }

    private static AtomicFile pending(Context context) {
        return new AtomicFile(new File(context.getFilesDir(), "great-notes-settings.pending"));
    }

    private static JSONArray pack(Object value) throws JSONException {
        JSONArray result = new JSONArray();
        if (value instanceof Integer) return result.put("int").put(value);
        if (value instanceof Long) return result.put("long").put(value.toString());
        if (value instanceof Float) return result.put("float").put(((Float) value).doubleValue());
        if (value instanceof Boolean) return result.put("boolean").put(value);
        if (value instanceof String) return result.put("string").put(value);
        if (value instanceof Set) return result.put("strings").put(new JSONArray((Set<?>) value));
        throw new JSONException("Unsupported preference type");
    }

    private static void unpack(JSONArray encoded, SharedPreferences.Editor editor, String key) throws JSONException {
        if (encoded.length() != 2) throw new JSONException("Invalid preference value");
        switch (encoded.getString(0)) {
            case "int": {
                int value = encoded.getInt(1);
                if (editor != null) editor.putInt(key, value);
                return;
            }
            case "long": {
                long value = encoded.getLong(1);
                if (editor != null) editor.putLong(key, value);
                return;
            }
            case "float": {
                float value = (float) encoded.getDouble(1);
                if (!Float.isFinite(value)) throw new JSONException("Invalid decimal preference");
                if (editor != null) editor.putFloat(key, value);
                return;
            }
            case "boolean": {
                boolean value = encoded.getBoolean(1);
                if (editor != null) editor.putBoolean(key, value);
                return;
            }
            case "string": {
                String value = encoded.getString(1);
                if (editor != null) editor.putString(key, value);
                return;
            }
            case "strings": {
                JSONArray values = encoded.getJSONArray(1);
                Set<String> value = new HashSet<>();
                for (int i = 0; i < values.length(); i++) value.add(values.getString(i));
                if (editor != null) editor.putStringSet(key, value);
                return;
            }
            default:
                throw new JSONException("Unsupported preference type");
        }
    }

    private static byte[] read(InputStream input, int limit) throws IOException {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        for (int count; (count = input.read(buffer)) != -1;) {
            if (output.size() + count > limit) throw new IOException("Settings file is too large");
            output.write(buffer, 0, count);
        }
        return output.toByteArray();
    }

    private static void write(AtomicFile target, byte[] bytes) throws IOException {
        FileOutputStream output = target.startWrite();
        try {
            output.write(bytes);
            target.finishWrite(output);
        } catch (IOException failure) {
            target.failWrite(output);
            throw failure;
        }
    }
}
