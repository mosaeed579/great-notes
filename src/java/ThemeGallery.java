package personal;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import static personal.PageChrome.dp;
import static personal.PageChrome.label;

final class ThemeGallery {
    private final Context c;
    private final LinearLayout grid;
    private final TextView title, more;
    private final Sample sample;
    private final View[] tiles=new View[ThemeCatalog.ALL.length];
    private boolean expanded;
    private int selected;
    private boolean dark,black;
    int selection(){ return selected; }

    ThemeGallery(LinearLayout body,int current) {
        c=body.getContext();
        selected=ThemeChoice.current(c);
        LinearLayout header=new LinearLayout(c);
        header.setGravity(Gravity.CENTER_VERTICAL);
        title=PageChrome.section(c,"");
        header.addView(title,new LinearLayout.LayoutParams(0,-2,1));
        more=PageChrome.action(c,"",true,()->{expanded=!expanded;refresh();});
        more.setTag("theme_expand");
        more.setPaddingRelative(dp(c,8),0,dp(c,4),0);
        header.addView(more);
        body.addView(header);
        sample=new Sample(c);
        body.addView(sample,new LinearLayout.LayoutParams(-1,dp(c,89)));
        grid=PageChrome.vertical(c);
        grid.setTag("theme_grid");
        int top=dp(c,10);
        grid.setPadding(0,top,0,top);
        body.addView(grid);
        mode(current);
    }

