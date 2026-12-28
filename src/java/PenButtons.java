package personal;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

public final class PenButtons {
    public interface Editor {
        void personalPenAction(int action);
    }

    private static final int[] MASKS = {MotionEvent.BUTTON_STYLUS_PRIMARY, MotionEvent.BUTTON_STYLUS_SECONDARY};
    private static final int KEY = 1;
    private static final int MOTION = 2;
    private static final int DEDUPLICATE_MS = 100;
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static final WeakHashMap<Editor, PenButtons> STATES = new WeakHashMap<>();

    private final ButtonPress[] buttons = {new ButtonPress(), new ButtonPress()};
    private final int[] afterStroke = new int[3];
    private int heldMotion;
    private long lastDouble = -1000;
    private boolean touching;

    private static final class ButtonPress {
        int stream;
        int lastStream;
        long lastEdge = -1000;
        long lastTap = -1000;
        boolean heldAction;
        Runnable holdTimer;
        Runnable clickTimer;

        void cancelHold() {
            if (holdTimer != null) HANDLER.removeCallbacks(holdTimer);
            holdTimer = null;
        }

        void cancelClick() {
            if (clickTimer != null) HANDLER.removeCallbacks(clickTimer);
            clickTimer = null;
            lastTap = -1000;
        }
    }

    private static PenButtons state(Editor editor) {
        PenButtons buttons = STATES.get(editor);
        if (buttons == null) {
            buttons = new PenButtons();
            STATES.put(editor, buttons);
        }
        return buttons;
    }

    private void trigger(Editor editor, int slot, int action) {
        if (action == PenPreferences.DEFAULT || action == 5) return;
        if (touching) afterStroke[slot] = action;
        else editor.personalPenAction(action);
    }

    private static boolean hasBinding(SharedPreferences settings, int slot) {
        return PenPreferences.action(settings, slot) != PenPreferences.DEFAULT || slot == 0 &&
                (PenPreferences.action(settings, PenPreferences.DOUBLE) != PenPreferences.DEFAULT
                || PenPreferences.action(settings, PenPreferences.LONG) != PenPreferences.DEFAULT);
    }

