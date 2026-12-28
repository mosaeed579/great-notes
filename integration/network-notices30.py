"""Suppress generic connection messages at their UI entry points."""
from pathlib import Path
import re
import sys

staging = Path(sys.argv[1]) / 'smali29'
base = 'com/flexcil/flexcilnote/'

def edit(class_name, signature, transform):
    path = staging / (class_name + '.smali')
    source = path.read_text()
    pattern = r'(?ms)^\.method [^\n]* ' + re.escape(signature) + r'[^\n]*\n.*?^\.end method'
    matches = list(re.finditer(pattern, source))
    assert len(matches) == 1, (class_name, signature)
    method = matches[0]
    updated = transform(method[0])
    assert updated != method[0], class_name
    labels = set(re.findall(r'(?m)^    :(\w+)$', updated))
    jumps = set(re.findall(r'(?:if-[^\n]*, |goto[^ ]* ):(\w+)', updated))
    assert jumps <= labels, (class_name, jumps - labels)
    path.write_text(source[:method.start()] + updated + source[method.end():])

def silence_toast_only_coroutine(method):
    assert method.count('0x7f12018e') == 1
    calls = re.findall(r'(?m)^    invoke-[^\n]+?, (L[^;]+;->[^\n]+)$', method)
    assert calls.count('Landroid/widget/Toast;->show()V') == 1
    assert set(calls) <= {
        'Lnc/n;->b(Ljava/lang/Object;)V',
        'Landroid/view/View;->getContext()Landroid/content/Context;',
        'Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;',
        'Landroid/widget/Toast;->show()V',
    }, calls
    return method.splitlines()[0] + '''
    .locals 1

    invoke-static {p1}, Lnc/n;->b(Ljava/lang/Object;)V
    sget-object v0, Lnc/B;->a:Lnc/B;
    return-object v0
.end method'''

for name in ('L7/P$a', 'Q4/N', 'Q4/y0', 'Q4/Y0$a',
             base + 'MainActivity$i0', base + 'MainActivity$Y',
             base + 'ui/slideup/SettingSyncCloudLayout$b'):
    edit(name, 'invokeSuspend(', silence_toast_only_coroutine)

def remove_reader_sync_notice(method):
    offset = method.index('    :goto_0\n') + len('    :goto_0\n')
    end = method.index('    goto/16 :goto_4\n', offset)
    assert '0x7f12018e' in method[offset:end] and 'LP4/q;-><init>' in method[offset:end]
    return method[:offset] + method[end:]

edit('M7/l', 'onClick(Landroid/view/View;)V', remove_reader_sync_notice)

def remove_store_toast(method):
    offset = method.index('    if-nez v0, :cond_8\n') + len('    if-nez v0, :cond_8\n')
    end = method.index('    goto :goto_5\n', offset)
    assert '0x7f1204ca' in method[offset:end] and 'Toast;->show()V' in method[offset:end]
    return method[:offset] + '\n' + method[end:]

for name in ('g6/h', 'U5/f'):
    edit(name, 'onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V', remove_store_toast)

def remove_store_snackbar(method):
    offset = method.index('    :goto_6\n') + len('    :goto_6\n')
    end = method.index('    :cond_25\n', offset)
    assert '0x7f12018e' in method[offset:end]
    assert 'Lcom/google/android/material/snackbar/Snackbar;-><init>' in method[offset:end]
    return method[:offset] + '    return-void\n\n' + method[end:]

edit(base + 'store/FlexcilStoreActivity', 'onCreate(Landroid/os/Bundle;)V', remove_store_snackbar)
print('Removed generic connection toasts and snackbar; service error propagation retained.')
