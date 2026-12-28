package personal;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.drawable.InsetDrawable;

import android.view.Gravity;
import android.view.View;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.Toast;
import android.view.ViewGroup;
import com.flexcil.flexcilnote.xiaomi.XiaomiDocumentEngine;
import com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper;

import java.util.WeakHashMap;

public final class ToolbarShortcuts {
    private static final int TOOLBAR = 0x7f080780;
    private static final int TOOLBAR_RIGHT = 0x7f080734;
    private static final int MGMT_CONTENT = 0x7f0804bd;
    private static final int NATIVE_MGMT_ROW = 0x7f0804bc;
    private static final int ADD_ICON = 0x7f070602;
    private static final int MARGIN_ICON = 0x7f070603;
    private static final int UNDO_START = 0x7f080738;
    private static final int UNDO_END = 0x7f080739;
    private static final WeakHashMap<View, Integer> STOCK_HISTORY_VISIBILITY = new WeakHashMap<>();
    private static final WeakHashMap<View, Integer> UNDO_SLOTS = new WeakHashMap<>();
    private static final int RECORDING = 0x7f0805aa;
    private static final int RECORDING_MENU = 0x7f0804d0;
    private static final int MICROPHONE = 0x7f0805a8;
    private static final String MICROPHONE_KEY = "microphone";
    private static final String RECORDINGS_KEY = "recordings";
    private static final int TOOLBAR_VERTICAL_MARGIN = 0x7f06053d;
    private static final int GROUP_BACKGROUND = 0x7f07015c;
    private static final String RECORD_GROUP = "personal_recording_page_group";
    private static final String ADD_TAG = "xiaomi_tb_add_page";
    private static final String MARGIN_TAG = "xiaomi_tb_page_margin";
    private static final String SETTINGS_TAG = "personal_toolbar_settings";
    private static final int[] STOCK_IDS = {0x7f08071f, 0x7f080721, 0x7f080724, 0x7f080729, 0x7f080725, 0x7f080722, 0x7f080726, 0x7f080723};
    private static final String[] STOCK_KEYS = {"pages", "popup_note", "search", "side_menu", "undo", "redo"};
    private static final String[] STOCK_AR = {"مدير الصفحات", "الملاحظة المنبثقة", "البحث", "القائمة الجانبية", "تراجع", "إعادة"};
    private static final String[] STOCK_EN = {"Page Manager", "Popup note", "Search", "Side menu", "Undo", "Redo"};
    private static final WeakHashMap<View, Integer> ORIGINAL_VISIBILITY = new WeakHashMap<>();

    private static SharedPreferences settings(Context context) {
        return context.getSharedPreferences("personal_toolbar", Context.MODE_PRIVATE);
    }

    public static void attachToolbar(View toolbar) {
        Activity activity = FlexcilPanels.owner(toolbar);
        View container = toolbar.findViewById(TOOLBAR_RIGHT);
        if (activity == null || !(container instanceof LinearLayout)) return;
        LinearLayout right = (LinearLayout) container;
        LinearLayout group = recordingGroup(toolbar, right);
        boolean arabic = FlexcilPanels.arabic(activity);
        place(toolbar, group, activity, ADD_TAG, ADD_ICON, arabic ? "إضافة صفحة" : "Add Page", view -> {
            XiaomiPenHelper.bindEditor(activity);
            if (XiaomiDocumentEngine.getActiveDocKey() == null) noDocument(activity);
            else XiaomiPenHelper.openAddPageActivity(view);
        });
        place(toolbar, group, activity, MARGIN_TAG, MARGIN_ICON, arabic ? "ضبط هوامش الصفحة" : "Page Margin Adjustment", PageMarginPanel::open);
        apply(toolbar);
    }

    private static LinearLayout recordingGroup(View toolbar, LinearLayout toolbarRight) {
        View existing = toolbar.findViewWithTag(RECORD_GROUP);
        if (existing instanceof LinearLayout) return (LinearLayout) existing;
        View recording = toolbar.findViewById(RECORDING);
        LinearLayout group = new LinearLayout(toolbar.getContext());
        group.setTag(RECORD_GROUP);
        group.setGravity(Gravity.CENTER_VERTICAL);
        group.setBaselineAligned(false);
        group.setBackgroundResource(GROUP_BACKGROUND);
        int index = toolbarRight.indexOfChild(recording);
        LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(-2, -1);
        if (index >= 0) {
            placement = new LinearLayout.LayoutParams((LinearLayout.LayoutParams) recording.getLayoutParams());
            toolbarRight.removeViewAt(index);
            group.setPaddingRelative(recording.getPaddingStart(), recording.getPaddingTop(),
                    recording.getPaddingEnd(), recording.getPaddingBottom());
            recording.setPaddingRelative(0, 0, 0, 0);
            group.addView(recording, new LinearLayout.LayoutParams(-2, -1));
        }
        toolbarRight.addView(group, Math.max(0, index), placement);
        return group;
    }

