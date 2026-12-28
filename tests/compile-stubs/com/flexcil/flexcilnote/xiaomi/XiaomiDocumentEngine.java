package com.flexcil.flexcilnote.xiaomi;

import android.graphics.Bitmap;
import android.util.SizeF;
import org.json.JSONObject;

// Compile-time signatures. The existing app supplies the implementation.
public final class XiaomiDocumentEngine {
    public static native String getActiveDocKey();
    public static native int getActivePageIndex();
    public static native int getActivePageCount();
    public static native SizeF getActivePageSize(int page);
    public static native Bitmap renderSlideThumb(int page);
    public static native JSONObject getSavedPageMargins(int page);
    public static native boolean applyMarginToPages(boolean all, int bg, int style, int ink, float spacing, float[] margins, boolean future);
    public static native boolean replaceCurrentPagePaper(int page, JSONObject paper);
    public static native String getActiveDocumentFolder();
    public static native void saveCachedPageObjects(String key);
    public static native void reloadDoc(String key, int page);
    public static native void drawPaperPattern(android.graphics.Canvas canvas, float width, float height, android.graphics.RectF exclusion, int background, int style, float spacing, int ink);
    public static native boolean insertTemplatePaper(int position, int page, JSONObject paper);
}
