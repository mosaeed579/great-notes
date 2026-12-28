package personal;
import android.content.Context;
import android.os.Build;

final class ThemeChoice {
    final String en, ar;
    final int[] colors;
    ThemeChoice(String en,String ar,int... colors) { this.en=en; this.ar=ar; this.colors=colors; }
    static int current(Context c) {
        int value=c.getSharedPreferences(ThemeMode.PREFERENCES,0).getInt("palette",0);
        return Build.VERSION.SDK_INT>=30 && value>0 && value<ThemeCatalog.ALL.length ? value : 0;
    }
    String title(Context c) {return PageChrome.label(c,ar,en);}
    int accent(boolean dark) {return colors[dark?2:0];}
    int surface(boolean dark,boolean black) {return black?0xff000000:colors[dark?3:1];}
    int bar(boolean dark,boolean black) {return black?0xff000000:colors[dark?6:4];}
    int panel(boolean dark,boolean black) {return black?0xff111111:colors[dark?7:5];}
}
