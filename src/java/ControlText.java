package personal;

import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Switch;
import android.widget.TextView;

public final class ControlText {
    private ControlText() {}

    public static CharSequence switchState(Context context, CharSequence existing, boolean on) {
        if (!TextUtils.isEmpty(existing)
                && !"on".equalsIgnoreCase(existing.toString())
                && !"off".equalsIgnoreCase(existing.toString())
                && !"تشغيل".contentEquals(existing)
                && !"إيقاف".contentEquals(existing)
                && !"مفعّلة".contentEquals(existing)) {
            return existing;
        }
        if (isArabic(context)) return on ? "تشغيل" : "إيقاف";
        if (AppLanguage.current(context) == 2 || "en".equals(AppLanguage.locale(context).getLanguage())) {
            return on ? "ON" : "OFF";
        }
        return existing;
    }

    static void applySwitch(Switch control) {
        Context context = control.getContext();
        CharSequence on = switchState(context, control.getTextOn(), true);
        CharSequence off = switchState(context, control.getTextOff(), false);
        if (!TextUtils.equals(on, control.getTextOn())) control.setTextOn(on);
        if (!TextUtils.equals(off, control.getTextOff())) control.setTextOff(off);
        if (Build.VERSION.SDK_INT >= 30 && isArabic(context) && control.getAccessibilityDelegate() == null) {
            control.setAccessibilityDelegate(SwitchStateAccessibility.INSTANCE);
        }
    }

    @android.annotation.TargetApi(30)
    private static final class SwitchStateAccessibility extends View.AccessibilityDelegate {
        static final SwitchStateAccessibility INSTANCE = new SwitchStateAccessibility();

        @Override public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(host, info);
            Switch control = (Switch) host;
            if (info.getStateDescription() == null) {
                CharSequence description = control.getStateDescription();
                if (TextUtils.isEmpty(description)) {
                    description = control.isChecked() ? control.getTextOn() : control.getTextOff();
                }
                info.setStateDescription(description);
            }
        }
    }

    private static boolean isArabic(Context context) {
        int language = AppLanguage.current(context);
        return language == 1 || (language == 0 && FlexcilPanels.arabic(context));
    }

    public static void bindSettings(View root) {
        Context context = root.getContext();
        Resources arabic = null;
        if (isArabic(context)) {
            arabic = FlexcilPanels.arabic(context)
                    ? context.getResources() : AppLanguage.localize(context).getResources();
        }
        bind(root, arabic);
    }

    private static void bind(View view, Resources arabic) {
        if (arabic != null) {
            CharSequence description = view.getContentDescription();
            CharSequence translated = translate(arabic, description);
            if (translated != description) view.setContentDescription(translated);
            if (view instanceof TextView && !(view instanceof android.widget.EditText)) {
                TextView label = (TextView) view;
                CharSequence text = label.getText();
                translated = translate(arabic, text);
                if (translated != text) label.setText(translated);
            }
        }
        if (view instanceof Switch) applySwitch((Switch) view);
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int index = 0; index < group.getChildCount(); index++) {
                bind(group.getChildAt(index), arabic);
            }
        }
    }

    private static CharSequence translate(Resources resources, CharSequence original) {
        if (TextUtils.isEmpty(original)) return original;
        int id = SettingsCopy.resource(original.toString());
        return id == 0 ? original : resources.getText(id);
    }
}
