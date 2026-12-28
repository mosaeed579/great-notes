package personal;

import android.app.Activity;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import java.util.IdentityHashMap;
import java.util.Map;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

public final class AppearanceSettingsPage {
    private static final int SETTINGS_BACKGROUND = 0x7f050190;
    private static final int SETTINGS_DETAIL = 0x7f0802d6;
    private static final int SETTINGS_HEADER = 0x7f05019c;
    private static final int BACK_ICON = 0x7f070202;

    static final String TAG = "great_notes_appearance_page";

    private AppearanceSettingsPage() {}

    static void open(Activity owner, View settings, View entry) {
        if (owner.isFinishing()) return;
        ViewGroup root = owner.findViewById(android.R.id.content);
        if (root == null || root.findViewWithTag(TAG) != null) return;
        View detail = settings.findViewById(SETTINGS_DETAIL);
        if (detail != null && detail.getParent() instanceof LinearLayout
                && detail.getLayoutParams() instanceof LinearLayout.LayoutParams) {
            openDetail(owner, detail, entry);
        } else if (root instanceof FrameLayout) {
            openPanel(owner, (FrameLayout) root);
        }
    }

    private static void openDetail(Activity owner, View detail, View entry) {
        LinearLayout row = (LinearLayout) detail.getParent();
        LinearLayout page = createPage(owner, () -> dismiss(owner));
        page.setTag(TAG);
        int visibility = detail.getVisibility();
        Button previous = entry!=null && entry.getParent() instanceof ViewGroup
                ? takeSelection((ViewGroup)entry.getParent(),entry) : null;
        detail.setVisibility(View.GONE);
        highlight(entry,true);
        page.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View attached) {}
            @Override public void onViewDetachedFromWindow(View detached) {
                detail.setVisibility(visibility);
                highlight(entry,false);
                if (previous!=null && previous.getVisibility()==View.VISIBLE) highlight(previous,true);
            }
        });
        if (Build.VERSION.SDK_INT >= 33) BackCallback.install(owner, page);
        row.addView(page, row.indexOfChild(detail) + 1,
                new LinearLayout.LayoutParams((LinearLayout.LayoutParams) detail.getLayoutParams()));
    }

    // Native rows may be wrapped in RedDotLayout. The stock click handler dismisses
    // this panel first and selects its own destination after the old detail returns.
    private static Button takeSelection(ViewGroup list,View entry) {
        Button previous=null;
        for(int i=0;i<list.getChildCount();i++) {
            View child=list.getChildAt(i);
            if(child==entry) continue;
            if(child instanceof Button && child.isSelected()) {
                highlight(child,false);
                if(previous==null) previous=(Button)child;
            } else if(child instanceof ViewGroup) {
                Button nested=takeSelection((ViewGroup)child,entry);
                if(previous==null) previous=nested;
            }
        }
        return previous;
    }

    private static void highlight(View row,boolean active) {
        if(row==null) return;
        row.setSelected(active);
        if(row instanceof TextView) ((TextView)row).setTypeface(null,active ? 1 : 0);
        row.jumpDrawablesToCurrentState();
    }

    private static void openPanel(Activity owner, FrameLayout host) {
        FrameLayout layer = new FrameLayout(owner);
        layer.setTag(TAG);
        layer.setLayoutDirection(host.getLayoutDirection());
        layer.setBackgroundColor(0x40000000);
        layer.setOnClickListener(view -> dismiss(owner));
        LinearLayout page = createPage(owner, () -> dismiss(owner));
        page.setClickable(true);
        int available = host.getWidth() > 0 ? host.getWidth() : owner.getResources().getDisplayMetrics().widthPixels;
        int width = Math.min(available, PageChrome.dp(owner, 440));
        layer.addView(page, new FrameLayout.LayoutParams(width, -1, Gravity.END));
        Map<View, Integer> accessibility = new IdentityHashMap<>();
        for (int i = 0; i < host.getChildCount(); i++) {
            View child = host.getChildAt(i);
            accessibility.put(child, child.getImportantForAccessibility());
            child.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }
        layer.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View attached) {}
            @Override public void onViewDetachedFromWindow(View detached) {
                for (Map.Entry<View, Integer> original : accessibility.entrySet()) {
                    original.getKey().setImportantForAccessibility(original.getValue());
                }
            }
        });
        if (Build.VERSION.SDK_INT >= 33) BackCallback.install(owner, layer);
        host.addView(layer, new FrameLayout.LayoutParams(-1, -1));
        layer.announceForAccessibility(PageChrome.label(owner, "المظهر", "Appearance"));
    }

    public static boolean dismiss(Activity owner) {
        return dismissIn(owner.findViewById(android.R.id.content));
    }

    public static boolean dismissIn(View root) {
        if (root == null) return false;
        View page = root.findViewWithTag(TAG);
        if (page == null || !(page.getParent() instanceof ViewGroup)) return false;
        ((ViewGroup) page.getParent()).removeView(page);
        return true;
    }

    static LinearLayout createPage(Activity owner, Runnable close) {
        LinearLayout page = PageChrome.vertical(owner);
        int background = ThemeMode.surface(owner, SETTINGS_BACKGROUND);
        page.setBackgroundColor(background);
        page.setLayoutDirection(AppLanguage.direction(owner));

        LinearLayout heading = new LinearLayout(owner);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        heading.setBackgroundColor(ThemeMode.surface(owner, SETTINGS_HEADER));
        int height = PageChrome.dp(owner, 50);
        ImageButton back = PageChrome.iconButton(owner, BACK_ICON, PageChrome.label(owner, "رجوع", "Back"), close);
        if (FlexcilPanels.arabic(owner)) back.setRotation(180);
        heading.addView(back, new LinearLayout.LayoutParams(height, height));
        TextView title = PageChrome.text(owner, PageChrome.label(owner, "المظهر", "Appearance"), 16, PageChrome.INK);
        title.setTypeface(android.graphics.Typeface.DEFAULT, android.graphics.Typeface.BOLD);
        heading.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        page.addView(heading);
        page.addView(PageChrome.line(owner));

        LinearLayout body = PageChrome.vertical(owner);
        int side = PageChrome.dp(owner, 18);
        body.setPaddingRelative(side, PageChrome.dp(owner, 8), side, PageChrome.dp(owner, 18));
        body.addView(AppIconChoice.feature(owner),new LinearLayout.LayoutParams(-1,-2));
        body.addView(PageChrome.section(owner, PageChrome.label(owner, "وضع العرض", "Display mode")));
        LinearLayout themes = PageChrome.vertical(owner);
        themes.setBackground(PageChrome.frame(owner, ThemeMode.surface(owner, PageChrome.SURFACE), 0, 8));
        themes.setClipToOutline(true);
        body.addView(themes);
        Runnable saveTheme = ThemeMode.addControls(owner, themes, body);

        body.addView(PageChrome.line(owner));
        body.addView(PageChrome.section(owner, PageChrome.label(owner, "تأثير الزجاج", "Glass appearance")));
        Runnable saveGlass = LiquidGlass.addControls(owner, body);

        ScrollView scroll = new ScrollView(owner);
        scroll.setId(0x7f0805f4);
        scroll.setFillViewport(true);
        scroll.setClipToPadding(false);
        FrameLayout centered = new FrameLayout(owner) {
            @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) {
                super.onSizeChanged(w, h, oldW, oldH);
                FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) body.getLayoutParams();
                int width = Math.min(w, PageChrome.dp(owner, 620));
                if (params.width != width) {
                    params.width = width;
                    body.setLayoutParams(params);
                }
            }
        };
        centered.addView(body, new FrameLayout.LayoutParams(-1, -2, Gravity.TOP | Gravity.CENTER_HORIZONTAL));
        scroll.addView(centered, new ScrollView.LayoutParams(-1, -2));
        page.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));

        page.addView(PageChrome.line(owner));
        TextView save = PageChrome.action(owner, PageChrome.label(owner, "تطبيق", "Apply"), true, () -> {
            saveGlass.run();
            saveTheme.run();
            Toast.makeText(owner, PageChrome.label(owner, "تم حفظ المظهر.", "Appearance saved."), Toast.LENGTH_SHORT).show();
        });
        page.addView(PageChrome.actions(owner, save));
        return page;
    }

    @android.annotation.TargetApi(33)
    private static final class BackCallback implements View.OnAttachStateChangeListener {
        private final OnBackInvokedDispatcher dispatcher;
        private final OnBackInvokedCallback callback;

        private BackCallback(Activity owner) {
            dispatcher = owner.getOnBackInvokedDispatcher();
            callback = () -> dismiss(owner);
        }

        static void install(Activity owner, View page) {
            page.addOnAttachStateChangeListener(new BackCallback(owner));
        }

        @Override public void onViewAttachedToWindow(View view) {
            dispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_OVERLAY, callback);
        }

        @Override public void onViewDetachedFromWindow(View view) {
            dispatcher.unregisterOnBackInvokedCallback(callback);
        }
    }
}
