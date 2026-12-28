package greatnotes;

import android.view.View;

public final class SettingsStorage {
    public static String config;
    public static String platform;
    public static String configDirectory() { return config; }
    public static String platformDirectory() { return platform; }
    public static boolean ensureVertical(View toolbar) { return true; }
    public static void savePens() {}
}
