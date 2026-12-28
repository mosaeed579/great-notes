package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import greatnotes.LaserStyle;
import java.util.ArrayList;
import java.util.List;

public final class LaserPanel {
    private static final int MIN_THICKNESS = 20;
    private static final int THICKNESS_STEP = 5;
    private static final int MAX_THICKNESS = 300;
    private static final int MAX_DURATION = 20;
    private static final int COLORS_PER_ROW = 6;
    private static final int SWATCH_CHECK = 0x7f0702ce;
    private static final long FADE_MILLIS = 600;
    private static int thickness = 50;
    private static int duration = 2;

    private LaserPanel() {}

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("laser_pointer", Context.MODE_PRIVATE);
    }

    public static void load(Context context) {
        SharedPreferences settings = prefs(context);
        thickness = Math.max(MIN_THICKNESS, Math.min(MAX_THICKNESS, settings.getInt("thickness", 50)));
        duration = Math.max(1, Math.min(MAX_DURATION, settings.getInt("duration", 2)));
    }

    public static float strokeDp() {
        return 2.8f * (thickness / 50f);
    }

    public static long holdMillis() {
        return duration * 1000L - FADE_MILLIS;
    }

    public static void clearDotLayer(Canvas canvas) {
        canvas.drawColor(Color.TRANSPARENT, PorterDuff.Mode.CLEAR);
    }

    public static void drawDot(Canvas canvas, android.graphics.PointF point, float density, Paint ring, Paint center) {
        float scale = density * thickness / 50f;
        canvas.drawCircle(point.x, point.y, 5f * scale, ring);
        canvas.drawCircle(point.x, point.y, 4f * scale, center);
    }

    public static float scaleDot(float size) {
        return size * thickness / 50f;
    }

    public static void open(Activity activity) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        load(activity);
        new Controls(activity).show();
    }

    private static final class Controls {
        private final Activity activity;
        private final LinearLayout content;
        private final List<Integer> palette = LaserStyle.palette();
        private final List<ImageView> swatches = new ArrayList<>();
        private final LinearLayout[] modes = new LinearLayout[2];
        private final Sample[] samples = new Sample[2];

        Controls(Activity activity) {
            this.activity = activity;
            content = PageChrome.vertical(activity);
            content.setLayoutDirection(FlexcilPanels.arabic(activity) ? View.LAYOUT_DIRECTION_RTL : View.LAYOUT_DIRECTION_LTR);
            content.setPaddingRelative(dp(20), dp(15), dp(20), dp(14));
        }

        void show() {
            LinearLayout choices = new LinearLayout(activity);
            for (int i = 0; i < modes.length; i++) {
                final boolean line = i == 0;
                LinearLayout card = PageChrome.vertical(activity);
                card.setGravity(Gravity.CENTER);
                card.setPadding(0, 0, 0, dp(9));
                Sample sample = new Sample(activity, line);
                String title = line ? label("خط", "Line") : label("نقطة", "Dot");
                TextView name = PageChrome.text(activity, title, 14, PageChrome.INK);
                name.setGravity(Gravity.CENTER);
                card.addView(sample, new LinearLayout.LayoutParams(-1, dp(54)));
                card.addView(name, new LinearLayout.LayoutParams(-1, -2));
                card.setContentDescription(title);
                card.setFocusable(true);
                card.setOnClickListener(view -> {
                    LaserStyle.setLine(line);
                    refresh();
                });
                LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(0, -2, 1);
                if (i != 0) size.setMarginStart(dp(10));
                choices.addView(card, size);
                modes[i] = card;
                samples[i] = sample;
            }
            content.addView(choices);
            addSlider(label("السُمك", "Thickness"), "laser_thickness",
                    (MAX_THICKNESS - MIN_THICKNESS) / THICKNESS_STEP, (thickness - MIN_THICKNESS) / THICKNESS_STEP, true);
            addSlider(label("مدة بقاء الأثر", "Duration"), "laser_duration", MAX_DURATION - 1, duration - 1, false);
            content.addView(PageChrome.section(activity, label("اللون", "Color")));
            addPalette();
            refresh();
            Dialog dialog = PageChrome.modal(activity, label("مؤشر الليزر", "Laser pointer"), content, 368, null, null);
            dialog.getWindow().getDecorView().setLayoutDirection(content.getLayoutDirection());
        }

        private void addSlider(String name, String tag, int max, int progress, boolean adjustsThickness) {
            LinearLayout heading = new LinearLayout(activity);
            heading.setGravity(Gravity.CENTER_VERTICAL);
            TextView label = PageChrome.section(activity, name);
            TextView value = PageChrome.text(activity, "", 13, PageChrome.DIMMED_TEXT);
            value.setTag(tag + "_value");
            heading.addView(label, new LinearLayout.LayoutParams(0, -2, 1));
            heading.addView(value);
            content.addView(heading);
            updateValue(value, adjustsThickness);

            SeekBar slider = new SeekBar(activity);
            slider.setTag(tag);
            slider.setContentDescription(name);
            slider.setMax(max);
            slider.setProgress(progress);
            slider.setKeyProgressIncrement(1);
            int accent = activity.getColor(PageChrome.ACCENT);
            slider.setThumbTintList(ColorStateList.valueOf(accent));
            slider.setProgressTintList(ColorStateList.valueOf(accent));
            slider.setProgressBackgroundTintList(ColorStateList.valueOf(activity.getColor(PageChrome.LINE)));
            slider.setBackground(PageChrome.frame(activity, activity.getColor(PageChrome.SURFACE),
                    activity.getColor(PageChrome.LINE), 10));
            slider.setPaddingRelative(dp(16), 0, dp(16), 0);
            content.addView(slider, new LinearLayout.LayoutParams(-1, dp(44)));
            slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override public void onStartTrackingTouch(SeekBar bar) {}
                @Override public void onStopTrackingTouch(SeekBar bar) {}
                @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                    if (adjustsThickness) {
                        thickness = MIN_THICKNESS + progress * THICKNESS_STEP;
                        prefs(activity).edit().putInt("thickness", thickness).apply();
                        for (Sample sample : samples) sample.invalidate();
                    } else {
                        duration = progress + 1;
                        prefs(activity).edit().putInt("duration", duration).apply();
                    }
                    updateValue(value, adjustsThickness);
                }
            });
        }

        private void updateValue(TextView value, boolean adjustsThickness) {
            java.util.Locale locale = activity.getResources().getConfiguration().getLocales().get(0);
            if (adjustsThickness) {
                value.setText(String.format(locale, "%.2f %s", thickness / 100f, label("مم", "mm")));
            } else {
                value.setText(String.format(locale, "%d %s", duration, label("ث", "s")));
            }
        }

        private void addPalette() {
            LinearLayout grid = PageChrome.vertical(activity);
            grid.setBackground(PageChrome.frame(activity, activity.getColor(PageChrome.SURFACE),
                    activity.getColor(PageChrome.LINE), 10));
            grid.setPadding(dp(5), dp(2), dp(5), dp(2));
            for (int first = 0; first < palette.size(); first += COLORS_PER_ROW) {
                LinearLayout row = new LinearLayout(activity);
                for (int i = first; i < Math.min(first + COLORS_PER_ROW, palette.size()); i++) {
                    int color = palette.get(i);
                    android.widget.FrameLayout cell = new android.widget.FrameLayout(activity);
                    ImageView swatch = new ImageView(activity);
                    swatch.setScaleType(ImageView.ScaleType.CENTER);
                    swatch.setImageResource(SWATCH_CHECK);
                    cell.addView(swatch, new android.widget.FrameLayout.LayoutParams(dp(25), dp(25), Gravity.CENTER));
                    cell.setBackgroundResource(PageChrome.PRESS);
                    cell.setTag("laser_color_" + i);
                    cell.setContentDescription(String.format(activity.getResources().getConfiguration().getLocales().get(0),
                            label("اللون %d", "Color %d"), i + 1));
                    cell.setFocusable(true);
                    cell.setOnClickListener(view -> {
                        LaserStyle.setColor(color);
                        refresh();
                    });
                    swatches.add(swatch);
                    row.addView(cell, new LinearLayout.LayoutParams(0, dp(41), 1));
                }
                grid.addView(row, new LinearLayout.LayoutParams(-1, -2));
            }
            content.addView(grid);
        }

        private void refresh() {
            int color = LaserStyle.color();
            for (int i = 0; i < modes.length; i++) {
                boolean selected = LaserStyle.line() == (i == 0);
                modes[i].setSelected(selected);
                modes[i].setBackground(PageChrome.selectable(activity, selected, 10));
                samples[i].color = color;
                samples[i].invalidate();
            }
            for (int i = 0; i < swatches.size(); i++) {
                ImageView swatch = swatches.get(i);
                int candidate = palette.get(i);
                boolean selected = candidate == color;
                ((View) swatch.getParent()).setSelected(selected);
                swatch.setBackground(PageChrome.frame(activity, candidate, selected
                        ? PageChrome.accentText(activity) : activity.getColor(PageChrome.LINE), 7));
                swatch.setImageAlpha(selected ? 255 : 0);
                swatch.setColorFilter(Color.luminance(candidate | 0xff000000) > .48f ? Color.BLACK : Color.WHITE);
            }
        }

        private int dp(int value) {
            return PageChrome.dp(activity, value);
        }

        private String label(String ar, String en) {
            return PageChrome.label(activity, ar, en);
        }
    }

    private static final class Sample extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path trace = new Path();
        private final boolean line;
        int color;

        Sample(Context context, boolean line) {
            super(context);
            this.line = line;
            setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            paint.setStrokeCap(Paint.Cap.ROUND);
        }

        @Override protected void onSizeChanged(int width, int height, int oldWidth, int oldHeight) {
            float range = PageChrome.dp(getContext(), 18);
            float x = width / 2f;
            float y = height / 2f + PageChrome.dp(getContext(), 2);
            trace.reset();
            trace.moveTo(x - range, y + range * .19f);
            trace.cubicTo(x - range * .59f, y - range * .77f, x - range * .23f, y + range * .73f, x + range * .16f, y + range * .13f);
            trace.cubicTo(x + range * .48f, y - range * .35f, x + range * .64f, y - range * .37f, x + range, y - range * .13f);
        }

        @Override protected void onDraw(Canvas canvas) {
            float density = getResources().getDisplayMetrics().density;
            float weight = density * (1.4f + 1.25f * thickness / 100f);
            if (line) {
                paint.setShader(null);
                paint.setStyle(Paint.Style.STROKE);
                for (int layer = 5; layer >= 1; layer--) {
                    paint.setColor(color);
                    paint.setAlpha(layer == 1 ? 230 : 11 + (5 - layer) * 16);
                    paint.setStrokeWidth(weight + (layer - 1) * 2.2f * density);
                    canvas.drawPath(trace, paint);
                }
                paint.setColor(PageChrome.mix(color, Color.WHITE, .76f));
                paint.setStrokeWidth(Math.max(density, weight * .54f));
                canvas.drawPath(trace, paint);
            } else {
                float x = getWidth() / 2f;
                float y = getHeight() / 2f + 2f * density;
                float radius = density * 8f + weight * 1.4f;
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(Color.WHITE);
                paint.setShader(new RadialGradient(x, y, radius, new int[]{
                        PageChrome.mix(color, Color.WHITE, .87f), color, color & 0x00ffffff
                }, new float[]{0f, .37f, 1f}, Shader.TileMode.CLAMP));
                canvas.drawCircle(x, y, radius, paint);
                paint.setShader(null);
                canvas.drawCircle(x, y, weight, paint);
            }
        }
    }
}
