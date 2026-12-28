package personal;

import android.app.Activity;
import android.view.View;

public final class OfflineUi {
    private static final int[] ONLINE_CONTROLS = {
            0x7f08087e, 0x7f080884, // Settings account and device management wrappers
            0x7f080262, 0x7f0802c8, 0x7f080325, 0x7f080327, 0x7f080328, 0x7f08032a,
            0x7f080420, 0x7f080421, 0x7f080593, 0x7f08059b,
            0x7f0805fa, 0x7f0805fc, 0x7f0805ff, 0x7f080600, 0x7f080602,
            0x7f080625, 0x7f080626, 0x7f08062d, 0x7f08067f, 0x7f0806d2
    };

    public static void install(Activity activity) {
        View decor = activity.getWindow().getDecorView();
        hideOnlineControls(decor);
        decor.getViewTreeObserver().addOnGlobalLayoutListener(() -> hideOnlineControls(decor));
    }

    private static void hideOnlineControls(View decor) {
        for (int id : ONLINE_CONTROLS) {
            View view = decor.findViewById(id);
            if (view != null && view.getVisibility() != View.GONE) view.setVisibility(View.GONE);
        }
    }
}
