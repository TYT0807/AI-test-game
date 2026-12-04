#!/usr/bin/env python3
from __future__ import annotations

import argparse
import importlib.util
from pathlib import Path
import shutil
import subprocess
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")


def main() -> int:
    parser = argparse.ArgumentParser(description="Optional Earshot CLI adapter")
    parser.add_argument("--text", required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--executable", type=Path)
    args = parser.parse_args()
    executable = args.executable or shutil.which("earshot")
    if executable:
        command = [str(executable), args.text, "--out", str(args.out)]
    elif importlib.util.find_spec("earshot") is not None:
        command = [sys.executable, "-m", "earshot", args.text, "--out", str(args.out)]
    else:
        print("EARSHOT-UNEXECUTED reason=module-or-executable-missing")
        return 3
    args.out.parent.mkdir(parents=True, exist_ok=True)
    proc = subprocess.run(command, capture_output=True, text=True, encoding="utf-8",
                          errors="replace", timeout=300)
    if proc.returncode != 0 or not args.out.is_file():
        print("EARSHOT-RED rc=%d %s%s" % (proc.returncode, proc.stdout, proc.stderr))
        return 1
    print("EARSHOT-OK out=" + str(args.out))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
