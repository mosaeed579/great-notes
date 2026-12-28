package com.flexcil.flexcilnote.xiaomi;
public class XiaomiAddPageActivity extends android.app.Activity {
    public static native android.graphics.Bitmap loadPdfThumb(String path);
    public native void onUiAction(int id);
    public native void onTemplatePicked(org.json.JSONObject paper);
}
