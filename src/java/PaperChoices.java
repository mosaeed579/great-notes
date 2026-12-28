package personal;

import android.app.Activity;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.flexcil.flexcilnote.xiaomi.XiaomiDocumentEngine;
import com.flexcil.flexcilnote.xiaomi.XiaomiTemplatesActivity;
import com.flexcil.flexcilnote.xiaomi.XiaomiTemplateStore;

import org.json.JSONObject;

import java.util.List;
import java.util.function.IntConsumer;

public final class PaperChoices {
    private static final int[] PATTERNS = {0, 1, 2, 3, 5};
    private static final String[] EN = {"Blank", "Ruled", "Grid", "Dotted", "Cornell"};
    private static final String[] AR = {"سادة", "مسطّر", "مربعات", "نقط", "كورنيل"};
    private static final String GALLERY = "personal_paper_gallery";

    private static String label(Activity activity, String ar, String en) {
        return PageChrome.label(activity, ar, en);
    }

    static final class Tile extends LinearLayout {
        private final FrameLayout sampleArea;
        private final PaperSample sample;
        private final TextView name;
        private final ImageView check;

        Tile(Activity activity, JSONObject template, int height) {
            this(activity, displayName(activity, template), template.optBoolean("landscape", false), height, false);
            sample.setTemplate(template);
        }

        private Tile(Activity activity, String title, boolean landscape, int height, boolean mini) {
            super(activity);
            setOrientation(VERTICAL);
            setFocusable(true);
            setContentDescription(title);
            sampleArea = new FrameLayout(activity);
            sample = new PaperSample(activity, landscape, mini);
            sampleArea.addView(sample, new FrameLayout.LayoutParams(-1, -1));
            check = new ImageView(activity);
            check.setImageResource(PageChrome.CHECK);
            check.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            int size = PageChrome.dp(activity, 17);
            FrameLayout.LayoutParams badge = new FrameLayout.LayoutParams(size, size, Gravity.TOP | Gravity.END);
            badge.setMargins(PageChrome.dp(activity, 4), PageChrome.dp(activity, 4), PageChrome.dp(activity, 4), 0);
            sampleArea.addView(check, badge);
            addView(sampleArea, new LinearLayout.LayoutParams(-1, PageChrome.dp(activity, height)));
            name = PageChrome.text(activity, title, mini ? 11 : 12, PageChrome.INK);
            name.setGravity(Gravity.CENTER);
            name.setMaxLines(2);
            name.setMinHeight(PageChrome.dp(activity, mini ? 25 : 33));
            name.setEllipsize(TextUtils.TruncateAt.END);
            name.setPadding(PageChrome.dp(activity, 3), 0, PageChrome.dp(activity, 3), 0);
            name.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            addView(name, new LinearLayout.LayoutParams(-1, -2));
            updateSelection(false);
        }

        void updateSelection(boolean active) {
            setSelected(active);
            check.setVisibility(active ? VISIBLE : GONE);
            sampleArea.setBackground(PageChrome.selectable(getContext(), active, 5));
            name.setTextColor(active ? PageChrome.accentText(getContext()) : getContext().getColor(PageChrome.INK));
            name.setTypeface(Typeface.DEFAULT, active ? Typeface.BOLD : Typeface.NORMAL);
        }
    }

    static final class Styles extends LinearLayout {
        private final Tile[] cards = new Tile[PATTERNS.length];

        Styles(Activity activity, IntConsumer select) {
            super(activity);
            setOrientation(VERTICAL);
            addView(PageChrome.section(activity, label(activity, "شكل الورق", "Paper style")));
            LinearLayout row = new LinearLayout(activity);
            row.setBaselineAligned(false);
            addView(row, new LinearLayout.LayoutParams(-1, -2));
            boolean ar = FlexcilPanels.arabic(activity);
            for (int i = 0; i < PATTERNS.length; i++) {
                Tile tile = new Tile(activity, ar ? AR[i] : EN[i], false, 49, true);
                cards[i] = tile;
                final int choice = PATTERNS[i];
                tile.setOnClickListener(view -> select.accept(choice));
                LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(0, -2, 1);
                if (i != 0) placement.setMarginStart(PageChrome.dp(activity, 5));
                row.addView(tile, placement);
            }
        }

