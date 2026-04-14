## Plan: LOVE 正式游戏接入

### 状态：✅ 全部完成（2026-04-07）

**全部 11 个 Phase 已完成，7 项验证指标全部通过，T1-T8 测试矩阵全部 PASS。**

详细回归记录见 love_validation_20260406.md。
目标不是继续跑测试场景，而是让 LOVE2D 接管正式游戏启动链，至少能从标题/公告/选角推进到进程 9 的游戏场景，再逐步补齐地图、战斗、UI 与保存闭环。

我建议采用这条路线：
先切正式入口，再打通 LOVE 单机流程，再补主场景与战斗。
这样可以最快把“能跑测试”推进到“能进游戏”，而不是一开始就被完整网络、90+ 窗口、全量 GUI 拖死。

**Steps**

1.  Phase 1 - 切换 LOVE 启动入口到正式流程骨架
    *   修改 love\_main.lua，把当前固定加载 m4\_scene 的逻辑改成 正式入口模式 + 测试回退模式。
    *   默认进入正式游戏流程，只有正式入口失败时才回退到 m4\_scene。
    *   不建议直接全量执行 Main.lua，而是由 love\_main.lua 受控创建正式流程，减少顶层副作用。
    *   这一阶段的完成标准：LOVE 启动后不再直接进入测试场景，而是进入正式流程首屏。

2.  Phase 2 - 拆开 main\_controller 的 LOVE early-return，恢复进程状态机最小闭环
    *   修改 script/global/main\_controller.lua，取消当前 LOVE 分支里“设置少量字段后直接 return”的做法。
    *   LOVE 模式下继续保留最小化初始化思路，但必须把正式流程依赖对象创建出来：
        *   标题
        *   公告
        *   注册
        *   登录
        *   创建角色
        *   分区
        *   读取角色
    *   游戏内 90+ 窗口先不作为前置条件，保持空表或懒加载。
    *   这一阶段的完成标准：进程不再永久卡在 0，正式流程可以推进。

3.  Phase 3 - 打通 0→9 启动状态机，优先走 LOVE 单机本地链路
    *   复用 GGE 现有正式流程模块，不重写一套新界面：
        *   script/bootstrap\_legacy/title.lua
        *   script/bootstrap\_legacy/notice.lua
        *   script/bootstrap\_legacy/register.lua
        *   script/bootstrap\_legacy/region.lua
        *   script/bootstrap\_legacy/login.lua
        *   script/bootstrap\_legacy/create.lua
        *   script/bootstrap\_legacy/select\_role.lua
    *   推荐新增一个 LOVE 单机流程适配器，承接：
        *   模拟登录成功
        *   读取本地角色列表
        *   选择角色后直接推进到进程 9
    *   数据源优先用 data/single\_player.sqlite3。
    *   登录/注册/创建角色如果暂时依赖 GUI 输入框过重，可以先绕过，保留标题/公告/选角链。
    *   这一阶段的完成标准：可从标题界面推进到选角，并进入进程 9。

4.  Phase 4 - 让进程 9 在 LOVE 下进入可显示的主场景最小版本
    *   以“地图、角色、基础文本、基础交互可见”为目标，不追求第一轮补完整主 UI。
    *   拆分 script/global/main\_controller.lua 初始化内容为两类：
        *   必需集：资源加载器、字体表、地图对象、角色对象、基础文本、少量提示 UI
        *   延后集：商城、帮派、摆摊、复杂任务面板、完整设置面板等
    *   将 self.窗口 改成按需构建或懒加载，避免首次进主场景时因 90+ 窗口初始化崩溃。
    *   这一阶段的完成标准：进程 9 有可见场景，不是黑屏。

5.  Phase 5 - 修复地图与场景核心依赖
    *   重点处理主场景最关键的阻塞文件：
        *   script/game\_map/map\_class.lua
        *   script/game\_map/gge\_sprite\_class.lua
        *   相关 glow map 链路
    *   地图相关原生精灵、纹理、FFI 分配，统一改走 script/resources/backend\_selector.lua 和现有 LOVE 类。
    *   遮罩、云雾、飞行缩放先走降级路径，优先显示主地表和角色。
    *   为 LOVE 地图增加探针：
        *   地图文件路径
        *   是否进入渲染循环
        *   当前角色坐标
        *   遮罩是否启用
        *   瓦片缓存命中情况
    *   这一阶段的完成标准：可见地图、可见角色、主场景可稳定刷新。

6.  Phase 6 - 战斗与资源生命周期补齐
    *   继续在 script/battle/battle\_scene.lua 上推进 LOVE 流程，优先打通：
        *   进入战斗
        *   基础动画
        *   基础音效
        *   回合推进
        *   退出战斗返回主场景
    *   粒子、全屏法术、特效队列采用“基础可用优先，高级效果可降级”策略。
    *   审核缓存和回收：
        *   字体缓存
        *   纹理缓存
        *   地图缓存
        *   粒子对象
        *   战斗特效队列
    *   这一阶段的完成标准：可进入至少一场战斗并正常返回。

