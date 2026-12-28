package com.flexcil.flexcilnote.xiaomi;
import android.app.Activity;
import com.flexcil.flexcilnote.writingView.WritingFragment;
import android.content.Context;
import android.content.res.Configuration;
import android.view.View;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import personal.StylusSettings;

public final class XiaomiPenHelper {
    public static int presses, command;
    public static void executeAction(int action) { presses++; command=action; }
    public static String[] getClickActionLabels(Context c) {
        int[] ids = {0x5bf,0x5c6,0x5c5,0x5c7,0x5c8,0x5c4,0x5bc,0x5c0,0x5be,0x5c3,0x5ba,0x5bd,0x5c2,0x5c1};
        String[] labels = new String[ids.length];
        for(int i=0;i<ids.length;i++) labels[i]=c.getString(0x7f120000+ids[i]);
        return labels;
    }
    public static WritingFragment testFragment;
    public static WritingFragment resolveFragmentPublic() { return testFragment; }
    private static final String[] TAGS = {"xiaomi_hold_delay_val", "xiaomi_btn1_btn", "xiaomi_btn2_btn",
            "xiaomi_doubleclick_val", "xiaomi_btnhold_val", "xiaomi_squeeze_val"};
    public static void bindEditor(Activity activity) {}
    public static void openAddPageActivity(View view) {}
    public static boolean compact = true;
    public static boolean isCompactToolbar() { return compact; }
    public static Activity getEditorActivity() { return null; }
    public static int getEditorNightMode(Activity fallback) {
        return fallback.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
    }
    private static WeakReference<View> settings = new WeakReference<>(null);
    public static int getHoldDelayMs(Context context) {
        return context.getSharedPreferences("xiaomi_pen_prefs", Context.MODE_PRIVATE).getInt("hold_delay_ms", 650);
    }
    public static void setHoldDelayMs(Context context, int delay) {
        context.getSharedPreferences("xiaomi_pen_prefs", Context.MODE_PRIVATE).edit().putInt("hold_delay_ms", delay).apply();
        View root = settings.get();
        if (root != null) {
            TextView value = root.findViewWithTag(TAGS[0]);
            value.setText(StylusSettings.formatHoldDelay(root.getContext(), delay));
        }
    }
    public static void attachSettings(View root) {
        settings = new WeakReference<>(root);
        for (int i = 0; i < TAGS.length; i++) {
            TextView item = root.findViewWithTag(TAGS[i]);
            item.setText(i == 0 ? StylusSettings.formatHoldDelay(root.getContext(), getHoldDelayMs(root.getContext())) : "Off");
        }
    }
    public static final class ButtonClickListener implements View.OnClickListener {
        private final View root;
        private final int type;
        public ButtonClickListener(View root, int type) { this.root = root; this.type = type; }
        @Override public void onClick(View view) {
            if (type == 0) {
                StylusSettings.chooseHoldDelay(view);
                return;
            }
            String[] names = {"Off", "Eraser", "Switch pen"};
            StylusSettings.choose(view, "Stylus action", names, 0, (dialog, choice) -> {
                TextView value = root.findViewWithTag(TAGS[type]);
                value.setText(names[choice]);
                dialog.dismiss();
            });
        }
    }
}
