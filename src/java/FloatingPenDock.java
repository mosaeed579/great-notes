package personal;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import greatnotes.SettingsStorage;
import com.flexcil.flexcilnote.writingView.WritingFragment;
import com.flexcil.flexcilnote.writingView.writingContent.popupnote.PopupNoteContainerLayout;
import com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper;

/** Docks the native pen toolbar without moving the document while the user drags. */
public final class FloatingPenDock {
    private static final int TOOLBAR = 0x7f080301;
    private static final int TOOLBAR_BODY = 0x7f080302;
    private static final int DOCUMENT = 0x7f080773;
    private static final int FRAME_COLOR = 0x7f0500e5;
    static final String PREFERENCES = "great_notes_pen_dock";

    private FloatingPenDock() {}

    public static void onMove(View toolbar) {
        Dock dock = existing(toolbar);
        if (dock != null) dock.suspend();
    }

    public static void undock(View toolbar) {
        save(toolbar, 0, 0f);
        Dock dock = existing(toolbar);
        if (dock != null) dock.clear();
    }

    public static void attach(View toolbar) {
        LiquidGlass.applyPenBar(toolbar);
        if (load(toolbar).getInt("side", 0) == 0) return;
        toolbar.addOnLayoutChangeListener((view, l, t, r, b, oldL, oldT, oldR, oldB) -> toolbar.post(() -> restore(toolbar)));
        toolbar.post(() -> restore(toolbar));
    }

    public static void onVisibilityChanged(View toolbar, int visibility) {
        Dock dock = existing(toolbar);
        if (visibility == View.VISIBLE) toolbar.post(() -> {
            LiquidGlass.applyPenBar(toolbar);
            restore(toolbar);
        });
        else if (dock != null && !dock.dragging) dock.suspend();
    }

    private static SharedPreferences load(View toolbar) {
        return toolbar.getContext().getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    }

    private static void save(View toolbar, int side, float offset) {
        load(toolbar).edit().putInt("side", side).putFloat("offset", offset).apply();
    }

    private static void restore(View toolbar) {
        if (toolbar == null || !toolbar.isShown()) return;
        SharedPreferences placement = load(toolbar);
        int side = placement.getInt("side", 0);
        if (side != -1 && side != 1) return;
        Dock dock = findOrCreate(toolbar);
        if (dock == null || dock.dragging) return;
        dock.side = side;
        dock.offset = clamp(placement.getFloat("offset", 0f));
        dock.schedule();
    }

    private static float clamp(float value) {
        return Math.max(0f, Math.min(1f, value));
    }

    public static void onDrag(View toolbar, boolean vertical) {
        if (!vertical) return;
        Dock dock = findOrCreate(toolbar);
        if (dock == null) return;
        dock.stopAnimation();
        dock.dragging = true;
        RectF position = bounds(toolbar, dock.body);
        int target = sideFor(position.left, position.right, dock.root.getWidth(), dock.dp(30));
        if (dock.candidate != 0 && dock.distanceFromEdge(position, dock.candidate) <= dock.dp(42)) {
            target = dock.candidate;
        }
        dock.showTarget(target, position);
    }

    public static void onDrop(View toolbar, boolean vertical, boolean moved) {
        Dock dock = existing(toolbar);
        if (!moved) {
            if (dock != null) dock.cancelDrag();
            return;
        }
        if (!vertical) {
            undock(toolbar);
            return;
        }
        if (dock == null) dock = findOrCreate(toolbar);
        if (dock == null) return;
        RectF position = bounds(toolbar, dock.body);
        int next = dock.candidate;
        if (next == 0 || dock.distanceFromEdge(position, next) > dock.dp(42)) {
            next = sideFor(position.left, position.right, dock.root.getWidth(), dock.dp(30));
        }
        dock.dragging = false;
        dock.hideTarget();
        if (next == 0) {
            undock(toolbar);
        } else {
            boolean changed = dock.side != next;
            dock.side = next;
            dock.offset = dock.offsetFor(position);
            save(toolbar, next, dock.offset);
            dock.place(true);
            if (changed) toolbar.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
        }
    }

    public static void onCancel(View toolbar) {
        Dock dock = existing(toolbar);
        if (dock != null) dock.cancelDrag();
    }

    static int sideFor(float left, float right, int width, int threshold) {
        float fromLeft = Math.abs(left);
        float fromRight = Math.abs(width - right);
        if (Math.min(fromLeft, fromRight) > threshold) return 0;
        return fromLeft <= fromRight ? -1 : 1;
    }

    static void editorChanged(View root) {
        View toolbar = root.findViewById(TOOLBAR);
        Dock dock = existing(toolbar);
        if (dock != null && toolbar.getVisibility() != View.VISIBLE && !dock.dragging) dock.suspend();
        else restore(toolbar);
    }