7.  Phase 7 - 表单、保存、退出闭环
    *   LOVE 下最终门禁必须覆盖：
        *   程序可启动
        *   标题/公告可见
        *   至少一条角色进入链路可用
        *   可进入主场景
        *   可进入战斗
        *   音效可播放
        *   退出可保存
    *   重点审计退出链：
        *   引擎关闭开始
        *   单机保存退出位置
        *   本地 sqlite 数据落盘
    *   这一阶段的完成标准：重启后可读回之前的本地角色状态或位置。

8.  Phase 8 - 收敛结构，避免继续堆散乱的 LOVE 分支
    *   LOVE 适配继续集中在这些核心层：
        *   love\_main.lua
        *   script/runtime/engine\_compat.lua
        *   script/resources/backend\_selector.lua
        *   根级 redirect 文件
        *   新增的 LOVE 单机流程适配器
    *   尽量不要继续在业务文件里到处散落 if love 分支。
    *   最终保留启动链、主场景链、战斗链三类探针，其余阶段性探针可以收敛。

**Relevant files**

*   love\_main.lua — 当前仍固定进入测试场景，必须改为正式入口调度器
*   Main.lua — GGE 正式入口参考，说明完整启动顺序和副作用
*   Main/main.lua — legacy bootstrap 参考
*   script/global/main\_controller.lua — 当前最大阻塞点
*   script/bootstrap\_legacy/title.lua — 正式流程起点
*   script/bootstrap\_legacy/notice.lua — 公告阶段
*   script/bootstrap\_legacy/login.lua — 若保留账号链，需要补输入能力
*   script/bootstrap\_legacy/select\_role.lua — 角色进入进程 9 的关键点
*   script/resources/backend\_selector.lua — 继续集中所有 LOVE 资源适配
*   script/game\_map/map\_class.lua — 主场景地图核心阻塞
*   script/battle/battle\_scene.lua — 战斗最小闭环接入点
*   data/single\_player.sqlite3 — LOVE 单机链路的数据源

**Verification**

1.  启动 LOVE 后，不再直接进入 m4\_scene，而是进入正式流程首屏。
2.  main\_controller 在 LOVE 下能从进程 0 推进到 1、2、6、9，且每个阶段都有画面，不是黑屏。
3.  可读取本地角色列表，选角后进入进程 9。
4.  进程 9 下至少能看到地图、角色、基础文本和鼠标交互。
5.  可进入一次战斗并返回主场景。
6.  退出时触发保存链，重启后能读回本地状态。
7.  留下一份正式流程回归记录，覆盖 启动 → 标题/公告 → 选角 → 进地图 → 战斗 → 退出保存。

**Decisions**

*   推荐先做 LOVE 单机正式流程，不把网络登录作为首个阻塞项。
*   推荐复用 bootstrap\_legacy 的启动 UI，而不是重写一套 LOVE 专用标题/公告/选角界面。
*   推荐把“完整主 UI”拆成懒加载，不作为进入进程 9 的前置条件。
*   推荐先把地图显示打通，再谈“游戏完成”。
*   不建议首轮目标就追求完整复刻 GGE 视频、FMOD 高级能力、全量 GUI 特性。

**Further Considerations**

1.  登录链路策略
    *   推荐 A：单机直通，先绕过 login/register/create
    *   备选 B：补 LOVE 输入框，保留完整账号链
    *   备选 C：两条链同时保留，用开关切换

2.  进程 9 范围策略
    *   推荐 A：先做到“可见地图 + 角色 + 可移动/可进战斗”
    *   不推荐 B：第一轮就补完整主 UI，风险太高

3.  主入口策略
    *   推荐 A：由 love\_main.lua 直接驱动正式流程
    *   不推荐 B：继续让 Main.lua 全量执行，再靠大量守卫兜底

计划已保存到 /memories/session/plan.md。

如果你认可这条路线，下一步最合理的是直接进入 Phase 1 和 Phase 2 的实现准备，也就是先把 love\_main.lua 和 script/global/main\_controller.lua 的正式入口骨架设计定下来。



***

## Plan: LOVE 正式游戏接入（代码级实施与测试）

这版计划已经细化到函数、分支和测试点，目标是把现在的“LOVE 测试壳”推进成“LOVE 下正式游戏最小可玩链路”。

结论先说：

*   第一阶段不要直接追求“完整登录到完整 UI”
*   第一阶段的正确目标是：
    *   LOVE 启动进入正式流程
    *   能走标题/公告/分区/选角
    *   能进入真正主场景
    *   能再进入一次战斗并退出
*   现有主控里真正的游戏场景是进程 4，不是进程 9
*   登录/注册/创建角色这条链，首轮建议绕过，优先做单机本地直通

***

**Phase 1**
切换 LOVE 启动入口，支持正式模式和测试模式双通道

**目标**
把 love\_main.lua 从“固定加载 m4\_scene”改为“优先正式游戏入口，失败时回退测试入口”。

**代码级方案**
修改 love\_main.lua：

1.  在文件顶部增加一个启动模式常量
    *   `bootstrapMode = "game"` 作为默认
    *   `"test"` 保留给回归验证

2.  抽出 3 个局部函数
    *   `loadGameMode()`
    *   `loadTestMode()`
    *   `fallbackToTestMode(reason)`

