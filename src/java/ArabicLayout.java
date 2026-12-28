package personal;

import android.app.Activity;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;

public final class ArabicLayout {
    private ArabicLayout() {}
    // The PDF engine, dock, split panes and library drawer measure from physical edges.
    // Only fix the content host. Windows, dialogs and text input retain their locale.
    public static void workspace(Activity activity) {
        View host = activity.findViewById(android.R.id.content);
        if (host!=null) {
            host.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
            host.setTextDirection(View.TEXT_DIRECTION_FIRST_STRONG);
        }
    }

    static void menu(View anchor) {
        if (anchor == null || !(anchor.getParent() instanceof LinearLayout)) return;
        ViewGroup list = (ViewGroup) anchor.getParent();
        list.setLayoutDirection(AppLanguage.direction(anchor.getContext()));
        if (FlexcilPanels.arabic(anchor.getContext())) menuButtons(list);
    }

    private static void menuButtons(ViewGroup group) {
        for (int i=0;i<group.getChildCount();i++) {
            View child=group.getChildAt(i);
            if (child instanceof Button) {
                Button item=(Button)child;
                item.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                item.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
                int side=PageChrome.dp(group.getContext(),16);
                item.setPaddingRelative(side,item.getPaddingTop(),side,item.getPaddingBottom());
                item.setSingleLine(false);
                item.setMaxLines(2);
                item.setAutoSizeTextTypeUniformWithConfiguration(11,Math.max(13,Math.round(item.getTextSize()/item.getResources().getDisplayMetrics().scaledDensity)),1,android.util.TypedValue.COMPLEX_UNIT_SP);
            } else if (child instanceof ViewGroup) menuButtons((ViewGroup)child);
        }
    }

    public static void settings(View root) {
        root.setLayoutDirection(AppLanguage.direction(root.getContext()));
        if (FlexcilPanels.arabic(root.getContext()) && root instanceof ViewGroup) fit((ViewGroup) root);
    }

    private static void fit(ViewGroup group) {
        if (group instanceof RelativeLayout && group.getChildCount()==2
                && group.getChildAt(0) instanceof TextView && group.getChildAt(1) instanceof LinearLayout) {
            TextView label=(TextView)group.getChildAt(0);
            View controls=group.getChildAt(1);
            RelativeLayout.LayoutParams end=(RelativeLayout.LayoutParams)controls.getLayoutParams();
            if (end.getRule(RelativeLayout.ALIGN_PARENT_END)!=0 ||
                    end.getRule(RelativeLayout.ALIGN_PARENT_LEFT)!=0 ||
                    end.getRule(RelativeLayout.ALIGN_PARENT_RIGHT)!=0) {
                end.removeRule(RelativeLayout.ALIGN_PARENT_END);
                end.removeRule(RelativeLayout.ALIGN_PARENT_RIGHT);
                end.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
                if (controls.getId()==View.NO_ID) controls.setId(View.generateViewId());
                RelativeLayout.LayoutParams start=(RelativeLayout.LayoutParams)label.getLayoutParams();
                start.removeRule(RelativeLayout.ALIGN_PARENT_START);
                start.removeRule(RelativeLayout.ALIGN_PARENT_LEFT);
                start.addRule(RelativeLayout.ALIGN_PARENT_RIGHT);
                start.addRule(RelativeLayout.RIGHT_OF,controls.getId());
                start.leftMargin=PageChrome.dp(group.getContext(),6);
                controls.setLayoutParams(end);
                label.setLayoutParams(start);
                label.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                label.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
                label.setSingleLine(false);
                label.setMaxLines(2);
                label.setAutoSizeTextTypeUniformWithConfiguration(10,Math.max(12,Math.round(label.getTextSize()/label.getResources().getDisplayMetrics().scaledDensity)),1,android.util.TypedValue.COMPLEX_UNIT_SP);
                // Keep the sequence of orientation icons in the same order as their handlers.
                controls.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
            }
        }
        for (int i=0;i<group.getChildCount();i++) {
            View child=group.getChildAt(i);
            if (child instanceof ViewGroup) fit((ViewGroup)child);
        }
    }
}
