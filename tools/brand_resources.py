"""Rebrand display strings while retaining Android's resource IDs and XML references."""
import re
from struct import pack, pack_into, unpack_from

BRAND = re.compile(r'Flexcil(?: Xiaomi)?|플렉슬|フレクシル', re.I)
LEGACY_LINK = re.compile(
    r'(?:[\w.-]+\.)?flexcil\.com|@flexcil(?:app)?\b|'
    r'(?:instagram\.com|x\.com|blog\.naver\.com|reddit\.com/r)/flexcil(?:app)?',
    re.I,
)
LEGAL_CREDIT = re.compile(r'Flexcil Inc\.|Prepared Sample For Flexcil', re.I)


def rebrand_label(value):
    if not BRAND.search(value):
        return value
    # Leave file paths and package/migration keys readable by the original storage engine.
    if value.startswith(('res/', 'assets/', 'com.', 'android.')):
        return value
    if 'firebaseio.com' in value or LEGAL_CREDIT.search(value):
        return value
    if LEGACY_LINK.search(value):
        # Remove retired website and email labels. The old parent controls are hidden.
        return ''
    return BRAND.sub('Great Notes', value)


def chunk(data, pos):
    return unpack_from('<HHI', data, pos)


def read_length(data, pos, utf8):
    if utf8:
        first = data[pos]
        if first & 0x80:
            return ((first & 0x7f) << 8) | data[pos + 1], pos + 2
        return first, pos + 1
    first = unpack_from('<H', data, pos)[0]
    if first & 0x8000:
        second = unpack_from('<H', data, pos + 2)[0]
        return ((first & 0x7fff) << 16) | second, pos + 4
    return first, pos + 2


def encoded_label(value, utf8):
    utf16 = value.encode('utf-16le', errors='surrogatepass')
    length = len(utf16) // 2
    if not utf8:
        prefix = pack('<HH', 0x8000 | (length >> 16), length & 0xffff) if length >= 0x8000 else pack('<H', length)
        return prefix + utf16 + b'\0\0'
    def length8(n):
        assert n < 0x8000
        return bytes((0x80 | (n >> 8), n & 0xff)) if n >= 128 else bytes((n,))
    value_utf8 = value.encode('utf-8', errors='surrogatepass')
    return length8(length) + length8(len(value_utf8)) + value_utf8 + b'\0'


def string_pool(data, start):
    kind, header, size = chunk(data, start)
    assert kind == 1 and header >= 28
    count, style_count, flags, strings_pos, styles_pos = unpack_from('<IIIII', data, start + 8)
    utf8 = bool(flags & 0x100)
    offsets = unpack_from(f'<{count}I', data, start + header)
    style_offsets = unpack_from(f'<{style_count}I', data, start + header + count * 4)
    styles = data[start + styles_pos:start + size] if styles_pos else b''
    strings = []
    for offset in offsets:
        length, pos = read_length(data, start + strings_pos + offset, utf8)
        if utf8:
            length, pos = read_length(data, pos, True)
            strings.append(data[pos:pos + length].decode('utf-8', errors='surrogatepass'))
        else:
            strings.append(data[pos:pos + length * 2].decode('utf-16le', errors='surrogatepass'))
    return size, header, strings, style_offsets, styles, flags


def replace_display_pool(data, pool_start, transform):
    old_size, header, old_strings, style_offsets, styles, flags = string_pool(data, pool_start)
    new_strings = [transform(value) for value in old_strings]
    changed = sum(old != new for old, new in zip(old_strings, new_strings))
    if not changed:
        return data, 0
    for index, offset in enumerate(style_offsets):
        if offset != 0xffffffff:
            assert new_strings[index] == old_strings[index], 'Modified a styled label without updating its spans'

    values = bytearray()
    offsets = []
    unique = {}
    for value in new_strings:
        if value not in unique:
            unique[value] = len(values)
            values += encoded_label(value, bool(flags & 0x100))
        offsets.append(unique[value])
    values += b'\0' * (-len(values) % 4)
    indexes = pack(f'<{len(offsets) + len(style_offsets)}I', *offsets, *style_offsets)
    strings_pos = header + len(indexes)
    styles_pos = strings_pos + len(values) if styles else 0
    pool_size = strings_pos + len(values) + len(styles)
    # A rename changes the pool's alphabetical order but leaves its indexes intact.
    prefix = pack('<HHIIIIII', 1, header, pool_size, len(offsets), len(style_offsets),
                  flags & ~1, strings_pos, styles_pos)
    prefix += data[pool_start + 28:pool_start + header]
    result = bytearray(data[:pool_start] + prefix + indexes + values + styles + data[pool_start + old_size:])
    pack_into('<I', result, 4, len(result))
    return result, changed


def rebrand_binary_xml(data):
    if b'flexcil' not in data.lower() and 'flexcil'.encode('utf-16le') not in data.lower():
        return data, 0

    def rebrand_literal(value):
        # AXML also stores class names, resource names, and namespaces as strings.
        if LEGACY_LINK.search(value):
            return rebrand_label(value)
        if value in ('Flexcil', 'Flexcil Xiaomi', 'Flexcil Store', 'Flexcil Sync'):
            return rebrand_label(value)
        if LEGAL_CREDIT.search(value):
            return ''
        return value

    return replace_display_pool(data, chunk(data, 0)[1], rebrand_literal)