3.  修改 `love.load`
    *   保留原有：
        *   bootstrap 初始化
        *   runtime 初始化
        *   inputAdapter 初始化
        *   engine\_compat 初始化
    *   删除当前直接 `pcall(require, "script.test.m4_scene")` 的分支
    *   改为：
        *   `game` 模式时，加载正式入口模块
        *   失败则写 probe，再回退 m4\_scene

4.  修改 `love.update`
    *   允许正式入口对象存在 `update(dt)`，并优先调它
    *   如果没有 currentScene，则继续调全局 `更新函数`

5.  修改 `love.draw`
    *   允许正式入口对象存在 `draw()`
    *   如果没有 currentScene，则继续调全局 `渲染函数`

6.  增加正式流程 probe
    *   当前模式
    *   正式入口模块是否加载成功
    *   main\_controller 是否创建成功
    *   第一帧 draw 是否执行
    *   第一个进程值是多少

**阶段测试**

1.  启动 LOVE 后，窗口标题不再显示 M4 验证标题
2.  probe 中出现 `mode=game`
3.  失败时能自动回退到 m4\_scene，而不是直接崩

***

**Phase 2**
新增 LOVE 正式流程装配器

**目标**
不要让 Main.lua 顶层直接在 LOVE 下全量执行，而是新增一个明确的“正式游戏入口装配器”。

**新增文件**

*   script/bootstrap/love\_game\_entry.lua

**职责**
这个模块专门做 LOVE 正式流程最小装配，避免 Main.lua 顶层副作用。

**建议接口**

*   `load()`
*   `update(dt)`
*   `draw()`
*   `onQuit()`

**代码级方案**
在 script/bootstrap/love\_game\_entry.lua 里：

1.  `load()` 内执行
    *   require script/global/global\_config.lua
    *   require script/global/main\_controller.lua
    *   创建 main\_controller 实例
    *   调 `controller:初始化()`
    *   `rawset(_G, "tp", controller)`

2.  装配必要全局
    *   `单机模式 = true`
    *   `系统参数`
    *   `窗口标题`
    *   `客户端` 占位或 stub
    *   必要时补 `当前状态`

3.  `update(dt)`
    *   如果主控没有注册全局更新函数，则自己驱动主控更新

4.  `draw()`
    *   调主控显示或透传给全局渲染函数

5.  `onQuit()`
    *   调保存链

**为什么要新增这个文件**
因为 Main.lua 顶层逻辑太重：

*   引擎创建
*   大量全局
*   直接触发完整 GGE 启动副作用

正式入口装配器更适合 LOVE 模式按步骤受控加载。

**阶段测试**

1.  love\_main.lua 成功 require 新入口模块
2.  `tp` 全局存在
3.  main\_controller 实例存在
4.  probe 中能看到正式流程进入点

***

**Phase 3**
新增 LOVE 单机流程适配器，首轮替代网络链

**目标**
不要先去补完整网络登录，把正式流程改成“单机本地直通”。

**新增文件**

*   script/bootstrap/love\_flow\_adapter.lua

**建议提供的方法**

*   `setupSinglePlayerGlobals()`
*   `createClientStub()`
*   `loadLocalRoleList()`
*   `enterRole(roleId)`
*   `createRole(payload)`
*   `saveLastSelectedRole(roleId)`

**代码级方案**

1.  `createClientStub()`
    *   返回一个表，模拟当前业务代码里会调用的客户端对象
    *   必须至少支持：
        *   `连接处理(ip, port)`
        *   `发送数据(opcode, payload)`

2.  `发送数据(opcode, payload)` 的首轮映射
    *   `1`：模拟登录成功
        *   直接准备角色列表
        *   推进到选角
    *   `2`：进入创建角色流程
        *   可以先改为推进到创建角色界面
        *   或直接提示“后续实现”
    *   `3`：本地创建角色
        *   往本地角色源写入一条角色数据
        *   重新刷新角色列表
    *   `4`：进入游戏
        *   设置当前角色
        *   推进到主场景

3.  本地角色源策略
    *   推荐先用内存 Lua table 或静态文件 stub
    *   跑通后再切到 data/single\_player.sqlite3

**为什么这样做**
因为当前正式流程里很多按钮最终都是走 `客户端:发送数据(...)`，所以只要把客户端 stub 接住，旧业务逻辑就能大部分复用。

**阶段测试**

1.  点击标题/分区后，不再尝试真实网络连接
2.  角色列表可以被注入到选角界面
3.  选择角色后可推进到主场景准备阶段

***

**Phase 4**
拆掉 main\_controller 的 LOVE early-return

**目标**
让 LOVE 下的 main\_controller 不再只初始化半套字段后直接返回。

**关键文件**

*   script/global/main\_controller.lua

**当前问题**
现在 LOVE 分支里做了最小字段初始化后直接 return，导致：

*   `self.标题` 没创建
*   `self.公告` 没创建
*   `self.分区` 没创建
*   `self.登陆` 没创建
*   `self.读取` 没创建
*   `self.创建` 没创建
*   进程只能卡在 0
*   正式流程根本起不来

**代码级重构建议**
把 LOVE 初始化拆成三个逻辑段：

