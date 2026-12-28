"""Great Notes 29: remove legacy prompts at the entry points, retaining live service errors."""
from pathlib import Path
import re,sys,shutil
src=Path(__file__).resolve().parent/'google'/'smali'
out=Path(sys.argv[1])/'smali29'
base='com/flexcil/flexcilnote/'
main=base+'MainActivity'
writer=base+'activities/WritingViewActivity'
edits={}
def get(file):
    return edits.get(file) or (src/(file+'.smali')).read_text()
def patch(file,sig,fn):
    text=get(file)
    matches=list(re.finditer(r'(?ms)^\.method [^\n]* '+re.escape(sig)+r'[^\n]*\n.*?^\.end method',text))
    assert len(matches)==1,(file,sig,len(matches))
    m=matches[0]
    body=fn(m[0])
    assert m[0]!=body,(file,sig)
    edits[file]=text[:m.start()]+body+text[m.end():]
def stub(file,sig,marker,body='    .locals 0\n    return-void'):
    def replace(s):
        assert marker in s,(file,sig,marker)
        return s.splitlines()[0]+'\n'+body+'\n.end method'
    patch(file,sig,replace)
def cut(text,after,start,end,*markers):
    i=text.index(start,text.index(after)+len(after))
    j=text.index(end,i)
    for marker in markers: assert marker in text[i:j],marker
    return text[:i]+text[j:]
def startup(s):
    s=cut(s,'MainActivity;->P(Z)V','    invoke-static {}, Lp5/b;->d()Z','    :cond_42\n    :goto_20','isShownAppIntroPopup','LQ4/i0;','LL7/A;')
    s=cut(s,'    :catch_0\n    :cond_4b','    invoke-static {p0}, LW4/f;->n(', '    :cond_50\n    :goto_26','LW4/a;','flexcil_ad_splash_update_time')
    assert 'openeditnote' in s and 'LQ4/i0;' not in s
    return s
patch(main,'onCreate(Landroid/os/Bundle;)V',startup)
for sig in ['c(Landroid/content/Context;)Z','n(Lcom/flexcil/flexcilnote/MainActivity;)Z']:
    stub('W4/f',sig,'flexcil_ad_splash_pref','    .locals 1\n    const/4 v0, 0x0\n    return v0')
stub('p6/d','d(Landroid/content/Context;Lr6/b;)V','Lp6/d$a;')
patch('T5/i','b1(Ljava/lang/String;)V',lambda s:cut(s,'if-nez v0, :cond_f','    iget-object p1, v4, LJ4/a;->q:Ljava/lang/Integer;','    :cond_e\n','LQ4/A0;','LQ4/y0;'))
grid=base+'ui/ballonpopup/documentfragment/DocumentGridFileItemPopupLayout'
def no_web(s):
    mark='    iput-object v0, v4, L'+grid+';->y:Landroid/view/View;'
    head,tail=s.split(mark)
    assert '0x7f0801d7' in head and 'LB5/A;->l' in tail and '->e()V' in tail
    return head+mark+'''
    if-eqz v0, :skip_web
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :skip_web
    invoke-virtual {v4}, L'''+grid+''';->e()V
    return-void
.end method'''
patch(grid,'onFinishInflate()V',no_web)
stub('T5/i','X(Ljava/lang/String;)V','webViewerUseCountForPopup')
stub('T5/i','w1()V','0x7f12039e')
stub(main,'J0(ZLkotlin/jvm/functions/Function0;)V','WV-NOTICE-3')
stub(main,'S0(Ljava/lang/String;)V','webviewer')
stub(writer,'U(Lcom/flexcil/flexcilnote/store/utils/FlexcilShopContentCategory;)V','0x7f12039f')
for sig,marker in [('i0()V','36a'),('u1()V','36e'),('v1()V','36c')]:
    stub('g6/h',sig,'0x7f120'+marker)
def guard(s):
    assert re.search(r'\.locals [1-9]',s)
    pos=s.index('\n',s.index('.locals '))
    ret='return-void'
    if 'invokeSuspend(' in s:
        check='invoke-static {p1}, Lnc/n;->b(Ljava/lang/Object;)V'
        pos=s.index(check)+len(check)
        ret='sget-object v0, Lnc/B;->a:Lnc/B;\n    return-object v0'
    return s[:pos]+'''
    invoke-static {}, LZ4/t0;->b()Z
    move-result v0
    if-nez v0, :service_live
    invoke-static {}, LZ4/t0;->g()Z
    move-result v0
    if-nez v0, :service_live
    '''+ret+'''
    :service_live
'''+s[pos:]
for sig in ('b()V','o()V'):
    patch(main,sig,guard)
