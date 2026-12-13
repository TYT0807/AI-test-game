# -*- coding: utf-8 -*-
"""S47 三期票：unit bundle 压缩块纯 Python 解码 → Texture2D 数字统计。
纪律：⛔ 第三方库 ⛔ pip ⛔ 外部工具 ⛔ 像素输出 ⛔ 素材落盘。仅 stdlib。
格式参考＝公开 RE 资料只读文本（UnityPy 源、LZ4 块格式）——本文件为自写实现，不导入不执行任何参考代码。
停手闸：type-tree 不可证（遍历字节数 != 对象 byte_size 且无替代解释）→ 停手报主理人。
"""
import zipfile, struct, re, sys, json, io, time
from collections import Counter

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8")
APK = r"D:/Games/202612041634122_com.chillyroom.zhmr.aligames.apk"

# ---------------- LZ4 块解码（自写；LZ4HC 块格式＝标准 LZ4 块格式） ----------------
def lz4_block_decompress(src: bytes, out_size: int) -> bytes:
    out = bytearray()
    pos, n = 0, len(src)
    while pos < n:
        token = src[pos]; pos += 1
        lit = token >> 4
        if lit == 15:
            while True:
                if pos >= n: raise ValueError("lz4: literal extension truncated")
                b = src[pos]; pos += 1; lit += b
                if b != 255: break
        if pos + lit > n: raise ValueError("lz4: literals exceed input")
        out += src[pos:pos + lit]; pos += lit
        if len(out) > out_size: raise ValueError("lz4: output overflow")
        if pos >= n: break  # 末序列仅 literals
        if pos + 2 > n: raise ValueError("lz4: offset truncated")
        offset = src[pos] | (src[pos + 1] << 8); pos += 2
        if offset == 0 or offset > len(out): raise ValueError(f"lz4: bad offset {offset}")
        ml = token & 15
        if ml == 15:
            while True:
                if pos >= n: raise ValueError("lz4: match extension truncated")
                b = src[pos]; pos += 1; ml += b
                if b != 255: break
        ml += 4  # MINMATCH
        start = len(out) - offset
        pat = bytes(out[start:start + offset])
        reps = -(-ml // offset)
        out += (pat * reps)[:ml]
        if len(out) > out_size: raise ValueError("lz4: match overflow")
    if len(out) != out_size:
        raise ValueError(f"lz4: size mismatch got={len(out)} want={out_size}")
    return bytes(out)

def _lz4_selftest():
    assert lz4_block_decompress(bytes([0x30]) + b"abc" + bytes([3, 0]), 7) == b"abcabca"
    assert lz4_block_decompress(bytes([0x20]) + b"ab", 2) == b"ab"

# ---------------- 小工具 reader ----------------
class R:
    __slots__ = ("b", "p", "e")
    def __init__(self, b: bytes, p=0, e="<"):
        self.b = b; self.p = p; self.e = e
    def u(self, fmt):
        v = struct.unpack_from(self.e + fmt, self.b, self.p)[0]; self.p += struct.calcsize(fmt); return v
    def raw(self, n):
        if self.p + n > len(self.b): raise ValueError("reader: truncated")
        v = self.b[self.p:self.p + n]; self.p += n; return v
    def i32(self): return self.u("i")
    def u32(self): return self.u("I")
    def i16(self): return self.u("h")
    def u16(self): return self.u("H")
    def i64(self): return self.u("q")
    def u64(self): return self.u("Q")
    def byte(self): return self.raw(1)[0]
    def align4(self): self.p += (4 - self.p % 4) % 4
    def cstr(self):
        e = self.b.index(b"\x00", self.p)
        s = self.b[self.p:e].decode("utf-8", "replace"); self.p = e + 1; return s
    def aligned_str(self):
        length = self.i32()
        if 0 < length <= len(self.b) - self.p:
            s = self.raw(length).decode("utf-8", "replace")
            self.align4(); return s
        return ""

# ---------------- UnityFS bundle ----------------
def parse_bundle(data: bytes):
    r = R(data, 0, ">")
    sig = r.cstr()
    if sig != "UnityFS": raise ValueError(f"sig {sig}")
    fmt = r.u32()
    vp = r.cstr()
    ve = r.cstr()
    size = r.u64()
    cbs = r.u32()
    ubs = r.u32()
    flags = r.u32()
    hdr_end = r.p
    if fmt >= 7:
        r.p += (16 - r.p % 16) % 16
    return dict(fmt=fmt, vp=vp, ve=ve, size=size, cbs=cbs, ubs=ubs, flags=flags, hdr_end=hdr_end,
                comp=flags & 0x3F,
                blocks_at_end=bool(flags & 0x80),
                enc=(bool(flags & 0x1400) if ve >= "2022" else bool(flags & 0x400)),
                bi_off=(len(data) - cbs) if (flags & 0x80) else r.p)

def decompress_any(data: bytes, out_size: int, comp_flag: int) -> bytes:
    if out_size == 0: return b""
    if comp_flag == 0:
        if len(data) != out_size: raise ValueError("raw block size mismatch")
        return data
    if comp_flag in (2, 3):
        return lz4_block_decompress(data, out_size)
    raise ValueError(f"unsupported compression {comp_flag}")

def parse_blocks_info(buf: bytes):
    # 实测：blocks-info 区与归档头同用大端（blockCount/fileCount/尺寸均 BE 才可解）
    r = R(buf, 16, ">"); r.p = 16
    blocks = []
    for _ in range(r.i32()):
        blocks.append((r.u32(), r.u32(), r.u16()))
    files = []
    for _ in range(r.i32()):
        files.append((r.i64(), r.i64(), r.u32(), r.cstr()))
    return blocks, files

def build_block_table(data: bytes, hdr: dict, blocks):
    base = hdr["bi_off"] + hdr["cbs"]
    if hdr["flags"] & 0x200:
        base += (16 - base % 16) % 16
    table = []
    pos, cu = base, 0
    for i, (uncomp, comp, fl) in enumerate(blocks):
        table.append((cu, cu + uncomp, pos, fl & 0x3F, comp, uncomp))
        cu += uncomp; pos += comp
    return table, cu

def read_stream_range(data: bytes, table, lo: int, hi: int) -> bytes:
    out = bytearray()
    for (flo, fhi, pos, cf, comp, uncomp) in table:
        if fhi <= lo: continue
        if flo >= hi: break
        blk = lz4_block_decompress(data[pos:pos + comp], uncomp) if cf else data[pos:pos + comp]
        s, e = max(lo - flo, 0), min(hi - flo, uncomp)
        out += blk[s:e]
    return bytes(out)

# ---------------- TypeTree blob ----------------
def parse_type_blob(r: R, ver: int):
    n = r.i32(); ssz = r.i32()
    fmt = "<hBBIIiiiQ" if ver >= 19 else "<hBBIIiii"
    sz = struct.calcsize(fmt)
    raw_nodes = r.raw(sz * n)
    strbuf = r.raw(ssz)
    def res(v):
        if v & 0x80000000: return ("common", v & 0x7FFFFFFF)
        return ("inline", R(strbuf, v, r.e).cstr())
    nodes = []
    for i in range(n):
        ver_n, level, tflags, t_off, n_off, bsize, idx, mflag = struct.unpack_from(fmt, raw_nodes, i * sz)[:8]
        nd = dict(level=level, type_flags=tflags, byte_size=bsize, index=idx,
                  meta_flag=mflag, ver=ver_n, type=res(t_off), name=res(n_off), children=[])
        nodes.append(nd)
    fake = dict(level=-1, children=[], type=("inline", ""), name=("inline", ""),
                meta_flag=0, byte_size=0)
    stack = [fake]; prev = fake
    for nd in nodes:
        if nd["level"] > prev["level"]:
            stack.append(prev)
        elif nd["level"] < prev["level"]:
            while nd["level"] <= stack[-1]["level"]:
                stack.pop()
        stack[-1]["children"].append(nd)
        prev = nd
    return fake["children"][0]

# ---------------- 对象遍历（参考 read_value 分支序照抄；结构模式识别 common 类型） ----------------
# 分支序依据＝公开 RE 参考 read_value：函数表类型→pair→ReferencedObject→Array-marker→struct→末尾 align(meta&0x4000)。
# common 类型名不可解（lzma.tpk CommonString 表不可转写）→ 用本语料（Unity 2022.3.62f2）可证的结构模式：
#   string 字段  = bs==-1 + nch==1 + Array-marker；marker 元素=common C81(char) → 对齐字符串
#   字节数组     = bs==-1 + nch==1 + Array-marker；marker 元素=common C928 → i32 count + count 字节
#   TypelessData = bs==-1 + nch==2 + [bs==4 标量, bs==1 标量] → i32 count + count 字节（read_byte_array 语义）
# 标量按 byte_size 读（1 bool / 2 short / 4 int / 8 long）；float 字段按 int 读——字节数相同，仅未提取字段值失真。
# 验证＝对象级字节对账（consumed == byte_size）；语料全量须通过，失败即停手闸报主理人。
def name_of(nd):
    return nd["name"][1] if nd["name"][0] == "inline" else f"<c{nd['name'][1]}>"

def type_of(nd):
    return nd["type"][1] if nd["type"][0] == "inline" else f"<c{nd['type'][1]}>"

def _align(pos):
    return pos + (4 - pos % 4) % 4

def _read_string_payload(buf, pos, endian):
    """read_aligned_string 语义：len>0 且 <=剩余 → 内容+绝对对齐；否则仅耗 i32 返回空串（不对齐）。"""
    length = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
    if 0 < length <= len(buf) - pos:
        s = buf[pos:pos + length].decode("utf-8", "replace"); pos += length
        pos = _align(pos)
        return ("string", s), pos
    return ("string", ""), pos

def read_value(node, buf, pos, endian, depth=0):
    """返回 (value, new_pos)。分支序照抄参考 read_value；统一出口做 meta&0x4000 末尾对齐。"""
    if depth > 60:
        raise ValueError("typetree depth overflow")
    trail = bool(node["meta_flag"] & 0x4000)
    t = type_of(node)
    bs = node["byte_size"]
    ch = node["children"]
    val = None
    # 1) 内联可解的函数表类型（兜底；本语料类型名几乎全为 common）
    if t == "string":
        val, pos = _read_string_payload(buf, pos, endian)
    elif t == "TypelessData":
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if size < 0 or pos + size > len(buf):
            raise ValueError(f"TypelessData size {size} implausible")
        pos += size
        val = ("bytes", size)
    # 2) 标量（nch==0）：按 byte_size 读（1 bool/2 short/4 int/8 long；float 字段按 int 读，字节数同）
    elif not ch:
        if bs == 0:
            val = (t, None)
        elif bs == 1:
            val = ("bool", bool(buf[pos])); pos += 1
        elif bs == 2:
            val = (t, struct.unpack_from(endian + "h", buf, pos)[0]); pos += 2
        elif bs == 4:
            val = (t, struct.unpack_from(endian + "i", buf, pos)[0]); pos += 4
        elif bs == 8:
            val = (t, struct.unpack_from(endian + "q", buf, pos)[0]); pos += 8
        else:
            raise ValueError(f"scalar byte_size {bs} unhandled (type {t})")
    # 3) 数组族：bs==-1 + nch==1 + Array-marker（[bs4 size 标量, 元素标量]）
    elif bs == -1 and len(ch) == 1 and len(ch[0]["children"]) == 2 \
            and not ch[0]["children"][0]["children"] and not ch[0]["children"][1]["children"] \
            and ch[0]["children"][0]["byte_size"] == 4:
        marker = ch[0]
        elem = marker["children"][1]
        et = elem["type"]
        elem_is_u8 = elem["byte_size"] == 1 and (et == ("common", 928) or (et[0] == "inline" and et[1] == "UInt8"))
        if elem["byte_size"] == 1 and not elem_is_u8:
            # 3a) string（marker 元素=char C81）：对齐字符串；末尾对齐仅 node.meta（参考：string 走函数表不进数组分支）
            val, pos = _read_string_payload(buf, pos, endian)
        else:
            # 3b) 标量数组（元素 C928 即字节数组）：i32 count + count×elem_bs 连续（read_*_array 语义）
            if bool(marker["meta_flag"] & 0x4000):
                trail = True
            ebs = elem["byte_size"]
            size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
            if ebs not in (1, 2, 4, 8) or size < 0 or size * ebs > len(buf) - pos:
                raise ValueError(f"array size {size} elem_bs {ebs} implausible")
            pos += size * ebs
            val = ("array", size, ebs)
            if bool(elem["meta_flag"] & 0x4000):
                trail = True
    # 4) TypelessData 结构模式（"image data"：bs==-1 + nch==2 + [bs4, bs1] 均无子标量）
    elif bs == -1 and len(ch) == 2 and not ch[0]["children"] and not ch[1]["children"] \
            and ch[0]["byte_size"] == 4 and ch[1]["byte_size"] == 1:
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if size < 0 or pos + size > len(buf):
            raise ValueError(f"typeless-data size {size} implausible")
        pos += size
        val = ("bytes", size)
    # 5) struct：按 children 顺序全遍历
    elif len(ch) >= 2:
        vals = {}
        for c in ch:
            v, pos = read_value(c, buf, pos, endian, depth + 1)
            vals[name_of(c)] = v
        val = vals
    # 6) 不可识别节点（pair/ReferencedObject/复合元素数组等）→ 停手闸
    else:
        raise ValueError(f"unhandled node: type={t} bs={bs} nch={len(ch)}")
    # 统一出口：参考 read_value 末尾 if align: align_stream()；数组分支可被 marker/elem 的 align 覆盖
    if trail:
        pos = _align(pos)
    return val, pos

def read_object(node, buf, pos, endian, budget):
    """按 type-tree 走一个对象；consumed != budget 即停手闸（参考 check_read 语义）。"""
    vals, end = read_value(node, buf, pos, endian, 0)
    consumed = end - pos
    if consumed != budget:
        raise ValueError(f"walk {consumed} != {budget} at {type_of(node)}.{name_of(node)}")
    return vals, consumed

# ---------------- SerializedFile ----------------
def parse_serialized_file(buf: bytes, expect_size: int):
    # 实测（unit_hero_akaisha.asset，v22）：头 4×u32 + v22 扩展字段全用 BE 读
    # （fsz=7660==目录 size 双证）；endian 字节[16]=0 → 数据区 LE
    # （type_count=3/class_id=115 MonoBehaviour 一致性佐证）。
    r = R(buf, 0, ">")
    ms0, fs0, ver, doff0 = r.u32(), r.u32(), r.u32(), r.u32()
    endian_byte = r.byte(); r.raw(3)
    data_endian = ">" if endian_byte else "<"
    h = dict(version=ver, endian_byte=endian_byte, endian=data_endian, size_mismatch=None)
    if ver >= 22:
        h["metadata_size"] = r.u32()
        h["file_size"] = r.i64()
        h["data_offset"] = r.i64()
        h["unknown"] = r.i64()
        h["size_mismatch"] = (h["file_size"] != expect_size)
    else:
        h["metadata_size"] = ms0; h["file_size"] = fs0; h["data_offset"] = doff0
        h["size_mismatch"] = (fs0 != expect_size)
    r = R(buf, r.p, data_endian)
    if ver >= 7: h["unity_version"] = r.cstr()
    if ver >= 8: h["target_platform"] = r.i32()
    if ver >= 13: h["type_tree_enabled"] = bool(r.byte())
    tt = h.get("type_tree_enabled")
    types = []
    def read_type(is_ref):
        t = dict(class_id=r.i32())
        if ver >= 16: t["is_stripped"] = bool(r.byte())
        if ver >= 17: t["script_type_index"] = r.i16()
        if ver >= 13:
            if ((is_ref and t.get("script_type_index", -1) >= 0)
                    or (ver < 16 and t["class_id"] < 0)
                    or (ver >= 16 and t["class_id"] == 114)):
                t["script_id"] = r.raw(16).hex()
            t["old_type_hash"] = r.raw(16).hex()
        if tt:
            if ver >= 23: raise ValueError("type tree v23+ (mhpp) 未实现 → 停手报")
            if ver >= 12 or ver == 10:
                t["node"] = parse_type_blob(r, ver)
            if ver >= 21:
                if is_ref:
                    t["m_ClassName"] = r.cstr()
                    t["m_NameSpace"] = r.cstr()
                    t["m_AssemblyName"] = r.cstr()
                else:
                    deps = []
                    for _ in range(r.i32()):
                        deps.append(r.i32())
                    t["type_dependencies"] = deps
        return t
    for _ in range(r.i32()):
        types.append(read_type(False))
    h["types"] = types
    if 7 <= ver < 14: h["big_id_enabled"] = r.i32()
    objects = []
    for _ in range(r.i32()):
        o = {}
        if h.get("big_id_enabled"): o["path_id"] = r.i64()
        elif ver < 14: o["path_id"] = r.i32()
        else:
            r.align4(); o["path_id"] = r.i64()
        bs = r.i64() if ver >= 22 else r.u32()
        o["byte_start"] = bs + h["data_offset"]  # 参考 ObjectReader：两分支都 += data_offset
        o["byte_size"] = r.u32()
        o["type_id"] = r.i32()
        if ver < 16: o["class_id_legacy"] = r.u16()
        if ver < 11: o["is_destroyed"] = r.u16()
        if 11 <= ver < 17: o["script_type_index"] = r.i16()
        if ver in (15, 16): o["is_stripped"] = r.byte()
        objects.append(o)
    h["objects"] = objects
    if ver >= 11:
        for _ in range(r.i32()):
            r.i32(); r.align4(); r.i64()
    for _ in range(r.i32()):
        if ver >= 6: r.cstr()
        if ver >= 5: r.raw(16); r.i32()
        r.cstr()
    if ver >= 20:
        nref = r.i32()
        h["ref_types"] = []
        for _ in range(nref):
            rt = read_type(True)
            h["ref_types"].append(rt)
    if ver >= 26: raise ValueError("subtrees v26+ → 停手报")
    if ver >= 5: h["user_information"] = r.cstr()
    h["end_p"] = r.p
    h["metadata_end_expect"] = 48 + h["metadata_size"] if ver >= 22 else 16 + 4 + h["metadata_size"]
    return h

# ---------------- 主流程 ----------------
def list_unit_bundles(zf):
    bundles = {}
    for info in zf.infolist():
        n = info.filename
        base = n.split("/")[-1]
        if n.endswith(".bundle") and base.startswith("unit_"):
            core = re.sub(r"_[0-9a-f]{32}\.bundle$", "", base)
            bundles.setdefault(core, n)
    return bundles

def classify(core):
    if "boss" in core: return "boss"
    if core.startswith("unit_hero_"):
        m = re.match(r"^unit_hero_([a-z0-9]+?)(?:_([a-z0-9]+))*\.(asset|info)$", core)
        if m and m.group(2): return "skin"
        return "hero"
    return "enemy"

def extract_one(zf, entry, core):
    rec = dict(core=core, cat=classify(core), textures=[], errors=[])
    try:
        data = zf.read(entry)
        hdr = parse_bundle(data)
        rec.update(fmt=hdr["fmt"], ve=hdr["ve"], flags=hex(hdr["flags"]),
                   len_ok=(len(data) == hdr["size"]))
        if hdr["enc"]:
            rec["errors"].append("encrypted"); return rec
        bi = decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]], hdr["ubs"], hdr["comp"])
        blocks, files = parse_blocks_info(bi)
        table, total = build_block_table(data, hdr, blocks)
        rec.update(nblocks=len(blocks), nfiles=len(files), total_uncomp=total,
                   sum_comp_ok=(table[0][2] + sum(t[4] for t in table) == len(data)))
        cabs = [f for f in files if f[3].startswith("CAB-")]
        if not cabs:
            rec["errors"].append("no CAB: " + ",".join(f[3] for f in files)); return rec
        off, size, fl, name = cabs[0]
        cab = read_stream_range(data, table, off, off + size)
        sf = parse_serialized_file(cab, size)
        rec.update(sf_version=sf["version"], tt=sf.get("type_tree_enabled"),
                   sf_unity=sf.get("unity_version"), endian=sf["endian"],
                   size_mismatch=sf["size_mismatch"],
                   ntypes=len(sf["types"]), nobjects=len(sf["objects"]))
        tex_types = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
        for o in sf["objects"]:
            if o["type_id"] not in tex_types: continue
            node = sf["types"][o["type_id"]].get("node")
            if node is None:
                rec["errors"].append("tex without node"); continue
            try:
                vals, consumed = read_object(node, cab, o["byte_start"], sf["endian"], o["byte_size"])
            except ValueError as ex:
                rec["errors"].append(f"walk@{o['path_id']}({o['byte_size']}B): {ex}"); continue
            d = {k: (v[1] if isinstance(v, tuple) else v) for k, v in vals.items()}
            rec["textures"].append(dict(
                width=d.get("m_Width"), height=d.get("m_Height"),
                image_count=d.get("m_ImageCount"), mip_count=d.get("m_MipCount"),
                stream=d.get("m_StreamName"), byte_size=o["byte_size"],
                names=list(d.keys())))
    except Exception as ex:
        rec["errors"].append(f"{type(ex).__name__}: {ex}")
    return rec