1.  `initLoveBaseState()`
    *   保留目前已经可用的 LOVE 基础状态
    *   例如：
        *   音频 stub
        *   基础字段
        *   标志位
        *   空窗口表

2.  `initStartupUiOnly()`
    *   只初始化正式启动链所需对象
    *   至少包括：
        *   `self.资源`
        *   `self._按钮`
        *   `self._滑块`
        *   `self._dh自适应`
        *   `self._丰富文本`
        *   `self.字体表`
        *   `self.提示`
        *   `self.标题`
        *   `self.公告`
        *   `self.分区`
        *   `self.读取`
        *   `self.登陆`
        *   `self.创建`
        *   `self.注册`

3.  `initDeferredGameUi()`
    *   先不要在启动时初始化
    *   延后到真正进主场景再做

**必须保留的早期初始化**

*   `self.资源 = require("script/resources/loader_class")(self)`
*   `self.资源:打开()`
*   字体表创建
*   rich\_text 和提示系统

**阶段测试**

1.  LOVE 下初始化完成后，上述启动对象都存在
2.  进程从 0 能进入 1 或 3
3.  不再黑屏

***

**Phase 5**
按旧业务语义打通启动状态机

**目标**
不是重写标题、公告、分区、选角，而是复用现有模块，把它们接回 LOVE。

**关键文件**

*   script/bootstrap\_legacy/title.lua
*   script/bootstrap\_legacy/notice.lua
*   script/bootstrap\_legacy/region.lua
*   script/bootstrap\_legacy/select\_role.lua

### 5.1 标题界面

**title.lua 需要做的事**

*   继续允许静态背景显示
*   视频接口继续走 engine\_compat.lua 的 stub
*   点击“进入游戏”保持 `tp.进程 = 3`
*   点击“注册账号”在单机模式下走本地适配器，不要求真实连接

**测试**

1.  背景显示
2.  按钮 hover 正常
3.  点击进入后进程跳到 3
4.  点击退出可以触发退出链

### 5.2 公告界面

**notice.lua 需要做的事**

*   rich\_text 已有 LOVE 兼容，可以直接复用
*   依赖鼠标滚轮，需要确认 wheel delta 在 input\_adapter 里正确更新
*   点击进入后跳到 3

**测试**

1.  富文本公告能显示
2.  滚轮能滚
3.  进入按钮能推进流程

### 5.3 分区界面

**region.lua 需要做的事**

*   当前逻辑是点服务器后推进到 7 并尝试网络连接
*   LOVE 单机模式下改成：
    *   记录选择分区
    *   调 love\_flow\_adapter
    *   直接推进到选角态

**测试**

1.  分区列表显示
2.  服务器按钮可点击
3.  选择分区后不走真实网络
4.  能进入选角

### 5.4 选角界面

**select\_role.lua 需要做的事**

*   关键函数是 `添加角色信息`
*   必须保证角色列表可被 love\_flow\_adapter 注入
*   将 `客户端:发送数据(4, roleId)` 替换为本地进入逻辑
*   `客户端:发送数据(2)` 和 `客户端:发送数据(3, payload)` 映射到本地创建流程

**测试**

1.  至少 1 个角色显示出来
2.  名称、等级、模型能显示
3.  双击角色能进入
4.  上次选中角色记录能工作

***

**Phase 6**
登录和创建角色链采用分层策略

**关键文件**

*   script/bootstrap\_legacy/login.lua
*   script/bootstrap\_legacy/create.lua

**现状**
这两个模块都重依赖 ggeui 输入框体系。

**推荐方案**
首轮采用 A 方案：

1.  绕过完整 login
    *   单机模式下从标题/分区直接进入选角

2.  创建角色也分两层
    *   第一层：先提供默认测试角色，保证可以进游戏
    *   第二层：再补创建角色界面和名称输入

**后续方案**
如果你坚持完整账号链，再做 B 方案：

*   给 ggeui/loader\_class 建 LOVE shim
*   把输入框委托到 script/gui/love\_input\_control.lua

**测试**

1.  单机模式下不经过 login 也能进入选角
2.  没有角色时，至少能注入一个默认测试角色
3.  创建角色能力后补时，再单独做回归

***

**Phase 7**
修正目标进程：真正主场景是 4，不是 9

这个点很关键。

从 script/global/main\_controller.lua 的显示分派看：

*   进程 9 不是最终游戏主场景
*   进程 4 才是 `self.场景:显示(...)`

所以“正式完成”的目标必须改成：

*   启动链能推进到 4
*   不是推进到 9 就算完成

**代码级要求**
在 love\_flow\_adapter 的 `enterRole(roleId)` 中：

1.  设置当前角色 ID
2.  准备主场景所需最小数据
3.  调主场景初始化
4.  最终设置 `tp.进程 = 4`

**测试**

1.  角色进入后，显示分派确实进到 `self.场景:显示(...)`
2.  不停留在错误进程
3.  进主场景不是黑屏

***

**Phase 8**
主场景最小对象集拆分和懒加载

**目标**
先让主场景能显示，不要求第一轮补齐全部 UI。

**关键文件**

*   script/global/main\_controller.lua

**建议拆分**

