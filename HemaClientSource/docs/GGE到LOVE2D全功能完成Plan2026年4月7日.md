下面这份计划，是从“当前最小闭环”推进到“整款游戏在 LOVE2D 下完整可交付”的总路线。

**Plan: GGE→LOVE2D 全功能完成**

目标是把游戏完整迁移到 LOVE2D，覆盖你列出的所有内容：精灵、战斗、人物、地图、NPC、任务、漫游、遮罩、按钮、弹窗、控件、数据保存恢复、数据库、鼠标、登录、视频、动画、中文显示、音乐、音效等。推荐按“平台能力 → GUI 框架 → 主场景 → 内容系统 → 表现补完 → 测试发布”推进，而不是继续按单点问题零散修补。

**阶段路线**

1.  Phase 0：冻结基线与缺口矩阵
    当前先把“已完成”和“未完成”统一定稿，形成一份缺口表。
    字段至少包括：子系统、当前状态、GGE 依赖点、LOVE 替代点、阻塞等级、验证方式、负责人。
    这一步的目的，是防止后续不断重复评估同一问题。

2.  Phase 1：平台兼容层收口
    把 LOVE 相关能力继续集中到平台层，避免业务文件继续散落环境判断。
    这一阶段要统一：
    分辨率与坐标系、事件分发、鼠标光标、窗口缩放、资源生命周期、音频接口、视频接口、输入法入口、配置读写接口。
    核心落点在 love\_main.lua、script/runtime/engine\_compat.lua、script/resources/backend\_selector.lua、script/bootstrap/love\_game\_entry.lua、script/bootstrap/love\_flow\_adapter.lua。

3.  Phase 2：资源与渲染全量对齐
    把当前已经能跑的纹理、精灵、字体、动画、粒子、包围盒继续推进到“正式游戏全量资源可用”。
    重点补齐：
    地图高级层、遮罩、云雾、天气、飞行缩放、分层遮挡、动态场景元素、人物与 NPC 完整动画、战斗特效、视频帧资源支持。
    核心文件包括 script/resources/love\_sprite\_class.lua、script/resources/love\_texture\_class.lua、script/resources/love\_text\_class.lua、script/resources/love\_particle\_class.lua、script/game\_map/map\_class.lua。

4.  Phase 3：完整 GUI 控件库迁移
    这是当前最关键的中段工程。
    要把 GGE 的控件体系按行为兼容方式迁到 LOVE，而不是只保留几个最小控件。
    优先顺序建议是：
    按钮、输入框、列表、多列表、滑块、进度条、自适应容器、树控件、网格控件、通用弹窗、模态遮罩、拖拽窗口、分页、滚动区域、提示框。
    现有 LOVE GUI 基线在 script/gui/love\_gui\_control.lua、script/gui/love\_gui\_manager.lua、script/gui/love\_input\_control.lua。
    行为参考源在 Core/Game/ggeui。

5.  Phase 4：正式启动链与账号系统完整化
    当前单机直通链要保留，但要补齐完整账号链。
    这里要完成：
    标题、视频、公告、分区、登录、注册、创建角色、角色选择、多账号切换、配置写回、错误提示与断线恢复。
    建议做双模式：
    单机模式继续作为稳定闭环。
    正式账号模式作为完整能力补齐。
    相关文件主要是 script/bootstrap/love\_game\_entry.lua、script/bootstrap/love\_flow\_adapter.lua、script/global/main\_controller.lua、Main.lua 以及 bootstrap legacy 入口链。

6.  Phase 5：主场景窗口群与基础交互全部接回
    把当前 main\_controller 里的窗口 stub 逐步替换成真实窗口，并支持懒加载。
    优先接回的窗口建议是：
    人物框、道具栏、技能栏、快捷栏、系统消息、任务追踪、小地图、对话栏、召唤兽、装备、背包、队伍、任务、好友、商城、帮派、摆摊、系统设置。
    这一步完成后，主场景才算真正可玩，而不是“地图能显示”。
    核心文件是 script/global/main\_controller.lua。

7.  Phase 6：地图、人物、NPC、任务、漫游系统完整化
    把“地图能进”推进到“地图系统完整工作”。
    包括：
    多地图切换、自动寻路、场景点击、NPC 对话、任务触发、任务推进、地图传送、漫游、动态对象、场景交互、遮罩/天气/分层、地图性能优化。
    相关核心文件是 script/game\_map/map\_class.lua、场景与地图链相关文件、任务与 NPC 服务文件、以及 script/singleplayer 下的本地逻辑模块。

