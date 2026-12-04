# R114 合成子集静态预演门

> 只使用合成子集验证门禁，不代表作者选择，不复制或导入任何候选。

## 正例

| 合成子集 | 输入项 | 选中 | 依赖闭包 | 结论 |
|---|---|---|---|---|
| 空集 | 0 | 0 | 0 | ACCEPT |
| 单选 A01 | 1 | 1 | 3 | ACCEPT |
| 全 13 | 13 | 13 | 17 | ACCEPT |

## 拒绝臂

| 变异 | 期望拒绝 | 实际首条 | 结论 |
|---|---|---|---|
| unknown | `subset-unknown` | `subset-unknown:audio/unknown.wav` | REJECT-OK |
| duplicate | `subset-duplicate` | `subset-duplicate:audio/coin.wav` | REJECT-OK |
| out-of-range | `subset-out-of-range` | `subset-out-of-range:14` | REJECT-OK |
| collision | `landing-collision` | `landing-collision:audio/boss-start.wav:audio/coin.wav` | REJECT-OK |
| missing | `dependency-missing` | `dependency-missing:audio/report.json` | REJECT-OK |
| bad-hash | `candidate-hash` | `candidate-hash:audio/coin.wav` | REJECT-OK |
| escape | `landing-escape` | `landing-escape:audio/boss-start.wav` | REJECT-OK |
| dependency-escape | `dependency-escape` | `dependency-escape:../../outside.wav` | REJECT-OK |

## s448 口径不变

- 34 = 13 候选 + 14 预览 + 7 证据：OK
- 13 SHA、5/7/1、39 未选、0 调用/0 落点：OK
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`
- 零复制断言：OK（缺件/坏哈希使用纯合成音频夹具）
- 未改生产/README/冻结表，未接候选、未代选、未 commit/push、未起链、未运行 Godot。
