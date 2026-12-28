package personal;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.pdf.PdfDocument;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

final class CustomPaper {
    private static final int[] COLORS = {Color.WHITE, 0xfffff4cf, 0xffe9f2e8, 0xffe9edf5};
    private static final float POINTS_PER_MM = 72f / 25.4f;
    private final Activity activity;
    private final boolean arabic;
    private final SharedPreferences saved;
    private final LinearLayout fields;
    private final EditText name;
    private final Spinner format;
    private final Spinner style;
    private final Spinner color;
    private final SeekBar spacing;
    private final SeekBar margin;
    private final View preview;

    CustomPaper(Activity activity, boolean arabic) {
        this.activity = activity;
        this.arabic = arabic;
        saved = activity.getSharedPreferences("personal_paper", Context.MODE_PRIVATE);
        fields = new LinearLayout(activity);
        fields.setOrientation(LinearLayout.VERTICAL);
        fields.setPadding(dp(22), dp(8), dp(22), dp(10));
        name = new EditText(activity);
        name.setSingleLine(true);
        name.setHint(label("اسم القالب", "Template name"));
        fields.addView(name);
        format = choice(label("مقاس الورقة", "Page size"), "format", new String[]{"A4", label("A4 بالعرض", "A4 landscape"), "Letter"});
        style = choice(label("نوع الورق", "Paper style"), "style", new String[]{label("سادة", "Blank"), label("مسطّر", "Ruled"), label("مربعات", "Grid"), label("نقط", "Dotted")});
        color = choice(label("اللون", "Paper color"), "color", new String[]{label("أبيض", "White"), label("كريمي", "Cream"), label("أخضر فاتح", "Pale green"), label("أزرق فاتح", "Pale blue")});
        spacing = slider("spacing", label("المسافة بين السطور", "Line spacing"), 3, 14, 7);
        margin = slider("margin", label("هامش القالب", "Paper margin"), 0, 38, 9);
        preview = new View(activity) {
            @Override protected void onDraw(Canvas canvas) {
                int[] dimensions = size();
                float scale = Math.min(getWidth() / (float) dimensions[0], getHeight() / (float) dimensions[1]);
                canvas.save();
                canvas.translate((getWidth() - dimensions[0] * scale) / 2, (getHeight() - dimensions[1] * scale) / 2);
                canvas.scale(scale, scale);
                canvas.clipRect(0, 0, dimensions[0], dimensions[1]);
                drawPaper(canvas, dimensions[0], dimensions[1]);
                canvas.restore();
            }
        };
        preview.setBackgroundColor(0xffd8dde1);
        fields.addView(preview, new LinearLayout.LayoutParams(-1, dp(140)));
        for (Spinner input : new Spinner[]{format, style, color}) {
            input.setOnItemSelectedListener(new android.widget.AdapterView.OnItemSelectedListener() {
                @Override public void onItemSelected(android.widget.AdapterView<?> p, View view, int position, long id) { preview.invalidate(); }
                @Override public void onNothingSelected(android.widget.AdapterView<?> p) {}
            });
        }
    }

    void show(PagePlacement.Editor editor, String document, int position, Object callback) {
        ScrollView scroll = new ScrollView(activity);
        scroll.addView(fields);
        new AlertDialog.Builder(activity).setTitle(label("ورقة مخصصة", "Custom paper"))
                .setView(scroll)
                .setNegativeButton(android.R.string.cancel, (dialog, button) -> editor.personalCancelAddPages(callback))
                .setOnCancelListener(dialog -> editor.personalCancelAddPages(callback))
                .setPositiveButton(label("احفظ وأضف", "Save and add"), (dialog, button) -> {
                    if (!save(editor, document, position, callback)) {
                        Toast.makeText(activity, label("تعذّر حفظ القالب", "Could not save the paper template"), Toast.LENGTH_LONG).show();
                        editor.personalCancelAddPages(callback);
                    }
                }).show();
    }