        void update(int background, int selected, float spacingMm, int line) {
            for (int i = 0; i < PATTERNS.length; i++) {
                cards[i].sample.setStyle(background, PATTERNS[i], line, spacingMm * 72 / 25.4f);
                cards[i].updateSelection(selected == PATTERNS[i]);
            }
        }
    }

    public static void refreshGallery(XiaomiTemplatesActivity activity) {
        View content = activity.findViewById(android.R.id.content);
        View existing = content.findViewWithTag(GALLERY);
        Gallery gallery;
        if (existing instanceof Gallery) {
            gallery = (Gallery) existing;
        } else {
            gallery = new Gallery(activity);
            activity.setContentView(gallery);
        }
        gallery.refresh();
    }

    private static final class Gallery extends LinearLayout {
        private final XiaomiTemplatesActivity activity;
        private final LinearLayout grid;
        private final ScrollView scroll;
        private final TextView selectedTitle;
        private final FrameLayout preview;
        private final TextView apply;
        private final boolean replacing;
        private final int page;
        private final int placement;
        private final String document;
        private JSONObject selected;
        private Tile selectedTile;

        Gallery(XiaomiTemplatesActivity activity) {
            super(activity);
            this.activity = activity;
            this.replacing = activity.getIntent().getBooleanExtra("replaceMode", false);
            this.page = activity.getIntent().getIntExtra("curPageIdx", XiaomiDocumentEngine.getActivePageIndex());
            this.placement = activity.getIntent().getIntExtra("posMode", 1);
            this.document = XiaomiDocumentEngine.getActiveDocKey();
            setTag(GALLERY);
            setLayoutDirection(AppLanguage.direction(activity));
            setFitsSystemWindows(true);
            setOrientation(VERTICAL);
            setBackgroundColor(activity.getColor(PageChrome.SURFACE));
            addView(PageChrome.header(activity,
                    replacing ? label(activity, "تغيير ورق الصفحة الحالية", "Change current page paper")
                              : label(activity, "إضافة صفحة من قالب", "Add page from template"), activity::finish));
            addView(PageChrome.line(activity));

            LinearLayout tools = new LinearLayout(activity);
            tools.setPaddingRelative(PageChrome.dp(activity, 12), 0, PageChrome.dp(activity, 12), 0);
            addTool(tools, label(activity, "ورق مخصص", "Custom paper"), 2);
            addTool(tools, label(activity, "استيراد PDF", "Import PDF"), 3);
            addTool(tools, label(activity, "استيراد صورة", "Import image"), 4);
            addView(tools);
            addView(PageChrome.line(activity));

            int inset = PageChrome.dp(activity, 16);
            LinearLayout workspace = PageChrome.vertical(activity);
            workspace.setPaddingRelative(inset, inset, inset, inset);
            int width = activity.getResources().getConfiguration().screenWidthDp;
            if (width >= 550) {
                preview = new FrameLayout(activity);
                preview.setBackground(PageChrome.frame(activity, activity.getColor(PageChrome.PREVIEW_SURFACE),
                        activity.getColor(PageChrome.LINE), 6));
                LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(-1, PageChrome.dp(activity,
                        activity.getResources().getConfiguration().screenHeightDp >= 780 ? 256 : 174));
                size.bottomMargin = inset;
                workspace.addView(preview, size);
            } else preview = null;
            grid = PageChrome.vertical(activity);
            workspace.addView(grid, new LinearLayout.LayoutParams(-1, -2));
            scroll = PageChrome.scroll(activity, workspace);
            addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
            addView(PageChrome.line(activity));
            selectedTitle = PageChrome.text(activity, "", 13, PageChrome.DIMMED_TEXT);
            selectedTitle.setMaxLines(1);
            selectedTitle.setEllipsize(TextUtils.TruncateAt.END);
            apply = PageChrome.action(activity, replacing ? label(activity, "تطبيق", "Apply")
                    : label(activity, "إضافة صفحة", "Add page"), true, this::commit);
            LinearLayout footer = PageChrome.actions(activity);
            footer.setPaddingRelative(inset, PageChrome.dp(activity, 4), inset, PageChrome.dp(activity, 4));
            footer.addView(selectedTitle, new LinearLayout.LayoutParams(0, -2, 1));
            footer.addView(apply);
            addView(footer);
        }

