#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path
import shutil
import subprocess
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")


def main() -> int:
    parser = argparse.ArgumentParser(description="Optional rFXGen CLI adapter")
    parser.add_argument("--executable", type=Path)
    parser.add_argument("--preset", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    executable = args.executable or shutil.which("rfxgen")
    if not executable:
        print("RFXGEN-UNEXECUTED reason=executable-missing")
        return 3
    if not args.preset.is_file():
        print("RFXGEN-RED reason=preset-missing")
        return 1
    args.out.parent.mkdir(parents=True, exist_ok=True)
    proc = subprocess.run([str(executable), str(args.preset), str(args.out)], capture_output=True,
                          text=True, encoding="utf-8", errors="replace", timeout=180)
    if proc.returncode != 0 or not args.out.is_file():
        print("RFXGEN-RED rc=%d %s%s" % (proc.returncode, proc.stdout, proc.stderr))
        return 1
    print("RFXGEN-OK out=" + str(args.out))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
