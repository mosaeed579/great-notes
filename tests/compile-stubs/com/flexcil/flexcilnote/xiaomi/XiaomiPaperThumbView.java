package com.flexcil.flexcilnote.xiaomi;
public class XiaomiPaperThumbView extends android.view.View { public XiaomiPaperThumbView(android.content.Context context) { super(context); } public native void setBitmap(android.graphics.Bitmap bitmap); public native void setPaper(int color, int pattern, float spacing, int line); public native void setSelectedCard(boolean selected); }
