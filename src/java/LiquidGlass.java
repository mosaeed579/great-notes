package personal;

import android.app.Activity;
import com.flexcil.flexcilnote.writingView.WritingFragment;
import com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.widget.FrameLayout;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.Switch;
import android.widget.TextView;
import java.lang.ref.WeakReference;

public final class LiquidGlass {
    static final String STRENGTH = "glass_intensity";
    private static final String ENABLED = "glass_enabled";
    private static final String FROSTED = "glass_frosted";
    private static final String LIBRARY = "glass_library";
    private static final String EDITOR = "glass_editor";
    private static final String PANELS = "glass_panels";
    private static final int DEFAULT_STRENGTH = 56;
    private static final int LIBRARY_ROOT = 0x7f0803f9;
    private static final int LIBRARY_ACTIONS = 0x7f0802da;
    private static final int LIBRARY_SIDEBAR = 0x7f0808de;
    private static final int DOCUMENT_TABS = 0x7f0806e9;
    private static final int WRITING_TOOLBAR = 0x7f080780;
    private static final int WRITING_TOOLBAR_COLOR = 0x7f050092;
    private static final int PENS_AT_TOP = 0x7f080733;
    private static final int COMPACT_PENS = 0x7f080634;
    private static final int OPEN_PAGE_TOOLS = 0x7f080730;
    private static final int[] COMPACT_BUTTONS = {0x7f080727, 0x7f08073e, 0x7f08071e,
            0x7f080724, 0x7f080728, 0x7f080729, 0x7f080633};
    private static final int PAGE_NAV_BACKGROUND = 0x7f050111;
    private static final int PAGE_NAV_FILES = 0x7f080438;
    private static final int PAGE_NAV_SIDE = 0x7f08077c;
    private static final int PAGE_NAV_SIDE_CONTENT = 0x7f080621;
    private static final int PEN_SEPARATOR = 0x7f080731;
    private static final int ORIGINAL_SEPARATOR = 0x7f0805ec;
    private static final int DOTTED_SEPARATOR = 0x7f0700ed;
    private static final int[] SEPARATOR_COLORS = {0x7f05018c, 0x7f05018d, 0x7f05018e};
    private static final int PEN_TYPE_BAR = 0x7f0804c3;
    private static final int MAIN_BALLOON = 0x7f0801b6;
    private static final int NESTED_BALLOON = 0x7f0801b9;
    private static final int[] SELECTION_MENUS = {0x7f0804f7, 0x7f080506, 0x7f0804a0, 0x7f080445};
    private static final int POPUP_NOTE_HEADER = 0x7f08051e;
    static final int PEN_SURFACE_TAG = 0x7f080302;
    private static final int GROUP_FILL_TAG = 0x7f0805aa;
    private static final int EDITOR_SURFACE = 0x7f0500e5;
    private static final int LIBRARY_SURFACE = 0x7f05006b;
    private static WeakReference<View> lastLibrary = new WeakReference<>(null);
    private static WeakReference<View> lastEditor = new WeakReference<>(null);
    private static WeakReference<View> lastPens = new WeakReference<>(null);
    private static WeakReference<View> lastPageNavigation = new WeakReference<>(null);

