"""Annotate freezed JSON models with Gson-style ASMX converters."""
from __future__ import annotations

import os
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / "lib"
CONVERTER = LIB / "core" / "network" / "asmx_json_converters.dart"
FACTORY_RE = re.compile(r"^(\s*)const factory \w+\(\{\s*$")


def relative_import(model_path: Path) -> str:
    rel = os.path.relpath(CONVERTER, model_path.parent).replace("\\", "/")
    return f"import '{rel}';"


def process(path: Path) -> bool:
    text = path.read_text(encoding="utf-8")
    if "@freezed" not in text or ".g.dart" not in text or "fromJson" not in text:
        return False

    original = text
    import_line = relative_import(path)
    if "asmx_json_converters.dart" not in text:
        part_idx = text.find("part '")
        if part_idx == -1:
            return False
        text = text[:part_idx] + import_line + "\n" + text[part_idx:]

    lines = text.splitlines(keepends=True)
    out: list[str] = []
    changed_factories = False
    for i, line in enumerate(lines):
        if FACTORY_RE.match(line.rstrip("\n")):
            lookbehind = "".join(out[-3:])
            if "asmxJsonConverters" not in lookbehind:
                indent = re.match(r"^(\s*)", line).group(1)
                out.append(
                    f"{indent}@JsonSerializable(converters: asmxJsonConverters)\n"
                )
                changed_factories = True
        out.append(line)
    text = "".join(out)

    if text != original:
        path.write_text(text, encoding="utf-8")
        return True
    return changed_factories


def main() -> None:
    updated = []
    for path in LIB.rglob("*.dart"):
        name = path.name
        if name.endswith(".g.dart") or name.endswith(".freezed.dart"):
            continue
        if process(path):
            updated.append(str(path.relative_to(ROOT)))
    print(f"updated {len(updated)} files")
    for item in updated:
        print(item)


if __name__ == "__main__":
    main()