8.  Phase 7：战斗系统全量接回
    当前只是最小闭环与服务驱动通过，还不算完整战斗。
    这一阶段需要完成：
    战斗角色面板、召唤兽栏、技能/法术/道具/保护/自动战斗、回合提示、特效队列、全屏法术、结算、退出、连续战斗、非裁剪正式战斗、多人/队伍态兼容。
    优先修复 game\_battle 下仍硬依赖 GGE 包围盒的模块，再补表现层。
    核心文件是 script/battle/battle\_scene.lua 和 script/game\_battle。

9.  Phase 8：数据保存、恢复与数据库正式化
    把当前可用的保存链升级成正式发布级策略。
    需要明确：
    主存储格式、回退链、恢复顺序、多账号、多角色、任务进度、地图位置、装备、召唤兽、配置写入、异常恢复。
    建议把 script/singleplayer/storage 作为统一数据入口，同时重新定义 SQLite、text\_repository、love.filesystem 三层关系。
    如果 SQLite DLL 在目标环境不稳定，需要尽早决定是否降级为“非主路径”。

10. Phase 9：中文输入法、视频、音乐音效与动画补完
    这阶段属于正式交付门槛。
    必须补齐：
    中文输入法、候选与上屏、视频播放方案、过场动画、BGM/SFX 完整覆盖、角色/NPC/战斗动画的正式资源调度。
    当前中文显示基本可用，但“中文输入法可用”和“视频播放可用”还不是完成态。

11. Phase 10：测试体系升级
    现有 tools/validate\_love\_game\_entry.ps1 只覆盖最小闭环。
    后续要扩成三层测试：
    平台 smoke test。
    子系统回归测试。
    端到端长流程回归。
    最终回归链建议覆盖：
    启动 → 视频/标题 → 登录/选角 → 主城 → 漫游 → NPC → 任务 → 背包/技能/弹窗 → 战斗 → 切图 → 保存退出 → 重启恢复。

12. Phase 11：发布门禁与版本划分
    建议分成两个交付目标：
    v1：LOVE 单机完整版。
    v2：联网兼容版或网络链回接版。
    先把 v1 打磨到真正全功能完成，再考虑联网扩展，否则范围会失控。

**系统覆盖映射**

1.  精灵、纹理、动画、中文显示、音频：已具备较强基线，属于“补齐边角与全量资源兼容”。
2.  地图、人物、NPC、任务、漫游、遮罩：属于“逻辑有基础、表现与交互未完整接回”。
3.  按钮、弹窗、控件、鼠标：属于“当前最大缺口”，优先级非常高。
4.  战斗：逻辑链有了，完整 UI、表现、正式战斗规模还没完成。
5.  数据保存恢复、数据库、登录：已有单机闭环，但离正式全功能仍有明显距离。
6.  视频、中文输入法：属于正式交付门槛，不能长期留空。

**关键文件**

1.  love\_main.lua
2.  script/runtime/engine\_compat.lua
3.  script/resources/backend\_selector.lua
4.  script/global/main\_controller.lua
5.  script/gui/love\_gui\_control.lua
6.  script/gui/love\_gui\_manager.lua
7.  script/gui/love\_input\_control.lua
8.  Core/Game/ggeui
9.  script/game\_map/map\_class.lua
10. script/battle/battle\_scene.lua
11. script/game\_battle
12. script/bootstrap/love\_game\_entry.lua
13. script/bootstrap/love\_flow\_adapter.lua
14. script/singleplayer/storage
15. tools/validate\_love\_game\_entry.ps1

**验证标准**

1.  平台层不再新增散落的 LOVE 分支。
2.  所有核心 GUI 控件在 LOVE 下真实可用。
3.  主场景窗口群不再依赖 stub。
4.  多地图、多 NPC、多任务、多窗口可连续运行。
5.  正式战斗在非裁剪场景下可稳定结束。
6.  多账号、多角色、多状态保存恢复可靠。
7.  中文输入法、视频、音乐、音效、动画都进入正式流程。
8.  长流程自动化与人工回归同时通过。

**结论**
最合理的执行顺序不是“先把所有业务都一点点修”，而是：

1.  先收平台层与坐标/事件/输入/视频/音频抽象。
2.  再补完整 GUI 控件库。
3.  再回收主场景窗口群。
4.  然后推进地图/NPC/任务/漫游与战斗全量化。
5.  最后补数据库、IME、视频、全量回归和发布门禁。

这份完整计划已经保存到会话计划文件里，后续可以直接在这条路线之上继续细化为“按周排期版”或“按文件拆解版”。如果你要，我下一步可以继续把它压缩成一份更适合执行的“里程碑排期表”。



***

## Plan: 全功能完成排期版

当前最合理的目标，不是继续把“最小闭环”打补丁，而是按 9 个里程碑推进到“单机完整版可交付”。

**里程碑**

1.  M20：基线冻结与缺口矩阵
    产出完整台账，确认哪些系统是演示可用、哪些已达发布级、哪些仍是 stub 或降级实现。
    输出物：缺口总表、风险分级、验证矩阵。

