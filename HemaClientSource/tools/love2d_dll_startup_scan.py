#!/usr/bin/env python3
# Scans LOVE2D startup Lua dependency graph (best-effort) and reports DLLs
# in project root /Lib that are not referenced during startup.
from __future__ import annotations

import argparse
import os
import re
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, Iterable, List, Optional, Set, Tuple


RE_REQUIRE = re.compile(
    r"""
    (?:
      \brequire\s*\(\s*      # require(
      |
      \brequire\s+           # require "x"
      |
      pcall\s*\(\s*require\s*,\s*  # pcall(require, "x")
    )
    (?P<q>["'])
    (?P<mod>[^"']+)
    (?P=q)
    """,
    re.VERBOSE,
)

RE_DLL_STRING = re.compile(r"""(?P<q>["'])(?P<path>[^"']+?\.dll)(?P=q)""", re.IGNORECASE)


@dataclass(frozen=True)
class ScanResult:
    visited_lua_files: Set[Path]
    referenced_modules: Set[str]
    referenced_dll_basenames: Set[str]


def _read_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8", errors="ignore")
    except Exception:
        return ""


def _iter_requires(lua_text: str) -> Iterable[str]:
    for m in RE_REQUIRE.finditer(lua_text):
        mod = m.group("mod").strip()
        if mod:
            yield mod


def _index_lua_modules(project_root: Path) -> Dict[str, Path]:
    """
    Build a best-effort mapping from Lua module name (dot form) to file path.
    For file `script/bootstrap/bootstrap.lua`, module key becomes
    `script.bootstrap.bootstrap`.
    """
    mapping: Dict[str, Path] = {}
    for path in project_root.rglob("*.lua"):
        rel = path.relative_to(project_root)
        rel_no_ext = rel.with_suffix("")
        key = ".".join(rel_no_ext.parts)
        mapping.setdefault(key, path)
    return mapping


def _resolve_module_to_lua(
    module_map: Dict[str, Path], module_name: str
) -> Optional[Path]:
    # Exact match first
    if module_name in module_map:
        return module_map[module_name]

    # Some code may use slash paths or omit prefix; normalize common variants.
    norm = module_name.replace("/", ".").replace("\\", ".").strip(".")
    if norm in module_map:
        return module_map[norm]

    # Fallback: match by suffix (avoids needing exact rootDir package.path modeling).
    # Prefer the shortest suffix match to reduce ambiguity.
    candidates: List[Tuple[int, Path]] = []
    suffix = norm
    for key, path in module_map.items():
        if key.endswith(suffix):
            candidates.append((len(key), path))
    if not candidates:
        return None
    candidates.sort(key=lambda t: t[0])
    return candidates[0][1]


def scan_startup_lua_graph(project_root: Path) -> ScanResult:
    module_map = _index_lua_modules(project_root)

    entry = project_root / "love_main.lua"
    if not entry.exists():
        raise FileNotFoundError(f"Missing entry file: {entry}")

    visited: Set[Path] = set()
    referenced_modules: Set[str] = set()

    stack: List[Path] = [entry]
    while stack:
        cur = stack.pop()
        cur = cur.resolve()
        if cur in visited or not cur.exists():
            continue
        visited.add(cur)

        text = _read_text(cur)
        for mod in _iter_requires(text):
            referenced_modules.add(mod)
            target = _resolve_module_to_lua(module_map, mod)
            if target is not None:
                stack.append(target)

        # Also treat explicit "xxx.dll" string literals as references
        # (common for ffi LoadLibrary/SetDllDirectory patterns).
        for m in RE_DLL_STRING.finditer(text):
            dll_path = m.group("path")
            dll_name = Path(dll_path.replace("\\", "/")).name
            if dll_name.lower().endswith(".dll"):
                referenced_modules.add(dll_name)

    # Map referenced module names -> potential DLL basenames (require("socket.core") => socket)
    referenced_dlls: Set[str] = set()
    for mod in referenced_modules:
        first = mod.split(".", 1)[0].split("/", 1)[0].split("\\", 1)[0]
        if first:
            referenced_dlls.add(first)

        # Also catch explicit "xxx.dll" strings in require/load calls.
        if mod.lower().endswith(".dll"):
            referenced_dlls.add(Path(mod).stem)

    return ScanResult(
        visited_lua_files=visited,
        referenced_modules=referenced_modules,
        referenced_dll_basenames=referenced_dlls,
    )


def _find_project_dlls(project_root: Path) -> List[Path]:
    dlls: List[Path] = []
    for p in [project_root, project_root / "Lib"]:
        if p.exists():
            dlls.extend(sorted(p.glob("*.dll")))
    return dlls


def main(argv: List[str]) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument(
        "--project-root",
        default=".",
        help="Path to HemaClientSource (contains love_main.lua).",
    )
    ap.add_argument(
        "--json",
        action="store_true",
        help="Emit a simple JSON-like report (stdout).",
    )
    args = ap.parse_args(argv)

    project_root = Path(args.project_root).resolve()
    result = scan_startup_lua_graph(project_root)
    dlls = _find_project_dlls(project_root)

    dll_basenames = {p.stem for p in dlls}
    referenced = {d for d in dll_basenames if d in result.referenced_dll_basenames}
    unused = sorted(dll_basenames - referenced, key=str.casefold)

    if args.json:
        import json

        payload = {
            "project_root": str(project_root),
            "visited_lua_files": sorted([str(p) for p in result.visited_lua_files]),
            "referenced_dll_basenames": sorted(result.referenced_dll_basenames),
            "project_dll_basenames": sorted(dll_basenames),
            "startup_referenced_dll_basenames": sorted(referenced),
            "startup_unused_dll_basenames": unused,
        }
        print(json.dumps(payload, ensure_ascii=False, indent=2))
        return 0

    print(f"Project: {project_root}")
    print(f"Visited Lua files: {len(result.visited_lua_files)}")
    print(f"Project DLLs (root + Lib): {len(dlls)}")
    print("")
    print("DLL basenames referenced by LOVE2D startup Lua graph:")
    for name in sorted(referenced, key=str.casefold):
        print(f"  - {name}")
    print("")
    print("DLL basenames NOT referenced by LOVE2D startup Lua graph (candidates to move):")
    for name in unused:
        print(f"  - {name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
