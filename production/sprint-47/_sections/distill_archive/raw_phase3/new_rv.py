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