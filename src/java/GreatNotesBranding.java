package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.net.Uri;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class GreatNotesBranding {
    private static final int APP_NAME = 0x7f120043;
    private static final int APP_VERSION = 0x7f120044;
    private static final int SETTINGS_SURFACE = 0x7f050190;
    private static final int[] ONLINE_ROWS = {
        0x7f080884, // Account
        0x7f08087e, // Devices
        0x7f08059b, // Restore purchases
        0x7f0806d2, // Sync
        0x7f0802c8, // Email feedback
        0x7f080593, // Account and subscription banner
        0x7f08067f, // Store
    };

    private GreatNotesBranding() {}

    public static void trimSettings(View settings) {
        for (int id : ONLINE_ROWS) {
            hide(settings, id);
        }
    }

    public static void trimExperiments(View experiments) {
        hide(experiments, 0x7f080883); // Web Viewer badge
        hide(experiments, 0x7f080764); // Web Viewer Upload
    }

    // Called only while binding legacy promotions, including recycled sticker rows.
    public static void hideOffer(View view) {
        if (view == null) return;
        switch (view.getId()) {
            case 0x7f080190: // annotation banner
            case 0x7f08073b: // pen management banner
            case 0x7f0801ce: // trial action
            case 0x7f080741: // trial banner
            case 0x7f080331: // sticky note purchase suggestion
            case 0x7f080660: // sticker promotion
            case 0x7f080661:
            case 0x7f080662:
            case 0x7f0802ed: // early access
            case 0x7f080334:
            case 0x7f080337:
            case 0x7f0802f5: // subscription banner
                view.setVisibility(View.GONE);
        }
    }

    public static void trimLibrary(View library) {
        hide(library, 0x7f080327); // Store
        hide(library, 0x7f08032a); // Content Market
    }

    private static void hide(View parent, int id) {
        View row = parent.findViewById(id);
        if (row != null) row.setVisibility(View.GONE);
    }

    public static void replaceAbout(LinearLayout about) {
        Context context = about.getContext();
        about.removeAllViews();
        about.setBackgroundColor(context.getColor(SETTINGS_SURFACE));
        about.setOrientation(LinearLayout.VERTICAL);
        about.setPaddingRelative(dp(context, 20), dp(context, 16), dp(context, 20), dp(context, 24));

        ImageView icon = new ImageView(context);
        icon.setImageResource(AppIconChoice.currentDrawable(context));
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        LinearLayout.LayoutParams iconSize = new LinearLayout.LayoutParams(dp(context, 84), dp(context, 84));
        iconSize.gravity = Gravity.CENTER_HORIZONTAL;
        about.addView(icon, iconSize);

        TextView name = PageChrome.text(context, context.getString(APP_NAME), 21, PageChrome.INK);
        name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        name.setGravity(Gravity.CENTER);
        about.addView(name, new LinearLayout.LayoutParams(-1, -2));

        TextView subtitle = PageChrome.text(context,
                PageChrome.label(context, "ملاحظات وملفات PDF على جهازك", "Notes and PDFs on your device"),
                14, PageChrome.DIMMED_TEXT);
        subtitle.setGravity(Gravity.CENTER);
        subtitle.setPadding(0, dp(context, 5), 0, dp(context, 22));
        about.addView(subtitle, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout details = PageChrome.vertical(context);
        details.setBackground(PageChrome.frame(context, context.getColor(PageChrome.SURFACE),
                context.getColor(PageChrome.LINE), 12));
        details.setPaddingRelative(dp(context, 13), 0, dp(context, 13), 0);
        LinearLayout version = new LinearLayout(context);
        version.setGravity(Gravity.CENTER_VERTICAL);
        version.setMinimumHeight(dp(context, 47));
        TextView label = PageChrome.text(context, context.getString(APP_VERSION), 14, PageChrome.INK);
        version.addView(label, new LinearLayout.LayoutParams(0, -2, 1));
        TextView build = PageChrome.text(context, version(context), 13, PageChrome.DIMMED_TEXT);
        build.setTextDirection(View.TEXT_DIRECTION_LTR);
        version.addView(build, new LinearLayout.LayoutParams(-2, -2));
        details.addView(version, new LinearLayout.LayoutParams(-1, -2));
        details.addView(PageChrome.line(context));
        details.addView(PageChrome.menuRow(context, 0x7f0702db, helpTitle(context), true,
                () -> openHelp(context)));
        about.addView(details, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    public static void openHelpFromView(View view) {
        openHelp(view.getContext());
    }

    public static void openLink(Context context, Intent intent) {
        Uri uri = intent.getData();
        if (uri != null && "greatnotes".equals(uri.getScheme())) {
            openHelp(context);
        } else {
            context.startActivity(intent);
        }
    }

    public static void openHelp(Context context) {
        Context owner = context;
        while (!(owner instanceof Activity) && owner instanceof ContextWrapper) {
            owner = ((ContextWrapper) owner).getBaseContext();
        }
        if (!(owner instanceof Activity)) return;
        Activity activity = (Activity) owner;
        if (activity.isFinishing() || activity.isDestroyed()) return;

        LinearLayout guide = PageChrome.vertical(activity);
        guide.setPaddingRelative(dp(activity, 20), dp(activity, 8), dp(activity, 20), dp(activity, 18));
        addHelp(guide, "مؤشر الليزر", "Laser pointer",
                "اختار الليزر وافتح إعداداته لتحديد خط أو نقطة والسُمك ومدة بقاء الأثر.",
                "Select Laser and open its settings to choose Line or Dot, thickness, and how long the mark stays visible.");
        addHelp(guide, "الصفحات والهوامش", "Pages and margins",
                "من شريط الأدوات، استخدم إضافة صفحة أو ضبط هوامش الصفحة.",
                "Use Add Page or Adjust Page Margin in the document toolbar.");
        addHelp(guide, "نسخة احتياطية", "Backup",
                "من الإعدادات، افتح النسخ الاحتياطي لحفظ نسخة من مستنداتك على جهازك.",
                "Open Backup in Settings to save a copy of your documents.");
        Dialog dialog = PageChrome.modal(activity, helpTitle(activity), guide, 390, null, null);
        int direction = activity.getResources().getConfiguration().getLayoutDirection();
        dialog.getWindow().getDecorView().setLayoutDirection(direction);
    }

    private static void addHelp(LinearLayout guide, String arTitle, String enTitle, String arText, String enText) {
        Context context = guide.getContext();
        guide.addView(PageChrome.section(context, PageChrome.label(context, arTitle, enTitle)));
        TextView body = PageChrome.text(context, PageChrome.label(context, arText, enText), 14, PageChrome.INK);
        body.setLineSpacing(dp(context, 3), 1f);
        guide.addView(body, new LinearLayout.LayoutParams(-1, -2));
    }

    private static String helpTitle(Context context) {
        return PageChrome.label(context, "دليل Great Notes", "Great Notes guide");
    }

    private static String version(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (PackageManager.NameNotFoundException ignored) {
            return "";
        }
    }

    private static int dp(Context context, int amount) {
        return PageChrome.dp(context, amount);
    }
}
