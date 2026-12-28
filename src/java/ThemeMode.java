package personal;

import android.app.Activity;
import android.app.Application;
import android.app.UiModeManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.loader.ResourcesLoader;
import android.content.res.loader.ResourcesProvider;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.WeakHashMap;

public final class ThemeMode {
    static final String PREFERENCES = "great_notes_appearance";
    static final String MODE = "mode";
    static final int SYSTEM = 0;
    static final int LIGHT = 1;
    static final int DARK = 2;
    static final int AMOLED = 3;
    private static final String ROW = "great_notes_theme";
    private static final WeakHashMap<Activity, Integer> activities = new WeakHashMap<>();

    private ThemeMode() {}

    static int current(Context context) {
        int mode = preferences(context).getInt(MODE, SYSTEM);
        return mode >= SYSTEM && mode <= AMOLED ? mode : SYSTEM;
    }

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    }

    public static int appCompatMode(Context context, int original) {
        int mode = current(context);
        if (mode == SYSTEM) return original;
        return mode == LIGHT ? 1 : 2;
    }

    public static Context activityContext(Context context) {
        int mode=current(context);
        int night=mode==SYSTEM?0:mode==LIGHT?Configuration.UI_MODE_NIGHT_NO:Configuration.UI_MODE_NIGHT_YES;
        Context configured=AppLanguage.configure(context,night);
        applyPalette(configured, mode);
        return configured;
    }

    static int appearanceRevision(Context context) {
        return current(context) + 4 * ThemeChoice.current(context) + 128 * AppLanguage.current(context);
    }

    private static void refreshApplicationLanguage(Context context) {
        Context app = context.getApplicationContext();
        if (app instanceof Application && ((Application) app).getBaseContext() != null) {
            AppLanguage.refreshApplication(((Application) app).getBaseContext());
        }
    }

    public static void initialize(Application app) {
        refreshApplicationLanguage(app);
        int mode = current(app);
        setAndroidMode(app, mode);
        applyPalette(app, mode);
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityPreCreated(Activity activity, Bundle state) {
                if (owns(activity)) applyPalette(activity, current(activity));
            }

            @Override public void onActivityCreated(Activity activity, Bundle state) {
                if (!owns(activity)) return;
                int mode = current(activity);
                activities.put(activity, appearanceRevision(activity));
                activity.getWindow().getDecorView().setLayoutDirection(AppLanguage.direction(activity));
                if (mode == AMOLED) activity.getWindow().setBackgroundDrawableResource(android.R.color.black);
            }

            @Override public void onActivityDestroyed(Activity activity) { activities.remove(activity); }
            @Override public void onActivityStarted(Activity activity) {}
            @Override public void onActivityResumed(Activity activity) {
                if (!owns(activity)) return;
                Integer displayed = activities.get(activity);
                int revision = appearanceRevision(activity);
                if (displayed != null && displayed != revision && !activity.isFinishing() && !activity.isDestroyed()) {
                    activities.put(activity, revision);
                    activity.recreate();
                }
            }
            @Override public void onActivityPaused(Activity activity) {}
            @Override public void onActivityStopped(Activity activity) {}
            @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) {}
        });
    }

    private static boolean owns(Activity activity) {
        return activity.getClass().getName().startsWith("com.flexcil.flexcilnote.");
    }

    static void addToSettings(View settings, View anchor) {
        Context context = settings.getContext();
        int mode = current(context);
        String selected = label(context, mode);
        if (mode == SYSTEM) {
            boolean dark = (context.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                    == Configuration.UI_MODE_NIGHT_YES;
            selected += " (" + label(context, dark ? DARK : LIGHT) + ")";
        }
        SettingsTransfer.addSettingsRow(settings, anchor, ROW,
                PageChrome.label(context, "المظهر", "Appearance") + " · " + selected, owner -> AppearanceSettingsPage.open(owner, settings, settings.findViewWithTag(ROW)));
    }

    static Runnable addControls(Activity activity, LinearLayout content, LinearLayout body) {
        RadioGroup modes = new RadioGroup(activity);
        modes.setOrientation(LinearLayout.VERTICAL);
        int[] choices = new int[4];
        for (int mode = SYSTEM; mode <= AMOLED; mode++) {
            RadioButton row = new RadioButton(activity);
            row.setId(View.generateViewId());
            choices[mode] = row.getId();
            row.setText(label(activity, mode));
            row.setTextColor(activity.getColor(PageChrome.INK));
            row.setButtonTintList(new android.content.res.ColorStateList(
                    new int[][]{{android.R.attr.state_checked}, {}},
                    new int[]{activity.getColor(PageChrome.ACCENT), activity.getColor(PageChrome.DIMMED_TEXT)}));
            row.setBackgroundResource(PageChrome.PRESS);
            row.setPaddingRelative(PageChrome.dp(activity, 7), 0, PageChrome.dp(activity, 7), 0);
            row.setMinHeight(PageChrome.dp(activity, 48));
            modes.addView(row, new RadioGroup.LayoutParams(-1, -2));
        }
        int previous = current(activity);
        modes.check(choices[previous]);
        content.addView(modes);
        ThemeGallery gallery=Build.VERSION.SDK_INT>=30 ? new ThemeGallery(body,previous) : null;
        modes.setOnCheckedChangeListener((group,id)->{
            for(int n=0;n<choices.length;n++) if(choices[n]==id && gallery!=null) gallery.mode(n);
        });
        int[] language=AppLanguage.controls(body);
        return () -> {
            int mode=previous;
            for(int i=0;i<choices.length;i++) if(choices[i]==modes.getCheckedRadioButtonId()) mode=i;
            int color=gallery==null ? 0 : gallery.selection();
            if (mode!=current(activity) || color!=ThemeChoice.current(activity) || language[0]!=AppLanguage.current(activity)) {
                preferences(activity).edit().putInt("palette",color).putInt("language",language[0]).putInt(MODE,mode).apply();
                apply(activity,mode);
            }
        };
    }

    static String label(Context context, int mode) {
        switch (mode) {
            case LIGHT: return PageChrome.label(context, "فاتح", "Light");
            case DARK: return PageChrome.label(context, "داكن", "Dark");
            case AMOLED: return PageChrome.label(context, "أسود AMOLED", "Dark AMOLED");
            default: return PageChrome.label(context, "حسب النظام", "System");
        }
    }

    static void apply(Activity activity, int mode) {
        activities.put(activity, appearanceRevision(activity));
        refreshApplicationLanguage(activity);
        Context app = activity.getApplicationContext();
        setAndroidMode(app, mode);
        applyPalette(app, mode);
        for (Activity open : new ArrayList<>(activities.keySet())) {
            if (open != null && !open.isDestroyed()) applyPalette(open, mode);
        }
        applyPalette(activity, mode);
        activity.recreate();
    }

    static void restorePalette(Context context) {
        refreshApplicationLanguage(context);
        int mode = current(context);
        setAndroidMode(context, mode);
        applyPalette(context, mode);
    }

    private static void setAndroidMode(Context context, int mode) {
        if (Build.VERSION.SDK_INT < 31) return;
        UiModeManager manager = context.getSystemService(UiModeManager.class);
        if (manager == null) return;
        int value = mode == SYSTEM ? UiModeManager.MODE_NIGHT_AUTO
                : mode == LIGHT ? UiModeManager.MODE_NIGHT_NO : UiModeManager.MODE_NIGHT_YES;
        try {
            manager.setApplicationNightMode(value);
        } catch (RuntimeException failure) {
            Log.w("GreatNotesTheme", "App night mode unavailable", failure);
        }
    }

    private static void applyPalette(Context context, int mode) {
        if (Build.VERSION.SDK_INT >= 30) {
            int palette=ThemeChoice.current(context);
            Palette.apply(context, palette+(mode==AMOLED?100:0));
        }
    }

    static int surface(Context context, int resource) {
        return current(context) == AMOLED ? Color.BLACK : context.getColor(resource);
    }

    @android.annotation.TargetApi(30)
    private static final class Palette {
        private static final ResourcesLoader loader=new ResourcesLoader();
        private static int active;
        private static final WeakHashMap<Resources,Boolean> loaded=new WeakHashMap<>();

        static synchronized void apply(Context context,int key) {
            Resources resources=context.getResources();
            try {
                // Replace the single provider, including for contexts inherited from the app.
                if(active!=key) {
                    if(key==0) loader.clearProviders();
                    else loader.setProviders(java.util.Collections.singletonList(create(context,key)));
                    active=key;
                }
                if(key!=0 && !loaded.containsKey(resources)) {
                    resources.addLoaders(loader);
                    loaded.put(resources,true);
                }
            } catch(IOException | RuntimeException | LinkageError failure) {
                Log.w("GreatNotesTheme","Could not apply color resources",failure);
            }
        }

        private static ResourcesProvider create(Context context,int key) throws IOException {
            String asset=key==100?"greatnotes-amoled.apk":"themes/palette-"+key+".arsc";
            File copy=File.createTempFile("gn-colors", ".tmp", context.getCacheDir());
            try {
                try(InputStream input=context.getAssets().open(asset);
                    FileOutputStream output=new FileOutputStream(copy)) {
                    byte[] buffer=new byte[8192];
                    int count;
                    while ((count=input.read(buffer))!=-1) output.write(buffer,0,count);
                }
                try(ParcelFileDescriptor fd=ParcelFileDescriptor.open(copy,ParcelFileDescriptor.MODE_READ_ONLY)) {
                    return key==100 ? ResourcesProvider.loadFromApk(fd) : ResourcesProvider.loadFromTable(fd,null);
                }
            } finally {
                if (!copy.delete()) copy.deleteOnExit();
            }
        }
    }
}
