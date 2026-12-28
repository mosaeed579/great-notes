package personal;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

public final class PenPreferences {
    static final int DEFAULT = 0;
    static final int DOUBLE = 2;
    static final int LONG = 3;
    static final int SQUEEZE = 4;
    static final String HOLD = "hold_tip_eraser";
    static final String SQUEEZE_KEY = "squeeze_event_key";
    static final String SQUEEZE_DEVICE = "squeeze_event_device";
    private static final String[] KEYS = {"primary", "secondary", "double_press", "long_press", "squeeze"};

    static SharedPreferences get(Context context) {
        return context.getApplicationContext().getSharedPreferences("personal_stylus", Context.MODE_PRIVATE);
    }

    static int action(SharedPreferences settings, int key) {
        int value = settings.getInt(KEYS[key], DEFAULT);
        return value >= 0 && value <= 7 ? value : DEFAULT;
    }

    static boolean holdEnabled(Context context) {
        SharedPreferences legacy = context.getSharedPreferences("xiaomi_pen_prefs", Context.MODE_PRIVATE);
        return get(context).getBoolean(HOLD, legacy.getBoolean("longpress_erase_enabled", true));
    }

    public static void attach(View layout) {
        View control = layout.findViewWithTag("xiaomi_longpress_switch");
        if (control instanceof CompoundButton) {
            CompoundButton hold = (CompoundButton) control;
            Context context = hold.getContext();
            hold.setOnCheckedChangeListener(null);
            hold.setChecked(holdEnabled(context));
            hold.setOnCheckedChangeListener((button, checked) -> get(context).edit().putBoolean(HOLD, checked).apply());
        }
    }

    public static void install(ViewGroup container) {
        Context context = container.getContext();
        boolean arabic = "ar".equals(context.getResources().getConfiguration().getLocales().get(0).getLanguage());
        String[] options = arabic
                ? new String[]{"السلوك الأصلي", "التبديل بين المسّاحة والقلم", "تراجع", "إعادة", "التبديل بين القلم والإيماءات", "بلا إجراء", "اللون المحفوظ التالي", "نوع القلم المحفوظ التالي"}
                : new String[]{"Original behavior", "Toggle eraser", "Undo", "Redo", "Switch pen / gesture mode", "No action", "Next saved color", "Next saved pen type"};
        String[] names = arabic
                ? new String[]{"ضغطة على الزر الأول", "ضغطة على الزر الثاني", "ضغطتين متتاليتين", "الضغط المطوّل على زر القلم", "عصر القلم"}
                : new String[]{"Primary button", "Secondary button", "Double press", "Hold pen button", "Squeeze"};
        SharedPreferences settings = get(context);
        LinearLayout section = new LinearLayout(context);
        section.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(15 * context.getResources().getDisplayMetrics().density);
        section.setPaddingRelative(pad, pad, pad, pad);
        TextView title = new TextView(context);
        title.setText(arabic ? "اختصارات القلم" : "Stylus shortcuts");
        title.setTextSize(16);
        title.setTypeface(null, Typeface.BOLD);
        section.addView(title);
        Switch hold = new Switch(context);
        hold.setText(arabic ? "المسّاحة بالضغط المطوّل بسنّ القلم" : "Hold pen tip to erase");
        hold.setMinHeight(pad * 3);
        hold.setChecked(holdEnabled(context));
        hold.setOnCheckedChangeListener((button, checked) -> settings.edit().putBoolean(HOLD, checked).apply());
        section.addView(hold);

        for (int slot = 0; slot < KEYS.length; slot++) {
            int gesture = slot;
            String name = names[slot];
            Button row = new Button(context);
            row.setAllCaps(false);
            row.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            row.setText(name + " · " + options[action(settings, gesture)]);
            row.setOnClickListener(view -> new AlertDialog.Builder(context).setTitle(name)
                    .setSingleChoiceItems(options, action(settings, gesture), (dialog, choice) -> {
                        settings.edit().putInt(KEYS[gesture], choice).apply();
                        row.setText(name + " · " + options[choice]);
                        dialog.dismiss();
                    }).setNegativeButton(android.R.string.cancel, null).show());
            section.addView(row);
        }
        Button linkSqueeze = new Button(context);
        linkSqueeze.setAllCaps(false);
        linkSqueeze.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        linkSqueeze.setText(arabic ? "ربط إشارة عصر القلم" : "Link squeeze input");
        linkSqueeze.setOnClickListener(view -> {
            AlertDialog dialog = new AlertDialog.Builder(context)
                    .setTitle(arabic ? "اعصر القلم" : "Squeeze the pen")
                    .setMessage(arabic ? "لو التابلت بيوصّل الإشارة، هتتسجّل هنا." : "Flexcil will use the key event sent by your tablet.")
                    .setNegativeButton(android.R.string.cancel, null)
                    .setNeutralButton(arabic ? "افتراضي" : "Reset", (prompt, button) ->
                            settings.edit().remove(SQUEEZE_KEY).remove(SQUEEZE_DEVICE).apply())
                    .create();
            dialog.setOnKeyListener((prompt, key, event) -> {
                if (event.getAction() != KeyEvent.ACTION_UP || event.isCanceled()) return false;
                if (key < KeyEvent.KEYCODE_STYLUS_BUTTON_TERTIARY || key == 0x259 || key == 0x2ce) return false;
                InputDevice input = event.getDevice();
                if (input == null) return false;
                settings.edit().putInt(SQUEEZE_KEY, key).putString(SQUEEZE_DEVICE, input.getDescriptor()).apply();
                prompt.dismiss();
                return true;
            });
            dialog.show();
        });
        section.addView(linkSqueeze);
        TextView support = new TextView(context);
        support.setText(arabic ? "الاختصارات بتشتغل لما أندرويد يوصل إشارة القلم للتطبيق."
                : "Shortcuts require the stylus event to reach Flexcil.");
        support.setPaddingRelative(0, pad, 0, 0);
        section.addView(support);
        container.addView(section, 0);
    }
}
