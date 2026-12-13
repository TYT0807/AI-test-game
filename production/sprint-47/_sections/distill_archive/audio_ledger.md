# 音频现状台账（S47・票D）

- 扫描根：`D:/Create/Game/test-1`（只读遍历，未写入、未改名）
- 口径：`wave` 标准库头读取；`wave` 拒收的扩展头用 struct 手解 `fmt `/`data`（标 `fallback`）；mp3/ogg/flac 只记**名录态**，不猜采样率/位深。
- 件数：音频文件共 **158**（WAV 133，其中头可解 133／头不可解 0；非 WAV 25）。总字节 175,587,084。
- 落点分布：history=81、live=13、preview=25、tool=39
- 采样率：44028 Hz×5、44031 Hz×5、44032 Hz×15、44048 Hz×5、44071 Hz×5、44100 Hz×82、44122 Hz×10、44130 Hz×5、48000 Hz×1
- 位深：16 bit×126、24 bit×6、32 bit×1
- 声道：1 ch×22、2 ch×111
- 编码：PCM=133，扩展头兜底=0
- 时长：最短 0.125s／中位 0.600s／最长 36.000s／合计 700.1s
- 时长分布：0.1-0.5s×56、0.5-2s×47、10-60s×22、2-10s×8
- 同名多份（备份/预览副本）：31 个基名，最多 5 份

## 一、在册（live）件——`resources/audio`

| 文件 | 字节 | 采样率 | 位深 | 声道 | 时长 | 备注 |
|---|---|---|---|---|---|---|
| `resources/audio/bgm_finale.mp3` | 500598 | 名录态 | 名录态 | 名录态 | 名录态 | 非 WAV・票D 口径外（不猜参数） |
| `resources/audio/bgm_outlaw.mp3` | 380538 | 名录态 | 名录态 | 名录态 | 名录态 | 非 WAV・票D 口径外（不猜参数） |
| `resources/audio/bgm_overworld.mp3` | 600300 | 名录态 | 名录态 | 名录态 | 名录态 | 非 WAV・票D 口径外（不猜参数） |
| `resources/audio/sfx_boom.wav` | 255648 | 44100 | 16 | 2 | 1.449s |  |
| `resources/audio/sfx_enemy_die.wav` | 81012 | 44100 | 16 | 2 | 0.459s |  |
| `resources/audio/sfx_footstep.wav` | 44144 | 44100 | 16 | 2 | 0.250s |  |
| `resources/audio/sfx_hit.wav` | 44144 | 44100 | 16 | 2 | 0.250s |  |
| `resources/audio/sfx_pickup.wav` | 52964 | 44100 | 16 | 2 | 0.300s |  |
| `resources/audio/sfx_player_die.wav` | 405764 | 44100 | 16 | 2 | 2.300s |  |
| `resources/audio/sfx_powerup.wav` | 105884 | 44100 | 16 | 2 | 0.600s |  |
| `resources/audio/sfx_reload.wav` | 118936 | 44100 | 16 | 2 | 0.674s |  |
| `resources/audio/sfx_secret.wav` | 211724 | 44100 | 16 | 2 | 1.200s |  |
| `resources/audio/sfx_shoot.wav` | 22092 | 44100 | 16 | 2 | 0.125s |  |

## 二、逐件全表（158 行）

