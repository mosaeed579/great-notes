package com.flexcil.flexcilnote.xiaomi;
import android.os.Bundle;
import org.json.JSONObject;
import personal.PaperChoices;
import personal.PreviewActivity;
public class XiaomiTemplatesActivity extends PreviewActivity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        PaperChoices.refreshGallery(this);
    }
    public void onUiAction(int id) {}
    public boolean onTemplateLongPressed(JSONObject paper) { return true; }
}
