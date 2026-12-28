package personal;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import static personal.PageChrome.*;

public final class MinimumZoom {
    static final String KEY = "reader_min_zoom_percent";
    static final int MIN = 10, DEFAULT = 50, MAX = 100;
    private static final int[] PRESETS = {25, DEFAULT, 75, MAX};

    private MinimumZoom() {}

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("personal_toolbar", Context.MODE_PRIVATE);
    }

    private static int percent(Context c) {
        try {
            int n = prefs(c).getInt(KEY, DEFAULT);
            return n >= MIN && n <= MAX ? n : DEFAULT;
        } catch (ClassCastException badValue) {
            return DEFAULT;
        }
    }

    // Native zoom is relative to page fit. The fit/reset target stays at 1.0.
    public static float floor(View reader) {
        return percent(reader.getContext()) / 100f;
    }

    public static float constrain(View reader, float zoom) {
        if (Float.isNaN(zoom) || Float.isInfinite(zoom)) return 1f;
        return zoom >= 1f ? zoom : Math.max(floor(reader), zoom);
    }

    private static String format(Context c, int n) {
        return java.text.NumberFormat.getPercentInstance(AppLanguage.locale(c)).format(n / 100.0);
    }

    static void attach(LinearLayout parent, TextView nativeLabel, boolean editor) {
        Context c = parent.getContext();
        if (!editor) parent.addView(line(c));
        String title = label(c, "الحد الأدنى للتكبير", "Minimum zoom");
        TextView value = text(c, format(c, percent(c)), 14, INK);
        value.setTag("minimum_zoom_value");
        value.setTextColor(accentText(c));
        value.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        value.setPaddingRelative(dp(c, 6), 0, dp(c, 6), 0);
        LinearLayout row = FlexcilPanels.row(c, title, 0, clicked -> {
            Activity a = FlexcilPanels.owner(clicked);
            if (a == null || a.isFinishing() || a.isDestroyed()) return;
            show(a, title, value);
        });
        row.setTag("minimum_zoom_row");
        TextView name = (TextView) row.getChildAt(0);
        name.setTextSize(TypedValue.COMPLEX_UNIT_PX, nativeLabel.getTextSize());
        name.setTextColor(nativeLabel.getTextColors());
        row.setPaddingRelative(dp(c, editor ? 8 : 0), dp(c, 5), dp(c, 4), dp(c, 5));
        row.setMinimumHeight(dp(c, 48));
        row.addView(value, 1, new LinearLayout.LayoutParams(-2, -2));
        row.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View v) { value.setText(format(c, percent(c))); }
            @Override public void onViewDetachedFromWindow(View v) {}
        });
        parent.addView(row, new LinearLayout.LayoutParams(-1, -2));
    }

    private static void show(Activity a, String title, TextView value) {
        LinearLayout body = vertical(a);
        body.setLayoutDirection(FlexcilPanels.arabic(a) ? View.LAYOUT_DIRECTION_RTL : View.LAYOUT_DIRECTION_LTR);
        body.setPadding(dp(a, 16), dp(a, 16), dp(a, 16), dp(a, 18));
        SeekBar bar = new SeekBar(a);
        bar.setTag("minimum_zoom_slider");
        bar.setMin(MIN);
        bar.setMax(MAX);
        bar.setKeyProgressIncrement(1);
        bar.setContentDescription(title);
        ColorStateList tint = ColorStateList.valueOf(a.getColor(ACCENT));
        bar.setProgressTintList(tint);
        bar.setThumbTintList(tint);
        LinearLayout step = new LinearLayout(a);
        step.setGravity(Gravity.CENTER_VERTICAL);
        TextView number = text(a, "", 29, INK);
        number.setGravity(Gravity.CENTER);
        number.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        number.setTag("minimum_zoom_number");
        TextView minus = stepButton(a, bar, -1, label(a, "تقليل بنسبة ١٪", "Decrease by 1%"));
        TextView plus = stepButton(a, bar, 1, label(a, "زيادة بنسبة ١٪", "Increase by 1%"));
        int side = dp(a, 48);
        step.addView(minus, new LinearLayout.LayoutParams(side, side));
        step.addView(number, new LinearLayout.LayoutParams(0, -2, 1));
        step.addView(plus, new LinearLayout.LayoutParams(side, side));
        body.addView(step, new LinearLayout.LayoutParams(-1, -2));
        body.addView(bar, new LinearLayout.LayoutParams(-1, side));
        LinearLayout quick = new LinearLayout(a);
        for (int n : PRESETS) {
            TextView item = text(a, format(a, n), 14, INK);
            item.setGravity(Gravity.CENTER);
            item.setTag("minimum_zoom_" + n);
            item.setOnClickListener(v -> bar.setProgress(n));
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, side, 1);
            if (quick.getChildCount() != 0) p.setMarginStart(dp(a, 6));
            quick.addView(item, p);
        }
        body.addView(quick, new LinearLayout.LayoutParams(-1, -2));
        TextView note = text(a, label(a, "الحد الافتراضي ٥٠٪. لن تتغيّر نسبة فتح الملف.",
                "The default is 50%. Opening zoom stays the same."), 13, DIMMED_TEXT);
        note.setPadding(0, dp(a, 14), 0, 0);
        note.setGravity(Gravity.CENTER);
        body.addView(note, new LinearLayout.LayoutParams(-1, -2));

        bar.setProgress(percent(a));
        Runnable refresh = () -> {
            int n = bar.getProgress();
            number.setText(format(a, n));
            minus.setEnabled(n > MIN);
            plus.setEnabled(n < MAX);
            minus.setAlpha(minus.isEnabled() ? 1f : .35f);
            plus.setAlpha(plus.isEnabled() ? 1f : .35f);
            for (int i = 0; i < PRESETS.length; i++) {
                TextView item = (TextView) quick.getChildAt(i);
                boolean selected = PRESETS[i] == n;
                if (item.getBackground() != null && selected == item.isSelected()) continue;
                item.setSelected(selected);
                item.setBackground(selectable(a, selected, 10));
                item.setTypeface(Typeface.DEFAULT, selected ? Typeface.BOLD : Typeface.NORMAL);
                item.setTextColor(selected ? accentText(a) : a.getColor(INK));
            }
        };
        bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar s, int n, boolean user) { refresh.run(); }
            @Override public void onStartTrackingTouch(SeekBar s) {}
            @Override public void onStopTrackingTouch(SeekBar s) {}
        });
        refresh.run();
        modal(a, title, body, 400, label(a, "تطبيق", "Apply"), () -> {
            int n = bar.getProgress();
            prefs(a).edit().putInt(KEY, n).apply();
            value.setText(format(a, n));
        });
    }

    private static TextView stepButton(Context c, SeekBar bar, int delta, String description) {
        TextView button = text(c, delta == 1 ? "+" : "−", 24, INK);
        button.setGravity(Gravity.CENTER);
        button.setBackground(selectable(c, false, 24));
        button.setContentDescription(description);
        button.setOnClickListener(v -> bar.setProgress(bar.getProgress() + delta));
        return button;
    }
}
