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

def read_value(node, buf, pos, endian, depth=0):
    """返回 (value, new_pos)。"""
    if depth > 60:
        raise ValueError("typetree depth overflow")
    align = bool(node["meta_flag"] & 0x4000)
    t = type_of(node)
    bs = node["byte_size"]
    ch = node["children"]
    # 1) 内联可解的函数表类型（本语料类型名几乎全为 common；保留内联兜底与参考语义一致）
    if t == "string":
        length = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if 0 < length <= len(buf) - pos:
            s = buf[pos:pos + length].decode("utf-8", "replace"); pos += length
            pos = _align(pos)
            return ("string", s), pos
        return ("string", ""), pos
    if t == "TypelessData":
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if size < 0 or pos + size > len(buf):
            raise ValueError(f"TypelessData size {size} implausible")
        pos += size
        if align: pos = _align(pos)
        return ("bytes", size), pos
    # 2) 标量（nch==0）：按 byte_size 读
    if not ch:
        if bs == 0: return (t, None), pos
        if bs == 1: return ("bool", bool(buf[pos])), pos + 1
        if bs == 2: return (t, struct.unpack_from(endian + "h", buf, pos)[0]), pos + 2
        if bs == 4: return (t, struct.unpack_from(endian + "i", buf, pos)[0]), pos + 4
        if bs == 8: return (t, struct.unpack_from(endian + "q", buf, pos)[0]), pos + 8
        raise ValueError(f"scalar byte_size {bs} unhandled (type {t})")
    # 3) 数组族：bs==-1 + nch==1 + Array-marker（[bs4 size 标量, 元素标量]）
    if bs == -1 and len(ch) == 1 and len(ch[0]["children"]) == 2 \
            and not ch[0]["children"][0]["children"] and not ch[0]["children"][1]["children"] \
            and ch[0]["children"][0]["byte_size"] == 4:
        marker = ch[0]
        elem = marker["children"][1]
        et = elem["type"]
        elem_is_u8 = elem["byte_size"] == 1 and (et == ("common", 928) or (et[0] == "inline" and et[1] == "UInt8"))
        if elem["byte_size"] == 1 and not elem_is_u8:
            # 3a) string：元素=char → 对齐字符串（参考 read_aligned_string：len>0 且 <=剩余 → 内容+绝对对齐）
            length = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
            s = ""
            if 0 < length <= len(buf) - pos:
                s = buf[pos:pos + length].decode("utf-8", "replace"); pos += length
                pos = _align(pos)
            if align: pos = _align(pos)
            return ("string", s), pos
        # 3b) 标量数组：i32 count + count×elem_bs 连续（read_*_array 语义；元素 bs==1&C928 即字节数组）
        ebs = elem["byte_size"]
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if ebs not in (1, 2, 4, 8) or size < 0 or size * ebs > len(buf) - pos:
            raise ValueError(f"array size {size} elem_bs {ebs} implausible")
        pos += size * ebs
        m_align = align or bool(marker["meta_flag"] & 0x4000) or bool(elem["meta_flag"] & 0x4000)
        if m_align: pos = _align(pos)
        return ("array", size, ebs), pos
    # 4) TypelessData 结构模式（"image data"：bs==-1 + nch==2 + [bs4, bs1] 均无子标量）
    if bs == -1 and len(ch) == 2 and not ch[0]["children"] and not ch[1]["children"] \
            and ch[0]["byte_size"] == 4 and ch[1]["byte_size"] == 1:
        size = struct.unpack_from(endian + "i", buf, pos)[0]; pos += 4
        if size < 0 or pos + size > len(buf):
            raise ValueError(f"typeless-data size {size} implausible")
        pos += size
        if align: pos = _align(pos)
        return ("bytes", size), pos
    # 5) struct（含 GLTextureSettings/StreamingInfo 等定长或变长结构）：按 children 顺序全遍历
    if len(ch) >= 2:
        vals = {}
        for c in ch:
            v, pos = read_value(c, buf, pos, endian, depth + 1)
            vals[name_of(c)] = v
        return vals, pos
    # 6) 不可识别节点（pair/ReferencedObject/复合元素数组等）→ 停手闸
    raise ValueError(f"unhandled node: type={t} bs={bs} nch={len(ch)}")

def read_object(node, buf, pos, endian, budget):
    """按 type-tree 走一个对象；consumed != budget 即停手闸（参考 check_read 语义）。"""
    vals, end = read_value(node, buf, pos, endian, 0)
    consumed = end - pos
    if consumed != budget:
        raise ValueError(f"walk {consumed} != {budget} at {type_of(node)}.{name_of(node)}")
    return vals, consumed