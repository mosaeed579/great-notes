"""Merge checked translations into the existing Arabic configuration, keeping public IDs."""
from icon_resources import build_pool, chunks, string_pool
from struct import unpack_from, pack_into, pack
from pathlib import Path
import re

def translations():
    result={}
    for line in Path(__file__).with_name('ar26.txt').read_text().splitlines():
        if not line.strip() or line.startswith('#'): continue
        first, values=line.split(' ',1)
        for i,value in enumerate(values.split('|'),int(first,16)):
            assert i not in result and value.strip(),hex(i)
            result[i]=value.replace('\\n','\n')
    return result

def localize(table, audit=False):
    pool, pkg=chunks(table,12,len(table))
    strings=string_pool(table,pool.start)[2]
    parts=list(chunks(table,pkg.start+pkg.header,pkg.end))
    specs,=[c for c in parts if c.kind==0x202 and table[c.start+8]==18]
    variants=[c for c in parts if c.kind==0x201 and table[c.start+8]==18]
    default,=[c for c in variants if not any(table[c.start+24:c.start+c.header])]
    ar,=[c for c in variants if table[c.start+28:c.start+30]==b'ar']
    def items(c):
        t,flags,_,n,at=unpack_from('<BBHII',table,c.start+8)
        assert flags==0 and at==c.header+4*n
        return [None if index==0xffffffff else table[c.start+at+index:c.start+at+index+16]
                for index in unpack_from('<%dI'%n,table,c.start+c.header)]
    source=items(default)
    localized=items(ar)
    trans=translations()
    def string(item):
        assert item and item[11]==3
        return strings[unpack_from('<I',item,12)[0]]
    if audit:
        for i,s in enumerate(source):
            if not s or s[11]!=3: continue
            if i in trans: print('%x'%i,string(s).replace('\n',' '),'=',trans[i])
            elif localized[i] is None: print('?',hex(i),string(s).replace('\n',' '))
        return
    spec=bytearray(table[specs.start:specs.end])
    for i,text in trans.items():
        original=string(source[i])
        assert original,(hex(i),text)
        for pattern in (r'%(?:\d+\$)?(?:\.\d+)?[dfs%]',r'</?(?:a|font)\b[^>]*>'):
            assert re.findall(pattern,original)==re.findall(pattern,text),(hex(i),original,text)
        localized[i]=source[i][:12]+pack('<I',len(strings))
        strings.append(text)
        spec[specs.header+i*4] |= 4 # CONFIG_LOCALE
    data=bytearray()
    block=bytearray(table[ar.start:ar.start+ar.header])
    for value in localized:
        block+=pack('<I',len(data) if value else 0xffffffff)
        if value: data+=value
    block+=data
    pack_into('<I',block,4,len(block))
    out=bytearray(table[pkg.start:specs.start])+spec+table[specs.end:ar.start]+block+table[ar.end:pkg.end]
    pack_into('<I',out,4,len(out))
    out=bytearray(table[:12])+build_pool(table,pool.start,strings)+out
    pack_into('<I',out,4,len(out))
    print('Arabic resources',len(trans),'merged, total',sum(x is not None for x in localized))
    return out

if __name__=='__main__':
    import zipfile,sys
    table=zipfile.ZipFile(Path(sys.argv[1])).read('resources.arsc')
    localize(table, audit=True)