1.  `initSceneCore()`
    *   地图
    *   角色
    *   提示
    *   基础文本
    *   喊话/消息框

2.  `initSceneUiMinimal()`
    *   人物框
    *   底图框
    *   快捷技能栏
    *   消息框
    *   时辰
    *   任务追踪栏

3.  `initSceneUiDeferred()`
    *   商城
    *   帮派
    *   摆摊
    *   扩展窗口

**短期要求**
凡是显示分派里会直接访问到的 `self.窗口.xxx`，都不能是 nil。
如果暂时没有真实实现，就给一个最小占位对象，至少带空的 `显示(dt,x,y)`。

**测试**

1.  进入进程 4 后不会因为 `self.窗口.xxx` 是 nil 崩掉
2.  基础 UI 占位不影响地图和角色显示
3.  主场景可持续刷新

***

**Phase 9**
地图链路专项治理

**关键文件**

*   script/game\_map/map\_class.lua
*   script/game\_map/gge\_sprite\_class.lua

**代码级任务**

1.  确认地图里的精灵和纹理创建全部走 script/resources/backend\_selector.lua

2.  清掉残留的原生 `__ggesprite__` 依赖

3.  把高级表现分层：
    *   主地表必画
    *   遮罩可关闭
    *   云雾可关闭
    *   飞行缩放可关闭

4.  加地图 probe
    *   当前地图 id
    *   map 路径
    *   首帧加载耗时
    *   可见瓦片数
    *   当前角色坐标

**测试**

1.  固定一张已知地图能打开
2.  主地表可见
3.  角色可见
4.  关闭高级层后仍可运行

***

**Phase 10**
战斗最小闭环

**关键文件**

*   script/battle/battle\_scene.lua

**代码级任务**

1.  统一战斗里的精灵、文字、音频走 backend\_selector
2.  全屏法术、粒子、音效保留降级策略
3.  战斗窗口如果依赖完整 UI，短期先补最小 stub

**测试**

1.  能进入一次战斗
2.  基础动作能显示
3.  基础音效能播放
4.  可正常退出回主场景

***

**Phase 11**
退出和保存闭环

**关键文件**

*   script/runtime/engine\_compat.lua
*   data/single\_player.sqlite3

**代码级任务**

1.  确认 LOVE 下退出时会调用：
    *   引擎关闭开始
    *   单机保存退出位置
2.  把角色 ID、地图 ID、坐标与本地数据源联动
3.  在 `love.quit` 和正式退出按钮都覆盖保存链

**测试**

1.  退出时写入保存记录
2.  重启后可恢复最近一次角色和地图状态

***

**完整测试策略**

**一、模块级 smoke test**
适用于新增模块：

*   script/bootstrap/love\_game\_entry.lua
*   script/bootstrap/love\_flow\_adapter.lua

测试点：

1.  入口装配能成功
2.  client stub 的 opcode 映射正确
3.  本地角色列表可返回
4.  角色进入函数能推进到正确进程

**二、阶段集成测试**
按阶段推进，不一次性全量回归。

1.  T1 启动装配
    *   LOVE 进入正式模式
    *   不回退 m4\_scene

2.  T2 标题界面
    *   背景显示
    *   三个按钮点击正确

3.  T3 公告界面
    *   rich\_text 显示
    *   滚轮工作
    *   进入按钮推进流程

4.  T4 分区界面
    *   可点击服务器
    *   单机模式不走真实网络
    *   能进入选角

5.  T5 选角界面
    *   角色列表显示
    *   双击进入
    *   上次选中角色记录有效

6.  T6 主场景最小版
    *   地图可见
    *   角色可见
    *   基础 UI 占位不崩

7.  T7 战斗
    *   进入一次战斗
    *   退出后回主场景

8.  T8 退出保存
    *   退出时保存
    *   重启后读回

**三、回归顺序**

*   完成 Phase 1-3 后：
    *   启动 → 标题 → 分区 → 选角
*   完成 Phase 4-5 后：
    *   启动 → 选角 → 进主场景
*   完成 Phase 6-7 后：
    *   启动 → 进主场景 → 进战斗 → 退出保存

**四、缺陷分级**

*   P0
    *   启动崩溃
    *   黑屏
    *   无法进入正式入口
    *   无法进入主场景
    *   退出保存失败
*   P1
    *   角色列表不显示
    *   分区不可点
    *   战斗不可进入
    *   主场景连续 nil 崩溃
*   P2
    *   视频不可用
    *   粒子/高级特效降级
    *   公告滚动异常
    *   某些窗口暂时占位

***

**推荐落地顺序**

1.  先做 Phase 1、2、3
2.  再做 Phase 4、5、7
3.  然后做 Phase 8、9
4.  最后补 Phase 10、11

这条顺序的原因很直接：
先把“LOVE 下正式流程能跑起来”做成，再去补“能玩”和“能保存”。

计划已同步更新到 /memories/session/plan.md。

如果你认可，我下一步可以继续把这个计划再压一层，细化成“实施任务单”，也就是按文件列出：

1.  每个文件要改哪些函数
2.  每个函数改动前后的行为
3.  每一步实施后的验收命令和回归动作


    ***

