package personal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper;
import java.lang.ref.WeakReference;
import java.util.Locale;

public final class HonorPen {
    private static final String ACTION = "honor_single", KEY = "honor_key", SOURCE = "honor_source", SCAN = "honor_scan";
    private static final int PRIMARY = MotionEvent.BUTTON_STYLUS_PRIMARY, SECONDARY = MotionEvent.BUTTON_STYLUS_SECONDARY;
    private static final int BUTTONS = PRIMARY | SECONDARY | MotionEvent.BUTTON_SECONDARY | MotionEvent.BUTTON_TERTIARY;
    private static final boolean HONOR = "honor".equalsIgnoreCase(Build.BRAND) || "honor".equalsIgnoreCase(Build.MANUFACTURER);
    private static WeakReference<Activity> editor = new WeakReference<>(null);
    private static boolean pressed;
    private static long lastTime = -1;
    private static boolean lastKey;
    private HonorPen() {}

    static SharedPreferences prefs(Context c) { return c.getSharedPreferences("personal_stylus", 0); }

    static int action(Context c) {
        return StylusSettings.sanitizeAction(prefs(c).getInt(ACTION, 0), 13);
    }

    static void settings(LinearLayout group) {
        Context c = group.getContext();
        String title = PageChrome.label(c, "ضغطة واحدة على الزر", "Single button press");
        String[] labels = XiaomiPenHelper.getClickActionLabels(c);
        TextView value = StylusSettings.picker(group, group, -1, "honor_single", "ضغطة واحدة على الزر", "Single button press");
        value.setText(labels[action(c)]);
        ((View)value.getParent()).setOnClickListener(v -> StylusSettings.chooseAction(v, title, labels, action(c), (d, selected) -> {
            prefs(c).edit().putInt(ACTION, selected).apply();
            value.setText(labels[selected]);
            d.dismiss();
        }));
        group.addView(PageChrome.line(c));
        LinearLayout learn = PageChrome.menuRow(c, 0x7f0702db,
                PageChrome.label(c, "اختبار زر القلم وتعيينه", "Test and map pen button"), true, null);
        learn.setTag("honor_learn");
        learn.setOnClickListener(HonorPen::test);
        group.addView(learn);
    }

    private static void test(View view) {
        Activity activity = FlexcilPanels.owner(view);
        if (activity == null || activity.isFinishing()) return;
        new Probe(activity).show();
    }

    private static final class Probe extends Dialog {
        final Activity host;
        final TextView status, save;
        int key, scan, device;
        Probe(Activity a) {
            super(a);
            host = a;
            requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
            LinearLayout shell = PageChrome.vertical(a);
            shell.setLayoutDirection(AppLanguage.direction(shell.getContext()));
            shell.setBackgroundResource(PageChrome.FRAME);
            shell.setClipToOutline(true);
            LiquidGlass.applyPanel(shell);
            shell.addView(PageChrome.header(a, PageChrome.label(a, "اختبار زر قلم هونر", "HONOR pen test"), this::dismiss));
            shell.addView(PageChrome.line(a));
            LinearLayout content = PageChrome.vertical(a);
            int inset = PageChrome.dp(a, 18);
            content.setPaddingRelative(inset,inset,inset,inset);
            content.addView(PageChrome.text(a, PageChrome.label(a,
                    "قرّب سن القلم من الشاشة واضغط الزر مرة واحدة. إذا لم تظهر إشارة، راجع اختصارات القلم في إعدادات الجهاز. قد يحتفظ النظام بالضغطة لنفسه.",
                    "Hover the pen near the screen and press its button once. If no signal appears, check the tablet’s pen shortcuts. The system may reserve the button."), 14, PageChrome.INK));
            status = PageChrome.section(a, prefs(a).getInt(KEY, 0) == 0
                    ? PageChrome.label(a, "بانتظار الضغطة…", "Waiting for a press…")
                    : PageChrome.label(a, "زر معيّن مسبقًا. اضغط لاختباره.", "Button mapped. Press to test."));
            status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            status.setTag("honor_status");
            content.addView(status);
            shell.addView(PageChrome.scroll(a,content),new LinearLayout.LayoutParams(-1,-2,1f));
            shell.addView(PageChrome.line(a));
            TextView reset = PageChrome.action(a, PageChrome.label(a,"تلقائي","Auto"),false, () -> {
                prefs(a).edit().remove(KEY).remove(SCAN).remove(SOURCE).apply();
                dismiss();
            });
            save = PageChrome.action(a, PageChrome.label(a,"حفظ","Save"),true, () -> {
                prefs(a).edit().putInt(KEY,key).putInt(SCAN,scan).putInt(SOURCE,device).apply();
                dismiss();
            });
            save.setEnabled(false);
            save.setAlpha(.4f);
            shell.addView(PageChrome.actions(a,reset,save));
            setContentView(shell);
        }
        @Override public void show() {
            super.show();
            getWindow().setBackgroundDrawableResource(android.R.color.transparent);
            getWindow().setLayout(Math.min(PageChrome.dp(host,440), host.getResources().getDisplayMetrics().widthPixels-PageChrome.dp(host,28)), -2);
        }
        void detect(int id, int sc, int origin) {
            if (save.isEnabled() && key==id && scan==sc && device==origin) return;
            key=id; scan=sc; device=origin;
            status.setText(PageChrome.label(host, "وصلت الضغطة. اضغط حفظ لاعتماد الزر.", "Press detected. Save to use this button."));
            save.setEnabled(true);
            save.setAlpha(1f);
        }
        @Override public boolean dispatchKeyEvent(KeyEvent e) {
            if (!candidate(e)) return super.dispatchKeyEvent(e);
            if (e.getAction()==KeyEvent.ACTION_DOWN && e.getRepeatCount()==0)
                detect(e.getKeyCode()+1, e.getScanCode(), identity(e));
            return true;
        }
        boolean probe(MotionEvent e) {
            if (!stylus(e)) return false;
            int mask = e.getActionMasked()==MotionEvent.ACTION_BUTTON_PRESS ? e.getActionButton() : e.getButtonState();
            int button = selectButton(mask);
            if (button==0) return false;
            detect(-button,0,0);
            return true;
        }
        @Override public boolean dispatchGenericMotionEvent(MotionEvent e) { return probe(e) || super.dispatchGenericMotionEvent(e); }
        @Override public boolean dispatchTouchEvent(MotionEvent e) { return probe(e) || super.dispatchTouchEvent(e); }
    }

