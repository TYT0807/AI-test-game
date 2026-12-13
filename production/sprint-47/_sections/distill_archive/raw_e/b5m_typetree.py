# -*- coding: utf-8 -*-
"""S47・票E：扩展 TypeTree 读取器（在 phase3 的 read_value 之外补齐"复杂元素数组/pair 数组"分支）。
不改 phase3_extract.py（正典共用件）；本件自带 walk()，逐对象做 consumed==byte_size 对账。
字段名在本 build 多为 CommonString 索引（libunity.so 里无连续 CommonString 表・已实测），
故键名＝ name_of(node)（内联名可用时是真名，否则 <cNNN>），并按 type-tree 顺序位置寻址。"""
import struct
import sys
import os

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "phase3"))
import phase3_extract as pe  # noqa: E402

_align = pe._align
name_of = pe.name_of
type_of = pe.type_of


def _tr(node, pos, p0, endian, out):
    if TRACE:
        TRACE.append((len(TRACE), node["level"], name_of(node), type_of(node),
                      node["byte_size"], p0, pos, pos - p0, out))


def _arr_marker(node):
    """Array 字段节点 → (size_node, elem_node) 或 None。"""
    if node["byte_size"] != -1 or len(node["children"]) != 1:
        return None
    m = node["children"][0]
    ch = m.get("children") or []
    if len(ch) != 2 or ch[0]["children"] or ch[0]["byte_size"] != 4:
        return None
    return ch[0], ch[1]


TRACE = []


def walk(node, buf, pos, endian, depth=0):
    p0 = pos
    out = _walk(node, buf, pos, endian, depth)
    if node["meta_flag"] & 0x4000:
        out = (out[0], _align(out[1]))
    if TRACE:
        _tr(node, out[1], p0, endian, _tag(out[0]))
    return out


def _tag(v):
    return v[0] if isinstance(v, tuple) else ("dict" if isinstance(v, dict) else type(v).__name__)


def _walk(node, buf, pos, endian, depth):
    if depth > 64:
        raise ValueError("typetree depth overflow")
    trail = bool(node["meta_flag"] & 0x4000)
    t = type_of(node)
    bs = node["byte_size"]
    ch = node["children"]
    # string / 字符数组（内联名可解时）
    if t == "string":
        v, pos = pe._read_string_payload(buf, pos, endian)
        return v, pos
    if t == "TypelessData":
        size = struct.unpack_from(endian + "i", buf, pos)[0]
        pos += 4 + size
        return ("bytes", size), pos
    if not ch:
        if bs == 0:
            return (t, None), pos
        if bs == 1:
            u8 = buf[pos]; return ("v1", bool(u8), u8), pos + 1
        if bs == 2:
            i16 = struct.unpack_from(endian + "h", buf, pos)[0]
            return ("v2", i16, i16 & 0xFFFF), pos + 2
        if bs == 4:
            i = struct.unpack_from(endian + "i", buf, pos)[0]
            f = struct.unpack_from(endian + "f", buf, pos)[0]
            return (("f4", f, i) if t == "float" else ("v4", i, f)), pos + 4
        if bs == 8:
            q = struct.unpack_from(endian + "q", buf, pos)[0]
            d = struct.unpack_from(endian + "d", buf, pos)[0]
            return (("f8", d, q) if t == "double" else ("v8", q, d)), pos + 8
        raise ValueError("scalar bs=%d type=%s unhandled" % (bs, t))
    mk = _arr_marker(node)
    if mk:
        _szn, elem = mk
        et = elem["type"]
        is_u8 = elem["byte_size"] == 1 and (et == ("common", 928) or et == ("inline", "UInt8"))
        if elem["byte_size"] == 1 and not is_u8 and not elem["children"]:
            v, pos = pe._read_string_payload(buf, pos, endian)  # vector<char> == string
            if trail:
                pos = _align(pos)
            return v, pos
        if bool(elem["meta_flag"] & 0x4000):
            trail = True
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if size < 0 or size > 4_000_000:
            raise ValueError("array count implausible %d (elem bs=%d)" % (size, elem["byte_size"]))
        if not elem["children"] and elem["byte_size"] in (1, 2, 4, 8):
            pos += size * elem["byte_size"]
            return ("array-scalar", size, elem["byte_size"]), pos
        items = []
        for _ in range(size):
            v, pos = walk(elem, buf, pos, endian, depth + 1)
            items.append(v)
        if trail:
            pos = _align(pos)
        return ("array", size, items), pos
    # typeless-data 结构模式（image data）
    if bs == -1 and len(ch) == 2 and not ch[0]["children"] and not ch[1]["children"] \
            and ch[0]["byte_size"] == 4 and ch[1]["byte_size"] == 1:
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4 + size
        return ("bytes", size), pos
    if len(ch) >= 2:
        out = {}
        for i, c in enumerate(ch):
            v, pos = walk(c, buf, pos, endian, depth + 1)
            out["%d:%s" % (i, name_of(c))] = v
        if trail:
            pos = _align(pos)
        return out, pos
    raise ValueError("unhandled node type=%s bs=%s nch=%d kids=%s"
                     % (t, bs, len(ch), [name_of(x) for x in ch]))


def open_cab(zf, entry):
    """→ (data, table, files_by_name, cab, sf)"""
    data = zf.read(entry)
    hdr = pe.parse_bundle(data)
    if hdr["enc"]:
        raise ValueError("bundle encrypted")
    bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]], hdr["ubs"], hdr["comp"])
    blocks, files = pe.parse_blocks_info(bi)
    table, _total = pe.build_block_table(data, hdr, blocks)
    cabs = [f for f in files if f[3].startswith("CAB-") and not f[3].endswith(".resS")]
    if not cabs:
        raise ValueError("no CAB")
    off, size, _fl, nm = cabs[0]
    cab = pe.read_stream_range(data, table, off, off + size)
    sf = pe.parse_serialized_file(cab, size)
    return data, table, files, cab, sf


def read_obj(cab, sf, o):
    node = sf["types"][o["type_id"]].get("node")
    v, end = walk(node, cab, o["byte_start"], sf["endian"])
    consumed = end - o["byte_start"]
    if consumed != o["byte_size"]:
        raise ValueError("walk %d != %d" % (consumed, o["byte_size"]))
    return v
