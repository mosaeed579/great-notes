package com.flexcil.flexcilnote.xiaomi;

import android.os.Bundle;
import android.graphics.Bitmap;
import android.widget.LinearLayout;
import android.widget.TextView;
import org.json.JSONObject;
import personal.AddPageScreen;
import personal.PreviewActivity;

public class XiaomiAddPageActivity extends PreviewActivity {
    public int position = 1;
    public JSONObject picked;
    private final TextView[] tabs = new TextView[3];

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout input = new LinearLayout(this);
        String[] tags = {"xiaomi_pos_before", "xiaomi_pos_after", "xiaomi_pos_last"};
        for (int index = 0; index < tags.length; index++) {
            int choice = index;
            TextView tab = new TextView(this);
            tab.setTag(tags[index]);
            tab.setOnClickListener(view -> onUiAction(choice));
            tabs[index] = tab;
            input.addView(tab);
        }
        LinearLayout recent = new LinearLayout(this);
        recent.setTag("xiaomi_recent_row");
        input.addView(recent);
        setContentView(input);
        onUiAction(1);
        AddPageScreen.install(this);
        AddPageScreen.populateRecent(this, recent);
    }

    public static int testThumbnailRenders;
    public static String testThumbnailPath;
    public static Bitmap loadPdfThumb(String path) {
        if (!path.equals(testThumbnailPath)) return null;
        testThumbnailRenders++;
        return Bitmap.createBitmap(12, 16, Bitmap.Config.ARGB_8888);
    }
    public void onUiAction(int id) {
        position = id;
        for (int i = 0; i < tabs.length; i++) AddPageScreen.stylePosition(tabs[i], i == id);
    }
    public void onTemplatePicked(JSONObject paper) { picked = paper; }
}