    public static void refreshToolbar(View root) {
        if (root == null) return;
        View toolbar = root.findViewById(TOOLBAR);
        if (toolbar == null) return;
        View start = toolbar.findViewById(UNDO_START);
        View end = toolbar.findViewById(UNDO_END);
        if (visible(start)) UNDO_SLOTS.put(toolbar, UNDO_START);
        else if (visible(end)) UNDO_SLOTS.put(toolbar, UNDO_END);
        attachToolbar(toolbar);
        FloatingPenDock.editorChanged(root);
    }

    private static boolean visible(View view) {
        return view != null && view.getVisibility() == View.VISIBLE;
    }

    private static void place(View toolbar, LinearLayout group, Activity activity, String tag, int icon,
                              String label, View.OnClickListener click) {
        View existing = toolbar.findViewWithTag(tag);
        ImageButton button = existing instanceof ImageButton ? (ImageButton) existing : new ImageButton(activity);
        if (button.getParent() == group) return;
        if (button.getParent() instanceof ViewGroup) ((ViewGroup) button.getParent()).removeView(button);
        button.setTag(tag);
        button.setContentDescription(label);
        button.setTooltipText(label);
        if (icon != 0) button.setImageResource(icon);
        button.setBackgroundResource(0x7f05008e);
        button.setPadding(0, 0, 0, 0);
        button.setScaleType(android.widget.ImageView.ScaleType.CENTER_INSIDE);
        int micIndex = group.indexOfChild(toolbar.findViewById(RECORDING));
        group.addView(button, micIndex < 0 ? group.getChildCount() : micIndex,
                new LinearLayout.LayoutParams(PageChrome.dp(activity, 30), -1));
        button.setOnClickListener(click);
    }

    public static void onFocus(Activity activity, boolean focused) {
        if (!focused) return;
        XiaomiPenHelper.bindEditor(activity);
        View toolbar = activity.findViewById(TOOLBAR);
        if (toolbar != null) attachToolbar(toolbar);
    }

    private static void apply(View toolbar) {
        SharedPreferences prefs = settings(toolbar.getContext());
        View add = toolbar.findViewWithTag(ADD_TAG);
        setVisible(add, prefs.getBoolean("add", true));
        setVisible(toolbar.findViewWithTag(MARGIN_TAG), prefs.getBoolean("margin", true));
        for (int i = 0; i < STOCK_IDS.length; i++) {
            View item = toolbar.findViewById(STOCK_IDS[i]);
            if (item == null) continue;
            if (prefs.getBoolean(STOCK_KEYS[i < STOCK_KEYS.length ? i : i - 2], true)) {
                Integer original = ORIGINAL_VISIBILITY.remove(item);
                if (original != null) item.setVisibility(original);
            } else if (item.getVisibility() != View.GONE) {
                ORIGINAL_VISIBILITY.putIfAbsent(item, item.getVisibility());
                item.setVisibility(View.GONE);
            }
        }
        View start = toolbar.findViewById(UNDO_START);
        View end = toolbar.findViewById(UNDO_END);
        if ((prefs.getBoolean("undo", true) || prefs.getBoolean("redo", true)) && !visible(start) && !visible(end)) {
            Integer lastSlot = UNDO_SLOTS.get(toolbar);
            setVisible(lastSlot != null && lastSlot == UNDO_END ? end : start, true);
        }
        boolean compact = XiaomiPenHelper.isCompactToolbar();
        styleHistoryFrame(start, compact);
        styleHistoryFrame(end, compact);
        for (int i = 4; i < STOCK_IDS.length; i++) {
            boolean startSlot = i < 6;
            boolean undo = (i & 1) == 0;
            View button = toolbar.findViewById(STOCK_IDS[i]);
            keepHistory(button, visible(startSlot ? start : end), prefs.getBoolean(undo ? "undo" : "redo", true));
        }
        int ink = toolbar.getContext().getColor(PageChrome.INK);
        ColorStateList tint = new ColorStateList(new int[][]{{-android.R.attr.state_enabled}, {}},
                new int[]{(ink & 0xffffff) | 0x77000000, ink});
        for (int i = 4; i < STOCK_IDS.length; i++) tintIcon(toolbar.findViewById(STOCK_IDS[i]), tint);
        tintIcon(add, tint);
        tintIcon(toolbar.findViewWithTag(MARGIN_TAG), tint);

        View group = toolbar.findViewWithTag(RECORD_GROUP);
        View recorder = toolbar.findViewById(RECORDING);
        if (recorder != null && group != null && recorder.getParent() == group) {
            recorder.setBackgroundResource(0x7f05008e);
            applyRecordingControls(recorder);
        } else {
            refreshRecordingGroup(group);
        }
        LiquidGlass.applyEditor(toolbar, compact);
    }

