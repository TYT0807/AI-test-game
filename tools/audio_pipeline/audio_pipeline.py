#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import math
from pathlib import Path
import shutil
import sys
import wave

import numpy as np

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
TOOL_ROOT = Path(__file__).resolve().parent
DEFAULT_PRESETS = TOOL_ROOT / "audio_presets.json"
SAMPLE_RATE = 44100


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load_presets(path: Path) -> dict:
    data = json.loads(path.read_text(encoding="utf-8"))
    if int(data.get("sample_rate", SAMPLE_RATE)) != SAMPLE_RATE:
        raise ValueError("sample rate must be 44100")
    if len(data.get("sounds", [])) != 8:
        raise ValueError("expected eight audition sounds")
    return data


def synthesize(preset: dict, sample_rate: int = SAMPLE_RATE) -> np.ndarray:
    duration = float(preset["duration"])
    count = max(1, int(round(duration * sample_rate)))
    t = np.arange(count, dtype=np.float64) / sample_rate
    if preset.get("arp"):
        frequency = np.full(count, float(preset["f0"]), dtype=np.float64)
        for start, value in preset["arp"]:
            mask = t >= float(start)
            frequency[mask] = float(value)
        phase = np.cumsum(2.0 * math.pi * frequency / sample_rate)
    else:
        f0 = float(preset["f0"])
        f1 = float(preset.get("f1", f0))
        phase = 2.0 * math.pi * (f0 * t + 0.5 * (f1 - f0) / duration * t * t)
    signal = np.sin(phase)
    signal += float(preset.get("harmonic2", 0.25)) * np.sin(phase * 2.01)
    signal += float(preset.get("harmonic3", 0.08)) * np.sin(phase * 3.99)
    rng = np.random.default_rng(int(preset["seed"]))
    noise = rng.standard_normal(count)
    noise = np.convolve(noise, np.ones(5, dtype=np.float64) / 5.0, mode="same")
    signal += float(preset.get("noise", 0.1)) * noise
    attack = max(float(preset.get("attack", 0.004)), 0.0005)
    decay = max(float(preset.get("decay", 0.08)), 0.01)
    envelope = (1.0 - np.exp(-t / attack)) * np.exp(-t / decay)
    fade = max(float(preset.get("fade", 0.04)), 0.005)
    envelope *= np.clip((duration - t) / fade, 0.0, 1.0)
    signal *= envelope
    signal -= float(np.mean(signal))
    peak = float(np.max(np.abs(signal))) if signal.size else 0.0
    target_peak = float(preset.get("target_peak", 0.82))
    if peak <= 0.0:
        raise ValueError("silent preset: " + str(preset.get("id")))
    signal *= target_peak / peak
    return signal


def analyze(samples: np.ndarray, sample_rate: int = SAMPLE_RATE) -> dict:
    pcm = np.round(np.clip(samples, -1.0, 1.0) * 32767.0).astype(np.int16)
    values = pcm.astype(np.float64) / 32767.0
    peak = float(np.max(np.abs(values))) if values.size else 0.0
    rms = float(np.sqrt(np.mean(values * values))) if values.size else 0.0
    dc = float(np.mean(values)) if values.size else 0.0
    max_diff = float(np.max(np.abs(np.diff(values)))) if values.size > 1 else 0.0
    tail_count = min(values.size, max(1, int(sample_rate * 0.01)))
    tail_peak = float(np.max(np.abs(values[-tail_count:]))) if values.size else 0.0
    clipping = int(np.count_nonzero(np.abs(pcm) >= 32766))
    duration = values.size / float(sample_rate)
    issues = []
    if peak > 0.95:
        issues.append("peak")
    if clipping:
        issues.append("clipping")
    if abs(dc) > 0.01:
        issues.append("dc")
    if max_diff > 0.35:
        issues.append("click")
    if tail_peak > 0.02:
        issues.append("tail")
    if rms < 0.003:
        issues.append("silence")
    return {
        "duration": round(duration, 6), "peak": round(peak, 6), "rms": round(rms, 6),
        "rms_dbfs": round(20.0 * math.log10(max(rms, 1e-12)), 3), "dc": round(dc, 6),
        "max_diff": round(max_diff, 6), "tail_peak": round(tail_peak, 6),
        "clipping_samples": clipping, "issues": issues,
    }


def write_wav(path: Path, samples: np.ndarray, sample_rate: int = SAMPLE_RATE) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    pcm = np.round(np.clip(samples, -1.0, 1.0) * 32767.0).astype("<i2")
    with wave.open(str(path), "wb") as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(sample_rate)
        handle.writeframes(pcm.tobytes())


def tool_status() -> dict[str, str]:
    return {
        "rfxgen": "AVAILABLE_NOT_RUN" if shutil.which("rfxgen") else "UNEXECUTED",
        "earshot": "AVAILABLE_NOT_RUN" if importlib.util.find_spec("earshot") is not None else "UNEXECUTED",
        "builtin_procedural": "EXECUTED",
    }


