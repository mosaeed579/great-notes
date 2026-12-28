package personal;

import android.os.SystemClock;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

public final class HoldEraser implements View.OnAttachStateChangeListener {
    public interface Surface {
        boolean personalOriginalTouch(MotionEvent event);
        boolean personalCanHoldErase();
    }

    private final View view;
    private final Surface surface;
    private final Runnable activate = this::beginErasing;
    private final float slopSquared;
    private MotionEvent pending;
    private int pendingButtons;
    private int eraserPointer = -1;
    private long eraserDownTime;

    public HoldEraser(View view) {
        this.view = view;
        surface = (Surface) view;
        float slop = 3 * view.getResources().getDisplayMetrics().density;
        slopSquared = slop * slop;
        view.addOnAttachStateChangeListener(this);
    }

    public boolean touch(MotionEvent event) {
        if (event == null) return surface.personalOriginalTouch(null);
        int action = event.getActionMasked();
        int type = event.getPointerCount() == 0 ? MotionEvent.TOOL_TYPE_UNKNOWN : event.getToolType(0);
        boolean stylus = type == MotionEvent.TOOL_TYPE_STYLUS;
        int flags = PenButtons.touchMask(view, event, stylus);

        if (action == MotionEvent.ACTION_DOWN) {
            clearPending();
            eraserPointer = -1;
            if (stylus && flags == 0 && view.isShown() && surface.personalCanHoldErase()
                    && PenPreferences.holdEnabled(view.getContext())) {
                pending = MotionEvent.obtain(event);
                pendingButtons = flags;
                view.postDelayed(activate, ViewConfiguration.getLongPressTimeout());
                return true;
            }
        }

        if (pending != null) {
            if (action == MotionEvent.ACTION_CANCEL) {
                clearPending();
                PenButtons.finishTouch(view, false);
                return true;
            }
            if (action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1 && !moved(event)) {
                return true;
            }
            MotionEvent originalDown = pending;
            pending = null;
            view.removeCallbacks(activate);
            try {
                deliver(originalDown, pendingButtons, -1, originalDown.getDownTime(), originalDown.getEventTime());
            } finally {
                originalDown.recycle();
            }
        }

        int pointer = eraserPointer;
        long downTime = pointer == -1 ? event.getDownTime() : eraserDownTime;
        if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_UP ||
                action == MotionEvent.ACTION_POINTER_UP && event.getPointerId(event.getActionIndex()) == pointer) {
            eraserPointer = -1;
        }
        boolean consumed = deliver(event, flags, pointer, downTime, Math.max(downTime, event.getEventTime()));
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            PenButtons.finishTouch(view, action == MotionEvent.ACTION_UP);
        }
        return consumed;
    }

    private boolean moved(MotionEvent event) {
        float startX = pending.getX();
        float startY = pending.getY();
        for (int index = 0; index < event.getHistorySize(); index++) {
            if (tooFar(event.getHistoricalX(0, index) - startX, event.getHistoricalY(0, index) - startY)) return true;
        }
        return tooFar(event.getX() - startX, event.getY() - startY);
    }

    private boolean tooFar(float x, float y) {
        return x * x + y * y > slopSquared;
    }

    private void beginErasing() {
        MotionEvent down = pending;
        if (down == null) return;
        pending = null;
        try {
            if (!view.isShown()) return;
            if (!surface.personalCanHoldErase() ||
                    !PenPreferences.holdEnabled(view.getContext())) {
                deliver(down, pendingButtons, -1, down.getDownTime(), down.getEventTime());
                return;
            }
            eraserPointer = down.getPointerId(0);
            eraserDownTime = SystemClock.uptimeMillis();
            view.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
            deliver(down, pendingButtons, eraserPointer, eraserDownTime, eraserDownTime);
        } finally {
            down.recycle();
        }
    }

    private boolean deliver(MotionEvent event, int flags, int pointer, long downTime, long eventTime) {
        if (pointer == -1 && flags == event.getButtonState()) return surface.personalOriginalTouch(event);
        int count = event.getPointerCount();
        MotionEvent.PointerProperties[] properties = new MotionEvent.PointerProperties[count];
        MotionEvent.PointerCoords[] coords = new MotionEvent.PointerCoords[count];
        for (int index = 0; index < count; index++) {
            properties[index] = new MotionEvent.PointerProperties();
            event.getPointerProperties(index, properties[index]);
            if (properties[index].id == pointer) properties[index].toolType = MotionEvent.TOOL_TYPE_ERASER;
            coords[index] = new MotionEvent.PointerCoords();
        }
        int history = event.getActionMasked() == MotionEvent.ACTION_MOVE ? event.getHistorySize() : 0;
        int first = 0;
        while (first < history && event.getHistoricalEventTime(first) < downTime) first++;
        float rawOffsetX = event.getRawX() - event.getX();
        float rawOffsetY = event.getRawY() - event.getY();
        readCoords(event, first, history, coords, rawOffsetX, rawOffsetY);
        MotionEvent copy = MotionEvent.obtain(downTime, first == history ? eventTime : event.getHistoricalEventTime(first),
                event.getAction(), count, properties, coords, event.getMetaState(), flags, event.getXPrecision(),
                event.getYPrecision(), event.getDeviceId(), event.getEdgeFlags(), event.getSource(), event.getFlags());
        try {
            for (int sample = first + 1; sample < history; sample++) {
                readCoords(event, sample, history, coords, rawOffsetX, rawOffsetY);
                copy.addBatch(event.getHistoricalEventTime(sample), coords, event.getMetaState());
            }
            if (first < history) {
                readCoords(event, history, history, coords, rawOffsetX, rawOffsetY);
                copy.addBatch(eventTime, coords, event.getMetaState());
            }
            copy.offsetLocation(-rawOffsetX, -rawOffsetY);
            return surface.personalOriginalTouch(copy);
        } finally {
            copy.recycle();
        }
    }

    private void readCoords(MotionEvent event, int sample, int history, MotionEvent.PointerCoords[] coords,
                            float rawOffsetX, float rawOffsetY) {
        for (int index = 0; index < coords.length; index++) {
            if (sample == history) event.getPointerCoords(index, coords[index]);
            else event.getHistoricalPointerCoords(index, sample, coords[index]);
            coords[index].x += rawOffsetX;
            coords[index].y += rawOffsetY;
        }
    }

    private void clearPending() {
        view.removeCallbacks(activate);
        if (pending != null) {
            pending.recycle();
            pending = null;
        }
    }

    public void onViewAttachedToWindow(View view) {}

    public void onViewDetachedFromWindow(View view) {
        clearPending();
        eraserPointer = -1;
        PenButtons.finishTouch(view, false);
    }
}
