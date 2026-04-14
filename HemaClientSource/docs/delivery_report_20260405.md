# 中文英文化迁移 — 阶段交付报告 (2026-04-05)

## 交付摘要

本次交付完成了收尾计划 Phase 1–2 的核心工作，重点是**消除编码隐患、清理历史冗余、修复断裂引用、建立路径完整性验证基线**。

---

## 本次完成事项

### 1. uXXXX 冗余文件清理

- **删除 133 个 uXXXX 过渡文件**
- 分布于 14 个目录（最多的是 script/HMUI 约 65 个，其次 script/HMCJ 14 个）
- 删除前已通过全量 grep 确认：**零个活跃 require() 引用 uXXXX 模块**
- 完整清单保存在 `docs/deleted_uxxxx_files.txt`

### 2. 断裂引用修复

| 文件 | 问题 | 修复 |
|---|---|---|
| `glow/map_class.lua` | `require("glow/MAP类")` 指向不存在的路径 | 改为 `require("script/resources/Glow/MAP类")` |
| `script/resources/Glow/map_class.lua` | 自引用导致栈溢出 | 上一轮已修复为 `require("script/resources/Glow/MAP类")` |

### 3. 调试代码清理

- 从 `ggedebug.lua` 移除两处 `codex_error_trace` 文件写入代码块（debug 和 release 两个 traceback handler）
- 启动验证确认：**不再生成 codex_error_trace.txt**

### 4. 循环引用审计

- 对之前标记的 4 组"循环引用对"进行全量审计
- **结论：无真正的循环依赖**（均为 uXXXX → English → Chinese 的合法单向链）

### 5. Require 路径完整性工具与验证

- 新建 `tools/check_require_paths.ps1`：扫描全部 Lua 文件的 require() 调用，结合 `package.path` 配置的 7 个搜索目录验证目标文件存在性
- **验证结果：1237 条 require 调用，全部解析成功，0 缺失** ✅
- 报告保存在 `docs/require_path_report.txt`

### 6. 运行时启动验证

- 启动 `g2d_unpacked.exe`，两个探针文件均刷新至 2026-04-05 22:57
- `codex_unpacked_probe.txt`：Main/main.lua 正常初始化，全局缺失警告为已知正常项
- `codex_runtime_probe.txt`：Main.lua 启动成功，退出保存成功
- **无崩溃、无栈溢出、无错误跟踪文件生成** ✅

---

## 当前项目状态基线

| 指标 | 数值 |
|---|---|
| Lua 文件总数 | ~500 个 |
| require() 调用总数 | 1237 条 |
| require 路径完整性 | 100% (1237/1237) |
| 已创建英文入口模块 | 37 个 |
| 已完成实现体承接 | 6 个 (event, second_scene, global_config, loader_class, element_switch, dummy_role_control) |
| 已完成别名收敛 | ~80 个 |
| 仍含中文文件名 | ~300+ 个 |
| 仍含中文内部标识符 | 大量（Core/Game 全层、业务模块广泛存在） |
| uXXXX 文件 | 0（已全部清理） |
| codex_error_trace 调试代码 | 0（已全部清理） |

---

## 迁移工具清单

| 工具 | 用途 |
|---|---|
| `tools/scan_chinese_identifiers.ps1` | 扫描中文文件名和中文标识符 |
| `tools/verify_module_references.ps1` | 验证英文入口模块引用 |
| `tools/run_migration_checks.ps1` | 汇总运行所有检查 |
| `tools/generate_module_aliases.ps1` | 生成模块别名映射 |
| `tools/rewrite_require_paths.ps1` | 批量重写 require 路径 |
| `tools/check_require_paths.ps1` | require 路径完整性验证（含 package.path） |

---

## 验证报告文件

| 报告 | 路径 |
|---|---|
| Require 完整性 | `docs/require_path_report.txt` |
| 中文标识符扫描 | `docs/chinese_identifier_report.txt` |
| 模块引用状态 | `docs/module_reference_report.txt` |
| uXXXX 删除清单 | `docs/deleted_uxxxx_files.txt` |
| Phase 1 执行报告 | `docs/phase1_execution_report.md` |

---

## 已知风险与待办

### 仍需推进（按收尾计划 Phase 3–9）

1. **Phase 3**: script/global 和 script/resources 核心模块实现体迁移（变量2.lua、主控.lua、主显.lua 等）
2. **Phase 4**: scene、game_map、display 链路迁移
3. **Phase 5**: system_class、HMCJ、HMUI 大批量业务模块迁移
4. **Phase 6**: 数据、网络、单机存档兼容层（含中文字段名和 SQLite 表结构）
5. **Phase 7**: Core/Game 和 Core/Server 底层迁移（最高风险）
6. **Phase 8**: 全仓内部中文符号英文化收尾
7. **Phase 9**: 全套最终验证与交付

### 已消除的风险

- ✅ uXXXX 编码过渡文件导致的路径混乱
- ✅ 循环 require 导致的栈溢出
- ✅ 断裂的 require 路径
- ✅ 调试文件写入代码的残留
- ✅ require 路径完整性（全量验证通过）

### 当前不影响运行的遗留项

- `codex_unpacked_probe.txt` 中的"缺失全局"警告（已知正常，非错误）
- 约 300+ 中文文件名仍待后续阶段逐步迁移
- Core/Game 层引擎底层全面使用中文标识符（留至 Phase 7）

---

## 交付确认

- [x] 静态检查：全量 require 路径验证通过 (1237/1237)
- [x] 运行时验证：游戏启动成功，探针文件更新，无崩溃
- [x] 清理验证：无调试文件残留，无 uXXXX 冗余文件
- [x] 文档更新：README.md、交付报告、验证报告均已更新
