"""Build app-owned Android color tables. Preview colors and runtime colors share one source."""
import sys, subprocess, re, json, zipfile
from pathlib import Path
stage,sdk,platform,reference=map(Path,sys.argv[1:])
src=reference.read_text()
package='com.greatnotes.personal'
# label, Arabic, day accent, day ground, night accent, night ground
rows = """Classic|الأصلي|4793ef|ffffff|ffc546|000000
Sand|الرمال|925515|fff6e6|ffcc87|231c14
Lagoon|البحيرة|006d75|ecf9fa|57dfdf|0b2126
Iris|السوسن|6843bf|f6f2ff|c3adff|201a32
Rose|الورد|ad355f|fff1f5|ff9ebe|2b1822
Forest|الغابة|226243|eff8ed|8fdda5|10251c
Ocean|المحيط|1855b5|eef5ff|88baff|101d32
Saffron|الزعفران|895800|fffae0|ffda54|241e0c
Orchid|الأوركيد|912ca0|fff1ff|ee99f6|2a162d
Clay|الطين|a04324|fff1e8|ff9e7b|2c1913
Sage|المريمية|526327|f5f8e8|c1d78a|202513
Graphite|الجرافيت|454c59|f2f3f5|cdd4e1|191b1f
Mint|النعناع|006a50|e8fcf3|65edbc|09261d
Denim|الدنيم|36567c|edf4fb|a7c8ee|17202d
Plum|البرقوق|753567|fdf3fa|edaada|281b29
Espresso|القهوة|6e4533|f8f1eb|dfb89a|261c19
Cherry|الكرز|ae1d39|fff2f2|ff899b|2c1119
Glacier|الجليد|006289|e9f8ff|6bd4ff|0c202e
Moss|الطحالب|3c6811|f3fbe7|b2e967|182408
Indigo|النيلي|3e43a7|f2f3ff|a2aaff|161931
Apricot|المشمش|a84800|fff4e3|ffb368|2f1d10
Peacock|الطاووس|00635f|e7f8f7|6cdad0|092223
Berry|التوت|993269|fff2fa|ff94cf|2d1527
Lavender|الخزامى|704796|faf5ff|d9b7ff|251b30
Midnight|منتصف الليل|263f75|edf0f7|9cacff|090e1f
Copper|النحاس|864524|fff3ea|eeb580|2b1d16
Jade|اليشم|116049|eaf5f1|7ad7aa|0d201e""".splitlines()
def mix(a,b,t):
    return ''.join('%02x'%round(int(a[n:n+2],16)*(1-t)+int(b[n:n+2],16)*t) for n in (0,2,4))
def luminance(c):
    values=[int(c[i:i+2],16)/255 for i in (0,2,4)]
    return sum(w*(v/12.92 if v<0.04045 else ((v+.055)/1.055)**2.4) for w,v in zip([.2126,.7152,.0722],values))
def contrast(a,b):
    x,y=sorted((luminance(a),luminance(b)))
    return (y+.05)/(x+.05)
def ids(numbers):return {int(x,16) for x in numbers.split()}
base=ids('072 111 116 190 1b3 21b')
bar=ids('06b 07a 07b 092 0e5 19c 203 231')
panel=ids('09a 09b 108 17b')
selected=ids('193 058 04b 1ad')
accent=ids('049 04e 050 051 059 05a 05b 05c 094 097 099 0a0 0b0 0b5 0b6 0b9 0c8 0ca 0ef 0fa 10a 10f 112 118 11b 125 127 129 131 158 15a 17d 182 186 192 194 19a 1bb 1f1 1f5 205 215 220 224 22e')
allids=base|bar|panel|selected|accent|ids('196 0b7 19b 09e')
names={int(n,16):k for n,k in re.findall(r'resource 0x7f05(....) color/(\w+) PUBLIC',src) if int(n,16) in allids}
assert names.keys()==allids
print('Surfaces:',[names[x] for x in sorted(allids-accent)])
work=stage/'theme-build'
for folder in ['values','values-night']:(work/'res'/folder).mkdir(parents=True,exist_ok=True)
(work/'ids').write_text(''.join(f'{package}:color/{name} = 0x7f05{n:04x}\n' for n,name in names.items()))
(work/'AndroidManifest.xml').write_text(f'<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="{package}"/>')
def cmd(*args):return subprocess.check_output([sdk/'aapt2',*args],text=True)
java=[]
ratios=[]
for i,row in enumerate(rows):
    en,ar,day,light,night,dark=row.split('|')
    tones=[day,light,night,dark]
    for black in [False,True]:
        for dim in [False,True]:
            a,b=(night,dark) if dim else (day,light)
            if black and dim:b='000000'
            h='000000' if black and dim else mix(b,a,.12 if dim else .085)
            surface=('111111' if black else mix(b,'ffffff',.075)) if dim else mix(b,'ffffff',.68)
            if not black:tones.extend((h,surface))
            if i==0:continue
            select=mix(b,a,.145)
            ratios.extend(contrast(a,x) for x in (b,h,surface,select))
            colors={}
            for group,value in [(base,b),(bar,h),(panel,surface),(accent,a),(selected,select),({0x196},'101010' if dim else 'ffffff'),({0x19b,0x09e},mix(b,'ffffff' if dim else '000000',.16 if dim else .12))]:
                for n in group:colors[n]='ff'+value
            colors[0xb7]='32'+a
            folder='values-night' if dim else 'values'
            (work/'res'/folder/'palette.xml').write_text('<resources>\n'+''.join(f'<color name="{names[n]}">#{v}</color>\n' for n,v in colors.items())+'</resources>')
        if i==0:continue
        cmd('compile','--dir',work/'res','-o',work/'palette.zip')
        table=work/'overlay.apk'
        cmd('link','--manifest',work/'AndroidManifest.xml','-I',platform,'--stable-ids',work/'ids','-o',table,work/'palette.zip')
        dump=cmd('dump','resources',table)
        found={int(n,16):k for n,k in re.findall(r'resource 0x7f05(....) color/(\w+)',dump)}
        assert found==names and dump.count('(night')==len(names)
        assert f'(night-v8) #ff{night}' in dump and f'() #ff{day}' in dump
        with zipfile.ZipFile(table) as z:
            (stage/f'palette-{i+100*black}.arsc').write_bytes(z.read('resources.arsc'))
    if not i:tones[4:]=['ffffff','ffffff','1b1b1b','2a2a2a']
    java.append('new ThemeChoice("'+en+'","'+ar+'",'+','.join('0xff'+c for c in tones)+')')
(stage/'generated/ThemeCatalog.java').write_text('package personal; final class ThemeCatalog {static final ThemeChoice[] ALL={\n'+',\n'.join(java)+'};}\n')
print('Verified',len(rows)-1,'palettes,',len(names),'IDs each. Lowest accent contrast',min(ratios))
assert min(ratios)>3.0