        void refresh() {
            String priorId = selected == null ? "" : selected.optString("id");
            selectedTile = null;
            selected = null;
            grid.removeAllViews();
            List<JSONObject> options = XiaomiTemplateStore.getAllTemplates(activity);
            int width = activity.getResources().getConfiguration().screenWidthDp;
            int columns = Math.min(5, Math.max(2, width / 174));
            LinearLayout row = null;
            for (int i = 0; i < options.size(); i++) {
                if (i % columns == 0) {
                    row = new LinearLayout(activity);
                    row.setBaselineAligned(false);
                    row.setWeightSum(columns);
                    LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(-1, -2);
                    size.bottomMargin = PageChrome.dp(activity, 12);
                    grid.addView(row, size);
                }
                JSONObject data = options.get(i);
                Tile tile = new Tile(activity, data, width < 450 ? 102 : 142);
                tile.setOnClickListener(view -> select(data, tile));
                if (data.optBoolean("custom", false)) tile.setOnLongClickListener(view -> activity.onTemplateLongPressed(data));
                LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(0, -2, 1);
                if (i % columns != 0) size.setMarginStart(PageChrome.dp(activity, 10));
                row.addView(tile, size);
                if (!priorId.isEmpty() && priorId.equals(data.optString("id"))) select(data, tile);
            }
            showSelection();
            updatePreview();
        }

        private void addTool(LinearLayout tools, String text, int id) {
            TextView action = PageChrome.action(activity, text, false, () -> activity.onUiAction(id));
            action.setPaddingRelative(PageChrome.dp(activity, 3), PageChrome.dp(activity, 3),
                    PageChrome.dp(activity, 3), PageChrome.dp(activity, 3));
            action.setTextSize(13);
            tools.addView(action, new LinearLayout.LayoutParams(0, -2, 1));
        }

        private void select(JSONObject data, Tile tile) {
            if (selectedTile != null) selectedTile.updateSelection(false);
            selected = data;
            selectedTile = tile;
            selectedTile.updateSelection(true);
            showSelection();
            updatePreview();
        }

        private void updatePreview() {
            if (preview == null) return;
            preview.removeAllViews();
            if (selected == null) {
                TextView hint = PageChrome.text(activity, label(activity, "اختَر قالبًا لمعاينته", "Select a template to preview"), 14, PageChrome.DIMMED_TEXT);
                hint.setGravity(Gravity.CENTER);
                preview.addView(hint, new FrameLayout.LayoutParams(-1, -1));
                return;
            }
            PaperSample sample = new PaperSample(activity, selected.optBoolean("landscape", false), false);
            sample.setTemplate(selected);
            preview.addView(sample, new FrameLayout.LayoutParams(-1, -1));
        }

        private void showSelection() {
            apply.setEnabled(selected != null);
            apply.setAlpha(selected == null ? .47f : 1f);
            selectedTitle.setText(selected == null ? "" : displayName(activity, selected));
        }

        private void commit() {
            if (selected == null || document == null || !document.equals(XiaomiDocumentEngine.getActiveDocKey())) return;
            apply.setEnabled(false);
            boolean ok = replacing
                    ? XiaomiDocumentEngine.replaceCurrentPagePaper(page, selected)
                    : XiaomiDocumentEngine.insertTemplatePaper(placement, page, selected);
            if (ok) {
                XiaomiTemplateStore.markUsed(activity, selected.optString("id"));
                activity.setResult(Activity.RESULT_OK);
                activity.finish();
                return;
            }
            apply.setEnabled(true);
            Toast.makeText(activity, replacing ? label(activity, "تغيير الورق متاح لصفحات الملاحظات والقوالب المضافة",
                    "Paper can be changed on notebook pages and inserted templates")
                    : label(activity, "تعذّر إضافة الصفحة", "Could not add the page"), Toast.LENGTH_LONG).show();
        }
    }

    private static String displayName(Activity activity, JSONObject data) {
        if (FlexcilPanels.arabic(activity) && !data.optBoolean("custom", false)) {
            switch (data.optString("id")) {
                case "blank_white": return "سادة";
                case "thin_line": return "مسطّر";
                case "grid_5mm": return "مربعات";
                case "dotted_cream": return "نقط";
                case "cornell": return "كورنيل";
                case "mint_lined": return "مسطّر نعناعي";
                case "dark_lined": return "مسطّر داكن";
                default: break;
            }
        }
        return data.optString("name", label(activity, "قالب ورق", "Paper template"));
    }
}
