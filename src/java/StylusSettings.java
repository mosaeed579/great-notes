package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

import com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper;

public final class StylusSettings {
    private static final int BACK = 0x7f070202;
    private static final int MIN_HOLD_DELAY_MS = 200;
    private static final int[] HOLD_DELAYS_MS = {350, 480, 650, 900};

    public static void open(View anchor) {
        Activity activity = FlexcilPanels.owner(anchor);
        if (activity == null) activity = XiaomiPenHelper.getEditorActivity();
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout shell = content(activity, dialog::dismiss);
        shell.setFitsSystemWindows(false);
        shell.setBackgroundResource(PageChrome.FRAME);
        LiquidGlass.applyPanel(shell);
        shell.setClipToOutline(true);
        dialog.setContentView(shell);
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            int width = activity.getResources().getDisplayMetrics().widthPixels;
            int height = activity.getResources().getDisplayMetrics().heightPixels;
            window.setLayout(Math.min(PageChrome.dp(activity, 610), width - PageChrome.dp(activity, 24)),
                    Math.min(PageChrome.dp(activity, 620), height - PageChrome.dp(activity, 30)));
        }
    }

    public static void install(Activity activity) {
        LinearLayout shell = content(activity, activity::finish);
        LiquidGlass.applyPanel(shell);
        shell.setFitsSystemWindows(true);
        activity.setContentView(shell);
    }

    private static LinearLayout content(Context context, Runnable close) {
        LinearLayout shell = PageChrome.vertical(context);
        shell.setLayoutDirection(AppLanguage.direction(context));
        shell.setBackgroundColor(context.getColor(PageChrome.SURFACE));

        LinearLayout header = new LinearLayout(context);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPaddingRelative(PageChrome.dp(context, 7), 0, PageChrome.dp(context, 16), 0);
        ImageButton back = PageChrome.iconButton(context, BACK, label(context, "رجوع", "Back"), close);
        if (FlexcilPanels.arabic(context)) back.setRotation(180);
        int size = PageChrome.dp(context, 48);
        header.addView(back, new LinearLayout.LayoutParams(size, size));
        TextView title = PageChrome.text(context, label(context, "إعدادات القلم", "Stylus settings"), 18, PageChrome.INK);
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        header.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        shell.addView(header);
        shell.addView(PageChrome.line(context));

        FrameLayout center = new FrameLayout(context);
        LinearLayout body = PageChrome.vertical(context);
        int inset = PageChrome.dp(context, 18);
        body.setPaddingRelative(inset, PageChrome.dp(context, 8), inset, inset);
        center.addView(body, new FrameLayout.LayoutParams(-1, -2, Gravity.TOP | Gravity.CENTER_HORIZONTAL));
        ScrollView scroll = PageChrome.scroll(context, center);
        shell.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));

        LinearLayout tip = section(body, label(context, "سن القلم", "Stylus tip"), null);
        Switch eraser = FlexcilPanels.toggle(context, label(context, "المسح بالضغط المطوّل على الشاشة", "Hold the tip on the screen to erase"), false);
        eraser.setTag("xiaomi_longpress_switch");
        tintSwitch(context, eraser);
        tip.addView(eraser, new LinearLayout.LayoutParams(-1, -2));
        picker(tip, shell, 0, "xiaomi_hold_delay_val", "مدة الضغط المطوّل", "Hold delay");

        HonorPen.settings(section(body, label(context, "قلم هونر", "HONOR pen"), null));
        LinearLayout buttons = section(body, label(context, "أزرار القلم", "Stylus buttons"),
                "Xiaomi / Vivo / OPPO / Samsung / Lenovo");
        picker(buttons, shell, 1, "xiaomi_btn1_btn", "الزر الأول · ضغطة واحدة", "Primary button · Single press");
        picker(buttons, shell, 2, "xiaomi_btn2_btn", "الزر الثاني · ضغطة واحدة", "Secondary button · Single press");
        picker(buttons, shell, 3, "xiaomi_doubleclick_val", "ضغطة مزدوجة", "Double press");
        picker(buttons, shell, 4, "xiaomi_btnhold_val", "ضغط مطوّل على الزر", "Press and hold");
        LinearLayout gestures = section(body, label(context, "إيماءات القلم", "Stylus gestures"),
                "Xiaomi Focus Pen Pro / Lenovo Stylus Pro");
        picker(gestures, shell, 5, "xiaomi_squeeze_val", "الضغط على جسم القلم", "Squeeze");

        XiaomiPenHelper.attachSettings(shell);
        return shell;
    }

    private static LinearLayout section(LinearLayout body, String title, String subtitle) {
        Context context = body.getContext();
        body.addView(PageChrome.section(context, title));
        if (subtitle != null) {
            TextView info = PageChrome.text(context, subtitle, 12, PageChrome.DIMMED_TEXT);
            info.setTextDirection(View.TEXT_DIRECTION_LTR);
            info.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
            info.setPaddingRelative(0, 0, 0, PageChrome.dp(context, 8));
            body.addView(info);
        }
        LinearLayout group = PageChrome.vertical(context);
        group.setBackground(LiquidGlass.stylusSectionBackground(context));
        group.setClipToOutline(true);
        LinearLayout.LayoutParams placement = new LinearLayout.LayoutParams(-1, -2);
        placement.bottomMargin = PageChrome.dp(context, 8);
        body.addView(group, placement);
        return group;
    }

    static TextView picker(LinearLayout group, View root, int id, String tag, String ar, String en) {
        Context context = group.getContext();
        if (group.getChildCount() > 0) group.addView(PageChrome.line(context));
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(PageChrome.dp(context, 52));
        row.setPaddingRelative(PageChrome.dp(context, 12), PageChrome.dp(context, 7), PageChrome.dp(context, 8), PageChrome.dp(context, 7));
        row.setBackgroundResource(PageChrome.PRESS);
        TextView name = PageChrome.text(context, label(context, ar, en), 14, PageChrome.INK);
        row.addView(name, new LinearLayout.LayoutParams(0, -2, 3));
        TextView current = PageChrome.text(context, "", 13, PageChrome.DIMMED_TEXT);
        current.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        current.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_END);
        current.setTag(tag);
        current.setPaddingRelative(PageChrome.dp(context, 8), 0, 0, 0);
        row.addView(current, new LinearLayout.LayoutParams(0, -2, 2));
        ImageView arrow = new ImageView(context);
        arrow.setImageResource(PageChrome.CHEVRON);
        if (FlexcilPanels.arabic(context)) arrow.setRotation(180);
        row.addView(arrow, new LinearLayout.LayoutParams(PageChrome.dp(context, 22), PageChrome.dp(context, 22)));
        if (id>=0) row.setOnClickListener(new XiaomiPenHelper.ButtonClickListener(root, id));
        group.addView(row);
        return current;
    }

    private static void tintSwitch(Context context, Switch control) {
        int[][] states = {{android.R.attr.state_checked}, {}};
        int accent = context.getColor(PageChrome.ACCENT);
        int line = PageChrome.mix(context.getColor(PageChrome.SURFACE), context.getColor(PageChrome.INK), .54f);
        control.setThumbTintList(new ColorStateList(states, new int[]{accent, line}));
        control.setTrackTintList(new ColorStateList(states, new int[]{
                PageChrome.mix(context.getColor(PageChrome.SURFACE), accent, .45f),
                PageChrome.mix(context.getColor(PageChrome.SURFACE), context.getColor(PageChrome.INK), .28f)}));
    }

    public static void choose(View from, String title, String[] options, int selected, DialogInterface.OnClickListener listener) {
        Activity owner = FlexcilPanels.owner(from);
        if (owner == null) owner = XiaomiPenHelper.getEditorActivity();
        if (owner == null || owner.isFinishing()) return;
        Context context = from.getContext();
        Dialog dialog = new Dialog(owner);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout shell = PageChrome.vertical(context);
        shell.setLayoutDirection(AppLanguage.direction(context));
        shell.setBackgroundResource(PageChrome.FRAME);
        LiquidGlass.applyPanel(shell);
        shell.setClipToOutline(true);
        shell.addView(PageChrome.header(context, title, dialog::dismiss));
        shell.addView(PageChrome.line(context));
        LinearLayout list = PageChrome.vertical(context);
        int inset = PageChrome.dp(context, 13);
        list.setPaddingRelative(inset, PageChrome.dp(context, 6), inset, PageChrome.dp(context, 6));
        for (int i = 0; i < options.length; i++) {
            int choice = i;
            TextView option = PageChrome.action(context, options[i], i == selected, () -> listener.onClick(dialog, choice));
            option.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            if (i == selected) option.setBackground(PageChrome.selectable(context, true, 5));
            list.addView(option, new LinearLayout.LayoutParams(-1, -2));
        }
        shell.addView(PageChrome.scroll(context, list), new LinearLayout.LayoutParams(-1, -2, 1));
        dialog.setContentView(shell);
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            window.setLayout(Math.min(PageChrome.dp(context, 440), context.getResources().getDisplayMetrics().widthPixels - 2 * inset), -2);
        }
    }

    public static int sanitizeAction(int action, int max) {
        if (action < 0 || action > max) return 0;
        boolean removed = max == 4 ? action == 3 : action == 1 || action == 2 || action == 10;
        return removed ? 0 : action;
    }

    public static void chooseAction(View anchor, String title, String[] labels, int value,
                                    DialogInterface.OnClickListener listener) {
        int max = labels.length - 1;
        int allowed = 1;
        for (int action = 1; action <= max; action++) {
            if (sanitizeAction(action, max) != 0) allowed++;
        }
        int[] actions = new int[allowed];
        String[] choices = new String[allowed];
        choices[0] = labels[0];
        int selected = 0;
        int row = 1;
        for (int action = 1; action <= max; action++) {
            if (sanitizeAction(action, max) == 0) continue;
            actions[row] = action;
            choices[row] = labels[action];
            if (action == value) selected = row;
            row++;
        }
        choose(anchor, title, choices, selected, (dialog, choice) -> listener.onClick(dialog, actions[choice]));
    }

    public static String formatHoldDelay(Context context, int milliseconds) {
        return String.format(AppLanguage.locale(context), PageChrome.label(context, "%d مللي ثانية", "%d ms"), milliseconds);
    }

    public static void chooseHoldDelay(View anchor) {
        Context context = anchor.getContext();
        int current = XiaomiPenHelper.getHoldDelayMs(context);
        int custom = HOLD_DELAYS_MS.length;
        int selected = custom;
        String[] options = new String[custom + 1];
        for (int i = 0; i < custom; i++) {
            int delay = HOLD_DELAYS_MS[i];
            options[i] = formatHoldDelay(context, delay);
            if (delay == current) selected = i;
        }
        options[custom] = label(context, "مدة مخصّصة", "Custom…");
        if (selected == custom) options[custom] += " · " + formatHoldDelay(context, current);
        choose(anchor, label(context, "مدة الضغط المطوّل", "Hold delay"), options, selected,
                (dialog, choice) -> {
                    dialog.dismiss();
                    if (choice == custom) {
                        openCustomHoldDelay(anchor, current);
                    } else {
                        XiaomiPenHelper.setHoldDelayMs(context, HOLD_DELAYS_MS[choice]);
                    }
                });
    }

    private static void openCustomHoldDelay(View anchor, int current) {
        Activity owner = FlexcilPanels.owner(anchor);
        if (owner == null) owner = XiaomiPenHelper.getEditorActivity();
        if (owner == null || owner.isFinishing() || owner.isDestroyed()) return;
        Context context = anchor.getContext();
        LinearLayout content = PageChrome.vertical(context);
        int inset = PageChrome.dp(context, 16);
        content.setPaddingRelative(inset, PageChrome.dp(context, 12), inset, PageChrome.dp(context, 6));
        content.addView(PageChrome.section(context, label(context, "المدة بالملي ثانية", "Milliseconds")));

        EditText input = new EditText(context);
        input.setTag("great_notes_hold_delay_input");
        input.setContentDescription(label(context, "المدة بالملي ثانية", "Milliseconds"));
        input.setTextColor(context.getColor(PageChrome.INK));
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setSingleLine();
        input.setImeOptions(EditorInfo.IME_ACTION_DONE);
        input.setText(Integer.toString(current));
        input.setTextDirection(View.TEXT_DIRECTION_LTR);
        input.setPaddingRelative(inset, 0, inset, 0);
        input.setBackground(PageChrome.frame(context, context.getColor(PageChrome.SURFACE),
                context.getColor(PageChrome.LINE), 8));
        content.addView(input, new LinearLayout.LayoutParams(-1, PageChrome.dp(context, 48)));

        Dialog dialog = PageChrome.modal(owner, label(context, "مدة ضغط مخصّصة", "Custom hold delay"),
                content, 400, null, null);
        Runnable save = () -> {
            int delay = 0;
            try {
                delay = Integer.parseInt(input.getText().toString().trim());
            } catch (NumberFormatException ignored) {
                // Keep the editor open so the user can correct the value.
            }
            if (delay < MIN_HOLD_DELAY_MS) {
                input.setError(label(context, "اكتب مدة صحيحة تبدأ من 200 ملي ثانية.",
                        "Enter a valid duration of at least 200 ms."));
                return;
            }
            XiaomiPenHelper.setHoldDelayMs(context, delay);
            dialog.dismiss();
        };
        input.setOnEditorActionListener((field, action, event) -> {
            if (action != EditorInfo.IME_ACTION_DONE) return false;
            save.run();
            return true;
        });
        TextView cancel = PageChrome.action(context, label(context, "إلغاء", "Cancel"), false, dialog::dismiss);
        TextView apply = PageChrome.action(context, label(context, "حفظ", "Save"), true, save);
        content.addView(PageChrome.actions(context, cancel, apply));

        Window window = dialog.getWindow();
        if (window != null) {
            window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                    | WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE);
        }
        input.requestFocus();
        input.selectAll();
    }

    private static String label(Context context, String ar, String en) {
        return PageChrome.label(context, ar, en);
    }
}
