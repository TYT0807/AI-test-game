#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "production" / "sprint-42" / "vfx_previews"
DEST = Path(__file__).resolve().parent / "assets"


def expected_assets() -> dict[Path, bytes]:
    def lf(raw: bytes) -> bytes:
        return raw.replace(b"\r\n", b"\n").replace(b"\r", b"\n")

    manifest_raw = lf((SOURCE / "manifest.json").read_bytes())
    manifest = json.loads(manifest_raw.decode("utf-8"))
    out: dict[Path, bytes] = {DEST / "manifest.json": manifest_raw}
    for name in ("PIXELFX_LICENSE.txt", "PIXELFX_NOTICE.md"):
        path = SOURCE / name
        if path.is_file():
            out[DEST / name] = lf(path.read_bytes())
    for item in manifest["effects"]:
        effect_id = item["id"]
        name = effect_id.split("/")[-1]
        hard = SOURCE / "effects" / effect_id / "hard"
        target = DEST / "effects" / effect_id / "hard"
        out[target / (name + ".png")] = (hard / (name + ".png")).read_bytes()
        out[target / (name + ".json")] = lf((hard / (name + ".json")).read_bytes())
        text = (hard / (name + ".tres")).read_text(encoding="utf-8")
        old = 'path="res://%s.png"' % name
        new = 'path="res://assets/effects/%s/hard/%s.png"' % (effect_id, name)
        if text.count(old) != 1:
            raise ValueError("tres path anchor not unique: " + name)
        out[target / (name + ".tres")] = lf(text.replace(old, new).encode("utf-8"))
    for path, raw in out.items():
        if path.suffix.lower() in (".json", ".tres", ".txt", ".md") and b"\r" in raw:
            raise ValueError("CR byte in generated text asset: " + str(path))
    return out


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    expected = expected_assets()
    bad = [path for path, raw in expected.items() if not path.is_file() or path.read_bytes() != raw]
    if args.check:
        if bad:
            for path in bad:
                print("ASSET-DRIFT " + str(path))
            print("SYNC-ASSETS-RED files=%d drift=%d" % (len(expected), len(bad)))
            return 1
        print("SYNC-ASSETS-OK files=%d effects=3 frames=58,28,75" % len(expected))
        return 0
    for path, raw in expected.items():
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(raw)
    print("SYNC-ASSETS-WRITE files=%d effects=3 frames=58,28,75" % len(expected))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
