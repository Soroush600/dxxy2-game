# Small Map SMAP Popup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the small-map popup visual shell with `wdf/scene/smap` PNG assets while keeping existing minimap interaction behavior.

**Architecture:** Keep `script/HMCJ/mini_map.lua` as the single integration point for popup lifecycle, drag behavior, NPC markers, and click-to-path. Add a narrow scene-file-id-to-PNG loader path so the popup prefers `smallmapbox.png` plus `sXXXX.png`, falls back to legacy `xdt.wdf` resources if a PNG is missing, and only closes on right-click when the cursor is inside the popup bounds.

**Tech Stack:** Lua, existing GGE/LOVE resource loader, PowerShell string-based regression tests.

---
