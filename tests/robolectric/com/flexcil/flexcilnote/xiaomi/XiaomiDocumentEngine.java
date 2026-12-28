package com.flexcil.flexcilnote.xiaomi;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.SizeF;
import org.json.JSONObject;

public final class XiaomiDocumentEngine {
    public static JSONObject replacement;
    public static String getActiveDocKey() { return "lecture"; }
    public static int getActivePageIndex() { return 0; }
    public static int getActivePageCount() { return 8; }
    public static SizeF getActivePageSize(int page) { return new SizeF(600, 780); }
    public static Bitmap renderSlideThumb(int page) { return null; }
    public static JSONObject getSavedPageMargins(int page) {
        try { return new JSONObject().put("top", 10).put("right", 32).put("bottom", 15)
                .put("paper", new JSONObject().put("pattern", 1).put("bg", 0xfff9f0d6).put("spacingMm", 7)); }
        catch (Exception e) { throw new AssertionError(e); }
    }
    public static boolean replaceCurrentPagePaper(int page, JSONObject paper) { replacement = paper; return true; }
    public static boolean insertTemplatePaper(int position, int page, JSONObject paper) { return true; }
    public static String getActiveDocumentFolder() { return null; }
    public static void reloadDoc(String key, int page) {}
    public static void saveCachedPageObjects(String key) {}
    public static boolean applyMarginToPages(boolean all, int bg, int style, int ink, float spacing, float[] margins, boolean future) { return true; }
    public static void drawPaperPattern(Canvas canvas, float width, float height, RectF exclusion, int bg, int style, float spacing, int ink) {
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        canvas.drawColor(bg);
        paint.setColor(ink);
        paint.setStrokeWidth(.7f);
        if (style == 0) return;
        if (style == 3) {
            for (float y = spacing; y < height; y += spacing)
                for (float x = spacing; x < width; x += spacing) canvas.drawCircle(x, y, 1, paint);
            return;
        }
        for (float y = spacing; y < height; y += spacing) canvas.drawLine(2, y, width - 2, y, paint);
        if (style == 2) for (float x = spacing; x < width; x += spacing) canvas.drawLine(x, 0, x, height, paint);
        if (style == 4 || style == 5) {
            float split = width * (style == 4 ? .5f : .29f);
            canvas.drawLine(split, 0, split, height, paint);
        }
    }
}
