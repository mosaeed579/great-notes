package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

import java.util.function.IntConsumer;

final class FlexcilPanels {
    static final int TEXT = 0x7f05009c;
    static final int ACCENT = 0x7f050118;
    static final int ROW = 0x7f06056c;
    private static final int TITLE = 0x7f05019d;
    private static final int SURFACE = 0x7f05009a;
    private static final int SWITCH_THEME = 0x7f1304b9;
    private static final int ROW_BACKGROUND = 0x7f070443;
    private static final int CHEVRON = 0x7f07037c;

    private FlexcilPanels() {}

    static boolean arabic(Context context) {
        return "ar".equals(AppLanguage.locale(context).getLanguage());
    }

    static int dp(Context context, int n) {
        return Math.round(n * context.getResources().getDisplayMetrics().density);
    }

    static Activity owner(View view) {
        Context context = view.getContext();
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) return (Activity) context;
            Context base = ((ContextWrapper) context).getBaseContext();
            if (context == base) break;
            context = base;
        }
        return null;
    }

    static TextView text(Context context, CharSequence label, int size) {
        TextView view = new TextView(context);
        view.setText(label);
        view.setTextSize(size);
        view.setTextColor(context.getColor(TEXT));
        view.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        return view;
    }

    static LinearLayout column(Context context) {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    static LinearLayout row(Context context, CharSequence label, int icon, View.OnClickListener action) {
        LinearLayout item = new LinearLayout(context);
        item.setGravity(Gravity.CENTER_VERTICAL);
        item.setBaselineAligned(false);
        item.setMinimumHeight(context.getResources().getDimensionPixelSize(ROW));
        item.setPaddingRelative(dp(context, 12), 0, dp(context, 12), 0);
        item.setBackgroundResource(ROW_BACKGROUND);
        if (icon != 0) {
            ImageView image = new ImageView(context);
            image.setImageResource(icon);
            image.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            LinearLayout.LayoutParams iconSize = new LinearLayout.LayoutParams(dp(context, 24), dp(context, 24));
            iconSize.setMarginEnd(dp(context, 12));
            item.addView(image, iconSize);
        }
        TextView name = text(context, label, 14);
        item.addView(name, new LinearLayout.LayoutParams(0, -2, 1));
        ImageView arrow = new ImageView(context);
        arrow.setImageResource(CHEVRON);
        if (arabic(context)) arrow.setRotation(180);
        item.addView(arrow, new LinearLayout.LayoutParams(dp(context, 18), dp(context, 18)));
        item.setOnClickListener(action);
        return item;
    }

    static Switch toggle(Context context, String label, boolean checked) {
        Switch toggle = new Switch(new android.view.ContextThemeWrapper(context, SWITCH_THEME));
        toggle.setText(label);
        toggle.setTextSize(14);
        toggle.setTextColor(context.getColor(TEXT));
        toggle.setPaddingRelative(dp(context, 12), 0, dp(context, 12), 0);
        toggle.setMinHeight(context.getResources().getDimensionPixelSize(ROW));
        toggle.setChecked(checked);
        ControlText.applySwitch(toggle);
        return toggle;
    }

    static void choose(Activity activity, String title, String[] options, IntConsumer select, Runnable cancel) {
        LinearLayout content = column(activity);
        Dialog panel = panel(activity, title, content, null, null, cancel);
        for (int index = 0; index < options.length; index++) {
            int choice = index;
            content.addView(row(activity, options[index], 0, view -> {
                panel.dismiss();
                select.accept(choice);
            }));
        }
        show(panel, activity);
    }

    static Dialog panel(Activity activity, String title, View content, String confirm, Runnable commit, Runnable cancel) {
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout shell = column(activity);
        GradientDrawable background = new GradientDrawable();
        background.setColor(activity.getColor(SURFACE));
        background.setCornerRadius(dp(activity, 14));
        shell.setBackground(background);
        LiquidGlass.applyPanel(shell);
        shell.setClipToOutline(true);
        shell.setPadding(dp(activity, 10), dp(activity, 6), dp(activity, 10), dp(activity, 8));
        TextView heading = text(activity, title, 16);
        heading.setTextColor(activity.getColor(TITLE));
        heading.setGravity(Gravity.CENTER);
        heading.setMinHeight(dp(activity, 42));
        shell.addView(heading, new LinearLayout.LayoutParams(-1, -2));
        ScrollView scroll = new ScrollView(activity);
        scroll.addView(content, new ScrollView.LayoutParams(-1, -2));
        shell.addView(scroll, new LinearLayout.LayoutParams(-1, -2, 1));
        LinearLayout actions = new LinearLayout(activity);
        actions.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        actions.addView(action(activity, activity.getString(confirm == null && cancel == null ? android.R.string.ok : android.R.string.cancel), view -> {
            dialog.dismiss();
            if (cancel != null) cancel.run();
        }));
        if (confirm != null && commit != null) actions.addView(action(activity, confirm, view -> {
            dialog.dismiss();
            commit.run();
        }));
        shell.addView(actions, new LinearLayout.LayoutParams(-1, -2));
        dialog.setContentView(shell);
        dialog.setOnCancelListener(cancel == null ? null : d -> cancel.run());
        return dialog;
    }

    private static TextView action(Context context, String label, View.OnClickListener click) {
        TextView action = text(context, label, 14);
        action.setGravity(Gravity.CENTER);
        action.setTextColor(context.getColor(ACCENT));
        action.setPaddingRelative(dp(context, 14), 0, dp(context, 14), 0);
        action.setMinHeight(dp(context, 42));
        action.setBackgroundResource(ROW_BACKGROUND);
        action.setOnClickListener(click);
        return action;
    }

    static void show(Dialog dialog, Activity owner) {
        if (owner.isFinishing() || owner.isDestroyed()) return;
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            int available = owner.getResources().getDisplayMetrics().widthPixels - dp(owner, 30);
            window.setLayout(Math.min(dp(owner, 470), available), WindowManager.LayoutParams.WRAP_CONTENT);
        }
    }
}
