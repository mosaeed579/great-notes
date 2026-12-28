package personal;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.ScrollView;
import android.widget.Toast;
import greatnotes.SettingsStorage;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
import org.json.JSONException;

public final class SettingsTransfer {
    private static final int EXPORT = 0x6b21;
    private static final int IMPORT = 0x6b22;
    private static final int DOCUMENT_BACKUP = 0x7f0801b3;
    private static final int BACK_UP_DOCUMENTS = 0x7f080270;
    private static final int RESTORE_DOCUMENTS = 0x7f080274;
    private static final int SETTINGS_BACKGROUND = 0x7f050190;
    private static final String BACKUP_CONTENT = "great_notes_backup_content";
    private static final ExecutorService IO = Executors.newSingleThreadExecutor();

    private SettingsTransfer() {}

    public static void addToSettings(View settings) {
        View anchor = settings.findViewById(DOCUMENT_BACKUP);
        ThemeMode.addToSettings(settings, anchor);
        ArabicLayout.menu(settings.findViewById(DOCUMENT_BACKUP));
    }

    static View addSettingsRow(View settings, View anchor, String tag, String title, Consumer<Activity> open) {
        View existing = settings.findViewWithTag(tag);
        if (existing != null) return existing;
        if (!(anchor instanceof Button) || !(anchor.getParent() instanceof LinearLayout)) return null;
        LinearLayout menu = (LinearLayout) anchor.getParent();
        Button source = (Button) anchor;
        Button button = new Button(source.getContext(), null, android.R.attr.borderlessButtonStyle);
        button.setTag(tag);
        button.setText(title);
        button.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, source.getTextSize());
        button.setTypeface(source.getTypeface());
        button.setTextColor(source.getTextColors());
        button.setGravity(source.getGravity());
        button.setAllCaps(false);
        if (source.getBackground() != null && source.getBackground().getConstantState() != null) {
            button.setBackground(source.getBackground().getConstantState().newDrawable().mutate());
        }
        button.setPaddingRelative(source.getPaddingStart(), source.getPaddingTop(),
                source.getPaddingEnd(), source.getPaddingBottom());
        button.setOnClickListener(view -> {
            Activity activity = FlexcilPanels.owner(view);
            if (activity != null) open.accept(activity);
        });
        menu.addView(button, menu.indexOfChild(anchor) + 1,
                new LinearLayout.LayoutParams((LinearLayout.LayoutParams) source.getLayoutParams()));
        return button;
    }

    public static void installBackupPage(ViewGroup page) {
        if (!(page instanceof LinearLayout) || page.findViewWithTag(BACKUP_CONTENT) != null) return;
        Context context = page.getContext();
        page.setBackgroundColor(ThemeMode.surface(context, SETTINGS_BACKGROUND));
        View backup = page.findViewById(BACK_UP_DOCUMENTS);
        View restore = page.findViewById(RESTORE_DOCUMENTS);
        boolean nativeActions = backup instanceof Button && restore instanceof Button;
        ArrayList<View> original = new ArrayList<>();
        if (!nativeActions) {
            for (int index = 0; index < page.getChildCount(); index++) original.add(page.getChildAt(index));
        }
        page.removeAllViews();

        LinearLayout content = PageChrome.vertical(context);
        content.setTag(BACKUP_CONTENT);
        if (FlexcilPanels.arabic(context)) content.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        int inset = PageChrome.dp(context, 16);
        content.setPaddingRelative(inset, PageChrome.dp(context, 2), inset, PageChrome.dp(context, 18));

        if (nativeActions) {
            content.addView(PageChrome.section(context, label(context, "المستندات", "Documents")));
            LinearLayout documents = backupGroup(context);
            PageChrome.detach(backup);
            PageChrome.detach(restore);
            documents.addView(backupAction((Button) backup, 0x7f070238,
                    label(context, "نسخ المستندات", "Back up documents")));
            documents.addView(backupDivider(context));
            documents.addView(backupAction((Button) restore, 0x7f070512,
                    label(context, "استعادة المستندات", "Restore documents")));
            content.addView(documents);
            TextView storage = PageChrome.text(context, label(context,
                    "اتأكد إن فيه مساحة تخزين كفاية قبل النسخ أو الاستعادة.",
                    "Document backups and restores need free storage space."), 13, PageChrome.DIMMED_TEXT);
            storage.setPaddingRelative(0, PageChrome.dp(context, 8), 0, PageChrome.dp(context, 7));
            content.addView(storage);
        }

        content.addView(PageChrome.section(context, label(context, "الإعدادات والأقلام", "Settings and pens")));
        LinearLayout settings = backupGroup(context);
        Button export = backupAction(new Button(context), 0x7f07043e,
                label(context, "تصدير الإعدادات", "Export settings"));
        export.setOnClickListener(view -> pickFile(page, EXPORT));
        settings.addView(export);
        settings.addView(backupDivider(context));
        Button importSettings = backupAction(new Button(context), 0x7f070204,
                label(context, "استيراد الإعدادات", "Import settings"));
        importSettings.setOnClickListener(view -> pickFile(page, IMPORT));
        settings.addView(importSettings);
        content.addView(settings);
        TextView includes = PageChrome.text(context, label(context,
                "الملف بيحفظ المظهر والأقلام والألوان واختصارات القلم وشريط الأدوات.",
                "Includes appearance, pens, colors, stylus shortcuts, and the toolbar."), 13, PageChrome.DIMMED_TEXT);
        includes.setPaddingRelative(0, PageChrome.dp(context, 8), 0, 0);
        content.addView(includes);

        for (View old : original) {
            LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(
                    (LinearLayout.LayoutParams) old.getLayoutParams());
            if (placement.height == ViewGroup.LayoutParams.MATCH_PARENT) {
                placement.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            }
            content.addView(old, placement);
        }
        ScrollView scroll = PageChrome.scroll(context, content);
        scroll.setFillViewport(true);
        page.addView(scroll, new LinearLayout.LayoutParams(-1, -1));
    }

    private static LinearLayout backupGroup(Context context) {
        LinearLayout group = PageChrome.vertical(context);
        boolean amoled = ThemeMode.current(context) == ThemeMode.AMOLED;
        int fill = amoled ? Color.BLACK : context.getColor(PageChrome.SURFACE);
        group.setBackground(PageChrome.frame(context, fill,
                Color.luminance(fill) > .5 || amoled ? dividerColor(context) : Color.TRANSPARENT, 9));
        group.setClipToOutline(true);
        return group;
    }

    private static int dividerColor(Context context) {
        int background = ThemeMode.surface(context, SETTINGS_BACKGROUND);
        return Color.luminance(background) < .45 ? 0x2bffffff : 0x26000000;
    }

    private static View backupDivider(Context context) {
        View line = new View(context);
        line.setBackgroundColor(dividerColor(context));
        LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(-1, PageChrome.dp(context, 1));
        placement.setMarginStart(PageChrome.dp(context, 48));
        placement.setMarginEnd(PageChrome.dp(context, 14));
        line.setLayoutParams(placement);
        return line;
    }

    private static Button backupAction(Button button, int iconResource, String title) {
        Context context = button.getContext();
        int ink = context.getColor(PageChrome.INK);
        Drawable icon = context.getDrawable(iconResource).mutate();
        Drawable chevron = context.getDrawable(PageChrome.CHEVRON).mutate();
        icon.setTint(ink);
        chevron.setTint(context.getColor(PageChrome.DIMMED_TEXT));
        if (FlexcilPanels.arabic(context)) chevron.setAutoMirrored(true);
        icon.setBounds(0, 0, PageChrome.dp(context, 22), PageChrome.dp(context, 22));
        chevron.setBounds(0, 0, PageChrome.dp(context, 16), PageChrome.dp(context, 16));
        button.setCompoundDrawablesRelative(icon, null, chevron, null);
        button.setCompoundDrawablePadding(PageChrome.dp(context, 12));
        button.setText(title);
        button.setAllCaps(false);
        button.setTextSize(15);
        button.setTypeface(Typeface.DEFAULT);
        button.setTextColor(ink);
        button.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        button.setMinHeight(PageChrome.dp(context, 56));
        button.setPaddingRelative(PageChrome.dp(context, 14), PageChrome.dp(context, 6),
                PageChrome.dp(context, 14), PageChrome.dp(context, 6));
        button.setStateListAnimator(null);
        button.setElevation(0);
        button.setBackgroundTintList(null);
        button.setBackground(new RippleDrawable(ColorStateList.valueOf((ink & 0x00ffffff) | 0x26000000),
                null, new android.graphics.drawable.ColorDrawable(Color.WHITE)));
        button.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        return button;
    }

    private static void pickFile(View page, int request) {
        Activity owner = FlexcilPanels.owner(page);
        if (owner != null && !owner.isFinishing()) pickFile(owner, request);
    }

    private static void pickFile(Activity activity, int request) {
        boolean export = request == EXPORT;
        Intent intent = new Intent(export ? Intent.ACTION_CREATE_DOCUMENT : Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType(export ? "application/json" : "*/*");
        if (export) {
            intent.putExtra(Intent.EXTRA_TITLE, "Great Notes Settings.json");
        }
        try {
            activity.startActivityForResult(intent, request);
        } catch (ActivityNotFoundException failure) {
            toast(activity, "تعذّر فتح مدير الملفات.", "The file picker is unavailable.");
        }
    }

    public static boolean handleResult(Activity activity, int request, int result, Intent data) {
        if (request != EXPORT && request != IMPORT) return false;
        if (result != Activity.RESULT_OK || data == null || data.getData() == null) return true;
        Uri uri = data.getData();
        if (request == IMPORT) {
            new AlertDialog.Builder(activity)
                    .setTitle(label(activity, "استيراد الإعدادات؟", "Import settings?"))
                    .setMessage(label(activity,
                            "الملف هيستبدل إعداداتك والأقلام الحالية. مستنداتك وملاحظاتك هتفضل موجودة.",
                            "This file will replace your current settings and pens. Your documents and notes will stay in your library."))
                    .setNegativeButton(android.R.string.cancel, null)
                    .setPositiveButton(label(activity, "استيراد", "Import"), (dialog, which) -> importSettings(activity, uri))
                    .show();
        } else {
            SettingsStorage.savePens();
            IO.execute(() -> exportSettings(activity, uri));
        }
        return true;
    }

    private static void exportSettings(Activity activity, Uri uri) {
        try {
            byte[] archive = SettingsArchive.export(activity);
            try (OutputStream output = activity.getContentResolver().openOutputStream(uri, "wt")) {
                if (output == null) throw new IOException("No output from document provider");
                output.write(archive);
            }
            activity.runOnUiThread(() -> toast(activity, "تم تصدير الإعدادات.", "Settings exported."));
        } catch (IOException | JSONException | RuntimeException failure) {
            Log.w("GreatNotesSettings", "Could not export settings", failure);
            activity.runOnUiThread(() -> toast(activity, "تعذّر تصدير الإعدادات.", "Could not export settings."));
        }
    }

    private static void importSettings(Activity activity, Uri uri) {
        IO.execute(() -> {
            try (InputStream source = activity.getContentResolver().openInputStream(uri)) {
                if (source == null) throw new IOException("No input from document provider");
                SettingsArchive.stage(activity, source);
                activity.runOnUiThread(() -> promptRestart(activity));
            } catch (JSONException failure) {
                Log.w("GreatNotesSettings", "Invalid settings archive", failure);
                activity.runOnUiThread(() -> toast(activity,
                        "الملف مش نسخة إعدادات صالحة من Great Notes.",
                        "This file is not a valid Great Notes settings backup."));
            } catch (IOException | RuntimeException failure) {
                Log.w("GreatNotesSettings", "Could not read settings archive", failure);
                activity.runOnUiThread(() -> toast(activity,
                        "تعذّر قراءة الملف أو تجهيزه للاستيراد.",
                        "Could not read the file or prepare it for import."));
            }
        });
    }

    private static void promptRestart(Activity activity) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        new AlertDialog.Builder(activity)
                .setTitle(label(activity, "الإعدادات جاهزة", "Settings ready"))
                .setMessage(label(activity,
                        "اقفل التطبيق وافتحه تاني لتطبيق الإعدادات المستوردة.",
                        "Close and reopen Great Notes to apply your imported settings."))
                .setNegativeButton(label(activity, "بعدين", "Later"), null)
                .setPositiveButton(label(activity, "إغلاق التطبيق", "Close app"), (dialog, which) -> {
                    activity.finishAffinity();
                    new Handler(Looper.getMainLooper()).postDelayed(() -> Process.killProcess(Process.myPid()), 350);
                })
                .show();
    }

    public static void reportImportFailure(Activity activity) {
        LiquidGlass.watchLibrary(activity);
        android.content.SharedPreferences status = activity.getSharedPreferences("great_notes_import_status", Context.MODE_PRIVATE);
        if (!status.getBoolean("failed", false)) return;
        status.edit().remove("failed").apply();
        toast(activity, "تعذّر تطبيق الإعدادات المستوردة.", "The imported settings could not be applied.");
    }

    private static String label(Context context, String ar, String en) {
        return PageChrome.label(context, ar, en);
    }

    private static void toast(Context context, String ar, String en) {
        Toast.makeText(context, label(context, ar, en), Toast.LENGTH_LONG).show();
    }
}