def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "probe"
    zf = zipfile.ZipFile(APK, "r")
    bundles = list_unit_bundles(zf)
    print(f"unit bundles: {len(bundles)}", flush=True)
    _lz4_selftest(); print("lz4 selftest OK", flush=True)
    if mode == "probe":
        keys = sorted(bundles)
        target = "unit_hero_akaisha.asset" if "unit_hero_akaisha.asset" in bundles else keys[0]
        rec = extract_one(zf, bundles[target], target)
        print(json.dumps(rec, ensure_ascii=False, indent=1, default=str)[:8000])
    elif mode == "sample":
        n = int(sys.argv[2]) if len(sys.argv) > 2 else 30
        keys = sorted(bundles)
        step = max(1, len(keys) // n)
        t0 = time.time()
        out = [extract_one(zf, bundles[k], k) for k in keys[::step][:n]]
        print(json.dumps(out, ensure_ascii=False, default=str))
        print(f"# elapsed {time.time()-t0:.1f}s for {len(out)}", file=sys.stderr)
    else:
        t0 = time.time(); out = []
        for i, (k, e) in enumerate(sorted(bundles.items())):
            out.append(extract_one(zf, e, k))
            if (i + 1) % 50 == 0:
                print(f"# {i+1}/{len(bundles)} {time.time()-t0:.0f}s", file=sys.stderr, flush=True)
        p = r"C:/Users/TangUser/AppData/Local/Temp/s47_distill_win/phase3/raw_results.json"
        with open(p, "w", encoding="utf-8") as f:
            json.dump(out, f, ensure_ascii=False, default=str)
        print(f"# done {len(out)} in {time.time()-t0:.0f}s -> {p}", file=sys.stderr)

if __name__ == "__main__":
    main()