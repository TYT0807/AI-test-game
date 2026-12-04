#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from pathlib import Path
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
TOOL_ROOT = Path(__file__).resolve().parent
DEFAULT_RECIPES = TOOL_ROOT / "recipes.example.json"
INT_FIELDS = ("anticipation_frames", "contact_frame", "recovery_frames", "hitstop_steps", "shake", "sfx_frame")
TEXT_FIELDS = ("id", "sfx_id", "vfx_id")


def validate_recipe(recipe: dict) -> list[str]:
    issues: list[str] = []
    if not isinstance(recipe, dict):
        return ["recipe not object"]
    for field in INT_FIELDS:
        if type(recipe.get(field)) is not int:
            issues.append(field + " must be integer")
    for field in TEXT_FIELDS:
        if not isinstance(recipe.get(field), str) or not recipe.get(field):
            issues.append(field + " missing")
    if issues:
        return issues
    if recipe["anticipation_frames"] <= 0:
        issues.append("anticipation must be positive")
    if recipe["contact_frame"] < recipe["anticipation_frames"]:
        issues.append("contact earlier than tell completion")
    if recipe["sfx_frame"] != recipe["contact_frame"]:
        issues.append("sfx frame mismatch")
    if recipe["recovery_frames"] < recipe["anticipation_frames"]:
        issues.append("recovery shorter than tell")
    if recipe["hitstop_steps"] < 0:
        issues.append("hitstop negative")
    if recipe["shake"] < 0:
        issues.append("shake negative")
    return issues


def validate_recipes(data: dict) -> tuple[list[str], list[dict]]:
    issues: list[str] = []
    recipes = data.get("recipes", []) if isinstance(data, dict) else []
    if data.get("schema") != "liudao-attack-timeline-v1":
        issues.append("schema mismatch")
    if not isinstance(recipes, list) or len(recipes) != 3:
        issues.append("expected three recipes")
        recipes = recipes if isinstance(recipes, list) else []
    ids = [recipe.get("id") if isinstance(recipe, dict) else None for recipe in recipes]
    if len(ids) != len(set(ids)):
        issues.append("duplicate recipe id")
    results = []
    for recipe in recipes:
        row_issues = validate_recipe(recipe)
        recipe_id = recipe.get("id", "unnamed") if isinstance(recipe, dict) else "unnamed"
        issues.extend(recipe_id + ": " + issue for issue in row_issues)
        results.append({"id": recipe_id, "issues": row_issues,
                        "total_frames": recipe.get("contact_frame", 0) + recipe.get("recovery_frames", 0)
                        if isinstance(recipe, dict) else 0})
    return issues, results


def render_text(data: dict) -> str:
    lines = ["ATTACK TIMELINES · liudao-attack-timeline-v1", ""]
    for recipe in data.get("recipes", []):
        anticipation = int(recipe["anticipation_frames"])
        contact = int(recipe["contact_frame"])
        recovery = int(recipe["recovery_frames"])
        end = contact + recovery
        lines.append("%s  sfx=%s  vfx=%s" % (recipe["id"], recipe["sfx_id"], recipe["vfx_id"]))
        lines.append("  tell     0..%d  %s" % (anticipation - 1, "#" * min(anticipation, 48)))
        lines.append("  contact  %d  %s^ sfx@%d hitstop=%d shake=%d" % (
            contact, "-" * min(contact, 48), recipe["sfx_frame"], recipe["hitstop_steps"], recipe["shake"]))
        lines.append("  recovery %d..%d  %s" % (contact + 1, end, "-" * min(recovery, 48)))
        lines.append("")
    return "\n".join(lines) + "\n"


def write_outputs(out: Path, data: dict) -> list[str]:
    issues, results = validate_recipes(data)
    out.mkdir(parents=True, exist_ok=True)
    report = {"pipeline": "liudao-attack-timeline-v1", "recipes": len(data.get("recipes", [])),
              "verdict": "GREEN" if not issues else "RED", "issues": issues, "results": results}
    (out / "report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n",
                                     encoding="utf-8", newline="\n")
    (out / "timelines.txt").write_text(render_text(data), encoding="utf-8", newline="\n")
    return issues


def verify(out: Path) -> int:
    data = json.loads((out / "recipes.json").read_text(encoding="utf-8"))
    issues, _results = validate_recipes(data)
    report = json.loads((out / "report.json").read_text(encoding="utf-8"))
    if issues or report.get("verdict") != "GREEN" or report.get("recipes") != 3:
        print("TIMELINE-VERIFY_RED " + str(issues))
        return 1
    if not (out / "timelines.txt").is_file():
        print("TIMELINE-VERIFY_RED missing timelines.txt")
        return 1
    print("TIMELINE-VERIFY_OK recipes=3 contact/sfx/recovery=green")
    return 0


def selftest() -> int:
    data = json.loads(DEFAULT_RECIPES.read_text(encoding="utf-8"))
    issues, _results = validate_recipes(data)
    if issues:
        raise RuntimeError("base recipes should be green: " + str(issues))
    mutations = []
    cases = {
        "contact": lambda recipe: recipe["contact_frame"] - 1,
        "sfx": lambda recipe: recipe["sfx_frame"] + 1,
        "recovery": lambda recipe: recipe["anticipation_frames"] - 1,
    }
    for name, mutate in cases.items():
        changed = json.loads(json.dumps(data))
        field = {"contact": "contact_frame", "sfx": "sfx_frame", "recovery": "recovery_frames"}[name]
        changed["recipes"][0][field] = mutate(changed["recipes"][0])
        found, _ = validate_recipes(changed)
        expected = {"contact": "contact earlier", "sfx": "sfx frame mismatch", "recovery": "recovery shorter"}[name]
        if not any(expected in issue for issue in found):
            raise RuntimeError("mutation not detected: " + name + " :: " + str(found))
        mutations.append(name)
    print("TIMELINE-SELFTEST_OK recipes=3 mutations=3/3 " + ",".join(mutations))
    return 0


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--recipes", type=Path, default=DEFAULT_RECIPES)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--verify", type=Path)
    args = parser.parse_args()
    if args.self_test:
        return selftest()
    if args.verify is not None:
        return verify(args.verify)
    if args.out is None:
        parser.error("--out is required")
    data = json.loads(args.recipes.read_text(encoding="utf-8"))
    issues = write_outputs(args.out, data)
    if issues:
        for issue in issues:
            print("TIMELINE-FAIL " + issue)
        return 1
    print("TIMELINE-GENERATE_OK recipes=3 contact/sfx/recovery=green")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
