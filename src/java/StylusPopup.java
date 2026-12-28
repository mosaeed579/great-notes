package personal;

import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;
import java.lang.ref.WeakReference;

public final class StylusPopup {
    static final int POPUP = 0x7f08051a;
    private static final int CONTENT = 0x7f08051b;

    private static WeakReference<View> activePopup;
    private static final Rect bounds = new Rect();
    private static final int[] position = new int[2];

    private StylusPopup() {}

    public static void rememberTouch(View connector, MotionEvent event) {
        if (event.getActionMasked() != MotionEvent.ACTION_DOWN || !(connector.getParent() instanceof View)) return;
        View popup = ((View) connector.getParent()).findViewById(POPUP);
        View content = popup == null ? null : popup.findViewById(CONTENT);
        if (content != null && content.isShown() && content.getLocalVisibleRect(bounds)) {
            content.getLocationOnScreen(position);
            if (bounds.contains((int) (event.getRawX() - position[0]), (int) (event.getRawY() - position[1]))) {
                if (!isTarget(popup)) activePopup = new WeakReference<>(popup);
                return;
            }
        }
        clearTarget();
    }

    public static boolean isTarget(View popup) {
        if (activePopup == null) return false;
        View active = activePopup.get();
        if (active == null || !active.isShown()) {
            clearTarget();
            return false;
        }
        return active == popup;
    }

    public static void clearTarget() {
        activePopup = null;
    }
}