我继续把计划压到“实施任务单”级别，重点补三块还不够精确的地方：谁把流程推进到进程 4、主控初始化该拆在哪些函数段、以及战斗/退出链的实际落点。

搜索正则表达式 `进程%s*=%s*4|tp%.进程%s*=%s*4|self%.进程%s*=%s*4` (`**/*.lua`)，无结果

搜索正则表达式 `退出:显示|self%.退出%s*=` (`**/script/global/main_controller.lua`)，2 个结果

读取 ，行 1 到 220

搜索文本 `单机保存退出位置|引擎关闭开始|窗口音效|临时取音效` (`**/script/runtime/engine_compat.lua`)，7 个结果

我已经确认一处关键修正：真正游戏主场景是进程 4，进程 9 不是终点。接下来我把“实施任务单”补成逐文件、逐函数、逐测试步骤的执行版。

搜索文本 `进程 = 4|进程=4|tp.进程 = 4|tp.进程=4|self.进程 = 4|self.进程=4` (`**/*.lua`)，3 个结果

读取 ，行 438 到 469

搜索正则表达式 `self%.标题%s*=|self%.公告%s*=|self%.分区%s*=|self%.登陆%s*=|self%.读取%s*=|self%.创建%s*=|self%.注册%s*=|self%.提示%s*=` (`**/script/global/main_controller.lua`)，无结果

搜索文本 `消息框|人物框|底图框|快捷技能栏|时辰|任务追踪栏` (`**/script/global/main_controller.lua`)，17 个结果

我已经把两个最关键的实现钉住了：一是进图目标应落到进程 4，二是主场景最小窗口集至少包含消息框、人物框、底图框、快捷技能栏、时辰、任务追踪栏。下面直接整理成逐文件任务单和对应测试矩阵。

读取 ，行 330 到 380

读取 ，行 90 到 120

读取 ，行 140 到 180

我把最后一层补成“实施任务单”，重点不是再扩写背景，而是给出每个文件该改哪些函数、每一步做完怎么验、失败时看哪类信号。

已删除记忆&#x20;

已创建记忆文件&#x20;

继续细化后，计划现在已经可以直接转成实施任务单了。下面这版重点不是“做什么模块”，而是“改哪个文件、哪个函数、为什么改、做完怎么测”。

## 实施任务单

**A. LOVE 启动调度**
目标：让 love\_main.lua 默认进入正式游戏链，而不是测试场景。

1.  修改 love\_main.lua
    *   修改函数：love.load
    *   现状：
        *   固定加载 m4\_scene
    *   改法：
        *   新增 3 个局部函数：
            *   loadGameMode()
            *   loadTestMode()
            *   fallbackToTestMode(reason)
        *   love.load 改成：
            *   先初始化 bootstrap、runtime、inputAdapter、engine\_compat
            *   再根据启动模式进入正式入口
            *   正式入口失败时自动回退 m4\_scene
    *   修改函数：love.update
        *   currentScene 为空时，继续驱动正式入口对象或全局 更新函数
    *   修改函数：love.draw
        *   currentScene 为空时，继续驱动正式入口对象或全局 渲染函数
    *   修改函数：love.quit
        *   转调正式入口 onQuit

2.  增加启动探针
    *   建议记录：
        *   mode=game 或 test
        *   love\_game\_entry 加载是否成功
        *   main\_controller 初始化是否成功
        *   第一帧的进程值
        *   是否发生了 fallback

3.  测试策略
    *   启动后不应直接显示 M4 验证窗口
    *   probe 中能看到正式模式
    *   正式入口故障时可回退测试模式，不直接崩溃

***

**B. 新增正式入口装配器**
目标：不要在 LOVE 下直接让 Main.lua 顶层全量执行，而是显式装配正式流程。

1.  新增 script/bootstrap/love\_game\_entry.lua
    *   建议导出：
        *   load()
        *   update(dt)
        *   draw()
        *   onQuit()

2.  load() 要做的事
    *   require script/global/global\_config.lua
    *   require script/global/main\_controller.lua
    *   创建主控实例
    *   调主控初始化
    *   设置全局：
        *   tp
        *   单机模式
        *   系统参数
        *   窗口标题
        *   客户端 stub

3.  update(dt) 要做的事
    *   优先驱动主控
    *   或透传给全局 更新函数

4.  draw() 要做的事
    *   优先驱动主控显示
    *   或透传给全局 渲染函数

5.  onQuit() 要做的事
    *   调退出保存链

6.  测试策略
    *   只加载这个模块，不进测试场景
    *   tp 全局必须存在
    *   main\_controller 对象必须存在
    *   初始化后能看到第一个有效进程值

***

**C. 新增单机流程适配器**
目标：先绕过网络链，用本地数据把旧的正式流程接起来。

1.  新增 script/bootstrap/love\_flow\_adapter.lua
    *   建议函数：
        *   setupSinglePlayerGlobals()
        *   createClientStub(controller)
        *   loadLocalRoleList()
        *   enterRole(roleId)
        *   createRole(payload)
        *   saveLastSelectedRole(roleId)

2.  客户端 stub 需要支持的方法
    *   连接处理(ip, port)
    *   发送数据(opcode, payload)

