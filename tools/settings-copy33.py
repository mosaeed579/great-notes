"""Collect translatable fixed labels from the app's settings and tool layouts."""
from pathlib import Path
import json
import re
import subprocess
import sys
import zipfile

from arabic26 import translations

destination = Path(sys.argv[1]) / 'generated/SettingsCopy.java'
base = Path(sys.argv[4])
aapt = Path(sys.argv[2])
rows = {}
entry = None
for line in Path(sys.argv[3]).read_text().splitlines():
    heading = re.match(r'^    resource 0x7f12([0-9a-f]{4}) string/([^ ]+)', line)
    if heading:
        entry = int(heading[1], 16)
        rows[entry] = {}
    elif line.startswith('  type '):
        entry = None
    elif entry is not None:
        value = re.match(r'^      \((|ar)\) "(.*)"$', line)
        if value:
            rows[entry][value[1]] = value[2]

names = re.compile(r'filem_setting_(?:layout|general|viewer|audiorecord|lab|backup)|'
                   r'writingview_settings_layout|pentoolbar_management|'
                   r'ballon_(?:pen_editt|eraser|lasso|laser)|pdf_export_option|search_option')
text_ref = re.compile(r'android:(?:text|contentDescription|hint)\([^)]*\)=@0x7f12([0-9a-f]{4})')
references = set()
with zipfile.ZipFile(base) as archive:
    for filename in archive.namelist():
        if re.match(r'res/layout[^/]*/', filename) and names.search(filename):
            xml = subprocess.check_output(
                [str(aapt), 'dump', 'xmltree', str(base), '--file', filename], text=True)
            references.update(int(value, 16) for value in text_ref.findall(xml))

arabic = translations()
labels = {}
ambiguous = set()
for id in sorted(references):
    row = rows[id]
    default = row.get('')
    translated = arabic.get(id, row.get('ar'))
    if not default or not translated or default == translated or '%' in default or '\\' in default:
        continue
    previous = labels.get(default)
    if previous and previous[0] != translated:
        ambiguous.add(default)
    else:
        labels[default] = translated, id

destination.write_text('''package personal;

final class SettingsCopy {
    private SettingsCopy() {}

    static int resource(String text) {
        switch (text) {
''' + ''.join(f'            case {json.dumps(label, ensure_ascii=False)}: return 0x7f12{id:04x};\n'
              for label, (_, id) in labels.items() if label not in ambiguous)
    + '''            default: return 0;
        }
    }
}
''')
print(f'Found {len(labels) - len(ambiguous)} fixed labels in {len(references)} settings resources')
