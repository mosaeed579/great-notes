package com.flexcil.flexcilnote.xiaomi;

import android.content.Context;
import android.graphics.Bitmap;
import android.util.AttributeSet;
import android.view.View;

public class XiaomiMarginPreviewView extends View {
    public interface OnMarginChangeListener { void onMarginChanged(float left, float top, float right, float bottom); }
    public XiaomiMarginPreviewView(Context context, AttributeSet attributes) { super(context, attributes); }
    public native void setSlideData(float width, float height, Bitmap thumbnail);
    public native void setPaperStyle(int background, int style, float spacing, int lineColor);
    public native void setMargins(float left, float top, float right, float bottom);
    public native float[] getMargins();
    public native void setOnMarginChangeListener(OnMarginChangeListener listener);
}