    public static boolean key(Activity activity, KeyEvent event) {
        SharedPreferences settings = PenPreferences.get(activity);
        Editor editor = (Editor) activity;
        int code = event.getKeyCode();
        if (code == 0x2ce && PenPreferences.action(settings, PenPreferences.DOUBLE) != PenPreferences.DEFAULT) {
            if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) vendorDoublePress(activity);
            return true;
        }
        InputDevice input = event.getDevice();
        boolean linkedSqueeze = input != null && code == settings.getInt(PenPreferences.SQUEEZE_KEY, -1)
                && input.getDescriptor().equals(settings.getString(PenPreferences.SQUEEZE_DEVICE, ""));
        if (code == KeyEvent.KEYCODE_STYLUS_BUTTON_TERTIARY || linkedSqueeze) {
            int action = PenPreferences.action(settings, PenPreferences.SQUEEZE);
            if (action == PenPreferences.DEFAULT) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) state(editor).trigger(editor, 2, action);
            return true;
        }
        int slot;
        boolean stylusKey = input != null && (input.supportsSource(InputDevice.SOURCE_STYLUS)
                || input.getName().toLowerCase(java.util.Locale.ROOT).contains("stylus")
                || input.getName().toLowerCase(java.util.Locale.ROOT).contains("pen"));
        if (code == KeyEvent.KEYCODE_STYLUS_BUTTON_PRIMARY || code == 0x259
                || stylusKey && code == KeyEvent.KEYCODE_PAGE_DOWN) slot = 0;
        else if (code == KeyEvent.KEYCODE_STYLUS_BUTTON_SECONDARY
                || stylusKey && code == KeyEvent.KEYCODE_PAGE_UP) slot = 1;
        else return false;
        if (!hasBinding(settings, slot)) return false;
        if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) {
            state(editor).edge(activity, editor, settings, slot, KEY, true, event.getEventTime());
        } else if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
            state(editor).edge(activity, editor, settings, slot, KEY, false, event.getEventTime());
        } else if (event.isCanceled()) {
            state(editor).resetInput();
        }
        return true;
    }

    public static boolean vendorDoublePress(Activity activity) {
        int action = PenPreferences.action(PenPreferences.get(activity), PenPreferences.DOUBLE);
        if (action == PenPreferences.DEFAULT) return false;
        Editor editor = (Editor) activity;
        PenButtons buttons = state(editor);
        buttons.buttons[0].cancelClick();
        buttons.performDouble(editor, action, SystemClock.uptimeMillis());
        return true;
    }

    private void performDouble(Editor editor, int action, long eventTime) {
        if (Math.abs(eventTime - lastDouble) <= ViewConfiguration.getDoubleTapTimeout()) return;
        lastDouble = eventTime;
        trigger(editor, 0, action);
    }

    public static void focusChanged(Activity activity, boolean focused) {
        if (!focused) state((Editor) activity).resetInput();
    }

    private void resetInput() {
        heldMotion = 0;
        touching = false;
        for (int i = 0; i < afterStroke.length; i++) afterStroke[i] = PenPreferences.DEFAULT;
        for (ButtonPress button : buttons) {
            button.cancelHold();
            button.cancelClick();
            button.stream = 0;
            button.lastStream = 0;
        }
    }

    private void edge(Activity activity, Editor editor, SharedPreferences settings, int slot, int stream,
                      boolean down, long time) {
        ButtonPress button = buttons[slot];
        if (down && button.stream == 0) {
            if (button.lastStream != stream && time - button.lastEdge < DEDUPLICATE_MS) return;
            button.stream = stream;
            button.lastStream = stream;
            button.lastEdge = time;
            button.heldAction = false;
            int held = slot == 0 ? PenPreferences.action(settings, PenPreferences.LONG) : PenPreferences.DEFAULT;
            if (held != PenPreferences.DEFAULT) {
                WeakReference<Activity> owner = new WeakReference<>(activity);
                button.holdTimer = () -> {
                    Activity current = owner.get();
                    if (current != null && current.hasWindowFocus() && button.stream == stream) {
                        button.heldAction = true;
                        button.cancelClick();
                        trigger((Editor) current, slot, held);
                    }
                };
                HANDLER.postDelayed(button.holdTimer, ViewConfiguration.getLongPressTimeout());
            }
            return;
        }
        if (down || button.stream != stream) return;
        button.stream = 0;
        button.lastEdge = time;
        button.cancelHold();
        if (button.heldAction) return;
        int single = PenPreferences.action(settings, slot);
        int two = slot == 0 ? PenPreferences.action(settings, PenPreferences.DOUBLE) : PenPreferences.DEFAULT;
        if (two == PenPreferences.DEFAULT) {
            trigger(editor, slot, single);
        } else if (button.clickTimer != null && time - button.lastTap <= ViewConfiguration.getDoubleTapTimeout()) {
            button.cancelClick();
            performDouble(editor, two, time);
        } else {
            button.cancelClick();
            button.lastTap = time;
            WeakReference<Activity> owner = new WeakReference<>(activity);
            button.clickTimer = () -> {
                button.clickTimer = null;
                Activity current = owner.get();
                if (current != null && current.hasWindowFocus()) trigger((Editor) current, slot, single);
            };
            HANDLER.postDelayed(button.clickTimer, ViewConfiguration.getDoubleTapTimeout());
        }
    }

    static int touchMask(View view, MotionEvent event, boolean stylus) {
        if (!stylus) return event.getButtonState();
        Activity activity = findEditor(view.getContext());
        if (activity == null) return event.getButtonState();
        Editor editor = (Editor) activity;
        PenButtons buttons = state(editor);
        int type = event.getActionMasked();
        if (type == MotionEvent.ACTION_DOWN) buttons.endStroke(editor, false);
        int retained = buttons.process(event, activity, editor);
        if (type == MotionEvent.ACTION_DOWN) buttons.touching = true;
        return retained;
    }

    static void finishTouch(View view, boolean commit) {
        Activity activity = findEditor(view.getContext());
        if (activity != null) {
            Editor editor = (Editor) activity;
            state(editor).endStroke(editor, commit);
        }
    }

    private void endStroke(Editor editor, boolean commit) {
        touching = false;
        for (int slot = 0; slot < afterStroke.length; slot++) {
            int action = afterStroke[slot];
            afterStroke[slot] = PenPreferences.DEFAULT;
            if (commit && action != PenPreferences.DEFAULT) editor.personalPenAction(action);
        }
    }

    public static boolean generic(Activity activity, MotionEvent event) {
        if (!(event.isFromSource(InputDevice.SOURCE_STYLUS)
                || event.getPointerCount() > 0 && event.getToolType(0) == MotionEvent.TOOL_TYPE_STYLUS)) return false;
        Editor editor = (Editor) activity;
        state(editor).process(event, activity, editor);
        int type = event.getActionMasked();
        if (type != MotionEvent.ACTION_BUTTON_PRESS && type != MotionEvent.ACTION_BUTTON_RELEASE) return false;
        SharedPreferences settings = PenPreferences.get(activity);
        for (int slot = 0; slot < MASKS.length; slot++) {
            if (event.getActionButton() == MASKS[slot] && hasBinding(settings, slot)) return true;
        }
        return false;
    }

    private int process(MotionEvent event, Activity activity, Editor editor) {
        int type = event.getActionMasked();
        if (type == MotionEvent.ACTION_CANCEL) {
            resetInput();
            return event.getButtonState();
        }
        int physical = event.getButtonState();
        if (type == MotionEvent.ACTION_BUTTON_PRESS) physical |= event.getActionButton();
        if (type == MotionEvent.ACTION_BUTTON_RELEASE) physical &= ~event.getActionButton();
        int effective = physical;
        int changed = physical ^ heldMotion;
        SharedPreferences settings = PenPreferences.get(activity);
        for (int slot = 0; slot < MASKS.length; slot++) {
            if (!hasBinding(settings, slot)) continue;
            int mask = MASKS[slot];
            effective &= ~mask;
            if ((changed & mask) != 0) {
                edge(activity, editor, settings, slot, MOTION, (physical & mask) != 0, event.getEventTime());
            }
        }
        heldMotion = physical;
        return effective;
    }

    private static Activity findEditor(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity && context instanceof Editor) return (Activity) context;
            Context base = ((ContextWrapper) context).getBaseContext();
            if (base == context) break;
            context = base;
        }
        return null;
    }

    public static void history(Activity activity, boolean undo) {
        int left = undo ? 0x7f080725 : 0x7f080722;
        int right = undo ? 0x7f080726 : 0x7f080723;
        if (!click(activity.findViewById(left))) click(activity.findViewById(right));
    }

    private static boolean click(View view) {
        return view != null && view.isShown() && view.isEnabled() && view.performClick();
    }
}