    private static void styleHistoryFrame(View frame, boolean compact) {
        if (!(frame instanceof LinearLayout)) return;
        Object previous = frame.getTag(0x7f080738);
        if (previous instanceof Boolean && (Boolean) previous == compact) return;
        frame.setTag(0x7f080738, compact);
        int vertical = compact ? frame.getResources().getDimensionPixelSize(TOOLBAR_VERTICAL_MARGIN) : 0;
        if (compact) {
            frame.setBackground(new InsetDrawable(frame.getContext().getDrawable(GROUP_BACKGROUND), 0, vertical, 0, vertical));
        } else {
            frame.setBackgroundResource(0x7f05008e);
        }
        ((LinearLayout) frame).setGravity(compact ? Gravity.END | Gravity.CENTER_VERTICAL : Gravity.END);
        int horizontal = compact ? PageChrome.dp(frame.getContext(), 3) : 0;
        frame.setPaddingRelative(horizontal, vertical, horizontal, vertical);
    }

    public static void updateHistoryAvailability(View button, int originalVisibility) {
        boolean undo = button.getId() == STOCK_IDS[4] || button.getId() == STOCK_IDS[6];
        if (!settings(button.getContext()).getBoolean(undo ? "undo" : "redo", true)) {
            button.setVisibility(View.GONE);
            return;
        }
        button.setEnabled(originalVisibility == View.VISIBLE);
        button.setVisibility(View.VISIBLE);
    }

    public static void updateRecordingWidth(View recorder) {
        // The native recorder has just set the menu visibility from its recording state.
        View menu = recorder.findViewById(RECORDING_MENU);
        if (menu != null) menu.setTag(RECORDING, menu.getVisibility());
        applyRecordingControls(recorder);
    }

    private static void applyRecordingControls(View recorder) {
        if (!(recorder.getParent() instanceof View)) return;
        View group = (View) recorder.getParent();
        if (!RECORD_GROUP.equals(group.getTag())) return;

        SharedPreferences prefs = settings(recorder.getContext());
        View microphone = recorder.findViewById(MICROPHONE);
        // During recording the same control becomes Stop. Keep it reachable.
        boolean showMicrophone = prefs.getBoolean(MICROPHONE_KEY, true)
                || (microphone != null && microphone.isSelected());
        if (microphone != null) {
            View slot = microphone;
            while (slot.getParent() instanceof View && slot.getParent() != recorder) {
                slot = (View) slot.getParent();
            }
            setVisible(slot, showMicrophone);
        }

        View menu = recorder.findViewById(RECORDING_MENU);
        if (menu != null) applyRecordingsButton(menu, prefs.getBoolean(RECORDINGS_KEY, true));
        setVisible(recorder, showMicrophone || visible(menu));
        refreshRecordingGroup(group);
    }

    private static void applyRecordingsButton(View menu, boolean enabled) {
        Object nativeState = menu.getTag(RECORDING);
        int availability = nativeState instanceof Integer ? (Integer) nativeState : menu.getVisibility();
        if (nativeState == null) menu.setTag(RECORDING, availability);
        int visibility = enabled ? availability : View.GONE;
        if (menu.getVisibility() != visibility) menu.setVisibility(visibility);

        ViewGroup.LayoutParams size = menu.getLayoutParams();
        if (size == null) return;
        Object savedWidth = menu.getTag(RECORDING_MENU);
        int natural = savedWidth instanceof Integer ? (Integer) savedWidth : size.width;
        int wanted = !enabled || (XiaomiPenHelper.isCompactToolbar() && visibility != View.VISIBLE) ? 0 : natural;
        if (natural != wanted) menu.setTag(RECORDING_MENU, natural);
        if (size.width != wanted) {
            size.width = wanted;
            menu.setLayoutParams(size);
        }
    }

