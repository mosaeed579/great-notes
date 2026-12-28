package com.flexcil.flexcilnote.xiaomi;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;

public final class XiaomiMarginPreviewView extends View {
    public interface OnMarginChangeListener { void onMarginChanged(float l, float t, float r, float b); }
    private final float[] margins = new float[4];
    private int bg, pattern, ink;
    private float spacing;

    public XiaomiMarginPreviewView(Context context, AttributeSet attrs) { super(context, attrs); }
    public void setSlideData(float w, float h, Bitmap image) {}
    public void setMargins(float l, float t, float r, float b) { margins[0] = l; margins[1] = t; margins[2] = r; margins[3] = b; invalidate(); }
    public float[] getMargins() { return margins; }
    public void setOnMarginChangeListener(OnMarginChangeListener listener) {}
    public void setPaperStyle(int bg, int style, float spacing, int ink) {
        this.bg = bg; this.pattern = style; this.spacing = spacing; this.ink = ink; invalidate();
    }
    @Override protected void onDraw(Canvas canvas) {
        float h = getHeight() * .80f;
        float w = Math.min(getWidth() * .71f, h * .96f);
        float x = (getWidth() - w) / 2;
        float y = (getHeight() - h) / 2;
        canvas.save();
        canvas.translate(x, y);
        canvas.clipRect(0,0,w,h);
        XiaomiDocumentEngine.drawPaperPattern(canvas,w,h,null,bg,pattern,spacing,ink);
        canvas.restore();
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(-1);
        canvas.drawRect(x + 2,y + h * .08f,x + w * .74f,y + h * .88f,p);
        p.setColor(0xff344352);
        p.setTextSize(h * .075f);
        canvas.drawText("Lecture notes", x + 12, y + h * .21f, p);
        p.setColor(0xffd7dde5);
        p.setStrokeWidth(2);
        for(int i=0; i<8; i++) {
            float top = y + h * (.31f + i * .051f);
            canvas.drawLine(x + 12, top, x + w * .63f, top, p);
        }
        p.setColor(getContext().getColor(0x7f050118));
        p.setStyle(Paint.Style.STROKE);
        canvas.drawRect(x,y,x+w,y+h,p);
        for(float handleX : new float[]{x,x+w/2,x+w}) for(float handleY : new float[]{y,y+h/2,y+h}) {
            if (handleX == x+w/2 && handleY == y+h/2) continue;
            p.setStyle(Paint.Style.FILL);
            p.setColor(-1);
            canvas.drawCircle(handleX,handleY,4,p);
            p.setStyle(Paint.Style.STROKE);
            p.setColor(getContext().getColor(0x7f050118));
            canvas.drawCircle(handleX,handleY,4,p);
        }
    }
}
