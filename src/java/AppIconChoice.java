package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.List;

final class AppIconChoice {
    private static final int FIRST_ICON = 0x7f070604;

    private enum Color {
        Violet("بنفسجي", "Violet"),
        Teal("بترولي", "Teal"),
        Blue("أزرق", "Blue"),
        Clay("طوبي", "Terracotta"),
        Sand("رملي", "Sand"),
        Olive("زيتوني", "Olive");

        final String arabic;
        final String english;

        Color(String arabic, String english) {
            this.arabic = arabic;
            this.english = english;
        }

        int drawable() {
            // Each entry is followed by its adaptive background and foreground.
            return FIRST_ICON + 3 * ordinal();
        }

        ComponentName alias(Context context) {
            String pkg = context.getPackageName();
            return new ComponentName(pkg, pkg + ".launcher." + name());
        }
    }

    private AppIconChoice() {}

    static int currentDrawable(Context context) {
        return currentColor(context).drawable();
    }

    static String current(Context context) {
        return currentColor(context).name();
    }

    static boolean isColor(Object value) {
        if (!(value instanceof String)) return false;
        for (Color color : Color.values()) {
            if (color.name().equals(value)) return true;
        }
        return false;
    }

    static void restore(Context context, String name) {
        Color selected = Color.valueOf(name);
        if (currentColor(context) != selected) setColor(context, selected);
    }

    private static Color currentColor(Context context) {
        PackageManager manager = context.getPackageManager();
        for (Color color : Color.values()) {
            try {
                if (manager.getComponentEnabledSetting(color.alias(context))
                        == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) return color;
            } catch (IllegalArgumentException unavailableAlias) {
                // Some launchers retain old entries across an update; keep the appearance page usable.
            }
        }
        return Color.Sand;
    }

    private static void setColor(Context context, Color selected) {
        PackageManager manager = context.getPackageManager();
        int noRestart = PackageManager.DONT_KILL_APP;
        if (Build.VERSION.SDK_INT >= 33) {
            List<PackageManager.ComponentEnabledSetting> changes = new ArrayList<>();
            for (Color color : Color.values()) {
                changes.add(new PackageManager.ComponentEnabledSetting(
                        color.alias(context), stateFor(color, selected), noRestart));
            }
            manager.setComponentEnabledSettings(changes);
            return;
        }
        // Make the chosen entry available first so the launcher can always open the app.
        manager.setComponentEnabledSetting(selected.alias(context),
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED, noRestart);
        for (Color color : Color.values()) {
            if (color != selected) {
                manager.setComponentEnabledSetting(color.alias(context),
                        PackageManager.COMPONENT_ENABLED_STATE_DISABLED, noRestart);
            }
        }
    }

    private static int stateFor(Color color, Color selected) {
        return color == selected ? PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                : PackageManager.COMPONENT_ENABLED_STATE_DISABLED;
    }

    static View feature(Activity a) {
        LinearLayout row=new LinearLayout(a);
        row.setTag("app_icon_card");
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setFocusable(true);
        row.setPaddingRelative(dp(a,14),dp(a,12),dp(a,14),dp(a,12));
        int bg=a.getColor(PageChrome.SURFACE),accent=a.getColor(PageChrome.ACCENT);
        int fill=PageChrome.mix(bg,accent,ThemeMode.current(a)==ThemeMode.AMOLED?.035f:.065f);
        row.setBackground(PageChrome.frame(a,fill,PageChrome.mix(bg,accent,.20f),12));
        ImageView sample=new ImageView(a);
        sample.setScaleType(ImageView.ScaleType.FIT_CENTER);
        sample.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        int size=dp(a,72);
        row.addView(sample,new LinearLayout.LayoutParams(size,size));
        LinearLayout words=PageChrome.vertical(a);
        words.setPaddingRelative(dp(a,14),0,dp(a,6),0);
        String title=text(a,"أيقونة التطبيق","App icon");
        TextView name=PageChrome.text(a,title,16,PageChrome.INK);
        name.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        words.addView(name);
        TextView current=PageChrome.text(a,"",13,PageChrome.DIMMED_TEXT);
        current.setPadding(0,dp(a,3),0,0);
        words.addView(current);
        row.addView(words,new LinearLayout.LayoutParams(0,-2,1));
        String change=text(a,"تغيير","Change");
        TextView button=PageChrome.text(a,change,14,PageChrome.INK);
        button.setTextColor(PageChrome.accentText(a));
        button.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        button.setGravity(Gravity.CENTER);
        button.setMinHeight(dp(a,38));
        button.setPaddingRelative(dp(a,12),0,dp(a,12),0);
        button.setBackground(PageChrome.frame(a,bg,0,10));
        row.addView(button,new LinearLayout.LayoutParams(-2,-2));
        Runnable refresh=()->{
            Color color=currentColor(a);
            sample.setImageResource(color.drawable());
            String value=text(a,color.arabic,color.english);
            current.setText(value);
            row.setContentDescription(title+" · "+value+" · "+change);
        };
        refresh.run();
        row.setOnClickListener(v->open(a,refresh));
        return row;
    }

