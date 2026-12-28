package personal;

import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.flexcil.flexcilnote.xiaomi.XiaomiAddPageActivity;
import com.flexcil.flexcilnote.xiaomi.XiaomiTemplateStore;
import org.json.JSONObject;

import java.util.List;

public final class AddPageScreen {
    private static final String[] POSITION_TAGS = {"xiaomi_pos_before", "xiaomi_pos_after", "xiaomi_pos_last"};

    public static void install(XiaomiAddPageActivity activity) {
        View original = activity.findViewById(android.R.id.content);
        LinearLayout recent = original.findViewWithTag("xiaomi_recent_row");
        if (recent == null) return;

        LinearLayout body = PageChrome.vertical(activity);
        int inset = PageChrome.dp(activity, 20);
        body.setPaddingRelative(inset, PageChrome.dp(activity, 7), inset, PageChrome.dp(activity, 10));
        body.addView(PageChrome.section(activity, label(activity, "مكان إدراج الصفحة", "Insert position")));

        LinearLayout position = new LinearLayout(activity);
        position.setBaselineAligned(false);
        String[] positions = FlexcilPanels.arabic(activity)
                ? new String[]{"قبل الصفحة الحالية", "بعد الصفحة الحالية", "آخر الملف"}
                : new String[]{"Before the current page", "After the current page", "Last page"};
        for (int i = 0; i < POSITION_TAGS.length; i++) {
            TextView tab = original.findViewWithTag(POSITION_TAGS[i]);
            PageChrome.detach(tab);
            tab.setText(positions[i]);
            tab.setSingleLine(false);
            tab.setMaxLines(3);
            tab.setGravity(Gravity.CENTER);
            tab.setTextSize(12);
            tab.setMinHeight(PageChrome.dp(activity, 48));
            tab.setPaddingRelative(PageChrome.dp(activity, 5), PageChrome.dp(activity, 5),
                    PageChrome.dp(activity, 5), PageChrome.dp(activity, 5));
            stylePosition(tab, tab.isSelected());
            LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(0, -2, 1);
            if (i != 0) placement.setMarginStart(PageChrome.dp(activity, 6));
            position.addView(tab, placement);
        }
        body.addView(position, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout heading = new LinearLayout(activity);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        TextView recentTitle = PageChrome.section(activity, label(activity, "الورق المستخدم مؤخرًا", "Recent paper"));
        heading.addView(recentTitle, new LinearLayout.LayoutParams(0, -2, 1));
        TextView browse = PageChrome.action(activity, label(activity, "كل القوالب", "All templates"), true,
                () -> activity.onUiAction(3));
        browse.setPaddingRelative(PageChrome.dp(activity, 10), 0, PageChrome.dp(activity, 1), 0);
        heading.addView(browse);
        body.addView(heading);

        PageChrome.detach(recent);
        body.addView(recent, new LinearLayout.LayoutParams(-1, -2));

        body.addView(PageChrome.line(activity));
        menu(body, activity, 0x7f07032f, "تغيير ورق الصفحة الحالية", "Change current page paper", true, 4);
        menu(body, activity, 0x7f070362, "إضافة صفحات من ملف آخر", "Add other note pages", true, 5);
        menu(body, activity, 0x7f0701e9, "استيراد ملف", "Import file", false, 6);
        menu(body, activity, 0x7f070335, "استيراد صورة", "Import image", false, 7);
        menu(body, activity, 0x7f07049d, "التقاط صورة", "Take photo", false, 8);

        FrameLayout backdrop = new FrameLayout(activity);
        backdrop.setLayoutDirection(AppLanguage.direction(activity));
        backdrop.setOnClickListener(view -> activity.finish());
        LinearLayout shell = PageChrome.vertical(activity);
        shell.setBackgroundResource(PageChrome.FRAME);
        LiquidGlass.applyPanel(shell);
        shell.setClipToOutline(true);
        shell.setClickable(true);
        shell.addView(PageChrome.header(activity, label(activity, "إضافة صفحة", "Add page"), activity::finish));
        shell.addView(PageChrome.line(activity));
        shell.addView(PageChrome.scroll(activity, body), new LinearLayout.LayoutParams(-1, -2, 1));
        FrameLayout.LayoutParams frame = new FrameLayout.LayoutParams(Math.min(PageChrome.dp(activity, 464),
                activity.getResources().getDisplayMetrics().widthPixels - PageChrome.dp(activity, 28)), -2, Gravity.CENTER);
        frame.topMargin = PageChrome.dp(activity, 16);
        frame.bottomMargin = PageChrome.dp(activity, 16);
        backdrop.addView(shell, frame);
        activity.setContentView(backdrop);

        Window window = activity.getWindow();
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        window.setDimAmount(.38f);
    }

    private static void menu(LinearLayout body, XiaomiAddPageActivity activity, int icon, String ar, String en, boolean next, int action) {
        body.addView(PageChrome.menuRow(activity, icon, label(activity, ar, en), next, () -> activity.onUiAction(action)));
    }

    public static void stylePosition(TextView tab, boolean selected) {
        if (tab == null) return;
        tab.setSelected(selected);
        tab.setTypeface(Typeface.DEFAULT, selected ? Typeface.BOLD : Typeface.NORMAL);
        tab.setTextColor(selected ? PageChrome.accentText(tab.getContext()) : tab.getContext().getColor(PageChrome.INK));
        tab.setBackground(PageChrome.selectable(tab.getContext(), selected, 5));
    }

    public static void populateRecent(XiaomiAddPageActivity activity, LinearLayout row) {
        if (row == null) return;
        row.removeAllViews();
        row.setPadding(0, 0, 0, PageChrome.dp(activity, 11));
        row.setBaselineAligned(false);
        List<JSONObject> recent = XiaomiTemplateStore.getRecentTemplates(activity);
        if (recent == null || recent.isEmpty()) recent = XiaomiTemplateStore.getAllTemplates(activity);
        if (recent == null) return;
        int count = Math.min(3, recent.size());
        for (int i = 0; i < count; i++) {
            JSONObject data = recent.get(i);
            PaperChoices.Tile tile = new PaperChoices.Tile(activity, data, 82);
            tile.setOnClickListener(view -> activity.onTemplatePicked(data));
            LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(0, -2, 1);
            if (i != 0) placement.setMarginStart(PageChrome.dp(activity, 8));
            row.addView(tile, placement);
        }
    }

    private static String label(XiaomiAddPageActivity activity, String ar, String en) {
        return PageChrome.label(activity, ar, en);
    }
}