| 相对路径 | 组 | 字节 | 采样率 | 位深 | 声道 | 时长 | 态 |
|---|---|---|---|---|---|---|---|
| `_backup/r114_s438_20261129T102555_927272Z/coin.wav` | history | 19448 | 44100 | 16 | 1 | 0.220s | pcm |
| `_backup/r114_s438_20261129T102555_927272Z/heavy-hit.wav` | history | 28268 | 44100 | 16 | 1 | 0.320s | pcm |
| `_backup/r114_s438_20261129T102555_927272Z/perfect-parry.wav` | history | 24740 | 44100 | 16 | 1 | 0.280s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/1-27 Journey of the Prairie King (Overworld).mp3` | history | 2470572 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr18_p1/sandbox/resources/audio/1-28 Journey of the Prairie King (The Outlaw).mp3` | history | 1949460 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr18_p1/sandbox/resources/audio/1-29 Journey of the Prairie King (Final Boss & Ending).mp3` | history | 2238226 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr18_p1/sandbox/resources/audio/Cowboy_Footstep.wav` | history | 44392 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/Cowboy_Secret.wav` | history | 276830 | 44130 | 16 | 2 | 1.566s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/Cowboy_gunshot.wav` | history | 22372 | 44028 | 16 | 2 | 0.125s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_dead.wav` | history | 414548 | 44122 | 16 | 2 | 2.347s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_explosion.wav` | history | 255854 | 44071 | 16 | 2 | 1.449s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_gopher.wav` | history | 88414 | 44032 | 16 | 2 | 0.500s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_gunload.wav` | history | 119140 | 44048 | 16 | 2 | 0.674s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_monsterdie.wav` | history | 87932 | 44122 | 16 | 2 | 0.459s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_monsterhit.wav` | history | 44402 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr18_p1/sandbox/resources/audio/cowboy_powerup.wav` | history | 154468 | 44031 | 16 | 2 | 0.875s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/1-27 Journey of the Prairie King (Overworld).mp3` | history | 2470572 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr18_p1/sandbox_head/resources/audio/1-28 Journey of the Prairie King (The Outlaw).mp3` | history | 1949460 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr18_p1/sandbox_head/resources/audio/1-29 Journey of the Prairie King (Final Boss & Ending).mp3` | history | 2238226 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr18_p1/sandbox_head/resources/audio/Cowboy_Footstep.wav` | history | 44392 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/Cowboy_Secret.wav` | history | 276830 | 44130 | 16 | 2 | 1.566s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/Cowboy_gunshot.wav` | history | 22372 | 44028 | 16 | 2 | 0.125s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_dead.wav` | history | 414548 | 44122 | 16 | 2 | 2.347s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_explosion.wav` | history | 255854 | 44071 | 16 | 2 | 1.449s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_gopher.wav` | history | 88414 | 44032 | 16 | 2 | 0.500s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_gunload.wav` | history | 119140 | 44048 | 16 | 2 | 0.674s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_monsterdie.wav` | history | 87932 | 44122 | 16 | 2 | 0.459s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_monsterhit.wav` | history | 44402 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr18_p1/sandbox_head/resources/audio/cowboy_powerup.wav` | history | 154468 | 44031 | 16 | 2 | 0.875s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/1-27 Journey of the Prairie King (Overworld).mp3` | history | 2470572 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox/resources/audio/1-28 Journey of the Prairie King (The Outlaw).mp3` | history | 1949460 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox/resources/audio/1-29 Journey of the Prairie King (Final Boss & Ending).mp3` | history | 2238226 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox/resources/audio/Cowboy_Footstep.wav` | history | 44392 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/Cowboy_Secret.wav` | history | 276830 | 44130 | 16 | 2 | 1.566s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/Cowboy_gunshot.wav` | history | 22372 | 44028 | 16 | 2 | 0.125s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_dead.wav` | history | 414548 | 44122 | 16 | 2 | 2.347s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_explosion.wav` | history | 255854 | 44071 | 16 | 2 | 1.449s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_gopher.wav` | history | 88414 | 44032 | 16 | 2 | 0.500s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_gunload.wav` | history | 119140 | 44048 | 16 | 2 | 0.674s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_monsterdie.wav` | history | 87932 | 44122 | 16 | 2 | 0.459s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_monsterhit.wav` | history | 44402 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr19_p1/sandbox/resources/audio/cowboy_powerup.wav` | history | 154468 | 44031 | 16 | 2 | 0.875s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/1-27 Journey of the Prairie King (Overworld).mp3` | history | 2470572 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox_head/resources/audio/1-28 Journey of the Prairie King (The Outlaw).mp3` | history | 1949460 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox_head/resources/audio/1-29 Journey of the Prairie King (Final Boss & Ending).mp3` | history | 2238226 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox_head/resources/audio/Cowboy_Footstep.wav` | history | 44392 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/Cowboy_Secret.wav` | history | 276830 | 44130 | 16 | 2 | 1.566s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/Cowboy_gunshot.wav` | history | 22372 | 44028 | 16 | 2 | 0.125s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_dead.wav` | history | 414548 | 44122 | 16 | 2 | 2.347s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_explosion.wav` | history | 255854 | 44071 | 16 | 2 | 1.449s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_gopher.wav` | history | 88414 | 44032 | 16 | 2 | 0.500s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_gunload.wav` | history | 119140 | 44048 | 16 | 2 | 0.674s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_monsterdie.wav` | history | 87932 | 44122 | 16 | 2 | 0.459s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_monsterhit.wav` | history | 44402 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr19_p1/sandbox_head/resources/audio/cowboy_powerup.wav` | history | 154468 | 44031 | 16 | 2 | 0.875s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/1-27 Journey of the Prairie King (Overworld).mp3` | history | 2470572 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox_probe/resources/audio/1-28 Journey of the Prairie King (The Outlaw).mp3` | history | 1949460 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox_probe/resources/audio/1-29 Journey of the Prairie King (Final Boss & Ending).mp3` | history | 2238226 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_backup/spr19_p1/sandbox_probe/resources/audio/Cowboy_Footstep.wav` | history | 44392 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/Cowboy_Secret.wav` | history | 276830 | 44130 | 16 | 2 | 1.566s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/Cowboy_gunshot.wav` | history | 22372 | 44028 | 16 | 2 | 0.125s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_dead.wav` | history | 414548 | 44122 | 16 | 2 | 2.347s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_explosion.wav` | history | 255854 | 44071 | 16 | 2 | 1.449s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_gopher.wav` | history | 88414 | 44032 | 16 | 2 | 0.500s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_gunload.wav` | history | 119140 | 44048 | 16 | 2 | 0.674s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_monsterdie.wav` | history | 87932 | 44122 | 16 | 2 | 0.459s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_monsterhit.wav` | history | 44402 | 44032 | 16 | 2 | 0.250s | pcm |
| `_backup/spr19_p1/sandbox_probe/resources/audio/cowboy_powerup.wav` | history | 154468 | 44031 | 16 | 2 | 0.875s | pcm |
| `_tmp/proj_preC/resources/audio/bgm_finale.mp3` | history | 500598 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tmp/proj_preC/resources/audio/bgm_outlaw.mp3` | history | 380538 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tmp/proj_preC/resources/audio/bgm_overworld.mp3` | history | 600300 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tmp/proj_preC/resources/audio/sfx_boom.wav` | history | 255648 | 44100 | 16 | 2 | 1.449s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_enemy_die.wav` | history | 81012 | 44100 | 16 | 2 | 0.459s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_footstep.wav` | history | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_hit.wav` | history | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_pickup.wav` | history | 52964 | 44100 | 16 | 2 | 0.300s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_player_die.wav` | history | 405764 | 44100 | 16 | 2 | 2.300s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_powerup.wav` | history | 105884 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_reload.wav` | history | 118936 | 44100 | 16 | 2 | 0.674s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_secret.wav` | history | 211724 | 44100 | 16 | 2 | 1.200s | pcm |
| `_tmp/proj_preC/resources/audio/sfx_shoot.wav` | history | 22092 | 44100 | 16 | 2 | 0.125s | pcm |
| `_tools/sp46_quality/s47_walk_h1/_movie/h1run_v2.wav` | tool | 2688044 | 48000 | 32 | 2 | 7.000s | pcm |
| `_tools/spr43_audio/pad/sfx_footstep.wav` | tool | 105918 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/pad/sfx_hit.wav` | tool | 105918 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/pad/sfx_pickup.wav` | tool | 105918 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/pad/sfx_shoot.wav` | tool | 105918 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/pcm/bgm_finale.wav` | tool | 6628710 | 44100 | 24 | 2 | 25.051s | pcm |
| `_tools/spr43_audio/pcm/bgm_outlaw.wav` | tool | 5038950 | 44100 | 24 | 2 | 19.043s | pcm |
| `_tools/spr43_audio/pcm/bgm_overworld.wav` | tool | 7948902 | 44100 | 24 | 2 | 30.041s | pcm |
| `_tools/spr43_audio/rt/fullband_125ms.wav` | tool | 22092 | 44100 | 16 | 2 | 0.125s | pcm |
| `_tools/spr43_audio/rt/fullband_125ms_s43.wav` | tool | 22092 | 44100 | 16 | 2 | 0.125s | pcm |
| `_tools/spr43_audio/rt/fullband_125ms_s44.wav` | tool | 22092 | 44100 | 16 | 2 | 0.125s | pcm |
| `_tools/spr43_audio/rt/fullband_125ms_s45.wav` | tool | 22092 | 44100 | 16 | 2 | 0.125s | pcm |
| `_tools/spr43_audio/rt/fullband_250ms.wav` | tool | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `_tools/spr43_audio/rt/fullband_250ms_s43.wav` | tool | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `_tools/spr43_audio/rt/fullband_250ms_s44.wav` | tool | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `_tools/spr43_audio/rt/fullband_250ms_s45.wav` | tool | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `_tools/spr43_audio/rt/fullband_300ms.wav` | tool | 52964 | 44100 | 16 | 2 | 0.300s | pcm |
| `_tools/spr43_audio/rt/fullband_460ms.wav` | tool | 81188 | 44100 | 16 | 2 | 0.460s | pcm |
| `_tools/spr43_audio/rt/fullband_600ms.wav` | tool | 105884 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/rt/fullband_600ms_s43.wav` | tool | 105884 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/rt/fullband_600ms_s44.wav` | tool | 105884 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/rt/fullband_600ms_s45.wav` | tool | 105884 | 44100 | 16 | 2 | 0.600s | pcm |
| `_tools/spr43_audio/rt/spr26_final_160k.mp3` | tool | 501595 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tools/spr43_audio/rt/spr26_final_160k.rt.wav` | tool | 4410122 | 44100 | 16 | 2 | 25.000s | pcm |
| `_tools/spr43_audio/rt/spr26_outlaw_160k.mp3` | tool | 381431 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tools/spr43_audio/rt/spr26_outlaw_160k.rt.wav` | tool | 3351678 | 44100 | 16 | 2 | 19.000s | pcm |
| `_tools/spr43_audio/rt/spr26_overworld_128k.mp3` | tool | 481114 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tools/spr43_audio/rt/spr26_overworld_128k.rt.wav` | tool | 5292078 | 44100 | 16 | 2 | 30.000s | pcm |
| `_tools/spr43_audio/rt/spr26_overworld_160k.mp3` | tool | 601382 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `_tools/spr43_audio/rt/spr26_overworld_160k.rt.wav` | tool | 5292078 | 44100 | 16 | 2 | 30.000s | pcm |
| `_tools/spr43_audio/survey/bgm_finale.wav` | tool | 6628710 | 44100 | 24 | 2 | 25.051s | pcm |
| `_tools/spr43_audio/survey/bgm_outlaw.wav` | tool | 5038950 | 44100 | 24 | 2 | 19.043s | pcm |
| `_tools/spr43_audio/survey/bgm_overworld.wav` | tool | 7948902 | 44100 | 24 | 2 | 30.041s | pcm |
| `_tools/spr43_audio/synth/spr26_final.wav` | tool | 4410044 | 44100 | 16 | 2 | 25.000s | pcm |
| `_tools/spr43_audio/synth/spr26_outlaw.wav` | tool | 3351644 | 44100 | 16 | 2 | 19.000s | pcm |
| `_tools/spr43_audio/synth/spr26_overworld.wav` | tool | 5292044 | 44100 | 16 | 2 | 30.000s | pcm |
| `production/sprint-41/audio_preview/bgm_abyss_phase1.wav` | preview | 6350444 | 44100 | 16 | 2 | 36.000s | pcm |
| `production/sprint-41/audio_preview/bgm_abyss_phase2.wav` | preview | 6350444 | 44100 | 16 | 2 | 36.000s | pcm |
| `production/sprint-41/audio_preview/bgm_abyss_phase3.wav` | preview | 6350444 | 44100 | 16 | 2 | 36.000s | pcm |
| `production/sprint-41/audio_preview/bgm_prism_phase1.wav` | preview | 5644844 | 44100 | 16 | 2 | 32.000s | pcm |
| `production/sprint-41/audio_preview/bgm_prism_phase2.wav` | preview | 5644844 | 44100 | 16 | 2 | 32.000s | pcm |
| `production/sprint-41/audio_preview/bgm_prism_phase3.wav` | preview | 5644844 | 44100 | 16 | 2 | 32.000s | pcm |
| `production/sprint-41/audio_preview/bgm_pyro_phase1.wav` | preview | 5292044 | 44100 | 16 | 2 | 30.000s | pcm |
| `production/sprint-41/audio_preview/bgm_pyro_phase2.wav` | preview | 5292044 | 44100 | 16 | 2 | 30.000s | pcm |
| `production/sprint-41/audio_preview/bgm_pyro_phase3.wav` | preview | 5292044 | 44100 | 16 | 2 | 30.000s | pcm |
| `production/sprint-42/audio_audition/boss-start.wav` | preview | 79424 | 44100 | 16 | 1 | 0.900s | pcm |
| `production/sprint-42/audio_audition/coin.wav` | preview | 19448 | 44100 | 16 | 1 | 0.220s | pcm |
| `production/sprint-42/audio_audition/door.wav` | preview | 44144 | 44100 | 16 | 1 | 0.500s | pcm |
| `production/sprint-42/audio_audition/footstep.wav` | preview | 14156 | 44100 | 16 | 1 | 0.160s | pcm |
| `production/sprint-42/audio_audition/heavy-hit.wav` | preview | 28268 | 44100 | 16 | 1 | 0.320s | pcm |
| `production/sprint-42/audio_audition/light-hit.wav` | preview | 15920 | 44100 | 16 | 1 | 0.180s | pcm |
| `production/sprint-42/audio_audition/perfect-parry.wav` | preview | 24740 | 44100 | 16 | 1 | 0.280s | pcm |
| `production/sprint-42/audio_audition/upgrade.wav` | preview | 57374 | 44100 | 16 | 1 | 0.650s | pcm |
| `production/sprint-42/r114_showcase/audio/boss-start.wav` | preview | 79424 | 44100 | 16 | 1 | 0.900s | pcm |
| `production/sprint-42/r114_showcase/audio/coin.wav` | preview | 19448 | 44100 | 16 | 1 | 0.220s | pcm |
| `production/sprint-42/r114_showcase/audio/door.wav` | preview | 44144 | 44100 | 16 | 1 | 0.500s | pcm |
| `production/sprint-42/r114_showcase/audio/footstep.wav` | preview | 14156 | 44100 | 16 | 1 | 0.160s | pcm |
| `production/sprint-42/r114_showcase/audio/heavy-hit.wav` | preview | 28268 | 44100 | 16 | 1 | 0.320s | pcm |
| `production/sprint-42/r114_showcase/audio/light-hit.wav` | preview | 15920 | 44100 | 16 | 1 | 0.180s | pcm |
| `production/sprint-42/r114_showcase/audio/perfect-parry.wav` | preview | 24740 | 44100 | 16 | 1 | 0.280s | pcm |
| `production/sprint-42/r114_showcase/audio/upgrade.wav` | preview | 57374 | 44100 | 16 | 1 | 0.650s | pcm |
| `resources/audio/bgm_finale.mp3` | live | 500598 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `resources/audio/bgm_outlaw.mp3` | live | 380538 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `resources/audio/bgm_overworld.mp3` | live | 600300 | 名录 | 名录 | 名录 | 名录 | mp3 |
| `resources/audio/sfx_boom.wav` | live | 255648 | 44100 | 16 | 2 | 1.449s | pcm |
| `resources/audio/sfx_enemy_die.wav` | live | 81012 | 44100 | 16 | 2 | 0.459s | pcm |
| `resources/audio/sfx_footstep.wav` | live | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `resources/audio/sfx_hit.wav` | live | 44144 | 44100 | 16 | 2 | 0.250s | pcm |
| `resources/audio/sfx_pickup.wav` | live | 52964 | 44100 | 16 | 2 | 0.300s | pcm |
| `resources/audio/sfx_player_die.wav` | live | 405764 | 44100 | 16 | 2 | 2.300s | pcm |
| `resources/audio/sfx_powerup.wav` | live | 105884 | 44100 | 16 | 2 | 0.600s | pcm |
| `resources/audio/sfx_reload.wav` | live | 118936 | 44100 | 16 | 2 | 0.674s | pcm |
| `resources/audio/sfx_secret.wav` | live | 211724 | 44100 | 16 | 2 | 1.200s | pcm |
| `resources/audio/sfx_shoot.wav` | live | 22092 | 44100 | 16 | 2 | 0.125s | pcm |
| `tools/vfx_lab/assets/audio/coin.wav` | tool | 19448 | 44100 | 16 | 1 | 0.220s | pcm |
| `tools/vfx_lab/assets/audio/heavy-hit.wav` | tool | 28268 | 44100 | 16 | 1 | 0.320s | pcm |
| `tools/vfx_lab/assets/audio/perfect-parry.wav` | tool | 24740 | 44100 | 16 | 1 | 0.280s | pcm |

## 三、BGM 名录与实体对照

- 我方在册 BGM 实体：**3 条 mp3**（`resources/audio/bgm_overworld.mp3` 600,300B／`bgm_outlaw.mp3` 380,538B／`bgm_finale.mp3` 500,598B）——非 WAV，票D 口径下只到**名录态**（采样率/位深/时长未测，不猜）。
- 映射现状（T13 普查 §3.2）：`ROOM_META` 13 房型 → 3 轨（signature／elite→1，boss／answer→2，余→0），双播放器交叉淡入（`game_main.gd:228-233,6076-6094`）。
- 对方（战魂铭人）音频名录 **76 条**：`boss_<主题>_start/loop.wav` 成对＋`level_<主题>_bgm.wav`＋`menu_<周年/节日>.wav`（见 `distill_facts.md` §T4）。**我方对应实体＝0 条**，boss 入场/循环两段式仍是空面——名录态，未落地。

## 四、头不可解件（0）

- 无：133 个 WAV 头全部可解（其中 0 个走扩展头 `fmt `/`data` 兜底解析）。

## 五、头采样率漂移件（50，全部在 `_backup/` 历史副本）

- 实测非整值采样率：44028 Hz×5、44031 Hz×5、44032 Hz×15、44048 Hz×5、44071 Hz×5、44122 Hz×10、44130 Hz×5。同素材的 live 件（`resources/audio/`）全为 44100 Hz，故这批是**历史导出件**，不影响在册音频；但说明当时导出脚本写头不严谨。

## 六、口径洞（如实报）

- 非 WAV（mp3/ogg/flac）不在 `wave` 口径内：只给名录态，采样率/位深/时长**未测**，不做估算。
- 台账落点＝Temp 区（`s47_distill_win/audio/`），未写入 test-1：本窗对 `D:/Create/Game/test-1` 为只读授权，若需入工程 `audio/` 请由主理人/编程侧搬运。
- 同名多份含 `_backup/`、`_tmp/` 历史副本，未做内容去重（票D 只点头），如需按哈希去重请另点单。
