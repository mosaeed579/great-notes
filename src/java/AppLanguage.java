package personal;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.LocaleList;
import android.view.View;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Locale;

public final class AppLanguage {
    private static final int SYSTEM = 0;
    private static final int ARABIC = 1;
    private static final int ENGLISH = 2;
    private static final String PREFERENCE = "language";
    private static final Locale ARABIC_FALLBACK = Locale.forLanguageTag("ar-EG");
    private static volatile ApplicationLocale applicationLocale;

    private AppLanguage() {}

    static int current(Context context) {
        try {
            int id = context.getSharedPreferences(ThemeMode.PREFERENCES, Context.MODE_PRIVATE)
                    .getInt(PREFERENCE, SYSTEM);
            return id == ARABIC || id == ENGLISH ? id : SYSTEM;
        } catch (ClassCastException invalidPreference) {
            return SYSTEM;
        }
    }

    static Locale locale(Context context) {
        LocaleList locales = context.getResources().getConfiguration().getLocales();
        return locales.isEmpty() ? Locale.ROOT : locales.get(0);
    }

    static int direction(Context context) {
        return context.getResources().getConfiguration().getLayoutDirection();
    }

    public static Context localize(Context base) {
        return configure(base, 0);
    }

    static Context configure(Context base, int night) {
        return configure(base, current(base), night);
    }

    private static Context configure(Context base, int language, int night) {
        if (language == SYSTEM && night == 0) return base;
        // Leave screen size, orientation, font size and density inherited from Android.
        Configuration override = new Configuration();
        if (night != 0) override.uiMode = night;
        if (language != SYSTEM) {
            Locale requested = language == ARABIC ? ARABIC_FALLBACK : Locale.ENGLISH;
            override.setLocales(new LocaleList(requested));
            override.setLayoutDirection(requested);
        }
        return base.createConfigurationContext(override);
    }

    // Native labels fetched from the Application must use the same preference as activities.
    public static Resources applicationResources(Context base) {
        ApplicationLocale snapshot = applicationLocale;
        if (snapshot == null || snapshot.base != base) {
            refreshApplication(base);
            snapshot = applicationLocale;
        }
        return snapshot.resources;
    }

    static synchronized void refreshApplication(Context base) {
        int language = current(base);
        ApplicationLocale previous = applicationLocale;
        if (previous == null || previous.base != base || previous.language != language) {
            applicationLocale = new ApplicationLocale(base, language, configure(base, language, 0).getResources());
        }
    }

    private static final class ApplicationLocale {
        final Context base;
        final int language;
        final Resources resources;

        ApplicationLocale(Context base, int language, Resources resources) {
            this.base = base;
            this.language = language;
            this.resources = resources;
        }
    }
    static int[] controls(LinearLayout body) {
        Context c=body.getContext();
        int[] pending={current(c)};
        String[] labels={PageChrome.label(c,"حسب النظام","System"),"العربية","English"};
        body.addView(PageChrome.section(c,PageChrome.label(c,"لغة التطبيق","App language")));
        LinearLayout row=new LinearLayout(c);
        row.setBaselineAligned(false);
        row.setLayoutDirection(direction(c));
        for(int i=0;i<labels.length;i++){
            final int id=i;
            TextView button=PageChrome.text(c,labels[i],14,PageChrome.INK);
            button.setTag("lang_"+id);
            button.setGravity(Gravity.CENTER);
            button.setFocusable(true);
            button.setMinHeight(PageChrome.dp(c,46));
            button.setSelected(i==pending[0]);
            button.setBackground(PageChrome.selectable(c,button.isSelected(),8));
            button.setOnClickListener(view->{
                pending[0]=id;
                for(int j=0;j<row.getChildCount();j++) {
                    View item=row.getChildAt(j);
                    item.setSelected(id==j);
                    item.setBackground(PageChrome.selectable(c,id==j,8));
                }
            });
            LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,-2,1);
            if(i!=0) lp.setMarginStart(PageChrome.dp(c,6));
            row.addView(button,lp);
        }
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(-1,-2);
        lp.bottomMargin=PageChrome.dp(c,14);
        body.addView(row,lp);
        return pending;
    }
}
