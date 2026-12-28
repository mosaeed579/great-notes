package personal;

import android.graphics.Canvas;
import android.graphics.Paint;

public final class PaperDots {
    private static final int BATCH_SIZE = 2048;
    private static final int MAX_POINTS = 262_144;
    private static final ThreadLocal<float[]> COORDINATES = new ThreadLocal<>();

    private static final class NativeLibrary {
        private static final boolean AVAILABLE = load();

        private static boolean load() {
            try {
                System.loadLibrary("gn_paper");
                return true;
            } catch (UnsatisfiedLinkError | SecurityException unavailable) {
                return false;
            }
        }
    }

    private PaperDots() {}

    public static boolean tryDrawPreview(Canvas canvas, float width, float height, float step, Paint paint) {
        // Keep the existing per-dot output for PDF export and software canvases.
        if (!canvas.isHardwareAccelerated() || !Float.isFinite(width) || !Float.isFinite(height)
                || !Float.isFinite(step) || step < 4f) {
            return false;
        }
        int columns = (int) Math.ceil((double) width / step) - 1;
        int rows = (int) Math.ceil((double) height / step) - 1;
        if (columns <= 0 || rows <= 0) return true;
        long total = (long) columns * rows;
        if (total < 128 || total > MAX_POINTS || !NativeLibrary.AVAILABLE) return false;

        float[] points = coordinates();
        Paint.Cap originalCap = paint.getStrokeCap();
        float originalWidth = paint.getStrokeWidth();
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeWidth(2 * Math.max(.9f, .07f * step));
        try {
            for (int first = 0; first < total; first += BATCH_SIZE) {
                int count = (int) Math.min(BATCH_SIZE, total - first);
                int length = fillBatch(points, first, columns, count, step);
                if (length != count * 2) return false;
                canvas.drawPoints(points, 0, length, paint);
            }
            return true;
        } catch (UnsatisfiedLinkError unavailable) {
            return false;
        } finally {
            paint.setStrokeCap(originalCap);
            paint.setStrokeWidth(originalWidth);
        }
    }

    public static boolean tryDrawLines(Canvas canvas, float width, float height, int pattern, float step, Paint paint) {
        if (pattern == 3 || !canvas.isHardwareAccelerated() || !Float.isFinite(width)
                || !Float.isFinite(height) || !Float.isFinite(step) || step < 4f
                || !NativeLibrary.AVAILABLE) {
            return false;
        }

        float[] segments = coordinates();
        try {
            int length = fillLines(segments, width, height, pattern, step);
            if (length < 0) return false;
            if (length > 0) canvas.drawLines(segments, 0, length, paint);
            return true;
        } catch (UnsatisfiedLinkError unavailable) {
            return false;
        }
    }

    private static float[] coordinates() {
        float[] points = COORDINATES.get();
        if (points == null) {
            points = new float[BATCH_SIZE * 2];
            COORDINATES.set(points);
        }
        return points;
    }

    private static native int fillLines(float[] coordinates, float width, float height, int pattern, float step);

    private static native int fillBatch(float[] coordinates, int first, int columns, int count, float step);
}