    static void relayoutSplitPopup(View document) {
        if (document.findViewById(StylusPopup.POPUP) == null) return;
        LiquidGlass.applyDocumentChrome(document);
        WritingFragment fragment = XiaomiPenHelper.resolveFragmentPublic();
        PopupNoteContainerLayout popup = fragment == null ? null : fragment.i();
        if (popup != null && popup.isShown() && popup.getParent() == document && popup.getSplitPopupMode()) {
            fragment.H3(false);
        }
    }

    private static Dock existing(View toolbar) {
        if (toolbar == null) return null;
        Object tag = toolbar.getTag(TOOLBAR);
        return tag instanceof Dock ? (Dock) tag : null;
    }

    static View dockedRail(View toolbar) {
        Dock dock = existing(toolbar);
        return dock == null ? null : dock.rail;
    }

    private static Dock findOrCreate(View toolbar) {
        Dock dock = existing(toolbar);
        if (dock != null) return dock;
        if (!(toolbar.getParent() instanceof FrameLayout)) return null;
        FrameLayout root = (FrameLayout) toolbar.getParent();
        View document = root.findViewById(DOCUMENT);
        View body = toolbar.findViewById(TOOLBAR_BODY);
        if (document == null || body == null || root.getWidth() == 0 || body.getWidth() == 0) return null;
        dock = new Dock(root, toolbar, body, document);
        toolbar.setTag(TOOLBAR, dock);
        return dock;
    }

    private static RectF bounds(View toolbar, View body) {
        RectF box = new RectF(body.getPaddingLeft(), body.getPaddingTop(),
                body.getWidth() - body.getPaddingRight(), body.getHeight() - body.getPaddingBottom());
        body.getMatrix().mapRect(box);
        box.offset(body.getLeft(), body.getTop());
        toolbar.getMatrix().mapRect(box);
        box.offset(toolbar.getLeft(), toolbar.getTop());
        return box;
    }

    private static final class Dock {
        final FrameLayout root;
        final View toolbar;
        final View body;
        final View document;
        final Rail rail;
        final View indicator;
        int side;
        int candidate;
        int leftInset;
        int rightInset;
        boolean dragging;
        boolean pending;
        boolean animating;
        boolean clipped;
        float offset;
        float restX;
        float restY;

        Dock(FrameLayout root, View toolbar, View body, View document) {
            this.root = root;
            this.toolbar = toolbar;
            this.body = body;
            this.document = document;
            rail = new Rail(root);
            indicator = new View(root.getContext());
            int accent = root.getContext().getColor(PageChrome.ACCENT);
            indicator.setBackground(PageChrome.frame(root.getContext(), accent, 0, 2));
            indicator.setAlpha(.78f);
            for (View edge : new View[]{rail, indicator}) {
                edge.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                edge.setVisibility(View.GONE);
                root.addView(edge, root.indexOfChild(toolbar), new FrameLayout.LayoutParams(0, 0));
            }
            View.OnLayoutChangeListener layout = (view, l, t, r, b, oldL, oldT, oldR, oldB) -> {
                if (r - l != oldR - oldL || b - t != oldB - oldT) schedule();
            };
            root.addOnLayoutChangeListener(layout);
            body.addOnLayoutChangeListener(layout);
            document.addOnLayoutChangeListener((view, l, t, r, b, oldL, oldT, oldR, oldB) -> {
                layout.onLayoutChange(view, l, t, r, b, oldL, oldT, oldR, oldB);
                if (r - l != oldR - oldL) view.post(() -> relayoutSplitPopup(view));
            });
        }

        int dp(int value) {
            return PageChrome.dp(root.getContext(), value);
        }

        float distanceFromEdge(RectF position, int edge) {
            return edge < 0 ? Math.abs(position.left) : Math.abs(root.getWidth() - position.right);
        }

        int documentTop() {
            Rect area = new Rect();
            document.getDrawingRect(area);
            root.offsetDescendantRectToMyCoords(document, area);
            return Math.max(0, area.top);
        }

        void schedule() {
            if (side == 0 || pending || dragging || animating) return;
            pending = true;
            root.postOnAnimation(() -> {
                pending = false;
                if (side != 0 && !dragging && !animating && toolbar.isShown()
                        && SettingsStorage.ensureVertical(toolbar)) place(false);
            });
        }

        void showTarget(int target, RectF position) {
            candidate = target;
            if (target == 0) {
                indicator.setVisibility(View.GONE);
                return;
            }
            int top = documentTop();
            int height = Math.min(Math.max(0, root.getHeight() - top - dp(4)), Math.round(position.height()));
            if (height <= 0) return;
            int y = Math.max(top + dp(2), Math.min(Math.round(position.top), root.getHeight() - height - dp(2)));
            layer(indicator, target, dp(2), height, 0);
            indicator.setTranslationY(y);
        }

        void hideTarget() {
            candidate = 0;
            indicator.setVisibility(View.GONE);
        }

