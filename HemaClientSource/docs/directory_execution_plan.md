# 中文标识英文化按目录逐文件执行版

## 总体规则

1. 先做英文文件，再保留中文包装层，直到同目录调用方全部切换完成。
2. 每处理一个目录，都按以下顺序执行：
   - 建立目录级命名映射
   - 新增英文文件或英文目录
   - 更新 require 路径和局部标识符
   - 保留旧中文包装层
   - 运行扫描和引用校验
   - 记录验证结果
3. 所有涉及存档、SQLite、网络数据结构的字段改名，必须附带兼容读取逻辑。

## 执行阶段与目录清单

### Phase 1 根目录与启动链

#### 根目录

- Main.lua
  - 将入口级 require 优先切换到英文模块名。
  - 先替换局部辅助函数与局部变量名，再考虑全局变量兼容层。
  - 保持玩家可见中文标题不变。
- gge引擎.lua
  - 新建英文模块 engine.lua。
  - 原中文文件保留为包装层，转发到英文模块。
- ggedebug.lua
  - 评估是否需要新建 debug_engine.lua 包装层。
- tp信息记录.lua
  - 迁移为英文记录模块，并保留中文包装层。
- 启动_未打包客户端.bat
  - 启动命令原则上不改，只在需要时增加验证参数。

#### Main 目录

- Main/main.lua
  - 清理启动预加载阶段的局部中文函数名。
  - 扩展英文模块别名映射。
  - 验证 UTF-8/ANSI 兼容路径仍可加载旧文件。

### Phase 2 Core 目录

#### Core/Game

优先文件：

- Core/Game/丰富文本类.lua
- Core/Game/文本XOR加密.lua
- Core/Game/文件类.lua
- Core/Game/字节集类.lua
- Core/Game/新输入类.lua

执行顺序：

1. 新建对应英文模块：rich_text.lua、text_xor.lua、file_helper.lua、byte_buffer.lua、input_handler.lua。
2. 将原中文文件改为兼容包装层，内部 require 英文文件。
3. 在英文文件中优先替换局部变量与局部函数名；对对外 API 暂保留兼容别名。
4. 扫描 Core/Game 和 script 下引用是否切换成功。

#### Core/Server

优先文件：

- Core/Server/封包加密.lua
- Core/Server/文本XOR加密.lua
- Core/Server/字节集类.lua

执行顺序：

1. 优先处理网络和编码基础模块。
2. 若已有 Game 侧等价英文模块，统一命名，避免同功能多套英文名。
3. 对加密和字节流模块增加最小自检，确保接口返回值不变。

### Phase 3 公共脚本层

#### script/global

优先文件：

- script/global/变量1.lua
- script/global/主控.lua

执行顺序：

1. 先把文件名切到英文包装层。
2. 再逐步处理高频全局变量和高频表字段。
3. 对窗口、场景、资源、提示等全局对象保留兼容访问名。

#### script/game_data_center

优先文件：

- 变身卡属性库.lua
- 商城商品库.lua
- 商店数据库.lua
- 兑换数据库.lua
- 经验库.lua
- 套装数据库.lua
- 内丹库.lua
- 表情数据库.lua
- 音效库.lua

执行顺序：

1. 按被 Main.lua require 的顺序逐个迁移。
2. 优先做英文文件名包装层，再处理文件内部局部标识。
3. 数据表中文键暂不全量改，先建立访问适配层。

#### script/data_center

优先文件：

- 物品库.lua
- 头像库.lua
- 技能库.lua
- 特效库.lua
- 普通模型库.lua
- 战斗模型库.lua
- 传送表.lua
- 场景.lua
- 染色.lua

执行顺序：

1. 先把 Main.lua 直接依赖文件切出英文模块。
2. 对静态表库优先处理文件名，不急于重命名内部中文字段。
3. 对模型和特效索引库重点验证资源加载是否受影响。

### Phase 4 网络与角色数据

#### script/network

优先文件：

- 数据交换.lua
- HPClient类.lua
- 封包加密.lua

执行顺序：

1. 先新增英文文件 data_exchange.lua、hp_client.lua、packet_crypto.lua。
2. 将局部函数、局部变量先改英文。
3. 方法名和结构字段分两步处理，先兼容、后切换调用方。

#### script/attribute_control

优先文件：

- 队伍.lua
- 宝宝.lua

执行顺序：

1. 队伍模块先新增 team_memory.lua。
2. 先替换类内部局部函数、临时变量和初始化逻辑中的局部结构。
3. 对角色字段、召唤兽字段保留中文兼容键，增加英文镜像键。

#### script/singleplayer 与 role_handler

优先目标：

- 所有涉及存档结构读写、离线角色工具、SQLite 仓库的模块。

执行顺序：

1. 先识别字段写入点。
2. 再为角色、召唤兽、地图坐标等结构设计中间迁移层。
3. 数据库迁移与兼容测试通过后，才允许继续大规模字段改名。

### Phase 5 业务模块

按以下目录顺序推进：

1. script/resources
2. script/display
3. script/battle
4. script/game_battle
5. script/game_battle_legacy
6. script/scene
7. script/bootstrap
8. script/bootstrap_legacy
9. script/ui
10. script/dialog_multi
11. script/system_class
12. script/system_special
13. script/activity
14. script/item_library
15. script/role_handler 余下模块

每个目录的单文件处理顺序：

1. 先改直接被上游 require 的文件。
2. 再改目录内被多个文件复用的基础文件。
3. 最后改孤立页面、窗口、剧情脚本。

## 当前已启动执行的首批文件

1. Main.lua
2. Main/main.lua
3. gge引擎.lua
4. script/network/数据交换.lua
5. script/attribute_control/队伍.lua

## 每批完成后的强制验证

1. 执行 tools/run_migration_checks.ps1
2. 检查启动脚本可正常拉起客户端
3. 检查 codex_runtime_probe.txt 和 codex_unpacked_probe.txt 是否出现新的路径加载错误
4. 复核玩家可见中文文本未被替换
5. 记录仍保留中文包装层的文件列表