#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

import numpy as np
from PIL import Image, ImageDraw

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
TOOL_ROOT = Path(__file__).resolve().parent
DEFAULT_PALETTE = TOOL_ROOT / "palette.json"
DEFAULT_GODOT = Path("D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe")
DEFAULT_EFFECTS = ["melee/heavy-cleave", "impacts/crit-hit", "ui/coin-collect"]
EFFECT_RE = re.compile(r"^[A-Za-z0-9_-]+/[A-Za-z0-9_-]+$")


def md5(path: Path) -> str:
    return hashlib.md5(path.read_bytes()).hexdigest()


def run(command: list[str], timeout: int = 180) -> subprocess.CompletedProcess[str]:
    return subprocess.run(command, cwd=str(TOOL_ROOT), capture_output=True, text=True,
                          encoding="utf-8", errors="replace", timeout=timeout)


def hex_rgba(value: str) -> tuple[int, int, int, int]:
    value = value.lstrip("#")
    if len(value) == 6:
        return tuple(int(value[i:i + 2], 16) for i in (0, 2, 4)) + (255,)
    if len(value) == 8:
        return tuple(int(value[i:i + 2], 16) for i in (0, 2, 4, 6))
    raise ValueError("invalid hex color: " + value)


def load_palette(path: Path) -> tuple[list[tuple[int, int, int, int]], int]:
    data = json.loads(path.read_text(encoding="utf-8"))
    colors = [hex_rgba(value) for value in data["colors"]]
    transparent = hex_rgba(data.get("transparent", "#00000000"))
    return colors + [transparent], int(data.get("alpha_threshold", 128))


def load_effects(path: Path | None) -> list[str]:
    if path is None:
        effects = list(DEFAULT_EFFECTS)
    else:
        text = path.read_text(encoding="utf-8")
        try:
            data = json.loads(text)
        except ValueError:
            data = [line.strip() for line in text.splitlines() if line.strip() and not line.lstrip().startswith("#")]
        if isinstance(data, dict):
            data = data.get("effects")
        if not isinstance(data, list) or not all(isinstance(item, str) for item in data):
            raise ValueError("effects file must contain a string array")
        effects = data
    if not effects:
        raise ValueError("effects list is empty")
    if any(not EFFECT_RE.match(item) for item in effects):
        raise ValueError("unsafe effect id: " + str([item for item in effects if not EFFECT_RE.match(item)]))
    names = [item.split("/")[-1] for item in effects]
    if len(names) != len(set(names)):
        raise ValueError("duplicate effect basename")
    return effects


def quantize(source: Path, target: Path, palette: list[tuple[int, int, int, int]], threshold: int) -> None:
    image = Image.open(source).convert("RGBA")
    arr = np.array(image, dtype=np.int16)
    opaque = arr[:, :, 3] >= threshold
    rgb = arr[:, :, :3]
    flat = rgb.reshape(-1, 3)
    out = np.zeros((flat.shape[0], 4), dtype=np.uint8)
    opaque_palette = np.array([color for color in palette if color[3] == 255], dtype=np.int16)
    if np.any(opaque):
        selected = flat[opaque.reshape(-1)]
        distances = ((selected[:, None, :] - opaque_palette[None, :, :3]) ** 2).sum(axis=2)
        out[opaque.reshape(-1)] = opaque_palette[distances.argmin(axis=1)].astype(np.uint8)
    target.parent.mkdir(parents=True, exist_ok=True)
    Image.fromarray(out.reshape(arr.shape[0], arr.shape[1], 4), "RGBA").save(target)


def make_gif(name: str, sheet: Image.Image, meta: dict, target: Path) -> None:
    frames = []
    durations = []
    for item in meta["frames"]:
        rect = item["frame"]
        frame = sheet.crop((rect["x"], rect["y"], rect["x"] + rect["w"], rect["y"] + rect["h"]))
        frame = frame.resize((frame.width * 2, frame.height * 2), Image.Resampling.NEAREST)
        frames.append(frame)
        durations.append(int(item.get("duration", 33)))
    for transparency in (0, None, *range(1, 256)):
        options = {"save_all": True, "append_images": frames[1:], "duration": durations,
                   "loop": 0, "disposal": 2}
        if transparency is not None:
            options["transparency"] = transparency
        frames[0].save(target, **options)
        if not verify_gif(target, sheet, meta):
            return
    raise RuntimeError("no GIF transparency index preserves expected pixels: " + name)