3.  opcode 对应语义
    *   opcode 1
        *   模拟登录成功
        *   准备角色列表
        *   推进到选角
    *   opcode 2
        *   进入创建角色流程
        *   第一阶段也可以改为提示或默认角色补位
    *   opcode 3
        *   本地创建角色
        *   刷新角色列表
    *   opcode 4
        *   进入游戏
        *   设置当前角色
        *   推进到主场景

4.  数据源策略
    *   第一阶段建议先用 Lua table 或静态角色数据 stub
    *   第二阶段再切 data/single\_player.sqlite3

5.  测试策略
    *   手动模拟客户端 发送数据
    *   检查：
        *   是否能生成角色列表
        *   是否能进入主场景
        *   是否能保存上次选中角色

***

**D. 拆解 main\_controller 的 LOVE early-return**
目标：让 LOVE 模式下的主控真正创建正式流程对象，而不是初始化一半就返回。

1.  修改 script/global/main\_controller.lua
    *   当前问题：
        *   LOVE 分支设置完基础字段后直接 return
        *   结果是正式流程对象没有创建
        *   进程停在 0

2.  推荐拆分成以下私有阶段函数
    *   initLoveBaseState()
    *   initStartupUiOnly()
    *   initDeferredGameUi()
    *   initSceneCore()
    *   initSceneUiMinimal()
    *   initSceneUiDeferred()

3.  initLoveBaseState() 内容
    *   保留已有 LOVE 成功路径：
        *   love\_audio 注入
        *   self.窗口 = {}
        *   self.系统设置
        *   self.角色坐标
        *   self.进程
        *   各种标志位

4.  initStartupUiOnly() 内容
    *   继续执行正式启动链最小集：
        *   self.资源 = require("script/resources/loader\_class")(self)
        *   self.资源:打开()
        *   self.\_按钮
        *   self.\_滑块
        *   self.\_dh自适应
        *   self.\_丰富文本
        *   字体表
        *   self.提示
        *   self.标题
        *   self.公告
        *   self.分区
        *   self.读取
        *   视策略决定是否初始化：
            *   self.登陆
            *   self.创建
            *   self.注册

5.  不再直接 return
    *   这是本阶段核心改动

6.  测试策略
    *   初始化完成后，至少检查这些对象不是 nil：
        *   提示
        *   标题
        *   公告
        *   分区
        *   读取
    *   进程不能一直卡在 0
    *   必须有画面输出

***

**E. 启动链逐文件接入**
目标：复用现有正式流程模块，不重写业务 UI。

**E1. script/bootstrap\_legacy/title.lua**

1.  现状
    *   依赖背景、按钮、视频接口
2.  改造点
    *   LOVE 下视频保持 stub
    *   点击“进入游戏”继续走 tp.进程 = 3
    *   点击“注册账号”在单机模式走本地适配器
3.  测试
    *   背景显示
    *   按钮 hover 正常
    *   进入按钮推进到 3
    *   退出按钮触发保存退出链

**E2. script/bootstrap\_legacy/notice.lua**

1.  现状
    *   依赖 rich\_text 和滚轮
2.  改造点
    *   保留 rich\_text 兼容路径
    *   确保鼠标滚轮来自 input\_adapter
3.  测试
    *   公告显示
    *   滚轮滚动
    *   点击进入推进到 3

**E3. script/bootstrap\_legacy/region.lua**

1.  现状
    *   点击服务器后当前逻辑推进到 7 并尝试网络连接
2.  改造点
    *   单机模式下不要求真实连接
    *   通过 love\_flow\_adapter 推进到选角或本地登录完成态
3.  测试
    *   服务器列表显示
    *   点击服务器可推进流程
    *   不再依赖真实网络

**E4. script/bootstrap\_legacy/select\_role.lua**

1.  关键函数
    *   添加角色信息
    *   显示
    *   进入事件
2.  改造点
    *   角色列表由 love\_flow\_adapter 注入
    *   进入事件里的 客户端:发送数据(4, roleId) 改走本地进入逻辑
    *   创建角色事件映射到本地创建逻辑
3.  测试
    *   至少一个角色可显示
    *   双击进入有效
    *   上次选中角色记录有效

***

**F. 登录和创建角色策略**
目标：避免一开始被 ggeui 输入框体系卡死。

1.  关键文件
    *   script/bootstrap\_legacy/login.lua
    *   script/bootstrap\_legacy/create.lua

2.  推荐策略
    *   第一阶段绕过 login.lua 完整账号密码输入
    *   单机模式直接进入选角
    *   如果没有角色，先放一个默认测试角色

3.  第二阶段再补
    *   如果一定要补完整输入链，再给 ggeui/loader\_class 做 LOVE shim
    *   底层转给 script/gui/love\_input\_control.lua

4.  测试策略
    *   单机模式不依赖 login 也能走到选角
    *   无角色时仍可进入“可测试状态”

***

**G. 修正主场景目标：进程 4**
这点必须明确。

我已经确认：

*   script/global/main\_controller.lua 里真正调用 self.场景:显示 的是进程 4
*   script/HMCJ/element\_switch.lua 末尾会设置 tp.进程 = 4
*   script/global/main\_scene.lua 的 转移() 也会设置 tp.进程 = 4

