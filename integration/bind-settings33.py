"""Bind static settings text and control state at the native UI boundary."""
from pathlib import Path
import re
import sys

root = Path(sys.argv[1]) / 'smali29'
ui = root / 'com/flexcil/flexcilnote/ui'
hosts = [
    'slideup/SettingLayout', 'slideup/SettingGeneralLayout', 'slideup/SettingViewerLayout',
    'slideup/SettingAudioRecordLayout', 'slideup/SettingLabLayout', 'slideup/SettingBackupLayout',
    'slideup/SearchOptionBallonLayout', 'slideup/PDFExportOptionLayout',
    'ballonpopup/viewsettings/WritingViewSettingsLayout',
    'ballonpopup/viewsettings/PentoolbarManagementLayout', 'ballonpopup/pentools/PenEditingLayout',
    'ballonpopup/eraseredit/EraserEditingLayout', 'ballonpopup/lasso/LassoConfigLayout',
    'ballonpopup/laser/LaserEdtingLayout',
]
for host in hosts:
    path = (ui / host).with_suffix('.smali')
    source = path.read_text()
    method, = re.finditer(r'(?ms)^\.method [^\n]* onFinishInflate\(\)V\n.*?^\.end method', source)
    original = method[0]
    call = '    invoke-static/range {p0 .. p0}, Lpersonal/ControlText;->bindSettings(Landroid/view/View;)V\n'
    updated, count = re.subn(r'(?m)^    return-void$', call + '    return-void', original)
    assert count > 0, host
    path.write_text(source[:method.start()] + updated + source[method.end():])

path = root / 'androidx/appcompat/widget/SwitchCompat.smali'
source = path.read_text()
for which, field, on in [('On', 'F', '0x1'), ('Off', 'H', '0x0')]:
    anchor = f'    iput-object p1, v2, Landroidx/appcompat/widget/SwitchCompat;->{field}:Ljava/lang/CharSequence;'
    assert source.count(anchor) == 1, which
    source = source.replace(anchor, '''    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, ''' + on + '''
    invoke-static {v0, p1, v1}, Lpersonal/ControlText;->switchState(Landroid/content/Context;Ljava/lang/CharSequence;Z)Ljava/lang/CharSequence;
    move-result-object p1

''' + anchor)
path.write_text(source)
print(f'Localized settings content in {len(hosts)} native panels and the shared support-library switch.')
