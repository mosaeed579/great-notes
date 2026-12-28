package personal;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.BooleanSupplier;

import org.json.JSONArray;
import org.json.JSONObject;

final class MarginStorage {
    private static final String[] METADATA = {"pages.index", "pages.index_back", "xiaomi_margins.json"};
    private static final String[] OBJECT_SUFFIXES = {".drawings", ".annotations", ".images", ".shapes",
            ".stickynotes", ".texts", ".maskings", ".maskingAnnotations", ".objects"};

    private MarginStorage() {}

    static boolean apply(String folder, BooleanSupplier update) throws Exception {
        Path root = Paths.get(folder);
        Path objects = root.resolve("objects");
        Path snapshot = Files.createTempDirectory(root, ".margin-before-");
        try {
            for (String name : METADATA) {
                Path original = root.resolve(name);
                if (Files.isRegularFile(original)) Files.copy(original, snapshot.resolve(name));
            }
            Path copiedObjects = Files.createDirectory(snapshot.resolve("objects"));
            copyLayers(objects, copiedObjects);
            boolean committed = false;
            try {
                committed = update.getAsBoolean()
                        && identitiesMatch(snapshot.resolve("pages.index"), root.resolve("pages.index"), true)
                        && layersMatch(copiedObjects, objects);
                return committed;
            } finally {
                if (!committed) restore(root, objects, snapshot, copiedObjects);
            }
        } finally {
            // Keep the pre-edit snapshot when restoration itself fails.
            if (!Files.exists(snapshot.resolve("restore-pending"))) {
                Path copiedObjects = snapshot.resolve("objects");
                if (Files.isDirectory(copiedObjects)) {
                    try (DirectoryStream<Path> files = Files.newDirectoryStream(copiedObjects)) {
                        for (Path file : files) Files.delete(file);
                    }
                    Files.delete(copiedObjects);
                }
                for (String name : METADATA) Files.deleteIfExists(snapshot.resolve(name));
                Files.delete(snapshot);
            }
        }
    }

    private static void copyLayers(Path source, Path destination) throws IOException {
        if (!Files.isDirectory(source)) return;
        try (DirectoryStream<Path> files = Files.newDirectoryStream(source)) {
            for (Path file : files) {
                if (Files.isRegularFile(file) && isLayer(file.getFileName().toString(), true)) {
                    Files.copy(file, destination.resolve(file.getFileName()), StandardCopyOption.REPLACE_EXISTING);
                }
            }
        }
    }

    private static void restore(Path root, Path objects, Path snapshot, Path copiedObjects) throws IOException {
        Path pending = Files.createFile(snapshot.resolve("restore-pending"));
        Files.createDirectories(objects);
        try (DirectoryStream<Path> files = Files.newDirectoryStream(objects)) {
            for (Path file : files) {
                Path name = file.getFileName();
                if (isLayer(name.toString(), true) && !Files.exists(copiedObjects.resolve(name))) Files.delete(file);
            }
        }
        copyLayers(copiedObjects, objects);
        for (String name : METADATA) {
            Path oldFile = snapshot.resolve(name);
            Path liveFile = root.resolve(name);
            if (Files.exists(oldFile)) Files.copy(oldFile, liveFile, StandardCopyOption.REPLACE_EXISTING);
            else Files.deleteIfExists(liveFile);
        }
        Files.delete(pending);
    }

    private static boolean isLayer(String name, boolean backups) {
        for (String suffix : OBJECT_SUFFIXES) {
            if (name.endsWith(suffix) || backups && name.endsWith(suffix + "_back")) return true;
        }
        return false;
    }

    private static boolean layersMatch(Path previous, Path current) throws Exception {
        try (DirectoryStream<Path> files = Files.newDirectoryStream(previous)) {
            for (Path oldLayer : files) {
                Path name = oldLayer.getFileName();
                if (isLayer(name.toString(), false) && Files.size(oldLayer) > 0
                        && !identitiesMatch(oldLayer, current.resolve(name), false)) return false;
            }
        }
        return true;
    }

    private static boolean identitiesMatch(Path before, Path after, boolean pageOrder) throws Exception {
        if (!Files.isRegularFile(before) || !Files.isRegularFile(after)) return false;
        byte[] earlier = Files.readAllBytes(before);
        byte[] later = Files.readAllBytes(after);
        if (!pageOrder && java.util.Arrays.equals(earlier, later)) return true;
        JSONArray oldItems = new JSONArray(new String(earlier, StandardCharsets.UTF_8));
        JSONArray newItems = new JSONArray(new String(later, StandardCharsets.UTF_8));
        if (pageOrder) return keysInOrder(oldItems).equals(keysInOrder(newItems));
        return oldItems.length() == newItems.length() && keysByFrequency(oldItems).equals(keysByFrequency(newItems));
    }

    private static List<String> keysInOrder(JSONArray items) throws Exception {
        List<String> keys = new ArrayList<>(items.length());
        for (int i = 0; i < items.length(); i++) keys.add(items.getJSONObject(i).getString("key"));
        return keys;
    }

    private static Map<String, Integer> keysByFrequency(JSONArray items) {
        Map<String, Integer> counts = new HashMap<>();
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            String key = item == null ? String.valueOf(items.opt(i)) : item.optString("key");
            counts.merge(key, 1, Integer::sum);
        }
        return counts;
    }
}