2.  M21：平台层收敛
    统一坐标、分辨率、事件路由、鼠标光标、音视频抽象、输入法入口、资源生命周期。
    核心文件：
    love\_main.lua
    script/runtime/engine\_compat.lua
    script/resources/backend\_selector.lua
    完成标准：业务文件不再继续新增散落的 LOVE 分支。

3.  M22：GUI 核心控件库
    优先交付按钮、输入框、列表、多列表、滑块、进度条、模态弹窗、遮罩、拖拽窗口。
    核心参考：
    Core/Game/ggeui
    当前 LOVE 基线：
    script/gui/love\_gui\_control.lua
    script/gui/love\_gui\_manager.lua
    script/gui/love\_input\_control.lua

4.  M23：主场景窗口群第一批
    把 script/global/main\_controller.lua 从窗口 stub 推进到真实窗口懒加载。
    优先接回：
    人物框、道具栏、快捷栏、任务追踪、小地图、系统消息、对话栏、技能、召唤兽。

5.  M24：地图、NPC、任务、漫游
    把“地图可见”升级为“地图系统可玩”。
    包括：
    多地图切换、自动寻路、NPC 对话、任务推进、场景点击、遮罩、天气、云雾、分层、漫游稳定性。
    核心文件：
    script/game\_map/map\_class.lua

6.  M25：战斗系统正式化
    把当前最小战斗闭环推进到正式战斗可玩。
    包括：
    人物栏、召唤兽栏、技能、法术、道具、保护、自动战斗、结算、重复进入、非裁剪正式战斗。
    核心文件：
    script/battle/battle\_scene.lua
    script/game\_battle

7.  M26：账号与持久化正式化
    把单机直通扩展为双模式账号链。
    包括：
    登录、注册、创建角色、多账号切换、配置写入、数据库主路径决策、存档完整恢复。
    核心文件：
    script/bootstrap/love\_flow\_adapter.lua
    script/singleplayer/storage

8.  M27：IME、视频、音乐音效、动画补完
    补齐：
    中文输入法、候选与上屏、过场视频、BGM/SFX、人物/NPC/战斗动画完整调度。

9.  M28：最终门禁与发布
    升级 tools/validate\_love\_game\_entry.ps1 为全功能回归入口，补 smoke、integration、e2e 三层验证。
    最终形成单机完整版发布标准。

**建议排期**

1.  第 1 周：M20-M21
2.  第 2-3 周：M22
3.  第 4-5 周：M23-M24
4.  第 6-7 周：M25
5.  第 8 周：M26
6.  第 9 周：M27
7.  第 10 周：M28

**关键依赖**

1.  M22 依赖 M21
    因为控件库先要建立统一坐标、事件和缩放规则。

2.  M23 依赖 M22
    没有 GUI 控件库，主场景窗口群只能继续靠 stub。

3.  M24 依赖 M23
    NPC、任务、漫游、地图交互都依赖主场景真实窗口与交互层。

4.  M25 依赖 M21-M22
    战斗 UI 同时依赖平台层和 GUI 层。

5.  M26 适合放在主场景和战斗稳定后
    否则登录、配置、数据库和恢复链会频繁返工。

6.  M27 放在后段
    IME 和视频属于正式交付门槛，但不应先于 GUI 和主场景完整化。

**文件级任务焦点**

1.  平台层
    love\_main.lua
    script/runtime/engine\_compat.lua
    script/resources/backend\_selector.lua

2.  GUI 层
    script/gui/love\_gui\_control.lua
    script/gui/love\_gui\_manager.lua
    script/gui/love\_input\_control.lua
    Core/Game/ggeui

3.  主场景层
    script/global/main\_controller.lua

4.  地图与场景层
    script/game\_map/map\_class.lua

5.  战斗层
    script/battle/battle\_scene.lua
    script/game\_battle

6.  账号与数据层
    script/bootstrap/love\_game\_entry.lua
    script/bootstrap/love\_flow\_adapter.lua
    script/singleplayer/storage

7.  测试层
    tools/validate\_love\_game\_entry.ps1

**范围边界**

1.  这份计划覆盖“单机完整版全功能完成”。
2.  不强制包含完整联网协议、真实服务器联调、多人同步战斗。
3.  联网版建议在单机完整版完成后单独立项。

**建议的下一层细化**

1.  按周任务单
    把 10 周排期拆成每周可交付清单。

2.  按文件施工单
    把每个里程碑再拆成“改哪些函数、为什么改、怎么验收”。

3.  按风险清单
    把最高风险项单列成 P0/P1/P2，便于先处理阻塞。

下一步最合适的是继续压成“按周任务单 + 每周验收标准”。