    private static void refreshRecordingGroup(View group) {
        if (group == null) return;
        boolean hasControls = visible(group.findViewWithTag(ADD_TAG))
                || visible(group.findViewWithTag(MARGIN_TAG))
                || visible(group.findViewById(RECORDING));
        setVisible(group, hasControls);
        if (hasControls && group.getParent() instanceof View) {
            setVisible((View) group.getParent(), true);
        }
    }

    private static void keepHistory(View button, boolean visibleSlot, boolean enabled) {
        if (button == null) return;
        if (enabled && visibleSlot) {
            STOCK_HISTORY_VISIBILITY.putIfAbsent(button, button.getVisibility());
            setVisible(button, true);
        } else {
            Integer previous = STOCK_HISTORY_VISIBILITY.remove(button);
            if (previous != null && enabled) button.setVisibility(previous);
        }
    }

    private static void tintIcon(View view, ColorStateList tint) {
        if (view instanceof ImageButton) ((ImageButton) view).setImageTintList(tint);
    }

    private static void setVisible(View item, boolean visible) {
        int mode = visible ? View.VISIBLE : View.GONE;
        if (item != null && item.getVisibility() != mode) item.setVisibility(mode);
    }

    public static void attachSettings(View layout) {
        Activity activity = FlexcilPanels.owner(layout);
        if (activity == null || layout.findViewWithTag(SETTINGS_TAG) != null) return;
        View content = layout.findViewById(MGMT_CONTENT);
        LinearLayout column;
        int slot;
        if (content instanceof LinearLayout) {
            column = (LinearLayout) content;
            slot = 0;
        } else {
            View nativeCustomize = layout.findViewById(NATIVE_MGMT_ROW);
            if (nativeCustomize == null || !(nativeCustomize.getParent() instanceof LinearLayout)) return;
            column = (LinearLayout) nativeCustomize.getParent();
            slot = column.indexOfChild(nativeCustomize) + 1;
        }
        boolean arabic = FlexcilPanels.arabic(activity);
        String title = arabic ? "أيقونات شريط الأدوات" : "Toolbar icons";
        View entry = FlexcilPanels.row(activity, title, 0, view -> showSettings(activity, title, arabic));
        entry.setTag(SETTINGS_TAG);
        column.addView(entry, slot, new LinearLayout.LayoutParams(-1, -2));
        if (content == null) {
            View glass = FlexcilPanels.row(activity, LiquidGlass.title(activity), 0, view -> LiquidGlass.open(activity));
            column.addView(glass, slot + 1, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    private static void showSettings(Activity activity, String title, boolean arabic) {
        LinearLayout choices = FlexcilPanels.column(activity);
        addSwitch(activity, choices, "add", arabic ? "إضافة صفحة" : "Add Page");
        addSwitch(activity, choices, "margin", arabic ? "ضبط هوامش الصفحة" : "Page Margin Adjustment");
        addSwitch(activity, choices, MICROPHONE_KEY, arabic ? "الميكروفون" : "Microphone");
        addSwitch(activity, choices, RECORDINGS_KEY, arabic ? "التسجيلات الصوتية" : "Audio recordings");
        for (int i = 0; i < STOCK_KEYS.length; i++) {
            addSwitch(activity, choices, STOCK_KEYS[i], arabic ? STOCK_AR[i] : STOCK_EN[i]);
        }
        FlexcilPanels.show(FlexcilPanels.panel(activity, title, choices, null, null, null), activity);
    }

    private static void addSwitch(Activity activity, LinearLayout choices, String key, String label) {
        SharedPreferences prefs = settings(activity);
        Switch control = FlexcilPanels.toggle(activity, label, prefs.getBoolean(key, true));
        control.setOnCheckedChangeListener((view, checked) -> {
            prefs.edit().putBoolean(key, checked).apply();
            View toolbar = activity.findViewById(TOOLBAR);
            if (toolbar != null) apply(toolbar);
        });
        choices.addView(control, new LinearLayout.LayoutParams(-1, -2));
    }

    public static Context ownerContext(View source) {
        Activity activity = FlexcilPanels.owner(source);
        return activity == null ? source.getContext() : activity;
    }

    public static void noDocument(Activity activity) {
        Toast.makeText(activity, FlexcilPanels.arabic(activity) ? "افتح ملفًا الأول" : "Open a document first", Toast.LENGTH_SHORT).show();
    }
}
