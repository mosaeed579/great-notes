package personal;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;

public final class LaunchIntent {
    private LaunchIntent() {}

    public static boolean prepare(Activity activity) {
        Intent incoming = activity.getIntent();
        ComponentName component = incoming == null ? null : incoming.getComponent();
        String app = activity.getPackageName();
        if (component == null || !app.equals(component.getPackageName())
                || !component.getClassName().startsWith(app + ".launcher.")) {
            return false;
        }

        // Launcher aliases are exported. Only the opening action should reach the library.
        activity.setIntent(new Intent(Intent.ACTION_MAIN)
                .addCategory(Intent.CATEGORY_LAUNCHER)
                .setComponent(component)
                .setFlags(incoming.getFlags()));
        return true;
    }
}
