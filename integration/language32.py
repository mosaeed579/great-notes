"""Make application-level string lookups follow the app language."""
from pathlib import Path
import sys

name = 'com/flexcil/flexcilnote/FlexcilNoteApplication.smali'
path = Path(sys.argv[1]) / 'smali29' / name
source = path.read_text()
assert '.method public getResources(' not in source
marker = '# virtual methods\n'
assert source.count(marker) == 1
method = """
.method public getResources()Landroid/content/res/Resources;
    .locals 1

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :use_base

    invoke-static {v0}, Lpersonal/AppLanguage;->applicationResources(Landroid/content/Context;)Landroid/content/res/Resources;
    move-result-object v0
    return-object v0

    :use_base
    invoke-super {p0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    return-object v0
.end method

"""
path.write_text(source.replace(marker, marker + method, 1))

relative = 'com/flexcil/flexcilnote/xiaomi/XiaomiPenHelper.smali'
source = (Path(__file__).parent / 'google/smali_classes2' / relative).read_text()
old = 'invoke-static {v1}, Lpersonal/StylusSettings;->formatHoldDelay(I)Ljava/lang/String;'
new = ('invoke-static {v0, v1}, Lpersonal/StylusSettings;'
       '->formatHoldDelay(Landroid/content/Context;I)Ljava/lang/String;')
assert source.count(old) == 1
(Path(sys.argv[1]) / 'XiaomiPenHelper.smali').write_text(source.replace(old, new))