    static void open(Activity activity, Runnable onChanged) {
        Color initial = currentColor(activity);
        Color[] pending = {initial};
        Color[] choices = Color.values();
        View[] tiles = new View[choices.length];

        LinearLayout panel = PageChrome.vertical(activity);
        panel.setPaddingRelative(dp(activity, 14), dp(activity, 12), dp(activity, 14), dp(activity, 5));
        for (int start = 0; start < choices.length; start += 3) {
            LinearLayout row = new LinearLayout(activity);
            for (int col = 0; col < 3; col++) {
                Color color = choices[start + col];
                LinearLayout tile = PageChrome.vertical(activity);
                tile.setGravity(Gravity.CENTER_HORIZONTAL);
                tile.setPaddingRelative(dp(activity, 3), dp(activity, 11), dp(activity, 3), dp(activity, 8));
                tile.setMinimumHeight(dp(activity, 114));
                tile.setTag("icon_" + color.name());
                tile.setFocusable(true);

                ImageView icon = new ImageView(activity);
                icon.setImageResource(color.drawable());
                icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int size = dp(activity, 74);
                tile.addView(icon, new LinearLayout.LayoutParams(size, size));
                String title = text(activity, color.arabic, color.english);
                TextView label = PageChrome.text(activity, title, 12, PageChrome.INK);
                label.setGravity(Gravity.CENTER);
                label.setPadding(0, dp(activity, 6), 0, 0);
                tile.addView(label, new LinearLayout.LayoutParams(-1, -2));
                tile.setContentDescription(title);
                label.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);

                tiles[color.ordinal()] = tile;
                select(tile, color == initial);
                tile.setOnClickListener(view -> {
                    select(tiles[pending[0].ordinal()], false);
                    pending[0] = color;
                    select(tile, true);
                });
                LinearLayout.LayoutParams layout = new LinearLayout.LayoutParams(0, -1, 1);
                if (col != 0) layout.setMarginStart(dp(activity, 7));
                row.addView(tile, layout);
            }
            LinearLayout.LayoutParams layout = new LinearLayout.LayoutParams(-1, -2);
            layout.bottomMargin = dp(activity, 7);
            panel.addView(row, layout);
        }
        Dialog dialog = PageChrome.modal(activity, text(activity, "أيقونة التطبيق", "App icon"), panel, 454,
                text(activity, "تطبيق", "Apply"), () -> {
                    if (pending[0] == initial) return;
                    try {
                        setColor(activity, pending[0]);
                        onChanged.run();
                        toast(activity, "اتغيّرت أيقونة التطبيق.", "App icon updated.");
                    } catch (IllegalArgumentException | SecurityException error) {
                        android.util.Log.w("GreatNotesIcon", "Could not change launcher icon", error);
                        toast(activity, "تعذّر تغيير أيقونة التطبيق.", "Could not change the app icon.");
                    }
                });
        dialog.getWindow().getDecorView().setLayoutDirection(
                activity.getResources().getConfiguration().getLayoutDirection());
    }

    private static void select(View tile, boolean selected) {
        TextView label=(TextView)((LinearLayout)tile).getChildAt(1);
        label.setText((selected?"✓  ":"")+tile.getContentDescription());
        label.setTypeface(selected?android.graphics.Typeface.DEFAULT_BOLD:android.graphics.Typeface.DEFAULT);
        label.setTextColor(selected?PageChrome.accentText(tile.getContext()):tile.getContext().getColor(PageChrome.INK));
        tile.setSelected(selected);
        tile.setBackground(PageChrome.selectable(tile.getContext(), selected, 10));
    }

    private static int dp(Context context, int value) {
        return PageChrome.dp(context, value);
    }

    private static String text(Context context, String arabic, String english) {
        return PageChrome.label(context, arabic, english);
    }

    private static void toast(Context context, String arabic, String english) {
        Toast.makeText(context, text(context, arabic, english), Toast.LENGTH_SHORT).show();
    }
}
