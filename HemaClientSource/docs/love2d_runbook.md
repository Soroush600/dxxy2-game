# LOVE2D 运行与验证手册

## 环境要求


| 项目     | 要求                                          |
| -------- | --------------------------------------------- |
| LOVE2D   | 11.5 (LuaJIT / Lua 5.1)                       |
| 安装路径 | `C:\Program1\LOVE\` (含 love.exe / lovec.exe) |
| 系统     | Windows 10/11                                 |
| 项目路径 | 任意位置，路径含中文可正常工作                |

## 启动方式

### 控制台模式 (推荐开发调试)

```powershell
cd "项目父目录"
C:\Program1\LOVE\lovec.exe HemaClientSource
```

控制台会输出 Lua 错误信息。

### 窗口模式

```powershell
C:\Program1\LOVE\love.exe HemaClientSource
```

### 批处理启动

```
启动_未打包客户端.bat  (原 GGE 模式，不经过 LOVE)
```

## Probe / 日志位置


| 文件                      | 位置                         | 说明                        |
| ------------------------- | ---------------------------- | --------------------------- |
| `codex_love_probe.txt`    | `%APPDATA%\LOVE\HemaClient\` | love_main 启动探针          |
| `m3_probe.txt`            | `%APPDATA%\LOVE\HemaClient\` | M3 测试结果                 |
| `m4_probe.txt`            | `%APPDATA%\LOVE\HemaClient\` | M4 测试结果                 |
| `codex_runtime_probe.txt` | 工作目录                     | engine_compat stub 调用记录 |

查看探针文件:

```powershell
Get-Content "$env:APPDATA\LOVE\HemaClient\m4_probe.txt"
```

## 验证顺序

### 快速冒烟测试

1. 启动 LOVE2D → 窗口应显示 "大话西游Ⅱ经典版 (LOVE2D M4 验证)"
2. 检查 m4_probe.txt → 应显示 16/16 PASS

### 切换验证场景

修改 `love_main.lua` 中约第 94 行:

```lua
local ok, scene = pcall(require, "script.test.m4_scene")
-- 改为其他场景:
-- local ok, scene = pcall(require, "script.test.m3_scene")
-- local ok, scene = pcall(require, "script.test.m2_scene")
-- local ok, scene = pcall(require, "script.test.smoke_scene")
```

### 完整回归顺序

1. smoke_scene → 窗口/帧循环/基础渲染
2. m2_scene → WDF/WAS/字体/GUI
3. m3_scene → 音频/输入/全局配置 (12项)
4. m4_scene → 粒子/包围盒/富文本/重定向 (16项)

## 常见问题排查

### 启动时黑屏无反应

- 确认 LOVE2D 路径正确: `Test-Path "C:\Program1\LOVE\lovec.exe"`
- 确认项目路径含 `conf.lua` 和 `Main.lua`
- 使用 `lovec.exe` 启动查看控制台错误

### "module not found" 错误

- 确认从**项目父目录**启动，不是从 HemaClientSource 内部
- LOVE2D 的工作目录是包含 `main.lua`/`conf.lua` 的目录

### 中文路径相关错误

- `io.open` 可能因 UTF-8 路径失败
- 使用 `love.filesystem` API 替代 `io.open` 做文件写入
- `Core/Game/file_class.lua` 已实现 `_wfopen` + `MultiByteToWideChar` 解决

### 某个 stub 未实现

- 检查 `codex_runtime_probe.txt` 获取具体 stub 名称
- 在 `engine_compat.lua` 中搜索该 stub，添加实现或守卫

## 项目结构

```
HemaClientSource/
├── Main.lua              (入口 → love_main.lua)
├── love_main.lua         (LOVE 回调挂接)
├── conf.lua              (窗口配置)
├── script/
│   ├── bootstrap/        (环境初始化)
│   ├── runtime/          (运行时: love_runtime, input_adapter, engine_compat)
│   ├── resources/        (资源: backend_selector, love_*_class)
│   ├── gui/              (GUI: love_gui_*, love_input_control)
│   ├── test/             (验证场景: smoke, m2, m3, m4)
│   └── ...               (业务代码)
├── docs/                 (文档)
└── tools/                (工具脚本)
```
