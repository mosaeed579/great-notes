package personal;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Rect;

public final class PagePlacement {
    public interface Editor {
        void personalOpenAddPages(String document, int position, Rect anchor, Object callback);
        void personalCancelAddPages(Object callback);
        boolean personalRegisterPaper(String preview, String pdf, String title, String document, int position, Object callback);
    }

    public static void choose(Activity activity, String document, int after, int total,
                              Rect anchor, Object callback) {
        Editor editor = (Editor) activity;
        boolean arabic = "ar".equals(activity.getResources().getConfiguration().getLocales().get(0).getLanguage());
        String[] positions = arabic
                ? new String[]{"قبل الصفحة الحالية", "بعد الصفحة الحالية", "في نهاية الملف"}
                : new String[]{"Before current page", "After current page", "At end of document"};
        new AlertDialog.Builder(activity)
                .setTitle(arabic ? "مكان إضافة الصفحة" : "Insert page")
                .setItems(positions, (dialog, choice) -> {
                    int position = choice == 0 ? Math.max(0, after - 1) : choice == 1 ? after : total;
                    new AlertDialog.Builder(activity)
                            .setTitle(arabic ? "نوع الصفحة" : "Paper source")
                            .setItems(arabic ? new String[]{"قوالب Flexcil", "ورقة مخصصة"}
                                            : new String[]{"Flexcil templates", "Custom paper"}, (source, which) -> {
                                if (which == 0) editor.personalOpenAddPages(document, position, anchor, callback);
                                else new CustomPaper(activity, arabic).show(editor, document, position, callback);
                            }).setNegativeButton(android.R.string.cancel, (source, button) -> editor.personalCancelAddPages(callback))
                            .setOnCancelListener(source -> editor.personalCancelAddPages(callback))
                            .show();
                })
                .setNegativeButton(android.R.string.cancel, (dialog, button) -> editor.personalCancelAddPages(callback))
                .setOnCancelListener(dialog -> editor.personalCancelAddPages(callback))
                .show();
    }
}
