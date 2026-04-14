# LOVE2D Startup DLL Prune Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Identify DLLs in `HemaClientSource` / `HemaClientSource/Lib` that are not referenced by the LOVE2D startup Lua graph (from `love_main.lua`) and move them into a separate folder.

**Architecture:** Build a best-effort static dependency graph by parsing `require(...)` calls starting from `love_main.lua`, resolve those modules to `.lua` files in the repo, and treat DLLs whose basenames are never referenced by any required module as “not needed for startup”. Move only those DLLs (no deletes).

**Tech Stack:** Python 3 (static scan), PowerShell (file move on Windows).

---

### Task 1: Add startup DLL scanner

**Files:**
- Create: `HemaClientSource/tools/love2d_dll_startup_scan.py`

- [ ] **Step 1: Create scanner script**

Creates a scanner that:
- Indexes `*.lua` under the project root to a module-name map.
- Parses `require("...")`, `require '...'`, and `pcall(require, "...")`.
- Walks the transitive dependency graph starting from `love_main.lua`.
- Outputs the set of referenced DLL basenames and “unused for startup” candidates.

- [ ] **Step 2: Run scanner (report mode)**

Run: `python HemaClientSource/tools/love2d_dll_startup_scan.py --project-root HemaClientSource`

Expected: Prints two lists: referenced basenames and unused basenames.

---

### Task 2: Add a safe mover script

**Files:**
- Create: `HemaClientSource/tools/move_unused_love2d_startup_dlls.ps1`

- [ ] **Step 1: Create mover script**

Creates a PowerShell script that:
- Runs the scanner with `--json`.
- Creates `HemaClientSource/dll_unused_love2d_startup/`.
- Moves `*.dll` from `HemaClientSource/` and `HemaClientSource/Lib/` into that folder if the basename is in the “unused” list.
- Supports `-WhatIf` for a dry run.

- [ ] **Step 2: Dry run**

Run: `powershell -ExecutionPolicy Bypass -File HemaClientSource/tools/move_unused_love2d_startup_dlls.ps1 -ProjectRoot HemaClientSource -WhatIf`

Expected: Prints the `Move-Item` actions without changing files.

- [ ] **Step 3: Real move**

Run: `powershell -ExecutionPolicy Bypass -File HemaClientSource/tools/move_unused_love2d_startup_dlls.ps1 -ProjectRoot HemaClientSource`

Expected: DLLs listed as unused move into `HemaClientSource/dll_unused_love2d_startup/`.