def verify_image(path: Path, palette: list[tuple[int, int, int, int]]) -> tuple[int, tuple[int, int]]:
    image = Image.open(path).convert("RGBA")
    colors = image.getcolors(maxcolors=256)
    if colors is None:
        raise ValueError("too many colors: " + str(path))
    actual = {color for _count, color in colors}
    allowed = set(palette)
    if {color[3] for color in actual} - {0, 255}:
        raise ValueError("semi-transparent pixels in " + str(path))
    if not actual <= allowed:
        raise ValueError("palette violation in %s: %s" % (path, sorted(actual - allowed)[:8]))
    return image.width, image.height


def verify_gif(path: Path, sheet: Image.Image, meta: dict) -> list[str]:
    issues: list[str] = []
    expected: list[tuple[Image.Image, int, int, int]] = []
    for item in meta.get("frames", []):
        rect = item["frame"]
        frame = sheet.crop((rect["x"], rect["y"], rect["x"] + rect["w"], rect["y"] + rect["h"]))
        frame = frame.resize((frame.width * 2, frame.height * 2), Image.Resampling.NEAREST).convert("RGBA")
        duration = int(item.get("duration", 33))
        quantized = (duration // 10) * 10
        if expected and np.array_equal(np.asarray(frame), np.asarray(expected[-1][0])):
            old_frame, old_duration, _old_quantized, old_run = expected[-1]
            merged_duration = old_duration + duration
            expected[-1] = (old_frame, merged_duration, (merged_duration // 10) * 10, old_run + 1)
        else:
            expected.append((frame, duration, quantized, 1))
    actual: list[tuple[Image.Image, int]] = []
    with Image.open(path) as gif:
        for index in range(int(getattr(gif, "n_frames", 1))):
            gif.seek(index)
            actual.append((gif.convert("RGBA"), int(gif.info.get("duration", 0))))
    if len(actual) != len(expected):
        issues.append("gif frame count mismatch after duplicate coalescing")
        return issues
    for index, ((want, want_duration, want_quantized, run), (got, got_duration)) in enumerate(zip(expected, actual)):
        if not np.array_equal(np.asarray(want), np.asarray(got)):
            issues.append("gif pixels/alpha mismatch at frame %d run=%d" % (index, run))
        if got_duration != want_quantized:
            issues.append("gif duration mismatch at frame %d run=%d expected=%d actual=%d" % (
                index, run, want_quantized, got_duration))
    return issues


def write_godot_project(project: Path, names: list[str]) -> None:
    project.mkdir(parents=True, exist_ok=True)
    (project / "project.godot").write_text(
        'config_version=5\n\n[application]\nconfig/name="Liudao VFX Converter"\nrun/main_scene="res://main.tscn"\n\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n',
        encoding="utf-8", newline="\n")
    (project / "main.tscn").write_text(
        '[gd_scene load_steps=2 format=3]\n\n[ext_resource type="Script" path="res://main.gd" id="1"]\n\n[node name="Main" type="Node2D"]\nscript = ExtResource("1")\n',
        encoding="utf-8", newline="\n")
    converter = (TOOL_ROOT / "godot_spriteframes_converter.gd").read_text(encoding="utf-8")
    converter = converter.replace('["heavy-cleave", "crit-hit", "coin-collect"]', json.dumps(names))
    (project / "main.gd").write_text(converter, encoding="utf-8", newline="\n")


def convert_godot(hard_dirs: list[tuple[str, Path]], godot: Path, names: list[str]) -> dict[str, int]:
    with tempfile.TemporaryDirectory(prefix="liudao_vfx_godot_") as temp:
        project = Path(temp)
        write_godot_project(project, names)
        for name, folder in hard_dirs:
            shutil.copy2(folder / f"{name}.png", project / f"{name}.png")
            shutil.copy2(folder / f"{name}.json", project / f"{name}.json")
        imported = run([str(godot), "--headless", "--path", str(project), "--import"], timeout=180)
        import_output = imported.stdout + "\n" + imported.stderr
        if imported.returncode != 0 or "SCRIPT ERROR" in import_output or "PARSE_ERROR" in import_output:
            raise RuntimeError("Godot import failed: " + import_output)
        probed = run([str(godot), "--headless", "--path", str(project), "--quit-after", "120"], timeout=180)
        output = probed.stdout + "\n" + probed.stderr
        if probed.returncode != 0 or "SCRIPT ERROR" in output or "PARSE_ERROR" in output:
            raise RuntimeError("Godot conversion failed: " + output)
        counts = {}
        for name in names:
            match = next((line for line in output.splitlines() if f"[PIXELFX-GODOT] {name} frames=" in line), "")
            if not match:
                raise RuntimeError("missing Godot roundtrip line for " + name)
            counts[name] = int(match.split("frames=", 1)[1].split()[0])
            shutil.copy2(project / f"{name}.tres", hard_dirs[names.index(name)][1] / f"{name}.tres")
        return counts


def build_preview(previews: list[tuple[str, Image.Image]], target: Path) -> None:
    width = max(image.width for _name, image in previews)
    height = sum(image.height + 28 for _name, image in previews)
    canvas = Image.new("RGBA", (width, height), (26, 26, 31, 255))
    draw = ImageDraw.Draw(canvas)
    y = 0
    for name, image in previews:
        draw.text((8, y + 6), name, fill=(232, 178, 96, 255))
        canvas.alpha_composite(image, (0, y + 28))
        y += image.height + 28
    canvas.save(target)


def generate(pixelfx_root: Path, out: Path, effects: list[str], palette_path: Path, godot: Path, seed: int) -> int:
    palette, threshold = load_palette(palette_path)
    license_text = (pixelfx_root / "LICENSE").read_text(encoding="utf-8", errors="replace")
    if "MIT" not in license_text:
        raise RuntimeError("Pixelfx license is not MIT")
    commit_proc = run(["git", "-C", str(pixelfx_root), "rev-parse", "HEAD"])
    commit = commit_proc.stdout.strip()
    if commit_proc.returncode != 0 or not re.fullmatch(r"[0-9a-f]{40}", commit):
        raise RuntimeError("Pixelfx commit invalid: " + commit_proc.stdout + commit_proc.stderr)
    raw = out / "raw"
    raw.mkdir(parents=True, exist_ok=True)
    opts = json.dumps({"palette": ["#%02X%02X%02X" % color[:3] for color in palette if color[3] == 255]})
    rendered = run(["node", str(pixelfx_root / "tools" / "render.mjs"), *effects,
                    "--sheet", "--no-actor", "--seed", str(seed), "--opts", opts, "--out", str(raw)], timeout=240)
    if rendered.returncode != 0:
        raise RuntimeError("Pixelfx render failed: " + rendered.stdout + rendered.stderr)
    shutil.copy2(pixelfx_root / "LICENSE", out / "PIXELFX_LICENSE.txt")
    if (pixelfx_root / "NOTICE.md").exists():
        shutil.copy2(pixelfx_root / "NOTICE.md", out / "PIXELFX_NOTICE.md")
    hard_dirs = []
    previews = []
    manifest_effects = []
    names = []
    for effect in effects:
        name = effect.split("/")[-1]
        names.append(name)
        source = raw / effect
        hard = out / "effects" / effect / "hard"
        hard.mkdir(parents=True, exist_ok=True)
        quantize(source / f"{name}.png", hard / f"{name}.png", palette, threshold)
        shutil.copy2(source / f"{name}.json", hard / f"{name}.json")
        meta = json.loads((hard / f"{name}.json").read_text(encoding="utf-8"))
        sheet = Image.open(hard / f"{name}.png").convert("RGBA")
        make_gif(name, sheet, meta, hard / f"{name}.gif")
        contact = hard / "contact.png"
        quantize(source / "contact.png", contact, palette, threshold)
        previews.append((effect, Image.open(contact).convert("RGBA")))
        width, height = verify_image(hard / f"{name}.png", palette)
        hard_dirs.append((name, hard))
        manifest_effects.append({
            "id": effect,
            "frames": len(meta["frames"]),
            "sheet": [width, height],
            "png_md5": md5(hard / f"{name}.png"),
            "json_md5": md5(hard / f"{name}.json"),
            "gif_md5": md5(hard / f"{name}.gif"),
        })
    godot_counts = convert_godot(hard_dirs, godot, names)
    for item in manifest_effects:
        name = item["id"].split("/")[-1]
        item["godot_frames"] = godot_counts[name]
        item["tres_md5"] = md5(hard_dirs[names.index(name)][1] / f"{name}.tres")
        if item["frames"] != item["godot_frames"]:
            raise RuntimeError("frame mismatch for " + name)
    preview = out / "previews" / "combined_preview.png"
    preview.parent.mkdir(parents=True, exist_ok=True)
    build_preview(previews, preview)
    manifest = {
        "pipeline": "liudao-pixelfx-hard-palette-v1",
        "source": {"repo": "https://github.com/patch-gg/pixelfx", "commit": commit, "license": "MIT"},
        "seed": seed,
        "palette": palette_path.name,
        "alpha_threshold": threshold,
        "effects": manifest_effects,
        "preview_md5": md5(preview),
    }
    (out / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n",
                                       encoding="utf-8", newline="\n")
    print("GENERATE_OK effects=%d seed=%d commit=%s" % (len(effects), seed, commit))
    for item in manifest_effects:
        print("EFFECT %s frames=%d godot=%d sheet=%dx%d" % (
            item["id"], item["frames"], item["godot_frames"], item["sheet"][0], item["sheet"][1]))
    print("PREVIEW " + str(preview))
    return 0


def verify_output_issues(out: Path, palette_path: Path) -> list[str]:
    issues: list[str] = []
    palette, threshold = load_palette(palette_path)
    manifest_path = out / "manifest.json"
    if not manifest_path.is_file():
        return ["manifest missing"]
    try:
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        return ["manifest invalid: " + str(exc)]
    for key in ("pipeline", "source", "seed", "palette", "alpha_threshold", "effects", "preview_md5"):
        if key not in manifest:
            issues.append("manifest missing " + key)
    source = manifest.get("source", {})
    if not isinstance(source, dict):
        issues.append("source invalid")
        source = {}
    if not str(source.get("repo", "")).startswith("https://github.com/"):
        issues.append("source repo missing")
    if not re.fullmatch(r"[0-9a-f]{40}", str(source.get("commit", ""))):
        issues.append("source commit missing")
    if source.get("license") != "MIT":
        issues.append("source license not MIT")
    license_path = out / "PIXELFX_LICENSE.txt"
    if not license_path.is_file() or "MIT" not in license_path.read_text(encoding="utf-8", errors="replace"):
        issues.append("LICENSE missing or not MIT")
    if not (out / "PIXELFX_NOTICE.md").is_file():
        issues.append("NOTICE missing")
    if manifest.get("palette") != palette_path.name:
        issues.append("palette provenance mismatch")
    if int(manifest.get("alpha_threshold", -1)) != threshold:
        issues.append("alpha threshold mismatch")
    effects = manifest.get("effects", [])
    if not isinstance(effects, list) or not effects:
        issues.append("effects empty")
        effects = []
    ids = [str(item.get("id", "")) if isinstance(item, dict) else "" for item in effects]
    if len(ids) != len(set(ids)):
        issues.append("duplicate effect id")
    for item in effects:
        if not isinstance(item, dict):
            issues.append("effect row invalid")
            continue
        effect_id = str(item.get("id", ""))
        name = effect_id.split("/")[-1]
        folder = out / "effects" / effect_id / "hard"
        png = folder / f"{name}.png"
        metadata = folder / f"{name}.json"
        gif = folder / f"{name}.gif"
        tres = folder / f"{name}.tres"
        for label, path in (("png", png), ("json", metadata), ("gif", gif), ("tres", tres)):
            if not path.is_file():
                issues.append(f"{effect_id} missing {label}")
        if not all(path.is_file() for path in (png, metadata, gif, tres)):
            continue
        try:
            width, height = verify_image(png, palette)
        except ValueError as exc:
            issues.append(str(exc))
            width, height = -1, -1
        if [width, height] != item.get("sheet"):
            issues.append(effect_id + " sheet size mismatch")
        for label, path, key in (("png", png, "png_md5"), ("json", metadata, "json_md5"),
                                 ("gif", gif, "gif_md5"), ("tres", tres, "tres_md5")):
            if md5(path) != item.get(key):
                issues.append(effect_id + " " + label + " hash drift")
        data: dict = {}
        try:
            data = json.loads(metadata.read_text(encoding="utf-8"))
            frames = data.get("frames", [])
            if not isinstance(frames, list):
                raise ValueError("frames not array")
            if len(frames) != int(item.get("frames", -1)):
                issues.append(effect_id + " json frame count mismatch")
            for frame in frames:
                rect = frame.get("frame", {})
                x, y, w, h = (int(rect.get(key, -1)) for key in ("x", "y", "w", "h"))
                if x < 0 or y < 0 or w <= 0 or h <= 0 or x + w > width or y + h > height:
                    issues.append(effect_id + " frame rect outside sheet")
                    break
                if float(frame.get("duration", 0)) <= 0.0:
                    issues.append(effect_id + " frame duration invalid")
                    break
        except (OSError, ValueError, TypeError, AttributeError) as exc:
            issues.append(effect_id + " json invalid: " + str(exc))
        try:
            with Image.open(png) as sheet_image:
                gif_issues = verify_gif(gif, sheet_image.convert("RGBA"), data)
            issues.extend(effect_id + " " + issue for issue in gif_issues)
        except (OSError, ValueError, TypeError, AttributeError) as exc:
            issues.append(effect_id + " gif invalid: " + str(exc))
        tres_text = tres.read_text(encoding="utf-8", errors="replace")
        if tres_text.count('"duration":') != int(item.get("frames", -1)):
            issues.append(effect_id + " tres frame count mismatch")
        if tres_text.count('path="res://%s.png"' % name) != 1:
            issues.append(effect_id + " tres texture path mismatch")
        if int(item.get("godot_frames", -1)) != int(item.get("frames", -1)):
            issues.append(effect_id + " godot frame count mismatch")
    preview = out / "previews" / "combined_preview.png"
    if not preview.is_file() or md5(preview) != manifest.get("preview_md5"):
        issues.append("preview missing or hash drift")
    return issues


def verify_output(out: Path, palette_path: Path) -> int:
    issues = verify_output_issues(out, palette_path)
    if issues:
        for issue in issues:
            print("VERIFY-FAIL " + issue)
        print("VERIFY_RED issues=%d" % len(issues))
        return 1
    manifest = json.loads((out / "manifest.json").read_text(encoding="utf-8"))
    print("VERIFY_OK effects=%d palette=subset alpha=hard frames=sizes=hashes=provenance=gif-pixels-duration=match" % len(manifest["effects"]))
    return 0


def compare_outputs(baseline: Path, generated: Path) -> list[str]:
    issues: list[str] = []
    base_manifest = json.loads((baseline / "manifest.json").read_text(encoding="utf-8"))
    new_manifest = json.loads((generated / "manifest.json").read_text(encoding="utf-8"))
    for key in ("commit", "license"):
        if base_manifest.get("source", {}).get(key) != new_manifest.get("source", {}).get(key):
            issues.append("source " + key + " drift")
    for key in ("seed", "palette", "alpha_threshold"):
        if base_manifest.get(key) != new_manifest.get(key):
            issues.append(key + " drift")
    base_effects = {item["id"]: item for item in base_manifest["effects"]}
    new_effects = {item["id"]: item for item in new_manifest["effects"]}
    if set(base_effects) != set(new_effects):
        issues.append("effect set drift")
    for effect_id in sorted(set(base_effects) & set(new_effects)):
        for key in ("frames", "sheet", "png_md5", "json_md5", "gif_md5", "godot_frames", "tres_md5"):
            if base_effects[effect_id].get(key) != new_effects[effect_id].get(key):
                issues.append(effect_id + " " + key + " drift")
    if base_manifest.get("preview_md5") != new_manifest.get("preview_md5"):
        issues.append("preview hash drift")
    return issues


def make_fixture(root: Path, palette_path: Path) -> None:
    hard = root / "effects" / "demo" / "test" / "hard"
    hard.mkdir(parents=True, exist_ok=True)
    (root / "previews").mkdir(parents=True, exist_ok=True)
    image = Image.new("RGBA", (2, 1))
    image.putdata([(0, 0, 0, 0), (1, 2, 3, 255)])
    image.save(hard / "test.png")
    image.resize((4, 2), Image.Resampling.NEAREST).save(hard / "test.gif", save_all=True, append_images=[], duration=[33], loop=0, disposal=2)
    (hard / "test.json").write_text(json.dumps({"frames": [{"frame": {"x": 0, "y": 0, "w": 2, "h": 1}, "duration": 33}]}),
                                     encoding="utf-8", newline="\n")
    (hard / "test.tres").write_text('[gd_resource type="SpriteFrames" format=3]\n\n'
                                   '[ext_resource type="Texture2D" path="res://test.png" id="1"]\n\n'
                                   '[resource]\nanimations=[{"frames":[{"duration":0.033,"texture":ExtResource("1")}]}]\n',
                                   encoding="utf-8", newline="\n")
    image.save(root / "previews" / "combined_preview.png")
    (root / "PIXELFX_LICENSE.txt").write_text("MIT License\n", encoding="utf-8", newline="\n")
    (root / "PIXELFX_NOTICE.md").write_text("Fixture notice\n", encoding="utf-8", newline="\n")
    manifest = {
        "pipeline": "fixture", "source": {"repo": "https://github.com/example/fixture",
        "commit": "a" * 40, "license": "MIT"}, "seed": 12345, "palette": palette_path.name,
        "alpha_threshold": 128, "effects": [{"id": "demo/test", "frames": 1, "sheet": [2, 1],
        "png_md5": md5(hard / "test.png"), "json_md5": md5(hard / "test.json"),
        "gif_md5": md5(hard / "test.gif"), "godot_frames": 1, "tres_md5": md5(hard / "test.tres")}],
        "preview_md5": md5(root / "previews" / "combined_preview.png"),
    }
    (root / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8", newline="\n")


def make_two_frame_gif_fixture(root: Path, palette_path: Path) -> None:
    make_fixture(root, palette_path)
    hard = root / "effects" / "demo" / "test" / "hard"
    sheet = Image.new("RGBA", (4, 1))
    sheet.putdata([(0, 0, 0, 0), (1, 2, 3, 255), (1, 2, 3, 255), (1, 2, 3, 255)])
    sheet.save(hard / "test.png")
    frames = [sheet.crop((0, 0, 2, 1)).resize((4, 2), Image.Resampling.NEAREST),
              sheet.crop((2, 0, 4, 1)).resize((4, 2), Image.Resampling.NEAREST)]
    frames[0].save(hard / "test.gif", save_all=True, append_images=frames[1:], duration=[33, 33],
                   loop=0, disposal=2)
    data = {"frames": [{"frame": {"x": 0, "y": 0, "w": 2, "h": 1}, "duration": 33},
                       {"frame": {"x": 2, "y": 0, "w": 2, "h": 1}, "duration": 33}]}
    (hard / "test.json").write_text(json.dumps(data), encoding="utf-8", newline="\n")
    (hard / "test.tres").write_text('[gd_resource type="SpriteFrames" format=3]\n\n'
                                   '[ext_resource type="Texture2D" path="res://test.png" id="1"]\n\n'
                                   '[resource]\nanimations=[{"frames":[{"duration":0.033,"texture":ExtResource("1")},'
                                   '{"duration":0.033,"texture":ExtResource("1")}]}]\n',
                                   encoding="utf-8", newline="\n")
    manifest_path = root / "manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    item = manifest["effects"][0]
    item.update({"frames": 2, "sheet": [4, 1], "godot_frames": 2,
                 "png_md5": md5(hard / "test.png"), "json_md5": md5(hard / "test.json"),
                 "gif_md5": md5(hard / "test.gif"), "tres_md5": md5(hard / "test.tres")})
    manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8", newline="\n")


def selftest() -> int:
    palette, threshold = load_palette(DEFAULT_PALETTE)
    with tempfile.TemporaryDirectory(prefix="liudao_vfx_selftest_") as temp:
        base = Path(temp)
        source = base / "source.png"
        target = base / "hard.png"
        image = Image.new("RGBA", (3, 2))
        image.putdata([(255, 0, 255, 255), (10, 20, 30, 127), (40, 50, 60, 128),
                       (0, 0, 0, 0), (232, 178, 96, 255), (99, 88, 77, 200)])
        image.save(source)
        quantize(source, target, palette, threshold)
        verify_image(target, palette)

        fixture_palette = base / "palette.json"
        fixture_palette.write_text(json.dumps({"colors": ["#010203"], "transparent": "#00000000",
                                               "alpha_threshold": 128}), encoding="utf-8", newline="\n")
        fixture = base / "fixture"
        make_fixture(fixture, fixture_palette)
        if verify_output_issues(fixture, fixture_palette):
            raise RuntimeError("fixture should verify green")
        mutations = []
        for name in ("palette", "alpha", "license", "frames"):
            case = base / ("knife_" + name)
            shutil.copytree(fixture, case)
            hard = case / "effects" / "demo" / "test" / "hard"
            manifest_path = case / "manifest.json"
            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
            item = manifest["effects"][0]
            if name in ("palette", "alpha"):
                changed = Image.open(hard / "test.png").convert("RGBA")
                changed.putpixel((0, 0), (255, 0, 255, 255) if name == "palette" else (1, 2, 3, 128))
                changed.save(hard / "test.png")
                item["png_md5"] = md5(hard / "test.png")
            elif name == "license":
                (case / "PIXELFX_LICENSE.txt").unlink()
            else:
                data = json.loads((hard / "test.json").read_text(encoding="utf-8"))
                data["frames"].append(dict(data["frames"][0]))
                (hard / "test.json").write_text(json.dumps(data), encoding="utf-8", newline="\n")
                item["json_md5"] = md5(hard / "test.json")
            manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8", newline="\n")
            issues = verify_output_issues(case, fixture_palette)
            expected = {"palette": "palette violation", "alpha": "semi-transparent", "license": "LICENSE",
                        "frames": "frame count"}[name]
            if not any(expected in issue for issue in issues):
                raise RuntimeError("mutation not detected: " + name + " :: " + str(issues))
            mutations.append(name)
        gif_fixture = base / "gif_fixture"
        make_two_frame_gif_fixture(gif_fixture, fixture_palette)
        if verify_output_issues(gif_fixture, fixture_palette):
            raise RuntimeError("two-frame GIF fixture should verify green")
        for name in ("gif_missing", "gif_pixels"):
            case = base / ("knife_" + name)
            shutil.copytree(gif_fixture, case)
            hard = case / "effects" / "demo" / "test" / "hard"
            gif_path = hard / "test.gif"
            with Image.open(gif_path) as gif:
                gif.seek(0)
                first = gif.convert("RGBA")
                if name == "gif_pixels":
                    gif.seek(1)
                    second = gif.convert("RGBA")
                    second.putpixel((0, 0), (255, 0, 255, 255))
                    first.save(gif_path, save_all=True, append_images=[second], duration=[33, 33],
                               loop=0, disposal=2)
                else:
                    first.save(gif_path, save_all=True, append_images=[], duration=[33],
                               loop=0, disposal=2)
            manifest_path = case / "manifest.json"
            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
            manifest["effects"][0]["gif_md5"] = md5(gif_path)
            manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8", newline="\n")
            issues = verify_output_issues(case, fixture_palette)
            expected = "gif frame count" if name == "gif_missing" else "gif pixels/alpha"
            if not any(expected in issue for issue in issues):
                raise RuntimeError("mutation not detected: " + name + " :: " + str(issues))
            mutations.append(name)
    print("SELFTEST_OK quantization=hard palette=subset alpha=binary gif=pixels+duration mutations=6/6 " + ",".join(mutations))
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Offline Pixelfx to hard-palette Godot SpriteFrames pipeline")
    parser.add_argument("--pixelfx-root", type=Path)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--effects-file", type=Path)
    parser.add_argument("--effects", nargs="+")
    parser.add_argument("--palette", type=Path, default=DEFAULT_PALETTE)
    parser.add_argument("--godot", type=Path, default=DEFAULT_GODOT)
    parser.add_argument("--seed", type=int, default=12345)
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--verify", type=Path)
    parser.add_argument("--reproduce", type=Path)
    args = parser.parse_args()
    if args.self_test:
        return selftest()
    if args.verify is not None:
        return verify_output(args.verify, args.palette)
    if args.pixelfx_root is None or args.out is None:
        parser.error("--pixelfx-root and --out are required")
    if args.effects and args.effects_file:
        parser.error("--effects and --effects-file are mutually exclusive")
    effects = load_effects(args.effects_file) if args.effects_file else (args.effects or DEFAULT_EFFECTS)
    if any(not EFFECT_RE.match(item) for item in effects):
        parser.error("unsafe effect id")
    names = [item.split("/")[-1] for item in effects]
    if len(names) != len(set(names)):
        parser.error("duplicate effect basename")
    rc = generate(args.pixelfx_root.resolve(), args.out.resolve(), effects,
                  args.palette.resolve(), args.godot.resolve(), args.seed)
    if rc != 0:
        return rc
    if args.reproduce is not None:
        issues = compare_outputs(args.reproduce.resolve(), args.out.resolve())
        if issues:
            for issue in issues:
                print("REPRODUCE-FAIL " + issue)
            print("REPRODUCE_RED issues=%d" % len(issues))
            return 1
        print("REPRODUCE_OK effects=%d seed=%d hashes=match preview=match" % (len(effects), args.seed))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