def generate(out: Path, presets_path: Path) -> int:
    data = load_presets(presets_path)
    out.mkdir(parents=True, exist_ok=True)
    sounds = []
    all_ok = True
    for preset in data["sounds"]:
        sound_id = str(preset["id"])
        samples = synthesize(preset)
        metrics = analyze(samples)
        path = out / (sound_id + ".wav")
        write_wav(path, samples)
        if metrics["issues"]:
            all_ok = False
        sounds.append({
            "id": sound_id, "file": sound_id + ".wav", "seed": int(preset["seed"]),
            "generator": "builtin-procedural-v1", "sha256": sha256(path), **metrics,
        })
        print("SOUND %s duration=%.3f peak=%.3f rms_dbfs=%.1f issues=%s" % (
            sound_id, metrics["duration"], metrics["peak"], metrics["rms_dbfs"], metrics["issues"]))
    status = tool_status()
    manifest = {
        "pipeline": "liudao-audio-audition-v1", "sample_rate": SAMPLE_RATE, "channels": 1,
        "source": {"generator": "project-original-procedural", "external_samples": False,
                   "license": "project-original", "tools": status},
        "sounds": sounds,
    }
    report = {
        "pipeline": "liudao-audio-audition-v1", "sounds": len(sounds),
        "all_ok": all_ok, "thresholds": {"peak": 0.95, "dc": 0.01, "max_diff": 0.35,
        "tail_peak": 0.02, "rms": 0.003}, "tools": status, "results": sounds,
    }
    (out / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n",
                                       encoding="utf-8", newline="\n")
    (out / "report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n",
                                     encoding="utf-8", newline="\n")
    print("AUDIO-GENERATE_%s sounds=%d builtin=EXECUTED rfxgen=%s earshot=%s" % (
        "OK" if all_ok else "RED", len(sounds), status["rfxgen"], status["earshot"]))
    return 0 if all_ok else 1


def verify(out: Path) -> int:
    problems = []
    manifest_path = out / "manifest.json"
    report_path = out / "report.json"
    if not manifest_path.is_file() or not report_path.is_file():
        print("AUDIO-VERIFY_RED missing manifest/report")
        return 1
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    report = json.loads(report_path.read_text(encoding="utf-8"))
    if len(manifest.get("sounds", [])) != 8 or report.get("sounds") != 8:
        problems.append("sound count")
    if report.get("all_ok") is not True:
        problems.append("report all_ok")
    if manifest.get("source", {}).get("external_samples") is not False:
        problems.append("external samples provenance")
    for item in manifest.get("sounds", []):
        path = out / item["file"]
        if not path.is_file():
            problems.append(item["id"] + " missing wav")
            continue
        if sha256(path) != item.get("sha256"):
            problems.append(item["id"] + " hash drift")
        with wave.open(str(path), "rb") as handle:
            if handle.getframerate() != SAMPLE_RATE or handle.getnchannels() != 1 or handle.getsampwidth() != 2:
                problems.append(item["id"] + " wav format")
            pcm = np.frombuffer(handle.readframes(handle.getnframes()), dtype="<i2")
        metrics = analyze(pcm.astype(np.float64) / 32767.0)
        if metrics["issues"]:
            problems.append(item["id"] + " " + ",".join(metrics["issues"]))
    if problems:
        for problem in problems:
            print("AUDIO-VERIFY-FAIL " + problem)
        print("AUDIO-VERIFY_RED issues=%d" % len(problems))
        return 1
    print("AUDIO-VERIFY_OK sounds=8 peak/clipping/dc/click/tail=green hashes=match")
    return 0


def selftest() -> int:
    data = load_presets(DEFAULT_PRESETS)
    base = synthesize(data["sounds"][0])
    if analyze(base)["issues"]:
        raise RuntimeError("base synth should be clean")
    mutations = []
    cases = {
        "clipping": base * 2.0,
        "dc": base + 0.2,
        "click": np.concatenate([base[:100], base[100:101] + 0.8, base[101:]]),
        "tail": np.concatenate([base[:-100], np.full(100, 0.5)]),
    }
    for name, samples in cases.items():
        issues = analyze(samples)["issues"]
        if name not in issues:
            raise RuntimeError("mutation not detected: " + name + " :: " + str(issues))
        mutations.append(name)
    print("AUDIO-SELFTEST_OK clean=1 mutations=4/4 " + ",".join(mutations))
    return 0


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=Path)
    parser.add_argument("--presets", type=Path, default=DEFAULT_PRESETS)
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--verify", type=Path)
    args = parser.parse_args()
    if args.self_test:
        return selftest()
    if args.verify is not None:
        return verify(args.verify)
    if args.out is None:
        parser.error("--out is required")
    return generate(args.out, args.presets)


if __name__ == "__main__":
    raise SystemExit(main())
