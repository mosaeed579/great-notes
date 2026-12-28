package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

final class PageChrome {
    static final int SURFACE = 0x7f05009a;
    static final int INK = 0x7f05009c;
    static final int LINE = 0x7f05009e;
    static final int ACCENT = 0x7f050118;
    static final int DIMMED_TEXT = 0x7f05009d;
    static final int PREVIEW_SURFACE = 0x7f05013c;
    static final int CLOSE = 0x7f0703a5;
    static final int CHECK = 0x7f070224;
    static final int CHEVRON = 0x7f07037c;
    static final int FRAME = 0x7f070135;
    static final int PRESS = 0x7f070443;
    static final int TOOL_BACKGROUND = 0x7f05008e;

    private PageChrome() {}

    static int dp(Context context, int value) {
        return FlexcilPanels.dp(context, value);
    }

    static String label(Context context, String ar, String en) {
        return FlexcilPanels.arabic(context) ? ar : en;
    }

    static LinearLayout vertical(Context context) {
        return FlexcilPanels.column(context);
    }

    static TextView text(Context context, CharSequence title, int size, int color) {
        TextView text = FlexcilPanels.text(context, title, size);
        text.setTextColor(color == DIMMED_TEXT ? mix(context.getColor(SURFACE), context.getColor(INK), .65f)
                : context.getColor(color));
        return text;
    }

    static TextView section(Context context, String title) {
        TextView view = text(context, title, 13, DIMMED_TEXT);
        view.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        view.setPaddingRelative(0, dp(context, 11), 0, dp(context, 7));
        return view;
    }

    static ImageButton iconButton(Context context, int icon, String title, Runnable action) {
        ImageButton button = new ImageButton(context);
        button.setImageResource(icon);
        button.setColorFilter(context.getColor(INK));
        button.setBackgroundResource(TOOL_BACKGROUND);
        button.setScaleType(ImageView.ScaleType.CENTER);
        button.setContentDescription(title);
        button.setTooltipText(title);
        button.setOnClickListener(view -> action.run());
        return button;
    }

    static LinearLayout header(Context context, String title, Runnable close) {
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPaddingRelative(dp(context, 20), 0, dp(context, 8), 0);
        TextView name = text(context, title, 17, INK);
        name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        name.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        row.addView(name, new LinearLayout.LayoutParams(0, -2, 1));
        int size = dp(context, 46);
        row.addView(iconButton(context, CLOSE, label(context, "إغلاق", "Close"), close), new LinearLayout.LayoutParams(size, size));
        row.setMinimumHeight(dp(context, 55));
        return row;
    }

    static View line(Context context) {
        View line = new View(context);
        line.setBackgroundColor(LiquidGlass.sectionDividerColor(context));
        line.setLayoutParams(new LinearLayout.LayoutParams(-1, Math.max(1, dp(context, 1))));
        return line;
    }

    static TextView action(Context context, String title, boolean primary, Runnable click) {
        TextView action = text(context, title, 14, primary ? ACCENT : INK);
        if (primary) action.setTextColor(accentText(context));
        action.setTypeface(Typeface.DEFAULT, primary ? Typeface.BOLD : Typeface.NORMAL);
        action.setMinHeight(dp(context, 46));
        action.setGravity(Gravity.CENTER);
        action.setPaddingRelative(dp(context, 16), 0, dp(context, 16), 0);
        action.setBackgroundResource(PRESS);
        action.setOnClickListener(view -> click.run());
        return action;
    }

    static LinearLayout actions(Context context, View... buttons) {
        LinearLayout footer = new LinearLayout(context);
        footer.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        footer.setPaddingRelative(dp(context, 8), dp(context, 4), dp(context, 8), dp(context, 4));
        for (View button : buttons) footer.addView(button, new LinearLayout.LayoutParams(-2, -2));
        return footer;
    }

    static LinearLayout menuRow(Context context, int icon, String title, boolean next, Runnable action) {
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setBackgroundResource(PRESS);
        row.setMinimumHeight(Math.max(dp(context, 46), context.getResources().getDimensionPixelSize(0x7f06042b)));
        row.setPaddingRelative(dp(context, 6), 0, dp(context, 4), 0);
        ImageView image = new ImageView(context);
        image.setImageResource(icon);
        image.setColorFilter(context.getColor(INK));
        image.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        row.addView(image, new LinearLayout.LayoutParams(dp(context, 22), dp(context, 22)));
        TextView label = text(context, title, 14, INK);
        LinearLayout.LayoutParams labelSize = new LinearLayout.LayoutParams(0, -2, 1);
        labelSize.setMarginStart(dp(context, 13));
        row.addView(label, labelSize);
        if (next) {
            ImageView arrow = new ImageView(context);
            arrow.setImageResource(CHEVRON);
            if (FlexcilPanels.arabic(context)) arrow.setRotation(180f);
            arrow.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            row.addView(arrow, new LinearLayout.LayoutParams(dp(context, 18), dp(context, 18)));
        }
        if (action != null) row.setOnClickListener(view -> action.run());
        return row;
    }