    private LiquidGlass() {}

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("personal_toolbar", Context.MODE_PRIVATE);
    }

    static String title(Context context) {
        return PageChrome.label(context, "مظهر الزجاج", "Glass appearance");
    }

    static void watchLibrary(Activity activity) {
        View decor = activity.getWindow().getDecorView();
        decor.post(() -> {
            View library = activity.findViewById(LIBRARY_ROOT);
            if (library == null || activity.isDestroyed() || activity.isFinishing()) return;
            lastLibrary = new WeakReference<>(decor);
            applyLibrary(decor);
        });
    }

    static void applyLibrary(View library) {
        if (library == null) return;
        SharedPreferences settings = prefs(library.getContext());
        boolean enabled = enabledFor(settings, LIBRARY);
        boolean frosted = settings.getBoolean(FROSTED, false);
        int amount = strength(settings);
        replaceBand(library.findViewById(LIBRARY_ACTIONS), enabled, frosted, amount, LIBRARY_SURFACE, false);
        replacePanel(library.findViewById(LIBRARY_SIDEBAR), enabled, frosted, amount, 0, LIBRARY_SURFACE);
    }

    static void applyPanel(View panel) {
        SharedPreferences settings = prefs(panel.getContext());
        replacePanel(panel, enabledFor(settings, PANELS), settings.getBoolean(FROSTED, false),
                strength(settings), 12, PageChrome.SURFACE);
    }

    static Drawable stylusSectionBackground(Context context) {
        if (!enabledFor(prefs(context), PANELS)) {
            return PageChrome.frame(context, context.getColor(PageChrome.SURFACE), context.getColor(PageChrome.LINE), 6);
        }
        int fill = context.getColor(PageChrome.INK) & 0x00ffffff;
        return PageChrome.frame(context, fill | 0x0b000000, Color.TRANSPARENT, 6);
    }

    public static void scheduleNativePopup(ViewGroup panel) {
        int id = panel.getId();
        if ((id != MAIN_BALLOON && id != NESTED_BALLOON) || panel.getChildCount() == 0) return;
        // Some tools replace the wrapper's native background during the open animation.
        panel.post(() -> applyNativePopup(panel));
    }

    static void applyNativePopup(ViewGroup panel) {
        SharedPreferences settings = prefs(panel.getContext());
        boolean enabled = enabledFor(settings, PANELS);
        replacePanel(panel, enabled, settings.getBoolean(FROSTED, false), strength(settings), 8, PageChrome.SURFACE);
        suppressGroupFill(panel.findViewById(PEN_TYPE_BAR), enabled);
        applyDividers(panel, enabled);
    }

    public static void schedulePageNavigation(View navigation) {
        navigation.post(() -> {
            if (navigation.isAttachedToWindow()) applyPageNavigation(navigation);
        });
    }

    static void applyPageNavigation(View navigation) {
        if (navigation == null) return;
        lastPageNavigation = new WeakReference<>(navigation);
        SharedPreferences settings = prefs(navigation.getContext());
        boolean enabled = enabledFor(settings, PANELS);
        replacePanel(navigation, enabled, settings.getBoolean(FROSTED, false), strength(settings), 0,
                PAGE_NAV_BACKGROUND);
        suppressGroupFill(navigation.findViewById(PAGE_NAV_FILES), enabled);
        applyDividers(navigation, enabled);
    }

    static int sectionDividerColor(Context context) {
        return enabledFor(prefs(context), PANELS) ? glassDividerColor(context) : context.getColor(PageChrome.LINE);
    }

    static int glassDividerColor(Context context) {
        int mode = context.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        return mode == Configuration.UI_MODE_NIGHT_YES ? 0x3bffffff : 0x260d1726;
    }

    static void applyDividers(View view, boolean enabled) {
        if (view == null) return;
        if (view instanceof ViewGroup) {
            ViewGroup parent = (ViewGroup) view;
            for (int i = 0; i < parent.getChildCount(); i++) applyDividers(parent.getChildAt(i), enabled);
            return;
        }
        Object stored = view.getTag(ORIGINAL_SEPARATOR);
        if (!enabled) {
            if (stored instanceof Drawable) {
                setBackground(view, (Drawable) stored);
                view.setTag(ORIGINAL_SEPARATOR, null);
            }
            return;
        }
        Drawable original = view.getBackground();
        if (stored != null || original == null || view.getClass() != View.class) return;
        Context context = view.getContext();
        int id = view.getId();
        Drawable.ConstantState state = original.getConstantState();
        boolean dotted = id == PEN_SEPARATOR || (state != null
                && context.getDrawable(DOTTED_SEPARATOR).getConstantState() == state);
        boolean solid = id == ORIGINAL_SEPARATOR;
        if (original instanceof ColorDrawable) {
            int color = ((ColorDrawable) original).getColor();
            for (int resource : SEPARATOR_COLORS) solid |= color == context.getColor(resource);
        }
        if (!dotted && !solid) return;
        int tint = glassDividerColor(context);
        Drawable rule = new ColorDrawable(tint);
        if (dotted && state != null) {
            rule = state.newDrawable(context.getResources(), context.getTheme()).mutate();
            rule.setTint(tint);
        }
        view.setTag(ORIGINAL_SEPARATOR, original);
        setBackground(view, rule);
    }

    private static void applySidebarFills(ViewGroup parent, boolean enabled) {
        Context context = parent.getContext();
        for (int i = 0; i < parent.getChildCount(); i++) {
            View item = parent.getChildAt(i);
            if (!(item instanceof ViewGroup)) continue;
            Drawable background = item.getBackground();
            boolean neutral = false;
            if (background instanceof ColorDrawable) {
                int color = ((ColorDrawable) background).getColor();
                neutral = color == context.getColor(0x7f05021b) || color == context.getColor(0x7f05022d)
                        || color == context.getColor(0x7f05022f);
            }
            if (neutral || item.getTag(GROUP_FILL_TAG) instanceof Drawable) suppressGroupFill(item, enabled);
            applySidebarFills((ViewGroup) item, enabled);
        }
    }

    static void applyDocumentChrome(View root) {
        SharedPreferences settings = prefs(root.getContext());
        boolean enabled = enabledFor(settings, EDITOR);
        int amount = strength(settings);
        boolean frosted = settings.getBoolean(FROSTED, false);
        replaceToolbarSurface(root.findViewById(POPUP_NOTE_HEADER), enabled, frosted, amount, 0, EDITOR_SURFACE);
        boolean panels = enabledFor(settings, PANELS);
        View sidebar = root.findViewById(PAGE_NAV_SIDE);
        replacePanel(sidebar, panels, frosted, amount, 0, LIBRARY_SURFACE);
        if (sidebar != null) {
            suppressGroupFill(sidebar.findViewById(PAGE_NAV_SIDE_CONTENT), panels);
            if (sidebar instanceof ViewGroup) applySidebarFills((ViewGroup) sidebar, panels);
            applyDividers(sidebar, panels);
        }
        View pageNumber = root.findViewById(0x7f0804f9);
        if (pageNumber != null && pageNumber.getParent() instanceof View) {
            replacePanel((View) pageNumber.getParent(), panels, frosted, amount, 12, PageChrome.SURFACE);
        }
        for (int id : SELECTION_MENUS) {
            replacePanel(root.findViewById(id), panels, frosted, amount, 8, PageChrome.SURFACE);
        }
    }

    static void applyEditor(View toolbar, boolean compact) {
        if (toolbar == null) return;
        if (lastEditor.get() != toolbar) lastEditor = new WeakReference<>(toolbar);
        SharedPreferences settings = prefs(toolbar.getContext());
        boolean enabled = enabledFor(settings, EDITOR);
        boolean frosted = settings.getBoolean(FROSTED, false);
        int amount = strength(settings);
        applyDocumentChrome(toolbar.getRootView());
        View fullBar = toolbar.getId() == WRITING_TOOLBAR ? toolbar : toolbar.findViewById(0x7f08072d);
        View tabs = toolbar.findViewById(DOCUMENT_TABS);
        View group = toolbar.findViewWithTag("personal_recording_page_group");
        View pensAtTop = toolbar.findViewById(PENS_AT_TOP);
        boolean fullGlass = enabled && !compact && fullBar != null;

        replaceBand(fullBar, fullGlass, frosted, amount, EDITOR_SURFACE, false);
        if (!fullGlass) {
            suppressGroupFill(tabs, false);
            suppressGroupFill(group, false);
            suppressGroupFill(pensAtTop, false);
        }
        replaceBand(tabs, enabled && !fullGlass, frosted, amount, WRITING_TOOLBAR_COLOR, true);
        replaceToolbarSurface(group, enabled && compact, frosted, amount, 18, EDITOR_SURFACE);
        if (fullGlass) {
            suppressGroupFill(tabs, true);
            suppressGroupFill(group, true);
        }
        replaceToolbarSurface(toolbar.findViewById(0x7f080738), enabled && compact, frosted, amount, 18, EDITOR_SURFACE);
        replaceToolbarSurface(toolbar.findViewById(0x7f080739), enabled && compact, frosted, amount, 18, EDITOR_SURFACE);
        boolean compactGlass = enabled && compact;
        replaceToolbarSurface(pensAtTop, compactGlass, frosted, amount, 18, EDITOR_SURFACE);
        if (fullGlass) suppressGroupFill(pensAtTop, true);
        replaceToolbarSurface(toolbar.findViewById(COMPACT_PENS), compactGlass, frosted, amount, 18, EDITOR_SURFACE);
        replaceToolbarSurface(toolbar.findViewById(OPEN_PAGE_TOOLS), compactGlass, frosted, amount, 18, EDITOR_SURFACE);
        for (int id : COMPACT_BUTTONS) {
            View button = toolbar.findViewById(id);
            replaceToolbarSurface(button, compactGlass, frosted, amount, 22, EDITOR_SURFACE);
            if (button != null && button.getBackground() instanceof GlassSurface) {
                ((GlassSurface) button.getBackground()).setControl(true);
            }
        }
        applyDividers(toolbar, enabled);
    }

    static void applyPenBar(View toolbar) {
        if (toolbar == null) return;
        if (lastPens.get() != toolbar) lastPens = new WeakReference<>(toolbar);
        SharedPreferences settings = prefs(toolbar.getContext());
        boolean enabled = enabledFor(settings, EDITOR);
        View rail = FloatingPenDock.dockedRail(toolbar);
        boolean docked = rail != null && rail.getVisibility() == View.VISIBLE;
        View body = toolbar.findViewById(PEN_SURFACE_TAG);
        if (!enabled || docked) {
            clearPenSurface(body);
        } else if (body != null) {
            updatePenSurface(body, settings);
        }
        replaceToolbarSurface(rail, enabled && docked, settings.getBoolean(FROSTED, false),
                strength(settings), 0, EDITOR_SURFACE);
        if (body != null) {
            applyDividers(body, enabled);
            body.invalidate();
        }
    }

    public static boolean drawPenSurface(View body, Canvas canvas, RectF nativeBounds, float radius, float inset) {
        if (!(body.getParent() instanceof View)) return false;
        View toolbar = (View) body.getParent();
        SharedPreferences settings = prefs(body.getContext());
        if (!enabledFor(settings, EDITOR)) return false;
        View rail = FloatingPenDock.dockedRail(toolbar);
        if (rail != null && rail.getVisibility() == View.VISIBLE) return true;
        Object cached = body.getTag(PEN_SURFACE_TAG);
        GlassSurface surface = cached instanceof GlassSurface ? (GlassSurface) cached
                : updatePenSurface(body, settings);
        surface.useNativePenShape(nativeBounds, radius, inset);
        surface.draw(canvas);
        return true;
    }

    private static GlassSurface updatePenSurface(View body, SharedPreferences settings) {
        Object cached = body.getTag(PEN_SURFACE_TAG);
        GlassSurface surface = cached instanceof GlassSurface ? (GlassSurface) cached
                : new GlassSurface(body, null, 0);
        if (cached != surface) body.setTag(PEN_SURFACE_TAG, surface);
        surface.update(ThemeMode.surface(body.getContext(), EDITOR_SURFACE), strength(settings),
                settings.getBoolean(FROSTED, false));
        return surface;
    }

    private static void clearPenSurface(View body) {
        if (body == null) return;
        Object cached = body.getTag(PEN_SURFACE_TAG);
        if (!(cached instanceof GlassSurface)) return;
        body.setTag(PEN_SURFACE_TAG, null);
    }

    private static boolean enabledFor(SharedPreferences settings, String area) {
        return settings.getBoolean(ENABLED, false) && settings.getBoolean(area, true) && strength(settings) > 0;
    }

    private static int strength(SharedPreferences settings) {
        return Math.min(100, Math.max(0, settings.getInt(STRENGTH, DEFAULT_STRENGTH)));
    }

    // Called by the native editor inset calculation, including popup-note positioning.
    public static boolean overlaysFullToolbar(Context context) {
        return enabledFor(prefs(context), EDITOR);
    }

    private static void replaceBand(View view, boolean enabled, boolean frosted, int strength, int fallback,
                                    boolean divider) {
        replace(view, enabled, frosted, strength, 0, fallback, false, true, divider);
    }

    private static void replaceToolbarSurface(View view, boolean enabled, boolean frosted, int strength,
                                              int radius, int fallback) {
        replace(view, enabled, frosted, strength, radius, fallback, false, false, false);
    }

    private static void replacePanel(View view, boolean enabled, boolean frosted, int strength,
                                     int radius, int fallback) {
        replace(view, enabled, frosted, strength, radius, fallback, true, false, false);
    }

    private static void replace(View view, boolean enabled, boolean frosted, int strength,
                                int radius, int fallback, boolean panel, boolean flatBand, boolean bottomDivider) {
        if (view == null) return;
        Drawable current = view.getBackground();
        if (!enabled) {
            if (current instanceof GlassSurface) setBackground(view, ((GlassSurface) current).original);
            return;
        }
        Context context = view.getContext();
        GlassSurface surface = current instanceof GlassSurface ? (GlassSurface) current
                : new GlassSurface(view, current, PageChrome.dp(context, radius));
        int base = ThemeMode.surface(context, fallback);
        if (!flatBand && ThemeMode.current(context) != ThemeMode.AMOLED) {
            base = backgroundColor(surface.original, base);
        }
        surface.setFlatBand(flatBand, bottomDivider);
        surface.setPanel(panel);
        surface.update(base, strength, frosted);
        if (current != surface) setBackground(view, surface);
    }

    private static int backgroundColor(Drawable drawable, int fallback) {
        if (drawable instanceof InsetDrawable) {
            drawable = ((InsetDrawable) drawable).getDrawable();
        }
        int color = fallback;
        if (drawable instanceof ColorDrawable) {
            color = ((ColorDrawable) drawable).getColor();
        } else if (drawable instanceof GradientDrawable) {
            ColorStateList fill = ((GradientDrawable) drawable).getColor();
            if (fill != null) color = fill.getDefaultColor();
        }
        return Color.alpha(color) == 255 ? color : fallback;
    }

    private static void suppressGroupFill(View view, boolean suppress) {
        if (view == null) return;
        Object stored = view.getTag(GROUP_FILL_TAG);
        Drawable current = view.getBackground();
        if (suppress && current != null) {
            view.setTag(GROUP_FILL_TAG, current);
            setBackground(view, null);
        } else if (!suppress && stored instanceof Drawable) {
            if (current == null) setBackground(view, (Drawable) stored);
            view.setTag(GROUP_FILL_TAG, null);
        }
    }

    private static void setBackground(View view, Drawable drawable) {
        int start = view.getPaddingStart(), top = view.getPaddingTop();
        int end = view.getPaddingEnd(), bottom = view.getPaddingBottom();
        view.setBackground(drawable);
        view.setPaddingRelative(start, top, end, bottom);
    }

    private static RadioButton modeOption(Context context, RadioGroup group, String label, String description) {
        RadioButton option = new RadioButton(context);
        option.setId(View.generateViewId());
        option.setText(label);
        option.setContentDescription(description);
        option.setTextSize(13);
        option.setTextColor(context.getColor(PageChrome.INK));
        option.setButtonTintList(new ColorStateList(
                new int[][]{{android.R.attr.state_checked}, {}},
                new int[]{context.getColor(PageChrome.ACCENT), context.getColor(PageChrome.DIMMED_TEXT)}));
        group.addView(option, new RadioGroup.LayoutParams(0, -2, 1));
        return option;
    }

    static void open(Activity activity) {
        LinearLayout panel = PageChrome.vertical(activity);
        int spacing = PageChrome.dp(activity, 16);
        panel.setPaddingRelative(spacing, PageChrome.dp(activity, 11), spacing, PageChrome.dp(activity, 10));
        Runnable save = addControls(activity, panel);
        PageChrome.modal(activity, title(activity), panel, 440, PageChrome.label(activity, "تطبيق", "Apply"), save);
    }

    static Runnable addControls(Activity activity, LinearLayout panel) {
        SharedPreferences saved = prefs(activity);
        RadioGroup modes = new RadioGroup(activity);
        modes.setOrientation(LinearLayout.HORIZONTAL);
        RadioButton original = modeOption(activity, modes, PageChrome.label(activity, "الأصلي", "Original"),
                PageChrome.label(activity, "المظهر الأصلي", "Original appearance"));
        RadioButton liquid = modeOption(activity, modes, PageChrome.label(activity, "شفاف", "Liquid"),
                "Liquid Glass");
        RadioButton frosted = modeOption(activity, modes, PageChrome.label(activity, "مطفّي", "Frosted"),
                "Frosted Glass");
        modes.check(!saved.getBoolean(ENABLED, false) ? original.getId()
                : saved.getBoolean(FROSTED, false) ? frosted.getId() : liquid.getId());
        panel.addView(modes);

        FrameLayout backdrop = new FrameLayout(activity);
        backdrop.setBackground(PageChrome.frame(activity, activity.getColor(PageChrome.PREVIEW_SURFACE),
                Color.TRANSPARENT, 10));
        backdrop.setClipToOutline(true);
        View paper = new PreviewPaper(activity);
        backdrop.addView(paper, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout preview = new LinearLayout(activity);
        preview.setGravity(Gravity.CENTER);
        preview.setPaddingRelative(PageChrome.dp(activity, 9), 0, PageChrome.dp(activity, 9), 0);
        preview.setBackgroundResource(0x7f07015c);
        for (int icon : new int[]{0x7f0704eb, 0x7f070602, 0x7f070603}) {
            ImageView image = new ImageView(activity);
            image.setImageResource(icon);
            image.setColorFilter(activity.getColor(PageChrome.INK));
            image.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            int dim = PageChrome.dp(activity, 42);
            preview.addView(image, new LinearLayout.LayoutParams(dim, dim));
        }
        preview.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        backdrop.addView(preview, new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER));
        panel.addView(backdrop, new LinearLayout.LayoutParams(-1, PageChrome.dp(activity, 108)));

        TextView intensity = PageChrome.section(activity, "");
        panel.addView(intensity);
        SeekBar slider = new SeekBar(activity);
        slider.setContentDescription(PageChrome.label(activity, "شدة التأثير", "Glass strength"));
        slider.setMax(100);
        slider.setProgress(strength(saved));
        ColorStateList accent = ColorStateList.valueOf(activity.getColor(PageChrome.ACCENT));
        slider.setProgressTintList(accent);
        slider.setThumbTintList(accent);
        panel.addView(slider, new LinearLayout.LayoutParams(-1, PageChrome.dp(activity, 40)));
        LinearLayout scale = new LinearLayout(activity);
        TextView subtle = PageChrome.text(activity, PageChrome.label(activity, "معتم", "Opaque"), 12, PageChrome.DIMMED_TEXT);
        TextView strong = PageChrome.text(activity, PageChrome.label(activity, "شفاف", "Clear"), 12, PageChrome.DIMMED_TEXT);
        strong.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        scale.addView(subtle, new LinearLayout.LayoutParams(0, -2, 1));
        scale.addView(strong, new LinearLayout.LayoutParams(0, -2, 1));
        scale.setPaddingRelative(PageChrome.dp(activity, 9), 0, PageChrome.dp(activity, 9), PageChrome.dp(activity, 6));
        panel.addView(scale);

        Switch library = FlexcilPanels.toggle(activity, PageChrome.label(activity, "أدوات المكتبة", "Library controls"),
                saved.getBoolean(LIBRARY, true));
        Switch editor = FlexcilPanels.toggle(activity, PageChrome.label(activity, "أشرطة أدوات المستند", "Document toolbars"),
                saved.getBoolean(EDITOR, true));
        Switch panels = FlexcilPanels.toggle(activity, PageChrome.label(activity, "النوافذ والقوائم", "Panels and menus"),
                saved.getBoolean(PANELS, true));
        panel.addView(library);
        panel.addView(editor);
        panel.addView(panels);

        Runnable update = () -> {
            boolean on = !original.isChecked();
            int amount = slider.getProgress();
            String name = PageChrome.label(activity, "الشفافية", "Transparency");
            intensity.setText(name + "   " + amount + "%");
            slider.setEnabled(on);
            library.setEnabled(on);
            editor.setEnabled(on);
            panels.setEnabled(on);
            replaceToolbarSurface(preview, on, frosted.isChecked(), amount, 18, EDITOR_SURFACE);
        };
        slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int value, boolean fromUser) { update.run(); }
            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
        modes.setOnCheckedChangeListener((group, checkedId) -> update.run());
        update.run();
        return () -> {
            boolean overlaid = enabledFor(saved, EDITOR);
            saved.edit().putBoolean(ENABLED, !original.isChecked()).putBoolean(FROSTED, frosted.isChecked())
                    .putBoolean(LIBRARY, library.isChecked())
                    .putBoolean(EDITOR, editor.isChecked()).putBoolean(PANELS, panels.isChecked())
                    .putInt(STRENGTH, slider.getProgress()).apply();
            applyLibrary(lastLibrary.get());
            applyPageNavigation(lastPageNavigation.get());
            View activeEditor = lastEditor.get();
            if (activeEditor != null && activeEditor.isAttachedToWindow()) {
                boolean compact = XiaomiPenHelper.isCompactToolbar();
                WritingFragment fragment = !compact && overlaid != enabledFor(saved, EDITOR)
                        ? XiaomiPenHelper.resolveFragmentPublic() : null;
                View editorRoot = fragment == null ? null : fragment.getView();
                if (editorRoot != null && editorRoot.findViewById(WRITING_TOOLBAR) == activeEditor) {
                    fragment.K3(true);
                } else {
                    applyEditor(activeEditor, compact);
                }
            }
            applyPenBar(lastPens.get());
        };
    }
    private static final class PreviewPaper extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

        PreviewPaper(Context context) {
            super(context);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override protected void onDraw(Canvas canvas) {
            Context context = getContext();
            float width = getWidth();
            float density = context.getResources().getDisplayMetrics().density;
            float pad = 24 * density;
            float x = width * .18f;
            float right = width * .82f;
            int paper = context.getColor(PageChrome.SURFACE);
            int ink = context.getColor(PageChrome.INK);
            paint.setColor(paper);
            canvas.drawRoundRect(x, 11 * density, right, getHeight() + 11 * density, 8 * density, 8 * density, paint);
            paint.setColor(context.getColor(PageChrome.ACCENT));
            canvas.drawRoundRect(x + pad, 25 * density, x + pad + 56 * density, 31 * density, 2 * density, 2 * density, paint);
            paint.setColor(PageChrome.mix(paper, ink, .23f));
            paint.setStrokeWidth(density);
            for (int i = 0; i < 7; i++) {
                float y = (41 + i * 9) * density;
                canvas.drawLine(x + pad, y, right - pad - (i % 3) * 13 * density, y, paint);
            }
            paint.setColor(PageChrome.mix(paper, context.getColor(PageChrome.ACCENT), .34f));
            canvas.drawLine(x + pad + 46 * density, 41 * density, x + pad + 46 * density, getHeight(), paint);
        }
    }
}
