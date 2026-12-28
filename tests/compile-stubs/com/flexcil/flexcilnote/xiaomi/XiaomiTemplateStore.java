package com.flexcil.flexcilnote.xiaomi;
import java.util.ArrayList;
import org.json.JSONObject;
public final class XiaomiTemplateStore {
    public static native ArrayList<JSONObject> getRecentTemplates(android.content.Context context);
    public static native ArrayList<JSONObject> getAllTemplates(android.content.Context context);
    public static native void markUsed(android.content.Context context, String id);
}
