package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.util.Log;
import android.util.SizeF;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import com.flexcil.flexcilnote.xiaomi.XiaomiDocumentEngine;
import com.flexcil.flexcilnote.xiaomi.XiaomiMarginPreviewView;
import com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper;

import org.json.JSONObject;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class PageMarginPanel {
    private static final ExecutorService WRITER = Executors.newSingleThreadExecutor();
    private static final int[] COLORS = {Color.WHITE, 0xfff9f0d6, 0xffe7f0e8, 0xffebeff4, 0xff2e3437};
    private final Activity activity;
    private final boolean arabic;
    private final boolean wide;
    private final String document;
    private final int page;
    private final LinearLayout content;
    private final XiaomiMarginPreviewView preview;
    private final TextView[] sides = new TextView[4];
    private final FrameLayout[] swatches = new FrameLayout[COLORS.length];
    private final PaperChoices.Styles styles;
    private final Switch applyAll;
    private final Switch applyFuture;
    private int background;
    private int pattern;
    private float spacing;
    private SeekBar spacingControl;
    private TextView spacingValue;

    public static void open(View anchor) {
        Activity activity = FlexcilPanels.owner(anchor);
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
        XiaomiPenHelper.bindEditor(activity);
        String document = XiaomiDocumentEngine.getActiveDocKey();
        if (document == null || XiaomiDocumentEngine.getActivePageCount() < 1) {
            ToolbarShortcuts.noDocument(activity);
            return;
        }
        new PageMarginPanel(activity, document, XiaomiDocumentEngine.getActivePageIndex()).show();
    }

    private PageMarginPanel(Activity activity, String document, int page) {
        this.activity = activity;
        this.document = document;
        this.page = page;
        arabic = FlexcilPanels.arabic(activity);
        int width = activity.getResources().getConfiguration().screenWidthDp;
        wide = width >= 680;

        JSONObject saved = XiaomiDocumentEngine.getSavedPageMargins(page);
        JSONObject style = saved == null ? null : saved.optJSONObject("paper");
        background = style == null ? Color.WHITE : style.optInt("bg", Color.WHITE);
        pattern = style == null ? 0 : style.optInt("pattern", 0);
        spacing = (float) (style == null ? 7 : style.optDouble("spacingMm", 7));
        spacing = Math.max(3, Math.min(14, spacing));

        content = new LinearLayout(activity);
        content.setOrientation(wide ? LinearLayout.HORIZONTAL : LinearLayout.VERTICAL);
        content.setBaselineAligned(false);
        int padding = dp(18);
        content.setPaddingRelative(padding, dp(8), padding, dp(16));

        LinearLayout options = PageChrome.vertical(activity);
        LinearLayout visual = PageChrome.vertical(activity);
        visual.addView(PageChrome.section(activity, label("معاينة الهوامش", "Margin preview")));
        preview = new XiaomiMarginPreviewView(activity, null);
        preview.setContentDescription(label("معاينة قابلة للسحب لضبط الهوامش", "Drag preview edges to resize the margins"));
        preview.setBackground(PageChrome.frame(activity, activity.getColor(PageChrome.PREVIEW_SURFACE), activity.getColor(PageChrome.LINE), 6));
        preview.setClipToOutline(true);
        SizeF size = XiaomiDocumentEngine.getActivePageSize(page);
        float w = (float) (saved == null ? size.getWidth() : saved.optDouble("origW", size.getWidth()));
        float h = (float) (saved == null ? size.getHeight() : saved.optDouble("origH", size.getHeight()));
        preview.setSlideData(w, h, XiaomiDocumentEngine.renderSlideThumb(page));
        preview.setMargins(savedPercent(saved, "left"), savedPercent(saved, "top"),
                savedPercent(saved, "right"), savedPercent(saved, "bottom"));
        visual.addView(preview, new LinearLayout.LayoutParams(-1, dp(wide ? 286 : 203)));
        visual.addView(edgeReadout());
        preview.setOnMarginChangeListener(this::showPercentages);
        float[] margins = preview.getMargins();
        showPercentages(margins[0], margins[1], margins[2], margins[3]);
        LinearLayout.LayoutParams gap = new LinearLayout.LayoutParams(-1, -2);
        gap.topMargin = dp(5);
        visual.addView(PageChrome.menuRow(activity, 0x7f070603,
                label("أحجام جاهزة", "Margin presets"), true, this::showPresets), gap);

        styles = new PaperChoices.Styles(activity, selected -> {
            pattern = selected;
            updateStyle();
        });
        options.addView(styles);
        options.addView(colorControls());
        addSpacingControl(options);
        addRule(options);

        applyAll = FlexcilPanels.toggle(activity, label("تطبيق على كل الصفحات", "Apply to all pages"), false);
        applyFuture = FlexcilPanels.toggle(activity, label("يشمل الصفحات الجديدة", "Include new pages"), false);
        styleToggle(applyAll);
        styleToggle(applyFuture);
        applyFuture.setEnabled(false);
        applyFuture.setAlpha(.45f);
        applyAll.setOnCheckedChangeListener((view, selected) -> {
            applyFuture.setEnabled(selected);
            applyFuture.setAlpha(selected ? 1f : .45f);
            if (!selected) applyFuture.setChecked(false);
        });
        options.addView(applyAll);
        options.addView(applyFuture);

        if (wide) {
            LinearLayout.LayoutParams left = new LinearLayout.LayoutParams(0, -2, 1);
            left.setMarginEnd(dp(21));
            content.addView(visual, left);
            content.addView(options, new LinearLayout.LayoutParams(0, -2, 1));
        } else {
            content.addView(visual, new LinearLayout.LayoutParams(-1, -2));
            addRule(content);
            content.addView(options, new LinearLayout.LayoutParams(-1, -2));
        }
        updateStyle();
    }

    private static float savedPercent(JSONObject saved, String key) {
        return saved == null ? 0 : (float) Math.max(0, Math.min(200, saved.optDouble(key, 0)));
    }

    private void show() {
        PageChrome.modal(activity, label("ضبط هوامش الصفحة", "Page margin adjustment"), content, wide ? 790 : 468,
                label("تطبيق", "Apply"), this::apply);
    }

    private View edgeReadout() {
        LinearLayout row = new LinearLayout(activity);
        row.setBaselineAligned(false);
        row.setPadding(0, dp(5), 0, 0);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        for (int i = 0; i < sides.length; i++) {
            sides[i] = PageChrome.text(activity, "", 11, PageChrome.DIMMED_TEXT);
            sides[i].setGravity(Gravity.CENTER);
            sides[i].setMinHeight(dp(37));
            row.addView(sides[i], new LinearLayout.LayoutParams(0, -2, 1));
        }
        return row;
    }

    private void showPercentages(float left, float top, float right, float bottom) {
        String[] names = arabic ? new String[]{"يسار", "أعلى", "يمين", "أسفل"} : new String[]{"Left", "Top", "Right", "Bottom"};
        float[] values = {left, top, right, bottom};
        for (int i = 0; i < sides.length; i++) {
            String percent = java.text.NumberFormat.getPercentInstance(AppLanguage.locale(activity))
                    .format(values[i] / 100.0);
            sides[i].setText(names[i] + "\n" + percent);
        }
    }

    private void showPresets() {
        String[] labels = arabic
                ? new String[]{"25% من كل ناحية", "50% من كل ناحية", "يمين 45%", "أسفل 45%", "إزالة الهوامش"}
                : new String[]{"25% on each side", "50% on each side", "Right 45%", "Bottom 45%", "Remove margins"};
        float[][] presets = {{25, 25, 25, 25}, {50, 50, 50, 50}, {0, 0, 45, 0}, {0, 0, 0, 45}, {0, 0, 0, 0}};
        FlexcilPanels.choose(activity, label("حجم الهامش", "Margin size"), labels, selected -> {
            float[] values = presets[selected];
            preview.setMargins(values[0], values[1], values[2], values[3]);
            showPercentages(values[0], values[1], values[2], values[3]);
        }, null);
    }

    private View colorControls() {
        LinearLayout group = PageChrome.vertical(activity);
        group.addView(PageChrome.section(activity, label("لون الهوامش", "Margin color")));
        LinearLayout strip = new LinearLayout(activity);
        String[] labels = arabic ? new String[]{"أبيض", "كريمي", "أخضر فاتح", "رمادي فاتح", "فحمي"}
                : new String[]{"White", "Cream", "Pale green", "Light gray", "Charcoal"};
        for (int i = 0; i < COLORS.length; i++) {
            FrameLayout touch = new FrameLayout(activity);
            final int choice = i;
            swatches[i] = touch;
            touch.setContentDescription(labels[i]);
            touch.setTooltipText(labels[i]);
            touch.setFocusable(true);
            touch.setOnClickListener(view -> {
                background = COLORS[choice];
                updateStyle();
            });
            strip.addView(touch, new LinearLayout.LayoutParams(dp(43), dp(44)));
        }
        group.addView(strip);
        return group;
    }

    private void updateStyle() {
        preview.setPaperStyle(background, pattern, spacing, lineColor());
        styles.update(background, pattern, spacing, lineColor());
        for (int i = 0; i < swatches.length; i++) {
            boolean selected = COLORS[i] == background;
            FrameLayout chip = swatches[i];
            chip.removeAllViews();
            chip.setSelected(selected);
            View swatch = new View(activity);
            swatch.setBackground(PageChrome.frame(activity, COLORS[i],
                    activity.getColor(selected ? PageChrome.ACCENT : PageChrome.LINE), 20));
            chip.addView(swatch, new FrameLayout.LayoutParams(dp(28), dp(28), Gravity.CENTER));
            if (selected) {
                ImageView check = new ImageView(activity);
                check.setImageResource(PageChrome.CHECK);
                check.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                chip.addView(check, new FrameLayout.LayoutParams(dp(14), dp(14), Gravity.CENTER));
            }
        }
        spacingControl.setEnabled(pattern != 0);
        spacingControl.setAlpha(pattern == 0 ? .42f : 1f);
        spacingValue.setText(String.format(AppLanguage.locale(activity), label("%.0f مم", "%.0f mm"), spacing));
    }

    private void addSpacingControl(LinearLayout options) {
        LinearLayout headline = new LinearLayout(activity);
        headline.setGravity(Gravity.CENTER_VERTICAL);
        headline.addView(PageChrome.section(activity, label("المسافة بين السطور", "Line spacing")), new LinearLayout.LayoutParams(0, -2, 1));
        spacingValue = PageChrome.text(activity, "", 12, PageChrome.DIMMED_TEXT);
        headline.addView(spacingValue);
        options.addView(headline);
        spacingControl = new SeekBar(activity);
        spacingControl.setMax(11);
        spacingControl.setProgress(Math.round(spacing) - 3);
        spacingControl.setContentDescription(label("المسافة بين السطور", "Line spacing"));
        spacingControl.setPadding(0, 0, 0, 0);
        int accent = activity.getColor(PageChrome.ACCENT);
        spacingControl.setProgressTintList(ColorStateList.valueOf(accent));
        spacingControl.setThumbTintList(ColorStateList.valueOf(accent));
        spacingControl.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                spacing = progress + 3;
                updateStyle();
            }
            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
        options.addView(spacingControl, new LinearLayout.LayoutParams(-1, dp(36)));
    }

    private void styleToggle(Switch control) {
        control.setPaddingRelative(0, 0, 0, 0);
        control.setMinHeight(dp(44));
    }

    private void addRule(LinearLayout layout) {
        View rule = PageChrome.line(activity);
        LinearLayout.LayoutParams settings = (LinearLayout.LayoutParams) rule.getLayoutParams();
        settings.topMargin = dp(8);
        settings.bottomMargin = dp(4);
        layout.addView(rule, settings);
    }

    private void apply() {
        if (!document.equals(XiaomiDocumentEngine.getActiveDocKey()) || page != XiaomiDocumentEngine.getActivePageIndex()) return;
        String folder = XiaomiDocumentEngine.getActiveDocumentFolder();
        if (folder == null) return;
        final boolean all = applyAll.isChecked();
        final boolean future = all && applyFuture.isChecked();
        final float[] margins = preview.getMargins().clone();
        Dialog progress = new Dialog(activity);
        progress.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        TextView status = PageChrome.text(activity, label("جارٍ تطبيق الهوامش…", "Applying margins…"), 14, PageChrome.INK);
        status.setPadding(dp(24), dp(16), dp(24), dp(16));
        status.setBackgroundResource(PageChrome.FRAME);
        progress.setContentView(status);
        progress.setCancelable(false);
        progress.show();
        try {
            XiaomiDocumentEngine.saveCachedPageObjects(document);
        } catch (RuntimeException failure) {
            Log.e("FlexcilMargins", "Could not save the current page", failure);
            progress.dismiss();
            Toast.makeText(activity, label("تعذّر حفظ ملاحظات الصفحة", "Could not save page notes"), Toast.LENGTH_LONG).show();
            return;
        }
        WRITER.execute(() -> {
            boolean ok = false;
            try {
                if (document.equals(XiaomiDocumentEngine.getActiveDocKey())) {
                    ok = MarginStorage.apply(folder, () ->
                            XiaomiDocumentEngine.applyMarginToPages(all, background, pattern, lineColor(), spacing, margins, future));
                }
            } catch (Exception | LinkageError problem) {
                Log.e("FlexcilMargins", "Could not apply page margins", problem);
            } finally {
                if (document.equals(XiaomiDocumentEngine.getActiveDocKey())) XiaomiDocumentEngine.reloadDoc(document, page);
            }
            boolean success = ok;
            activity.runOnUiThread(() -> {
                if (activity.isFinishing() || activity.isDestroyed()) return;
                progress.dismiss();
                if (!success) Toast.makeText(activity, label("تعذّر تطبيق الهوامش. التعديل اتلغى حفاظًا على الملاحظات",
                        "Margins were not applied. Page notes were kept."), Toast.LENGTH_LONG).show();
            });
        });
    }

    private int lineColor() { return background == COLORS[4] ? 0xffb1b9bc : 0xffaab2b7; }
    private String label(String ar, String en) { return arabic ? ar : en; }
    private int dp(int size) { return PageChrome.dp(activity, size); }
}
