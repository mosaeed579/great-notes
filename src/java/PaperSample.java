package personal;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.LruCache;
import android.view.View;

import com.flexcil.flexcilnote.xiaomi.XiaomiAddPageActivity;
import com.flexcil.flexcilnote.xiaomi.XiaomiDocumentEngine;
import org.json.JSONObject;

import java.io.File;
import java.lang.ref.WeakReference;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

final class PaperSample extends View {
    private static final ExecutorService THUMBNAILS = Executors.newSingleThreadExecutor();
    private static final LruCache<String, Bitmap> PDF_PREVIEWS = new LruCache<String, Bitmap>(4 * 1024 * 1024) {
        @Override protected int sizeOf(String key, Bitmap preview) {
            return preview.getAllocationByteCount();
        }
    };
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF paper = new RectF();
    private final boolean landscape;
    private final boolean mini;
    private Bitmap bitmap;
    private int templateRequest;
    private int background;
    private int pattern;
    private int line;
    private float spacing;

    PaperSample(Context context, boolean landscape, boolean mini) {
        super(context);
        this.landscape = landscape;
        this.mini = mini;
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    void setStyle(int background, int pattern, int line, float spacing) {
        templateRequest++;
        bitmap = null;
        this.background = background;
        this.pattern = pattern;
        this.line = line;
        this.spacing = spacing;
        invalidate();
    }

    void setTemplate(JSONObject data) {
        setStyle(data.optInt("bg", Color.WHITE), data.optInt("pattern", 0), data.optInt("lineColor", 0xffaeb4bc),
                (float) data.optDouble("spacing", 20));
        String path = data.optString("pdfPath");
        if (path.isEmpty()) return;
        int request = templateRequest;
        WeakReference<PaperSample> target = new WeakReference<>(this);
        THUMBNAILS.execute(() -> {
            if (target.get() == null) return;
            Bitmap preview = loadTemplateThumbnail(path);
            PaperSample sample = target.get();
            if (preview == null || sample == null) return;
            sample.post(() -> {
                if (sample.templateRequest == request) {
                    sample.bitmap = preview;
                    sample.invalidate();
                }
            });
        });
    }

    static Bitmap loadTemplateThumbnail(String path) {
        File file = new File(path);
        long modified = file.lastModified();
        if (modified == 0) return XiaomiAddPageActivity.loadPdfThumb(path);
        String key = path + '\n' + modified + ':' + file.length();
        Bitmap preview = PDF_PREVIEWS.get(key);
        if (preview == null) {
            preview = XiaomiAddPageActivity.loadPdfThumb(path);
            if (preview != null) PDF_PREVIEWS.put(key, preview);
        }
        return preview;
    }

    @Override protected void onDraw(Canvas canvas) {
        float density = getResources().getDisplayMetrics().density;
        float inset = (mini ? 4 : 9) * density;
        float ratio = bitmap == null ? (landscape ? 1.35f : .74f) : (float) bitmap.getWidth() / bitmap.getHeight();
        float height = Math.max(1, Math.min(getHeight() - 2 * inset, (getWidth() - 2 * inset) / ratio));
        float width = height * ratio;
        float x = (getWidth() - width) / 2f;
        float y = (getHeight() - height) / 2f;
        paper.set(x, y, x + width, y + height);
        if (!mini) {
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(0x14000000);
            canvas.drawRoundRect(x, y + 2 * density, x + width, y + height + 2 * density, density, density, paint);
        }
        if (bitmap != null) {
            paint.setAlpha(255);
            canvas.drawBitmap(bitmap, null, paper, paint);
        } else {
            canvas.save();
            canvas.translate(x, y);
            canvas.clipRect(0, 0, width, height);
            float step = Math.max(3.5f * density, height * Math.max(10, spacing) / (mini ? 265 : 648));
            XiaomiDocumentEngine.drawPaperPattern(canvas, width, height, null, background, pattern, step, line);
            canvas.restore();
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1f, density));
        paint.setColor(PageChrome.mix(background, getContext().getColor(PageChrome.DIMMED_TEXT), .28f));
        canvas.drawRoundRect(paper, density, density, paint);
    }
}
