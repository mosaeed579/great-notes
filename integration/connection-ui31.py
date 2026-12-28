"""Filter dynamically forwarded connection notices at the app's UI boundaries."""
from pathlib import Path
import re
import sys

root = Path(sys.argv[1]) / 'smali29'
bridge = 'Lpersonal/NetworkNotices;'
toast = 'Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;'
replacement = bridge + '->makeToast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;'
skipped = ('android', 'androidx', 'com', 'kotlin', 'okhttp3', 'org')
redirected = 0
for path in root.rglob('*.smali'):
    relative = path.relative_to(root)
    if relative.parts[0] in skipped and relative.parts[:3] != ('com', 'flexcil', 'flexcilnote'):
        continue
    source = path.read_text()
    if toast in source:
        redirected += source.count(toast)
        path.write_text(source.replace(toast, replacement))

def insert(filename, method, anchor, code):
    path = root / filename
    source = path.read_text()
    pattern = r'(?ms)^\.method [^\n]* ' + re.escape(method) + r'[^\n]*\n.*?^\.end method'
    match, = re.finditer(pattern, source)
    assert match[0].count(anchor) == 1, filename
    body = match[0].replace(anchor, anchor + code, 1)
    path.write_text(source[:match.start()] + body + source[match.end():])

insert('L7/M.smali', 'invoke()Ljava/lang/Object;', '    :cond_0\n', '''
    iget-object v3, v11, LL7/M;->d:Ljava/lang/String;
    invoke-static {v2, v3}, Lpersonal/NetworkNotices;->isConnectionMessage(Landroid/content/Context;Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :hide_connection_notice

    iget-object v3, v11, LL7/M;->c:Ljava/lang/String;
    invoke-static {v2, v3}, Lpersonal/NetworkNotices;->isConnectionMessage(Landroid/content/Context;Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :show_dialog

    :hide_connection_notice
    sget-object v0, Lnc/B;->a:Lnc/B;
    return-object v0

    :show_dialog
''')

insert('com/flexcil/flexcilnote/ui/modalpopup/ModalPopupContainerLayout.smali',
       'e(Landroid/view/ViewGroup;Landroid/util/SizeF;)V',
       '    .locals 5\n', '''
    invoke-static {p1}, Lpersonal/NetworkNotices;->isConnectionPopup(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :show_content
    return-void

    :show_content
''')

assert redirected > 50
print(f'Filtered dynamic app toasts at {redirected} call sites and two shared dialog presenters.')