    void mode(int mode) {
        dark=mode>=ThemeMode.DARK || (mode==ThemeMode.SYSTEM &&
            (c.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)==Configuration.UI_MODE_NIGHT_YES);
        black=mode==ThemeMode.AMOLED;
        refresh();
    }
    private void refresh() {
        ThemeChoice choice=ThemeCatalog.ALL[selected];
        title.setText(label(c,"الألوان","Colors")+" · "+choice.title(c));
        more.setText(expanded?label(c,"عرض أقل","Show less"):label(c,"كل الثيمات (٢٧)","All themes (27)"));
        sample.invalidate();
        grid.removeAllViews();
        // The collapsed gallery keeps the chosen color visible and always retains Classic.
        int count=expanded?tiles.length:6;
        LinearLayout row=null;
        for(int i=0;i<count;i++) {
            if(i%3==0) {
                row=new LinearLayout(c);
                row.setBaselineAligned(false);
                grid.addView(row,new LinearLayout.LayoutParams(-1,-2));
            }
            int index= !expanded && i==5 && selected>=6 ? selected:i;
            if(tiles[index]==null) tiles[index]=tile(index);
            View item=tiles[index];
            PageChrome.detach(item);
            item.setSelected(index==selected);
            item.setBackground(PageChrome.selectable(c,index==selected,9));
            item.invalidate();
            ((LinearLayout)item).getChildAt(0).invalidate();
            LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,-2,1);
            lp.setMargins(dp(c,2),dp(c,2),dp(c,2),dp(c,2));
            row.addView(item,lp);
        }
        for(int i=count;i%3!=0;i++) row.addView(new View(c),new LinearLayout.LayoutParams(0,1,1));
    }

    private View tile(int id) {
        LinearLayout tile=PageChrome.vertical(c);
        tile.setGravity(Gravity.CENTER);
        tile.setTag("theme_"+id);
        tile.setFocusable(true);
        tile.setPadding(0,dp(c,7),0,dp(c,6));
        String name=ThemeCatalog.ALL[id].title(c);
        tile.setContentDescription(name);
        View swatch=new View(c) {
            final Paint p=new Paint(Paint.ANTI_ALIAS_FLAG);
            @Override protected void onDraw(Canvas canvas) {
                float u=getHeight()/30f;
                ThemeChoice tone=ThemeCatalog.ALL[id];
                p.setStyle(Paint.Style.FILL);
                p.setColor(tone.bar(dark,black));
                canvas.drawCircle(15*u,15*u,13*u,p);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(1*u);
                p.setColor(dark?0x55ffffff:0x33000000);
                canvas.drawCircle(15*u,15*u,13*u,p);
                p.setStyle(Paint.Style.FILL);
                p.setColor(tone.accent(dark));
                canvas.drawCircle(33*u,15*u,14*u,p);
                if(selected==id) {
                    p.setColor(Color.luminance(p.getColor())>.42 ? Color.BLACK:Color.WHITE);
                    p.setStrokeCap(Paint.Cap.ROUND);p.setStrokeWidth(2.2f*u);
                    canvas.drawLine(27*u,15*u,31*u,19*u,p);
                    canvas.drawLine(31*u,19*u,39*u,11*u,p);
                }
            }
        };
        swatch.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        tile.addView(swatch,new LinearLayout.LayoutParams(dp(c,49),dp(c,30)));
        TextView text=PageChrome.text(c,name,13,PageChrome.INK);
        text.setGravity(Gravity.CENTER);
        text.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        text.setPaddingRelative(dp(c,2),dp(c,3),dp(c,2),0);
        tile.addView(text,new LinearLayout.LayoutParams(-1,-2));
        tile.setOnClickListener(v->{
            if(selected==id) return;
            int old=selected;
            selected=id;
            for(int n:new int[]{old,selected}) {
                tiles[n].setSelected(n==id);
                tiles[n].setBackground(PageChrome.selectable(c,n==id,9));
                ((LinearLayout)tiles[n]).getChildAt(0).invalidate();
            }
            title.setText(label(c,"الألوان","Colors")+" · "+name);
            sample.invalidate();
        });
        return tile;
    }

    private final class Sample extends View {
        final Paint p=new Paint(Paint.ANTI_ALIAS_FLAG);
        Sample(Context context) {
            super(context);
            setTag("theme_sample");
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }
        void rect(Canvas cv,float x,float y,float w,float h,float r,int color){
            p.setColor(color); cv.drawRoundRect(x,y,x+w,y+h,r,r,p);
        }
        @Override protected void onDraw(Canvas cv){
            ThemeChoice t=ThemeCatalog.ALL[selected];
            int bg=t.surface(dark,black), accent=t.accent(dark), top=t.bar(dark,black), card=t.panel(dark,black);
            int ink=dark?0xfff1f2f6:0xff232730;
            int line=PageChrome.mix(bg,ink,.18f);
            float u=getHeight()/89f;
            float w=getWidth()/u;
            cv.scale(u,u);
            boolean rtl=FlexcilPanels.arabic(c);
            rect(cv,0,0,w,89,11,line);
            rect(cv,1,1,w-2,87,10,bg);
            rect(cv,1,1,w-2,32,10,top);
            rect(cv,1,20,w-2,13,0,top);
            rect(cv,1,33,w-2,1,0,line);
            p.setTextSize(13);p.setColor(ink);p.setTypeface(Typeface.DEFAULT_BOLD);
            p.setTextAlign(rtl?Paint.Align.RIGHT:Paint.Align.LEFT);
            cv.drawText(label(c,"المستندات","Documents"),rtl?w-14:14,22,p);
            if(rtl){cv.translate(w,0);cv.scale(-1,1);}
            for(int i=0;i<3;i++) rect(cv,w-35+8*i,15,4,4,2,accent);
            rect(cv,12,43,w-64,36,7,card);
            rect(cv,19,49,18,23,3,accent);
            rect(cv,23,55,10,2,1,card);
            rect(cv,23,60,7,2,1,card);
            rect(cv,47,53,Math.min(112,w*.33f),4,2,PageChrome.mix(card,ink,.73f));
            rect(cv,47,64,Math.min(65,w*.20f),3,1.5f,PageChrome.mix(card,ink,.30f));
            rect(cv,w-42,46,30,30,15,accent);
            int plus=Color.luminance(accent)>.42?Color.BLACK:Color.WHITE;
            rect(cv,w-34,60,14,2,1,plus); rect(cv,w-28,54,2,14,1,plus);
        }
    }
}
