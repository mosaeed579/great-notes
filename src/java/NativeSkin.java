package personal;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.TextView;

public final class NativeSkin {
    static final int SURFACE = 0x7f05009a;
    static final int SECONDARY_SURFACE = 0x7f05009b;
    private static final int TITLE = 0x7f05019d;

    public static void styleActivity(Activity activity, boolean popup) {
        View content = activity.findViewById(android.R.id.content);
        if (content == null) return;
        View card = content.findViewWithTag("xiaomi_dialog_card");
        if (card != null) card.setBackground(surface(activity, SURFACE, 14));
        else if (!popup) content.setBackgroundColor(activity.getColor(SURFACE));
        apply(content, activity);
    }

    private static void apply(View view, Context context) {
        Object value = view.getTag();
        String tag = value instanceof String ? (String) value : "";
        if (view instanceof TextView) {
            TextView text = (TextView) view;
            boolean action = tag.endsWith("confirm") || tag.endsWith("apply") || tag.endsWith("save");
            boolean title = tag.endsWith("title");
            text.setTextColor(context.getColor(action ? FlexcilPanels.ACCENT : title ? TITLE : FlexcilPanels.TEXT));
            if (text instanceof CompoundButton) {
                int[][] states = {{android.R.attr.state_checked}, {}};
                int[] colors = {context.getColor(FlexcilPanels.ACCENT), context.getColor(FlexcilPanels.TEXT)};
                ((CompoundButton) text).setButtonTintList(new ColorStateList(states, colors));
            }
        }
        if (tag.equals("xiaomi_position_bar") || tag.equals("xiaomi_pill_bar")) view.setBackground(surface(context, SECONDARY_SURFACE, 10));
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) apply(group.getChildAt(i), context);
        }
    }

    static GradientDrawable surface(Context context, int color, int radius) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(context.getColor(color) | 0xff000000);
        shape.setCornerRadius(FlexcilPanels.dp(context, radius));
        return shape;
    }

}
