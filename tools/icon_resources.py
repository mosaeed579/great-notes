"""Add adaptive icon drawables and launcher aliases while retaining existing resource IDs."""

from dataclasses import dataclass
from pathlib import Path
from struct import pack, pack_into, unpack_from
from brand_resources import encoded_label, string_pool

BASE_ID = 0x7f070604
COLORS = ('violet', 'teal', 'blue', 'clay', 'sand', 'olive')
LAUNCHER_TARGET = 'com.flexcil.flexcilnote.derivedproduct.flexcilaccount.ui.FlexcilAccountActivity'
ABSENT = 0xffffffff
ANDROID_NS = 'http://schemas.android.com/apk/res/android'
APP_PACKAGE = 'com.greatnotes.personal'


@dataclass
class Chunk:
    start: int
    kind: int
    header: int
    size: int

    @property
    def end(self):
        return self.start + self.size


def chunks(data, start, end):
    at = start
    while at < end:
        kind, header, size = unpack_from('<HHI', data, at)
        assert header >= 8 and size >= header and at + size <= end
        yield Chunk(at, kind, header, size)
        at += size
    assert at == end


def build_pool(source, at, strings):
    _, header_size, _, style_offsets, styles, flags = string_pool(source, at)
    data = bytearray()
    offsets = []
    unique = {}
    for s in strings:
        if s not in unique:
            unique[s] = len(data)
            data += encoded_label(s, bool(flags & 0x100))
        offsets.append(unique[s])
    data += b'\0' * (-len(data) % 4)
    indexes = pack(f'<{len(offsets) + len(style_offsets)}I', *offsets, *style_offsets)
    string_data_at = header_size + len(indexes)
    style_data_at = string_data_at + len(data) if styles else 0
    size = string_data_at + len(data) + len(styles)
    header = pack('<HHIIIIII', 1, header_size, size, len(offsets), len(style_offsets),
                  flags & ~1, string_data_at, style_data_at)
    return header + source[at + 28:at + header_size] + indexes + data + styles


def asset_list(directory: Path):
    assets = []
    for index, line in enumerate((directory / 'resource-files.txt').read_text().splitlines()):
        name, filename = line.split(' ')
        assets.append((BASE_ID + index, name, filename))
    assert len(assets) == 3 * len(COLORS)
    return assets


def _extend_drawable_type(source, chunk, additions, old_count):
    raw = bytearray(source[chunk.start:chunk.end])
    type_id, flags, _, count, entries_at = unpack_from('<BBHII', raw, 8)
    assert (type_id, flags, count) == (7, 0, old_count)
    assert entries_at == chunk.header + count * 4
    assert entries_at <= len(raw)
    is_default = not any(raw[24:chunk.header])
    values = raw[entries_at:]
    indexes = bytearray(raw[chunk.header:entries_at])
    for key_index, filename_index in additions:
        if is_default:
            indexes += pack('<I', len(values))
            values += pack('<HHIHBBI', 8, 0, key_index, 8, 0, 3, filename_index)
        else:
            indexes += pack('<I', ABSENT)
    header = raw[:chunk.header]
    pack_into('<I', header, 4, len(header) + len(indexes) + len(values))
    pack_into('<II', header, 12, count + len(additions), len(header) + len(indexes))
    return header + indexes + values, is_default


def append_drawables(table, assets):
    kind, header_size, total = unpack_from('<HHI', table)
    assert kind == 2 and total == len(table)
    global_pool, package = list(chunks(table, header_size, total))
    assert (global_pool.kind, package.kind) == (1, 0x200)
    pkg = table[package.start:package.end]
    entries = list(chunks(pkg, package.header, len(pkg)))
    types, keys = entries[:2]
    assert types.kind == keys.kind == 1
    assert (types.start, keys.start) == (
        unpack_from('<I', pkg, 268)[0], unpack_from('<I', pkg, 276)[0])
    filenames = string_pool(table, global_pool.start)[2]
    keys_list = string_pool(pkg, keys.start)[2]
    additions = []
    old_count = BASE_ID & 0xffff
    for offset, (resid, name, filename) in enumerate(assets):
        assert resid == BASE_ID + offset and name not in keys_list and filename not in filenames
        additions.append((len(keys_list), len(filenames)))
        keys_list.append(name)
        filenames.append(filename)
    out = bytearray(pkg[:keys.start])
    out.extend(build_pool(pkg, keys.start, keys_list))
    default_configs = 0
    specs = 0
    for c in entries[2:]:
        if c.kind == 0x202 and pkg[c.start+8] == 7:
            spec = bytearray(pkg[c.start:c.end])
            count = unpack_from('<I', spec, 12)[0]
            assert count == old_count and len(spec) == c.header + count * 4
            spec += b'\0' * (len(additions) * 4)
            pack_into('<I', spec, 4, len(spec))
            pack_into('<I', spec, 12, count + len(additions))
            out += spec
            specs += 1
        elif c.kind == 0x201 and pkg[c.start+8] == 7:
            variant, is_default = _extend_drawable_type(pkg, c, additions, old_count)
            out += variant
            default_configs += is_default
        else:
            out += pkg[c.start:c.end]
    assert (specs, default_configs) == (1, 1)
    pack_into('<I', out, 4, len(out))
    result = bytearray(table[:header_size]) + build_pool(table, global_pool.start, filenames) + out
    pack_into('<I', result, 4, len(result))
    return result


