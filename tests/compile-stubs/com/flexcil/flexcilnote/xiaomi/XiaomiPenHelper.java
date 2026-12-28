package com.flexcil.flexcilnote.xiaomi;
import android.app.Activity;
import com.flexcil.flexcilnote.writingView.WritingFragment;
import android.content.Context;
import android.view.View;
public final class XiaomiPenHelper {
    public static native void executeAction(int command);
    public static native String[] getClickActionLabels(Context c);
    public static native WritingFragment resolveFragmentPublic();
    public static native void bindEditor(Activity activity);
    public static native void openAddPageActivity(View anchor);
    public static native boolean isCompactToolbar();
    public static native void attachSettings(View root);
    public static native Activity getEditorActivity();
    public static native int getHoldDelayMs(Context context);
    public static native void setHoldDelayMs(Context context, int milliseconds);
    public static final class ButtonClickListener implements View.OnClickListener {
        public ButtonClickListener(View root, int type) {}
        @Override public native void onClick(View view);
    }
}
