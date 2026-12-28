package personal;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

public final class ReaderGestures {
    private static final int GESTURE_ANCHOR = 0x7f0806cb;
    private static final int SEPARATOR = 0x7f05019b;
    private static final String CONTROLS_TAG = "great_notes_reader_gestures";
    private static final String UNDO = "gesture_two_finger_undo";
    private static final String REDO = "gesture_three_finger_redo";
    private static final String ZOOM = "gesture_double_tap_zoom";

    private ReaderGestures() {}

    private static SharedPreferences settings(Context context) {
        return context.getSharedPreferences("personal_toolbar", Context.MODE_PRIVATE);
    }

    public static boolean isHistoryTapEnabled(Context context, boolean redo) {
        return context != null && settings(context).getBoolean(redo ? REDO : UNDO, true);
    }

    public static boolean isDoubleTapZoomEnabled(Context context) {
        return context != null && settings(context).getBoolean(ZOOM, true);
    }

    public static void attachSettings(View settingsRoot, boolean inEditor) {
        ArabicLayout.settings(settingsRoot);
        View anchor = settingsRoot.findViewById(GESTURE_ANCHOR);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) return;
        ViewGroup slot = (ViewGroup) anchor.getParent();
        if (!(slot.getParent() instanceof ViewGroup)) return;
        ViewGroup nativeRow = (ViewGroup) slot.getParent();
        if (!(nativeRow.getParent() instanceof LinearLayout)) return;
        LinearLayout section = (LinearLayout) nativeRow.getParent();
        if (section.findViewWithTag(CONTROLS_TAG) != null) return;

        Context context = anchor.getContext();
        LinearLayout controls = FlexcilPanels.column(context);
        controls.setTag(CONTROLS_TAG);
        controls.setPaddingRelative(nativeRow.getPaddingStart(), 0, nativeRow.getPaddingEnd(), 0);
        TextView nativeLabel = (TextView) nativeRow.getChildAt(0);
        addToggle(controls, nativeLabel, inEditor, UNDO,
                "ضغطتان بإصبعين للتراجع", "Two-finger double tap · Undo");
        addToggle(controls, nativeLabel, inEditor, REDO,
                "ضغطتان بثلاثة أصابع للإعادة", "Three-finger double tap · Redo");
        addToggle(controls, nativeLabel, inEditor, ZOOM,
                "ضغطتان ثم سحب لتغيير التكبير", "Double tap and drag · Zoom");
        MinimumZoom.attach(controls, nativeLabel, inEditor);
        section.addView(controls, section.indexOfChild(nativeRow) + 1,
                new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private static void addToggle(LinearLayout controls, TextView nativeLabel, boolean inEditor,
                                  String key, String arabic, String english) {
        Context context = controls.getContext();
        if (!inEditor) {
            View divider = new View(context);
            divider.setBackgroundColor(context.getColor(SEPARATOR));
            divider.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            controls.addView(divider, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    FlexcilPanels.dp(context, 1)));
        }
        SharedPreferences preferences = settings(context);
        Switch option = FlexcilPanels.toggle(context, PageChrome.label(context, arabic, english),
                preferences.getBoolean(key, true));
        option.setTextSize(TypedValue.COMPLEX_UNIT_PX, nativeLabel.getTextSize());
        option.setTextColor(nativeLabel.getTextColors());
        option.setSwitchPadding(FlexcilPanels.dp(context, 8));
        option.setPaddingRelative(FlexcilPanels.dp(context, inEditor ? 8 : 0), FlexcilPanels.dp(context, 5),
                FlexcilPanels.dp(context, 4), FlexcilPanels.dp(context, 5));
        option.setOnCheckedChangeListener((button, enabled) -> {
            if (enabled != preferences.getBoolean(key, true)) preferences.edit().putBoolean(key, enabled).apply();
        });
        option.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {
                option.setChecked(preferences.getBoolean(key, true));
            }

            @Override public void onViewDetachedFromWindow(View view) {}
        });
        controls.addView(option, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
    }
}