        void cancelDrag() {
            if (!dragging) return;
            dragging = false;
            hideTarget();
            if (side != 0) place(true);
        }

        void clear() {
            side = 0;
            dragging = false;
            suspend();
        }

        void suspend() {
            stopAnimation();
            hideTarget();
            rail.setVisibility(View.GONE);
            LiquidGlass.applyPenBar(toolbar);
            inset(0, 0);
        }

        float offsetFor(RectF box) {
            int top = documentTop() + dp(2);
            float range = root.getHeight() - dp(2) - box.height() - top;
            return range > 0 ? clamp((box.top - top) / range) : 0f;
        }

        void place(boolean animate) {
            stopAnimation();
            if (toolbar.getVisibility() != View.VISIBLE) {
                suspend();
                return;
            }
            int width = root.getWidth();
            if (width == 0 || body.getWidth() == 0) return;
            RectF box = bounds(toolbar, body);
            int gutter = dp(2);
            int railWidth = Math.round(box.width()) + 2 * gutter;
            if (railWidth <= 0 || railWidth >= width / 3) {
                suspend();
                return;
            }
            int top = documentTop();
            int usable = Math.max(0, root.getHeight() - top);
            if (usable == 0) {
                suspend();
                return;
            }
            float travel = Math.max(0, usable - 2 * gutter - box.height());
            float y = top + gutter + travel * offset;
            float x = side < 0 ? gutter : width - gutter - box.width();
            float dx = x - box.left;
            float dy = y - box.top;
            if (Math.abs(dx) > .5f) toolbar.setX(toolbar.getX() + dx);
            if (Math.abs(dy) > .5f) toolbar.setY(toolbar.getY() + dy);

            rail.side = side;
            layer(rail, side, railWidth, usable, top);
            LiquidGlass.applyPenBar(toolbar);
            rail.invalidate();
            inset(side < 0 ? railWidth : 0, side > 0 ? railWidth : 0);
            if (animate && Math.abs(dx) + Math.abs(dy) > 1) animateBody(dx, dy);
        }

        private void layer(View view, int edge, int width, int height, int top) {
            FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) view.getLayoutParams();
            int gravity = Gravity.TOP | (edge < 0 ? Gravity.LEFT : Gravity.RIGHT);
            if (params.width != width || params.height != height || params.topMargin != top || params.gravity != gravity) {
                params.width = width;
                params.height = height;
                params.topMargin = top;
                params.gravity = gravity;
                view.setLayoutParams(params);
            }
            view.setVisibility(View.VISIBLE);
        }

        private void animateBody(float dx, float dy) {
            // Store the snapped toolbar position immediately. Only its visual body eases into place.
            Matrix inverse = new Matrix();
            if (!toolbar.getMatrix().invert(inverse)) return;
            float[] offset = {-dx, -dy};
            inverse.mapVectors(offset);
            restX = body.getTranslationX();
            restY = body.getTranslationY();
            animating = true;
            if (toolbar instanceof ViewGroup) {
                ViewGroup parent = (ViewGroup) toolbar;
                clipped = parent.getClipChildren();
                parent.setClipChildren(false);
            }
            body.setTranslationX(restX + offset[0]);
            body.setTranslationY(restY + offset[1]);
            body.animate().translationX(restX).translationY(restY).setDuration(145)
                    .setInterpolator(new DecelerateInterpolator()).withEndAction(this::animationEnded).start();
        }

        private void stopAnimation() {
            if (!animating) return;
            body.animate().cancel();
            body.setTranslationX(restX);
            body.setTranslationY(restY);
            animationEnded();
        }

        private void animationEnded() {
            animating = false;
            if (toolbar instanceof ViewGroup) ((ViewGroup) toolbar).setClipChildren(clipped);
        }

        private void inset(int left, int right) {
            if (leftInset == left && rightInset == right) return;
            if (!(document.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) return;
            ViewGroup.MarginLayoutParams params = (ViewGroup.MarginLayoutParams) document.getLayoutParams();
            params.leftMargin += left - leftInset;
            params.rightMargin += right - rightInset;
            leftInset = left;
            rightInset = right;
            document.setLayoutParams(params);
        }
    }

    private static final class Rail extends View {
        private final Paint rule = new Paint();
        int side;

        Rail(FrameLayout root) {
            super(root.getContext());
            int base = getContext().getColor(FRAME_COLOR);
            setBackgroundColor(base);
            rule.setColor(PageChrome.mix(base, getContext().getColor(PageChrome.INK), .13f));
            rule.setStrokeWidth(Math.max(1, PageChrome.dp(getContext(), 1)));
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (getBackground() instanceof GlassSurface) return;
            float x = side < 0 ? getWidth() - .5f : .5f;
            canvas.drawLine(x, 0, x, getHeight(), rule);
        }
    }
}
