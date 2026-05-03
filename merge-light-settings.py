#!/usr/bin/env python3
"""Merge Islands Light's custom-ui-style.stylesheet into a target VS Code / Cursor settings.json.

- Preserves all existing user keys.
- Strips // comments and trailing commas just enough to parse.
- Re-emits as plain JSON (loses original formatting / comments). The user already has a
  .pre-islands-light backup made by the install step.
"""
import json
import re
import sys
from pathlib import Path

ISLANDS_SETTINGS = Path(__file__).parent / "settings-light.json"


def strip_jsonc(text: str) -> str:
    # Remove // line comments (not inside strings — best-effort)
    out_lines = []
    for line in text.splitlines():
        in_str = False
        esc = False
        cut = None
        i = 0
        while i < len(line):
            c = line[i]
            if esc:
                esc = False
            elif c == "\\":
                esc = True
            elif c == '"':
                in_str = not in_str
            elif not in_str and c == "/" and i + 1 < len(line) and line[i + 1] == "/":
                cut = i
                break
            i += 1
        if cut is not None:
            line = line[:cut]
        out_lines.append(line)
    text = "\n".join(out_lines)
    # Remove trailing commas before } or ]
    text = re.sub(r",(\s*[}\]])", r"\1", text)
    return text


def load_jsonc(path: Path):
    return json.loads(strip_jsonc(path.read_text()))


def main():
    if len(sys.argv) < 2:
        print("usage: merge-light-settings.py <settings.json> [more...]")
        sys.exit(1)

    islands = load_jsonc(ISLANDS_SETTINGS)
    # Keys to inject (only the visual ones — leave user font / size alone)
    keys_to_inject = [
        "workbench.colorTheme",
        "custom-ui-style.stylesheet",
        "workbench.iconTheme",
    ]

    for target_str in sys.argv[1:]:
        target = Path(target_str)
        if not target.exists():
            print(f"skip (missing): {target}")
            continue
        existing = load_jsonc(target)
        for k in keys_to_inject:
            if k in islands:
                existing[k] = islands[k]
        target.write_text(json.dumps(existing, indent=4, ensure_ascii=False))
        print(f"merged into: {target}")


if __name__ == "__main__":
    main()
