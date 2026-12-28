package personal;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;

/** A single fill shaped like the surface it replaces. */
final class GlassSurface extends Drawable {
    final Drawable original;
    private final float density;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF frame = new RectF();
    private final Rect paintedBounds = new Rect();
    private final Outline nativeOutline = new Outline();
    private int strength;
    private int color;
    private int alpha = 255;
    private boolean frosted;
    private boolean panel;
    private boolean flatBand;
    private boolean bottomDivider;
    private boolean control;
    private int tint;
    private int opacity;
    private int edge;
    private int pressedFill;
    private float radius;
    private float corner;

    GlassSurface(View host, Drawable original, float radius) {
        this.original = original;
        this.radius = radius;
        this.density = host.getResources().getDisplayMetrics().density;
    }

    void setPanel(boolean panel) {
        if (this.panel == panel) return;
        this.panel = panel;
        updatePaintColors();
        invalidateSelf();
    }

    void setFlatBand(boolean flatBand, boolean bottomDivider) {
        if (this.flatBand == flatBand && this.bottomDivider == bottomDivider) return;
        this.flatBand = flatBand;
        this.bottomDivider = bottomDivider;
        onBoundsChange(getBounds());
        updatePaintColors();
        invalidateSelf();
    }

    void update(int color, int strength, boolean frosted) {
        if (this.color == color && this.strength == strength && this.frosted == frosted) return;
        this.color = color;
        this.strength = strength;
        this.frosted = frosted;
        updatePaintColors();
        invalidateSelf();
    }

    void useNativePenShape(RectF bounds, float newRadius, float inset) {
        int left = Math.round(bounds.left + inset), top = Math.round(bounds.top + inset);
        int right = Math.round(bounds.right - inset), bottom = Math.round(bounds.bottom - inset);
        boolean changedRadius = radius != newRadius;
        radius = newRadius;
        if (changedRadius && getBounds().left == left && getBounds().top == top
                && getBounds().right == right && getBounds().bottom == bottom) {
            onBoundsChange(getBounds());
        } else {
            setBounds(left, top, right, bottom);
        }
    }

    @Override protected void onBoundsChange(Rect bounds) {
        paintedBounds.set(bounds);
        float rounding = radius;
        if (original != null && !flatBand) {
            original.setBounds(bounds);
            nativeOutline.setEmpty();
            original.getOutline(nativeOutline);
            if (nativeOutline.getRect(paintedBounds)) {
                float outlineRadius = nativeOutline.getRadius();
                boolean transparent = original instanceof ColorDrawable
                        && Color.alpha(((ColorDrawable) original).getColor()) == 0;
                if (outlineRadius > 0 || (!control && !transparent)) rounding = outlineRadius;
            }
        }
        frame.set(paintedBounds);
        corner = Math.max(0, Math.min(rounding, Math.min(frame.width(), frame.height()) * .5f));
    }

    boolean isFrosted() { return frosted; }

    void setControl(boolean control) {
        if (this.control == control) return;
        this.control = control;
        onBoundsChange(getBounds());
        invalidateSelf();
    }

    @Override public boolean isStateful() { return control; }

    @Override protected boolean onStateChange(int[] state) {
        if (control) invalidateSelf();
        return control;
    }

    static int tintOpacity(int strength, boolean frosted, boolean dark, boolean panel) {
        String curve;
        if (panel && frosted) curve = dark ? GlassOpacity.FROSTED_PANEL_DARK : GlassOpacity.FROSTED_PANEL_LIGHT;
        else if (panel) curve = dark ? GlassOpacity.PANEL_DARK : GlassOpacity.PANEL_LIGHT;
        else curve = frosted ? GlassOpacity.FROSTED : GlassOpacity.CLEAR;
        return curve.charAt(strength);
    }

    private void updatePaintColors() {
        boolean dark = Color.luminance(color) < .45;
        tint = dark ? PageChrome.mix(color, Color.BLACK, (frosted ? .18f : .28f) * strength / 100f) : color;
        opacity = tintOpacity(strength, frosted, dark, panel);
        edge = flatBand ? (dark ? 0x22ffffff : 0x200d1726) : (dark ? 0x46ffffff : 0x380d1726);
        pressedFill = dark ? 0x26ffffff : 0x22000000;
    }

    private int withAlpha(int color, int opacity) {
        return (color & 0x00ffffff) | (opacity * alpha / 255) << 24;
    }

    private boolean pressed() {
        if (!control) return false;
        for (int state : getState()) {
            if (state == android.R.attr.state_pressed || state == android.R.attr.state_focused) return true;
        }
        return false;
    }

    @Override public void draw(Canvas canvas) {
        if (frame.isEmpty() || alpha == 0) return;
        if (strength == 0 && original != null && alpha == 255) {
            original.draw(canvas);
            return;
        }

        paint.setStyle(Paint.Style.FILL);
        if (opacity != 0) {
            paint.setColor(withAlpha(tint, opacity));
            canvas.drawRoundRect(frame, corner, corner, paint);
        }
        if (pressed()) {
            paint.setColor(withAlpha(pressedFill, Color.alpha(pressedFill)));
            canvas.drawRoundRect(frame, corner, corner, paint);
        }
        if (strength > 0 && flatBand) {
            if (bottomDivider) {
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(withAlpha(edge, Color.alpha(edge)));
                canvas.drawRect(frame.left, frame.bottom - density, frame.right, frame.bottom, paint);
            }
        } else if (strength > 0) {
            paint.setStyle(Paint.Style.STROKE);
            float line = Math.max(1, density);
            float inset = line * .5f;
            float innerRadius = Math.max(0, corner - inset);
            paint.setStrokeWidth(line);
            paint.setColor(withAlpha(edge, Color.alpha(edge)));
            canvas.drawRoundRect(frame.left + inset, frame.top + inset, frame.right - inset,
                    frame.bottom - inset, innerRadius, innerRadius, paint);
        }
    }

    @Override public void getOutline(Outline result) {
        if (paintedBounds.isEmpty()) return;
        result.setRoundRect(paintedBounds, corner);
        // Keep the view above the PDF while suppressing the elevation shadow of a flat band.
        if (flatBand) result.setAlpha(0f);
    }

    @Override public void setAlpha(int value) {
        alpha = value;
        invalidateSelf();
    }

    @Override public void setColorFilter(ColorFilter filter) {
        paint.setColorFilter(filter);
        invalidateSelf();
    }

    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}
