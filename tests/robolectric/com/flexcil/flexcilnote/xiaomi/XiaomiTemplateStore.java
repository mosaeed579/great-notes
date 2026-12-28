package com.flexcil.flexcilnote.xiaomi;

import android.content.Context;
import org.json.JSONObject;
import java.util.ArrayList;

public final class XiaomiTemplateStore {
    public static ArrayList<JSONObject> getAllTemplates(Context context) {
        ArrayList<JSONObject> result = new ArrayList<>();
        String[] ids = {"split_cream", "thin_line", "grid_5mm", "dotted_cream", "cornell", "mint_lined", "dark_lined", "blank_white"};
        String[] names = {"نصين", "Thin line", "Grid 5mm", "Dotted", "Cornell", "Mint lined", "Dark lined", "Blank"};
        int[] patterns = {4, 1, 2, 3, 5, 1, 1, 0};
        int[] colors = {0xfffaf0c0, -1, -1, 0xfff9f0d6, -1, 0xffe7f0e8, 0xff2e3437, -1};
        for (int i = 0; i < ids.length; i++) {
            try {
                result.add(new JSONObject().put("id", ids[i]).put("name", names[i]).put("pattern", patterns[i])
                        .put("landscape", i == 0).put("bg", colors[i]).put("lineColor", i == 6 ? 0xffb1b9bc : 0xffa2a9b3).put("spacing", 21));
            } catch (Exception e) { throw new AssertionError(e); }
        }
        return result;
    }

    public static ArrayList<JSONObject> getRecentTemplates(Context context) {
        return getAllTemplates(context);
    }

    public static void markUsed(Context context, String id) {}
}