for file in ('Q4/Y0$b','M7/N$a','f5/T0',main+'$l'):
    patch(file,'invokeSuspend(',guard)
patch(main+'$R','b(LC7/Q0;LC7/R0;)V',guard)
targets={
'ui/trial/StandardColorTrialLayout':'741 1ce',
'writingView/sidearea/bookmark/b':'1ce',
'writingView/sidearea/annotation/e':'190 1ce',
'ui/ballonpopup/viewsettings/PentoolbarManagementLayout':'73b 1ce',
'ui/movablepopup/stickynote/StickynotePropertyPopupLayout':'331',
'ui/ballonpopup/sticker/h':'660 661 662',
'filemanager/store/main/FlexcilStoreMainLayout':'2ed',
'filemanager/store/main/FSMainOBTLayout':'334 337',
'ui/slideup/SettingSyncCloudLayout$e':'2f5',
}
api='Lpersonal/GreatNotesBranding;->hideOffer(Landroid/view/View;)V'
for name,ids in targets.items():
    f=base+name
    s=get(f)
    for id in ids.split():
        pattern=r'(?s)const [pv]\d+, 0x7f080'+id+r'\n.{0,180}?->findViewById\(I\)Landroid/view/View;\s+move-result-object ([pv]\d+)'
        matches=list(re.finditer(pattern,s))
        assert len(matches)==1,(name,id,len(matches))
        m=matches[0]
        reg=m[1]
        if id in ('331','190','73b','2f5'):
            # Override only the visibility writes to this specific offer, never sibling controls.
            owner='v11' if id=='2f5' else 'v1'
            end=s.index('.end method',m.end())
            chunk=s[m.end():end]
            pat=r'invoke-virtual \{'+owner+r', v\d+\}, Landroid/view/View;->setVisibility\(I\)V'
            count=2 if id in ('331','2f5') else 1
            chunk,n=re.subn(pat,'invoke-static {'+owner+'}, '+api,chunk,count=count)
            assert n==count,(name,id,n)
            s=s[:m.end()]+chunk+s[end:]
        else:
            s=s[:m.end()]+'\n    invoke-static/range {'+reg+' .. '+reg+'}, '+api+s[m.end():]
    edits[f]=s
# Remove the store tip only for the planner footer, leaving all selectable templates intact.
def planner_footer(s):
    i=s.index('    :cond_0\n    const-string v3, "toLowerCase(...)"')
    j=s.index('    :cond_4\n',i)
    assert '0x7f12035a' in s[i:j] and 'TYPE_FOOTER' in s[:i] and 'const/16 v9, 0x8' in s[:i]
    return s[:i]+"""
    :cond_0
    iget-object v11, v2, LP6/j$a;->n:Landroid/widget/RelativeLayout;
    if-eqz v11, :cond_2a
    invoke-virtual {v11, v9}, Landroid/view/View;->setVisibility(I)V
    goto/16 :goto_7

"""+s[j:]
patch('P6/j','onBindViewHolder(',planner_footer)
def planner_banner(s):
    i=s.index('    const v2, 0x7f080202')
    j=s.index('    :goto_3\n',i)
    assert '0x7f080597' in s[:i] and '0x7f08027b' in s[:i]
    assert 'Lp5/b;->a()V' in s[i:j] and 'LC7/k1;' in s[i:j]
    return s[:i]+"""
    invoke-static {}, Lp5/b;->a()V
    if-eqz v0, :goto_3
    const/16 v3, 0x8
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

"""+s[j:]
patch('Q4/X0','invokeSuspend(',planner_banner)
for f in ['L6/x','B5/D',base+'ui/modalpopup/sync/FirstSyncDecisionLayout','Q4/r0','Q4/s0',main+'$g0$c',base+'ui/slideup/SettingBackupLayout',base+'writingView/WritingFragment',base+'pdfNavigation/PDFPagesNavigationLayout',base+'filemanager/trash/TrashLayout']:
    assert f not in edits and (src/(f+'.smali')).is_file(),f
for f,t in edits.items():
    for m in re.findall(r'(?ms)^\.method .*?^\.end method',t):
        labels=re.findall(r'(?m)^    :([a-zA-Z_0-9]+)$',m)
        refs=re.findall(r'(?:if-[^\n]*, |goto[^ ]* ):(\w+)',m)
        assert set(refs)<=set(labels),(f,set(refs)-set(labels))
if sys.argv[1]!='--check':
    shutil.copytree(src,out,dirs_exist_ok=True)
    for f,t in edits.items(): (out/(f+'.smali')).write_text(t)
print('Section 11, patched',len(edits),'classes. Protected views and branch targets checked.')