    private boolean save(PagePlacement.Editor editor, String document, int position, Object callback) {
        int[] size = size();
        File paper = null;
        File image = null;
        Bitmap thumbnail = Bitmap.createBitmap(Math.max(1, size[0] / 3), Math.max(1, size[1] / 3), Bitmap.Config.ARGB_8888);
        PdfDocument pdf = new PdfDocument();
        try {
            paper = File.createTempFile("paper-", ".pdf", activity.getCacheDir());
            image = File.createTempFile("paper-", ".jpg", activity.getCacheDir());
            PdfDocument.Page page = pdf.startPage(new PdfDocument.PageInfo.Builder(size[0], size[1], 1).create());
            drawPaper(page.getCanvas(), size[0], size[1]);
            pdf.finishPage(page);
            try (FileOutputStream output = new FileOutputStream(paper)) {
                pdf.writeTo(output);
            }
            Canvas photo = new Canvas(thumbnail);
            photo.scale((float) thumbnail.getWidth() / size[0], (float) thumbnail.getHeight() / size[1]);
            drawPaper(photo, size[0], size[1]);
            try (FileOutputStream output = new FileOutputStream(image)) {
                if (!thumbnail.compress(Bitmap.CompressFormat.JPEG, 88, output)) return false;
            }
            String title = name.getText().toString().trim();
            if (title.isEmpty()) title = label("ورقتي", "My paper");
            boolean savedTemplate = editor.personalRegisterPaper(image.getPath(), paper.getPath(), title,
                    document, position, callback);
            if (savedTemplate) saved.edit().putInt("format", format.getSelectedItemPosition())
                    .putInt("style", style.getSelectedItemPosition()).putInt("color", color.getSelectedItemPosition())
                    .putInt("spacing", spacing.getProgress() + 3).putInt("margin", margin.getProgress()).apply();
            return savedTemplate;
        } catch (IOException failure) {
            return false;
        } finally {
            pdf.close();
            thumbnail.recycle();
            if (paper != null) paper.delete();
            if (image != null) image.delete();
        }
    }

    private void drawPaper(Canvas canvas, int width, int height) {
        int background = COLORS[Math.max(0, color.getSelectedItemPosition())];
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(background);
        canvas.drawRect(0, 0, width, height, paint);
        int layout = style.getSelectedItemPosition();
        if (layout == 0) return;
        float edge = margin.getProgress() * POINTS_PER_MM;
        float step = (spacing.getProgress() + 3) * POINTS_PER_MM;
        paint.setColor(0xff97a4ad);
        paint.setStrokeWidth(0.45f);
        for (float y = edge + step; y <= height - edge; y += step) {
            if (layout != 3) canvas.drawLine(edge, y, width - edge, y, paint);
            else for (float x = edge + step; x <= width - edge; x += step) canvas.drawCircle(x, y, 0.7f, paint);
        }
        if (layout == 2) {
            for (float x = edge + step; x <= width - edge; x += step) canvas.drawLine(x, edge, x, height - edge, paint);
        }
    }

    private Spinner choice(String title, String key, String[] options) {
        TextView label = new TextView(activity);
        label.setText(title);
        fields.addView(label);
        Spinner input = new Spinner(activity);
        ArrayAdapter<String> rows = new ArrayAdapter<>(activity, android.R.layout.simple_spinner_item, options);
        rows.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        input.setAdapter(rows);
        input.setSelection(Math.max(0, Math.min(options.length - 1, saved.getInt(key, 0))));
        fields.addView(input, new LinearLayout.LayoutParams(-1, dp(38)));
        return input;
    }

    private SeekBar slider(String key, String title, int min, int max, int initial) {
        TextView description = new TextView(activity);
        fields.addView(description);
        SeekBar input = new SeekBar(activity);
        input.setMax(max - min);
        input.setProgress(Math.max(0, Math.min(max - min, saved.getInt(key, initial) - min)));
        String unit = label(" مم", " mm");
        description.setText(title + " · " + (input.getProgress() + min) + unit);
        input.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                description.setText(title + " · " + (progress + min) + unit);
                if (preview != null) preview.invalidate();
            }
            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
        fields.addView(input);
        return input;
    }

    private int[] size() {
        switch (format.getSelectedItemPosition()) {
            case 1: return new int[]{842, 595};
            case 2: return new int[]{612, 792};
            default: return new int[]{595, 842};
        }
    }

    private String label(String ar, String en) { return arabic ? ar : en; }
    private int dp(int value) { return Math.round(value * activity.getResources().getDisplayMetrics().density); }
}
