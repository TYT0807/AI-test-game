# -*- coding: utf-8 -*-
# s45_r177b_shortlist.py —— 收编候选的文件头自述 + 真落盘目标（run23 前置只读）
import os, re, hashlib

CAND = ['_tools/spr25_art_gen.py', '_tools/spr26_art_gen.py', '_tools/spr34_gen.py',
        '_tools/spr34_pixel.py', '_tools/spr35_frames.py', '_tools/spr40_wpn_icons.py',
        '_tools/spr41_r112c/s410_age_atlases.py',
        '_tools/spr42_gemini_inbox/wf_TK_hero128_v3_rebuild_v1.py',
        '_tools/spr42_r114/_s511_art_gate.py', '_tools/spr44_scene/art_palette_audit.py',
        '_tools/spr45_relay/postquant_bg_v1.py', '_tools/zhuliren_scratch/build_hero128.py',
        '_tools/zhuliren_scratch/z_verify.py', '_tools/zhuliren_scratch/check_hero128.py',
        '_tools/spr25_art_proof.py']

for p in CAND:
    if not os.path.exists(p):
        print('!! MISSING', p); continue
    b = open(p, 'rb').read(); t = b.decode('utf-8', 'replace')
    print('=' * 100)
    print('%s  %s / %d / LF %d / CR %d' % (p, hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')))
    print('  -- head 8 --')
    for l in t.split('\n')[:8]:
        print('    ' + l[:112])
    pngw = re.findall(r"['\"][^'\"]*\.png['\"]", t)
    print('  -- png \u5b57\u9762\u91cf %d \u4e2a\uff0c\u53bb\u91cd\u524d 6\uff1a%s' % (len(pngw), sorted(set(pngw))[:6]))
    wb = len(re.findall(r"['\"]wb['\"]", t))
    print('  -- "wb" \u51fa\u73b0 %d \u6b21 | verify/self-check \u51fd\u6570\uff1a%s' % (wb, re.findall(r'def\s+(_?verify\w*|self_?check\w*|_ihdr\w*|check\w*)\(', t)[:6]))
    print('  -- \u51bb\u7ed3/\u53e3\u5f84\u5173\u952e\u5b57\uff1a%s' % [k for k in ('CELL', '10 \u8272', '\u7d22\u5f15\u8272', '\u786c\u8fb9', '\u6297\u952f\u9f7f', 'atlas', '\u56fe\u96c6', 'IHDR') if k in t])