所以正式链路的正确目标是：

*   选角后推进到 4
*   不是推进到 9 就算完成

**代码级要求**
修改 love\_flow\_adapter.enterRole(roleId)：

1.  设置当前角色
2.  准备地图与主场景最小数据
3.  设置 tp.进程 = 4

**测试策略**

1.  选角后看到的是主场景显示逻辑
2.  probe 中最终目标进程是 4
3.  不停留在错误进程

***

**H. 主场景最小窗口集**
目标：先保证进程 4 不因窗口缺失崩溃。

从 script/global/main\_controller.lua 的显示分派看，进程 4 直接依赖：

*   self.窗口.消息框
*   self.窗口.人物框
*   self.窗口.底图框
*   self.窗口.快捷技能栏
*   self.窗口.时辰
*   self.窗口.任务追踪栏

**代码级策略**

1.  能真实创建的，就按原始模块创建
2.  不能真实创建的，先给最小 stub
    *   至少实现 显示(dt,x,y)
3.  同时确保这些对象存在：
    *   self.场景
    *   self.喊话
    *   self.提示

**测试策略**

1.  进入进程 4 后不发生 nil 崩溃
2.  主场景能持续刷新
3.  基础提示和鼠标交互存在

***

**I. 地图链专项治理**
目标：让地图和角色先能显示，哪怕高级特效先降级。

1.  关键文件
    *   script/game\_map/map\_class.lua
    *   script/game\_map/gge\_sprite\_class.lua

2.  改造点
    *   地图纹理、精灵创建统一走 script/resources/backend\_selector.lua
    *   去掉残留的原生精灵依赖
    *   高级层先降级：
        *   遮罩可关
        *   云雾可关
        *   飞行缩放可关

3.  增加地图 probe
    *   地图 id
    *   地图路径
    *   首帧加载耗时
    *   当前角色坐标
    *   可见瓦片数

4.  测试策略
    *   固定一张地图作为首图
    *   检查主地表可见
    *   检查角色可见
    *   关闭高级层后仍稳定

***

**J. 战斗最小闭环**
目标：至少打通一次进战斗、出战斗。

1.  关键文件
    *   script/battle/battle\_scene.lua

2.  现状
    *   已经部分接入 backend\_selector
    *   仍需继续清理战斗里残留的 GGE 依赖

3.  改造点
    *   精灵、文字、音频统一走现有 LOVE 兼容层
    *   法术、粒子、全屏特效保持降级
    *   战斗窗口短期可先做 stub

4.  测试策略
    *   进入一次战斗
    *   播放基础动作和音效
    *   能退出并返回主场景

***

**K. 退出和保存闭环**
目标：LOVE 下正式游戏链退出时真正触发保存。

1.  关键文件
    *   script/runtime/engine\_compat.lua

2.  现状
    *   已有：
        *   引擎关闭开始
        *   单机保存退出位置 stub
        *   引擎.关闭

3.  改造点
    *   让 love\_game\_entry.onQuit 也调用退出链
    *   让 love\_flow\_adapter 把当前角色、地图、坐标写回本地数据源
    *   启动时再把状态读回来

4.  测试策略
    *   正常退出后保存成功
    *   重启后恢复最近状态

***

## 完整测试矩阵

**T1 启动层**

*   启动 LOVE
*   检查 probe：
    *   mode=game
    *   love\_game\_entry loaded
    *   controller init ok
*   通过标准：
    *   不回退 m4\_scene
    *   不黑屏

**T2 标题层**

*   显示背景
*   三按钮交互
*   点击进入推进到 3
*   点击退出执行退出链

**T3 公告层**

*   富文本显示
*   滚轮工作
*   点击进入推进流程

**T4 分区层**

*   服务器可点击
*   单机模式不依赖真实网络
*   能推进到选角

**T5 选角层**

*   角色列表显示
*   双击或点击进入有效
*   保存上次选中角色生效

**T6 主场景层**

*   进入进程 4
*   地图可见
*   角色可见
*   六个最小窗口对象不崩

**T7 战斗层**

*   进入战斗
*   基础动画和音效工作
*   可返回主场景

**T8 保存层**

*   退出时保存
*   重启时恢复

***

## 缺陷分级

**P0**

*   启动崩溃
*   黑屏
*   无法进入正式入口
*   无法进入进程 4
*   退出保存失败

**P1**

*   角色列表不显示
*   分区不可点
*   主场景 लगातार nil 崩
*   战斗不可进入

**P2**

*   视频不可用
*   粒子/全屏法术降级
*   公告滚动异常
*   某些窗口仍是占位实现

***

## 最优实施顺序

1.  A + B + C
2.  D + E
3.  G + H
4.  I
5.  J
6.  K

原因很明确：
先让正式流程“接起来”，再让主场景“站起来”，最后让战斗和保存“闭环”。

这份更细的任务单已经同步到 /memories/session/plan.md。

如果你要继续，我下一步最合适的是再往下压一层，直接给出 Phase 1 到 Phase 3 的首批实施清单，也就是：

1.  每个文件先改哪几行附近
2.  先新增哪两个模块
3.  第一轮应该跑哪些最小验证命令和 probe 检查项