def add_launcher_aliases(manifest, default_color=COLORS[0]):
    """Keep the original startup activity and move only its launcher filter to aliases."""
    assert default_color in COLORS
    kind, header, total = unpack_from('<HHI', manifest)
    assert kind == 3 and total == len(manifest)
    nodes = list(chunks(manifest, header, total))
    pool, mapping = nodes[:2]
    assert pool.kind == 1 and mapping.kind == 0x180 and mapping.header == 8
    strings = string_pool(manifest, pool.start)[2]
    indices = {value: i for i, value in enumerate(strings)}
    map_size = (mapping.size - 8) // 4
    resmap = list(unpack_from(f'<{map_size}I', manifest, mapping.start + 8))

    def index(value):
        if value not in indices:
            indices[value] = len(strings)
            strings.append(value)
        return indices[value]

    attrs = {
        'label': 0x01010001, 'icon': 0x01010002, 'name': 0x01010003,
        'enabled': 0x0101000e, 'exported': 0x01010010, 'targetActivity': 0x01010202,
    }
    for name, attrid in attrs.items():
        ix = index(name)
        if ix >= len(resmap):
            resmap.extend([0] * (ix + 1 - len(resmap)))
        assert resmap[ix] in (0, attrid)
        resmap[ix] = attrid

    def attr(name, data_type, value):
        raw = index(value) if data_type == 3 else ABSENT
        data = raw if data_type == 3 else value
        return pack('<IIIHBBI', index(ANDROID_NS), index(name), raw, 8, 0, data_type, data)

    def element(name, attributes):
        return (pack('<HHIII', 0x102, 16, 36 + 20 * len(attributes), 0, ABSENT)
                + pack('<IIHHHHHH', ABSENT, index(name), 20, 20, len(attributes), 0, 0, 0)
                + b''.join(attributes))

    def end(name):
        return pack('<HHIIIII', 0x103, 16, 24, 0, ABSENT, ABSENT, index(name))

    aliases = bytearray()
    for i, color in enumerate(COLORS):
        alias = f'{APP_PACKAGE}.launcher.{color.title()}'
        aliases += element('activity-alias', [
            attr('label', 1, 0x7f120043),
            attr('icon', 1, BASE_ID + i * 3),
            attr('name', 3, alias),
            attr('enabled', 0x12, ABSENT if color == default_color else 0),
            attr('exported', 0x12, ABSENT),
            attr('targetActivity', 3, LAUNCHER_TARGET),
        ])
        aliases += element('intent-filter', [])
        aliases += element('action', [attr('name', 3, 'android.intent.action.MAIN')]) + end('action')
        aliases += element('category', [attr('name', 3, 'android.intent.category.LAUNCHER')]) + end('category')
        aliases += end('intent-filter') + end('activity-alias')

    def name_of(node):
        return strings[unpack_from('<I', manifest, node.start+node.header+4)[0]]

    def value_of(node, sought):
        start, size, count = unpack_from('<HHH', manifest, node.start+node.header+8)
        assert size == 20
        for i in range(count):
            at = node.start + node.header + start + i*size
            _, key, raw, _, _, kind, value = unpack_from('<IIIHBBI', manifest, at)
            if strings[key] == sought:
                return strings[raw] if raw != ABSENT else strings[value] if kind == 3 else value
        return None

    stack = []
    old_filter = None
    strip = None
    app_end = None
    for node in nodes[2:]:
        if node.kind == 0x102:
            kind = name_of(node)
            if kind == 'category' and value_of(node, 'name') == 'android.intent.category.LAUNCHER':
                assert len(stack) >= 2 and name_of(stack[-1]) == 'intent-filter'
                assert name_of(stack[-2]) == 'activity' and value_of(stack[-2], 'name') == LAUNCHER_TARGET
                assert old_filter is None
                old_filter = stack[-1]
            stack.append(node)
        elif node.kind == 0x103:
            start = stack.pop()
            assert name_of(start) == name_of(node)
            if start is old_filter:
                strip = (start.start, node.end)
            if name_of(node) == 'application':
                app_end = node.start
    assert strip and app_end and not stack and strip[1] < app_end
    asset_map = pack('<HHI', 0x180, 8, 8 + len(resmap) * 4) + pack(f'<{len(resmap)}I', *resmap)
    content = (build_pool(manifest, pool.start, strings) + asset_map + manifest[mapping.end:strip[0]]
               + manifest[strip[1]:app_end] + aliases + manifest[app_end:])
    return pack('<HHI', 3, header, header + len(content)) + content