    static GradientDrawable frame(Context context, int fill, int stroke, int rounding) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(fill);
        if (stroke != Color.TRANSPARENT) shape.setStroke(Math.max(1, dp(context, 1)), stroke);
        shape.setCornerRadius(dp(context, rounding));
        return shape;
    }

    static RippleDrawable selectable(Context context, boolean selected, int rounding) {
        int accent = context.getColor(ACCENT);
        int stroke = selected ? accent : context.getColor(LINE);
        int fill = selected ? mix(context.getColor(SURFACE), accent, 0.09f) : context.getColor(SURFACE);
        return new RippleDrawable(ColorStateList.valueOf((accent & 0xffffff) | 0x26000000), frame(context, fill, stroke, rounding), null);
    }

    static int accentText(Context context) {
        int accent = context.getColor(ACCENT);
        int base = context.getColor(SURFACE);
        return Color.luminance(base) > .5 ? mix(accent, context.getColor(INK), .29f) : accent;
    }

    static int mix(int bg, int fg, float fraction) {
        return Color.rgb(Math.round(Color.red(bg) + (Color.red(fg) - Color.red(bg)) * fraction),
                Math.round(Color.green(bg) + (Color.green(fg) - Color.green(bg)) * fraction),
                Math.round(Color.blue(bg) + (Color.blue(fg) - Color.blue(bg)) * fraction));
    }

    static ScrollView scroll(Context context, View content) {
        ScrollView scroll = new ScrollView(context);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setClipToPadding(false);
        scroll.addView(content, new ScrollView.LayoutParams(-1, -2));
        return scroll;
    }

    static Dialog modal(Activity activity, String title, View content, int width, String confirm, Runnable apply) {
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout shell = vertical(activity);
        shell.setLayoutDirection(AppLanguage.direction(activity));
        if (ThemeMode.current(activity) == ThemeMode.AMOLED) {
            shell.setBackground(frame(activity, Color.BLACK, Color.TRANSPARENT, 12));
        } else {
            shell.setBackgroundResource(FRAME);
        }
        LiquidGlass.applyPanel(shell);
        shell.setClipToOutline(true);
        shell.addView(header(activity, title, dialog::dismiss), new LinearLayout.LayoutParams(-1, -2));
        shell.addView(line(activity));
        DisplayMetrics display = activity.getResources().getDisplayMetrics();
        int reserve = dp(activity, confirm != null ? 122 : 66);
        int maxHeight = Math.max(dp(activity, 90), Math.min(dp(activity, 620), display.heightPixels - dp(activity, 74)) - reserve);
        ScrollView panelBody = new ScrollView(activity) {
            @Override protected void onMeasure(int widthSpec, int heightSpec) {
                int measureHeight = View.MeasureSpec.getMode(heightSpec) == View.MeasureSpec.UNSPECIFIED
                        ? maxHeight : Math.min(maxHeight, View.MeasureSpec.getSize(heightSpec));
                super.onMeasure(widthSpec, View.MeasureSpec.makeMeasureSpec(measureHeight, View.MeasureSpec.AT_MOST));
            }
        };
        panelBody.setVerticalScrollBarEnabled(false);
        panelBody.addView(content, new ScrollView.LayoutParams(-1, -2));
        shell.addView(panelBody, new LinearLayout.LayoutParams(-1, -2));
        if (confirm != null && apply != null) {
            shell.addView(line(activity));
            TextView cancel = action(activity, label(activity, "إلغاء", "Cancel"), false, dialog::dismiss);
            TextView done = action(activity, confirm, true, () -> { dialog.dismiss(); apply.run(); });
            shell.addView(actions(activity, cancel, done));
        }
        dialog.setContentView(shell);
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            window.setDimAmount(.38f);
            window.setLayout(Math.min(dp(activity, width), display.widthPixels - dp(activity, 28)), ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        return dialog;
    }

    static void detach(View view) {
        if (view.getParent() instanceof ViewGroup) ((ViewGroup) view.getParent()).removeView(view);
    }
}