    static boolean candidate(KeyEvent e) {
        int code=e.getKeyCode();
        // Do not learn typing, navigation, volume or power keys.
        return (code>=308 && code<=311) || (code>=500 && code<65536)
                || code==KeyEvent.KEYCODE_PAGE_UP || code==KeyEvent.KEYCODE_PAGE_DOWN
                || (code>=KeyEvent.KEYCODE_F1 && code<=KeyEvent.KEYCODE_F12)
                || (code==KeyEvent.KEYCODE_UNKNOWN && e.getScanCode()>0 && e.getDevice()!=null)
                || (e.isFromSource(InputDevice.SOURCE_STYLUS) && code==KeyEvent.KEYCODE_BUTTON_THUMBL);
    }

    private static int identity(KeyEvent e) {
        InputDevice d=e.getDevice();
        return d==null ? e.getSource() : 31*d.getDescriptor().hashCode()+e.getSource();
    }

    static boolean matches(SharedPreferences p, KeyEvent e, boolean honor) {
        if (!candidate(e)) return false;
        int learned=p.getInt(KEY,0);
        int code=e.getKeyCode();
        if (learned!=0) return learned==code+1 && p.getInt(SCAN,0)==e.getScanCode() && p.getInt(SOURCE,0)==identity(e);
        boolean pen=e.isFromSource(InputDevice.SOURCE_STYLUS);
        InputDevice device=e.getDevice();
        if (device!=null) {
            String name=device.getName().toLowerCase(Locale.ROOT);
            pen |= name.contains("stylus") || name.contains("pencil") || name.contains("pen");
            honor |= pen && name.contains("honor");
        }
        return honor && ((code>=308 && code<=309) || code==601 || code==718 || pen);
    }

    private static boolean stylus(MotionEvent e) {
        return e.isFromSource(InputDevice.SOURCE_STYLUS) || (e.getPointerCount()>0 && e.getToolType(0)==MotionEvent.TOOL_TYPE_STYLUS);
    }

    private static int selectButton(int mask) {
        if ((mask & PRIMARY)!=0) return PRIMARY;
        if ((mask & SECONDARY)!=0) return SECONDARY;
        return Integer.lowestOneBit(mask & BUTTONS);
    }

    private static void prepare(Activity a) {
        if (editor.get()!=a) {
            editor=new WeakReference<>(a);
            pressed=false;
            lastTime=-1;
        }
    }

    private static void fire(Activity a,int command,long when,boolean key) {
        // Some drivers deliver a single press over both Android input channels.
        if (lastTime>=0 && key!=lastKey && Math.abs(when-lastTime)<160) return;
        lastKey=key;
        lastTime=when;
        XiaomiPenHelper.bindEditor(a);
        XiaomiPenHelper.executeAction(command);
    }

    public static boolean key(Activity a,KeyEvent e) {
        if (!candidate(e)) return false;
        int command=action(a);
        if (command==0 || !matches(prefs(a),e,HONOR)) return false;
        prepare(a);
        if (e.getAction()==KeyEvent.ACTION_DOWN && e.getRepeatCount()==0) fire(a,command,e.getEventTime(),true);
        return true;
    }

    public static boolean motion(Activity a,MotionEvent e) {
        if (!stylus(e)) return false;
        int type=e.getActionMasked();
        boolean release=type==MotionEvent.ACTION_BUTTON_RELEASE;
        boolean down=type==MotionEvent.ACTION_BUTTON_PRESS;
        if (!down && !release && !pressed && (e.getButtonState()&BUTTONS)==0) return false;
        int command=action(a);
        if (command==0) return false;
        int learned=prefs(a).getInt(KEY,0);
        if (learned>0 || (learned==0 && !HONOR)) return false;
        prepare(a);
        int mask=learned<0 ? (-learned & BUTTONS) : BUTTONS;
        boolean active=(e.getButtonState()&mask)!=0;
        if (down || release) {
            if ((e.getActionButton()&mask)==0) return false;
            active=down;
        }
        if (type==MotionEvent.ACTION_CANCEL || type==MotionEvent.ACTION_HOVER_EXIT) active=false;
        boolean prior=pressed;
        pressed=active;
        if (active && !prior) fire(a,command,e.getEventTime(),false);
        return prior || active || release;
    }

    public static boolean touch(Context context,MotionEvent e) {
        if (!pressed && (e.getButtonState()&BUTTONS)==0) return false;
        return context instanceof Activity && motion((Activity)context,e);
    }
}
