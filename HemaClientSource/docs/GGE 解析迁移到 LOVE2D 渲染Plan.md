## Plan: GGE 解析迁移到 LOVE2D 渲染

目标是把当前项目从“GGE 既负责资源解析也负责窗口/渲染/输入”拆成“两层架构”：

1.  GGE 或纯 Lua 继续负责 .wdf 与资源读取
2.  LOVE2D 接管窗口、主循环、绘制、输入、音频与后续 GUI

推荐路线不是直接改业务层，而是先做一层兼容适配，让现有 Main.lua、主控、资源对象、场景对象尽量继续用原接口运行，然后逐步切断 GGE 渲染依赖。这条路线风险最低，也最符合你文档里的“持续推进、完整验证、阶段性记录”的要求。

我已经把计划同步到本次会话计划中，下面是可直接执行的详细版本。

**总体策略**

1.  先拆启动链和宿主接口，再改资源层
2.  先做兼容适配层，再接业务场景
3.  先跑通主窗口、WDF 取资源、基础图像显示，再推进动画、文字、GUI
4.  每阶段都必须带验证，不接受“最后一起测”

**Phase 0：执行基线**

1.  确认是否已有 git；如果没有，把初始化 git、补忽略规则、建立阶段检查点作为第一步执行项
2.  更新 README.md，新增“GGE 解析 + LOVE2D 渲染迁移”章节
3.  固化运行前提：LOVE2D 目录是需求文档指定的 C:\Program1\LOVE
4.  记录当前启动链、资源链、日志探针、sqlite 数据位置，作为迁移基线
5.  固化阶段验收模板：
    启动成功、资源读取成功、绘制成功、输入成功、退出保存成功、README 更新成功、阶段记录完成

**Phase 1：拆启动链**

1.  把 Main/main.lua 拆成两部分：
    脚本环境初始化
    宿主引擎初始化
2.  保留 engine.lua 作为统一入口，不让业务层直接感知是 GGE 还是 LOVE2D
3.  参考 gge\_engine\_root.lua 抽象一层宿主接口 HostRuntime
4.  宿主接口至少覆盖这些能力：
    createWindow
    setTitle
    setIcon
    setVsync
    beginFrame
    clearFrame
    endFrame
    setExitHandler
    getMousePosition
    isMouseReleased
    toggleFullscreen
    quit
5.  现有 Main.lua 里还是继续调用“引擎(...)”，但内部改为选择后端
6.  先保留 GGE runtime 为 legacy backend，再新增 LOVE runtime
7.  这一阶段是后续所有阶段的前置阻塞项

**为什么先做这一步**
当前 Main.lua 在很早就调用了“引擎(标题, 800, 600, 60, true)”，而 gge\_engine\_root.lua 又把窗口、消息循环、资源接口都绑死在 **ggebase** 上。不先拆这层，后面所有资源和绘制改造都会互相打架。

**Phase 2：脚本加载与编码兼容抽离**

1.  把 Main/main.lua 中这些职责独立出来：
    package.path / package.cpath 初始化
    自定义模块搜索器
    utf8/ansi 路径兼容
    缺失全局回调
    探针日志写入
2.  建立 ScriptLoader 抽象，至少包含：
    readText
    loadChunk
    resolveModule
    normalizePath
3.  现有 \_\_gge.loadscript、\_\_gge.utf8toansi、\_\_gge.ansitoutf8 如果 LOVE 模式下不可用，要准备纯 Lua 替代策略
4.  保证 LOVE 模式下依然能加载当前中文路径、别名模块和兼容脚本
5.  这一步的目标不是改编码体系，而是避免 LOVE2D 接入后脚本系统先崩掉

**Phase 3：资源访问层重构**

1.  当前 script/resources/gge\_resource\_class.lua 直接依赖 \_GGE\:Resource\_AttachPack、Resource\_AddPath、Resource\_Load
2.  需要把它改造成统一资源接口 ResourceProvider
3.  接口至少包括：
    attachPack
    removePack
    addPath
    exists
    getSize
    loadBytes
    loadInto
    loadTexture
    loadAnimation
    loadAudio
    loadText
4.  保留两种后端：
    GgeResourceProvider：继续走旧 \_GGE 资源接口
    LuaWdfResourceProvider：基于 script/resources/WDF.lua 直接读包
5.  WDF 纯 Lua 解析器已存在，可直接复用
6.  先打通“取字节流”，再做“把字节流解码成纹理/音频/动画对象”
7.  不要让业务层继续直接穿透到底层 Resource\_Load

**代码层重点**

1.  script/resources/WDF.lua 已经能读 Header、索引表、偏移和资源块，可作为 LOVE 模式主读取器
2.  script/resources/file\_class.lua 是 WDF 读取依赖，属于必须保留的底层类
3.  script/resources/gge\_resource\_class.lua 应从“直接调 GGE”改成“调 provider”

**Phase 4：纹理层适配**

1.  当前 script/resources/gge\_texture\_class.lua 直接使用 **ggetexture**
2.  这里要新建 LoveTexture 兼容实现，接口尽量保持不变
3.  需要支持的能力：
    从文件加载
    从内存加载
    判定可用
    锁定/解锁像素
    复制
    局部复制
    灰度
    置像素/取像素
    创建空白纹理
    创建渲染目标
    取宽高
    保存到文件
    释放
4.  GGE 的渲染目标纹理要映射到 LOVE2D 的 Canvas
5.  像素读写要映射到 LOVE2D 的 ImageData
6.  引用计数只能做 Lua 层软管理，不可能完全照搬 GGE 对象模型
7.  如果 WDF 中有 LOVE2D 不能直接识别的图片格式，短期保留 GGE 解码 fallback

**这一层的风险**

1.  地图缓存、离屏渲染、局部裁切都可能依赖渲染目标纹理
2.  这些能力一旦行为不一致，场景、特效、UI 会一起出问题
3.  所以这一层必须单独做验证，不要和业务联调混在一起

**Phase 5：精灵与动画层适配**

1.  当前 script/resources/gge\_sprite\_class.lua 暴露了大量高频接口：
    显示
    置拉伸
    置顶点
    置纹理
    置区域
    置过滤
    置颜色
    置Z轴
    置混合
    置中心
    置翻转
2.  现有业务代码大量直接调用“:显示(x, y)”，所以 LoveSprite 必须兼容这个接口
3.  推荐第一阶段先做立即绘制兼容，不要一开始就做复杂批渲染
4.  动画层要拆成两部分：
    动画状态推进
    当前帧绘制
5.  gge\_animation\_class.lua 只是入口转发，真实实现要继续向下追，但迁移思路已经明确：
    动画类不再直接持有 GGE Render 依赖
    只负责方向、帧索引、时间推进、当前帧纹理信息
6.  GGE 的颜色、混合、裁剪区域、热点中心，要整理成一份 LOVE 映射表

**业务试点顺序**

1.  先拿一个地图对象做精灵试点
2.  再拿一个角色或 NPC 动画做试点
3.  再拿一个公告或 UI 小图元做试点

**Phase 6：文字与富文本渲染**

1.  gge\_text\_class.lua 只是转发，真正渲染在底层黑盒里
2.  不适合继续兼容黑盒，要定义 TextRenderer 抽象
3.  至少支持：
    createFont
    measure
    draw
    setColor
    setShadow
    setOutline
    setScale
4.  必须先审计项目现有文字需求：
    中文字体
    自动换行
    富文本颜色标签
    描边
    对齐
    宽度裁剪
    鼠标命中
5.  富文本逻辑尽量保留旧解析规则，只替换底层测量和绘制后端
6.  验证覆盖：
    提示文本
    公告文本
    窗口标题
    按钮文字

**Phase 7：音频适配**

1.  gge\_audio\_class.lua 顶层仍是转发，后面接 FMOD
2.  LOVE2D 模式下不需要沿用 GGE 的播放后端，但资源路径必须兼容
3.  音频层拆为：
    ResourceProvider 负责给出音频字节或定位
    AudioProvider 负责播放控制
4.  至少提供：
    load
    play
    pause
    stop
    setVolume
    setPitch
    isPlaying
    release
5.  视频或复杂流媒体先不作为第一里程碑阻塞项

**Phase 8：输入与窗口事件**

1.  当前 gge\_engine\_root.lua 通过消息循环处理：
    鼠标
    键盘
    文本输入
    焦点
    退出
2.  LOVE2D 模式下要映射到：
    love.keypressed
    love.keyreleased
    love.textinput
    love.mousepressed
    love.mousereleased
    love.mousemoved
    love.wheelmoved
    love.focus
    love.quit
3.  建立 InputAdapter，对旧业务继续暴露熟悉语义
4.  至少兼容 Main.lua 已经用到的这些行为：
    鼠标坐标
    鼠标弹起检测
    退出函数
    焦点处理
5.  中文输入法、候选字、ALT 等特殊消息要单独列兼容清单，不要假设 LOVE2D 天然等价

**Phase 9：GUI 系统迁移**

1.  Core/Game/gui/manager.lua 直接包装 **ggeguimanager**，这是最深的耦合点
2.  不建议第一步就全量重写 UI
3.  推荐先定义兼容接口，再逐控件替换
4.  GuiManager 至少要覆盖：
    setRootWindow
    getRootWindow
    setFocusControl
    getFocusControl
    setTooltipControl
    setTooltipDelay
    addModalWindow
    removeModalWindow
    update
    draw
5.  第一批控件只做最小集合：
    窗口
    按钮
    标签
    输入框
    列表
    提示框
6.  第一轮验收只要求“能开、能点、能关闭、焦点正确”，先不追求全部视觉一致

**为什么 GUI 要后置**
因为 GUI 依赖纹理、文字、输入、层级和焦点系统。它不是第一步应该碰的地方，但它一定是主线里最耗时的模块，必须在计划里单独立项，不能被忽略。

**Phase 10：业务场景分域接入**

1.  当前最关键的业务接入点是 script/global/main\_controller.lua
2.  推荐顺序：
    启动界面/登录
    主场景底图
    角色/NPC 显示
    公告/提示层
    常用窗口
    地图交互
    战斗场景
    特效与粒子
3.  每个业务域都按同一套路执行：
    梳理入口模块
    替换资源对象构造
    替换显示调用
    接上输入
    做最小回归
    记录未支持点
4.  场景接入时优先修“根因调用点”，不要在每个业务文件里写特判

**Phase 11：退出流程与单机存档回归**

1.  Main.lua 已经有较完整的退出保存逻辑
2.  迁移后必须重点验证：
    退出窗口打开
    退出回调顺序
    单机保存退出位置
    sqlite 仓库写入
    text 仓库写入
    再次启动能读回
3.  数据路径重点看：
    data/single\_player.sqlite3
4.  这一步不要改存档格式，优先保持现状兼容

**Phase 12：测试、性能与交付**

1.  按需求文档，测试和验证不能留到最后临时补
2.  至少要覆盖这些验收项：
    程序可启动
    主窗口创建成功
    WDF 包可挂载
    至少一种图片可显示
    至少一种动画可显示
    中文文字可显示
    鼠标和键盘可交互
    主场景可进入
    至少一个窗口可打开
    退出后单机位置可保存
3.  性能层至少记录：
    draw 调用次数
    纹理创建峰值
    Canvas 使用情况
    字体缓存命中情况
4.  更新 README.md，补充：
    LOVE2D 运行方式
    legacy GGE 运行方式
    已支持能力
    未支持能力
    已知风险
    验证结果
5.  若阶段执行时发现某一模块仍需保留 GGE fallback，必须在 README 和阶段记录里显式写清楚

**关键依赖关系**

1.  Phase 1 是总前置
2.  Phase 2 可以和 Phase 1 后半段交叉，但不能晚于 LOVE runtime 接入
3.  Phase 3 是 Phase 4 到 Phase 7 的基础
4.  Phase 4 和 Phase 5 决定渲染主线是否跑通
5.  Phase 6、Phase 7 可并行
6.  Phase 8、Phase 9 是主场景可用性的关键补全
7.  Phase 10 以后才进入真正业务接入
8.  Phase 11、Phase 12 是交付闭环，不能省略

**重点修改文件**

1.  docs/需求文档forAI.md
    需求源，约束了目标与交付方式
2.  Main/main.lua
    启动链、脚本加载、兼容入口
3.  Main.lua
    顶层业务入口、渲染函数、退出流程
4.  engine.lua
    适合作为统一后端选择入口
5.  gge\_engine\_root.lua
    当前窗口、主循环、输入、资源接口核心封装
6.  script/resources/gge\_resource\_class.lua
    当前资源统一入口，必须改造成 provider 模式
7.  script/resources/WDF.lua
    可直接复用的纯 Lua WDF 解析器
8.  script/resources/gge\_texture\_class.lua
    纹理适配核心
9.  script/resources/gge\_sprite\_class.lua
    精灵适配核心
10. gge\_animation\_class.lua
    动画入口转发点
11. gge\_text\_class.lua
    文字入口转发点
12. gge\_audio\_class.lua
    音频入口转发点
13. Core/Game/gui/manager.lua
    GUI 阻塞点
14. script/global/main\_controller.lua
    主场景接入优先级最高
15. README.md
    需要阶段性持续更新

**建议的第一个里程碑**

1.  不碰 GUI
2.  先跑通 LOVE2D 模式启动
3.  先接入 WDF 读取
4.  先显示一张纹理
5.  先显示一个精灵
6.  先显示一段中文文字
7.  先响应鼠标点击
8.  先验证退出不崩

这是最合理的第一阶段切入点。只要这个里程碑跑通，后面地图、战斗、UI 才是可控拆分，而不是盲改。

**范围边界**

1.  包含：
    启动链
    资源访问层
    渲染层
    输入层
    音频层
    GUI 兼容层
    主场景接入
    单机存档回归
    README 与验证记录
2.  不包含：
    服务端恢复
    与 LOVE2D 渲染迁移无关的全仓重命名
    无关业务重写
    网络协议重做

如果你要，我下一轮可以继续把这份计划细化成“第一里程碑执行清单”，直接细到每个文件准备新增哪些类、保留哪些旧接口、每一步先改哪几行入口。

***

## 第一里程碑

我已经把总计划继续细化成“第一里程碑逐文件执行单”，并同步进会话计划。

第一里程碑的目标不是直接跑完整游戏，而是先把这条最短闭环跑通：

1.  LOVE2D 能启动项目
2.  脚本加载与编码兼容不崩
3.  能清屏、画图、画字
4.  旧式 引擎 查询接口能继续工作一部分
5.  能读到 WDF 资源
6.  退出链路还能触发

这一步一旦跑通，后面地图、角色、战斗、GUI 才有稳定地基。

## 第一里程碑执行顺序

1.  先拆启动链
    目标：把当前 Main/main.lua 中“脚本环境初始化”和“宿主引擎初始化”拆开。
    产出：
    新增 LOVE 入口
    新增 bootstrap 模块
    新增 LOVE runtime 模块

2.  再做最小引擎兼容层
    目标：让 Main.lua 和启动页相关脚本继续通过“引擎.XXX”访问最常用能力。
    第一批必须兼容的方法：
    创建
    关闭
    置标题
    置图标
    垂直同步
    渲染开始
    渲染清除
    渲染结束
    置退出函数
    取鼠标坐标
    鼠标按下
    鼠标按住
    鼠标弹起
    按键按下
    按键按住
    按键弹起
    取帧时间
    置宽高

3.  再做输入缓存层
    目标：把 LOVE2D 回调转换成旧业务查询式输入接口。
    这里是刚需，因为我已经确认项目里大量逻辑不是事件驱动，而是轮询式调用：
    引擎.鼠标弹起
    引擎.鼠标按住
    引擎.按键弹起
    引擎.取鼠标滚轮

4.  再做最小资源接口
    目标：先不全量替换业务层，只先保证能从磁盘和 WDF 取到字节。
    先实现：
    addPath
    exists
    getSize
    loadBytes
    attachPack

5.  再做三类基础渲染对象
    先做 LoveTexture
    再做 LoveSprite
    再做 LoveText
    不要一开始碰完整 GUI 和完整主场景

6.  最后接一个冒烟场景
    目标：不用完整 tp 主场景，单独验证 LOVE 启动链、纹理、文字、输入和退出
    通过后再试着接 Main.lua 的最小路径

## 逐文件落点

### 启动链

1.  Main/main.lua
    保留 legacy 入口
    抽出 bootstrap 逻辑
    不再让 LOVE 模式直接依赖这里的目录切换写法

2.  engine.lua
    从单纯转发改成后端选择入口
    对外仍保持“引擎(...)”语义不变
    内部选择 GGE backend 或 LOVE backend

3.  gge\_engine\_root.lua
    第一里程碑不建议直接硬改
    它更适合被当作 legacy backend 保留
    主要作用是给 LOVE runtime 设计 HostRuntime 接口提供对照

### 脚本环境与兼容层

1.  建议新增 script/bootstrap/bootstrap.lua
    从 Main/main.lua 抽出这些职责：
    package.path
    package.cpath
    自定义脚本搜索器
    utf8/ansi 兼容
    全局缺失回调
    探针日志

2.  建议新增 script/runtime/love\_runtime.lua
    职责：
    挂接 love.load
    挂接 love.update
    挂接 love.draw
    挂接 love.quit
    提供 beginFrame、clearFrame、endFrame 等兼容能力

3.  建议新增 script/runtime/engine\_compat.lua
    职责：
    对旧的 引擎.XXX 查询式调用做最小兼容
    未实现接口统一报警，不允许静默失败

4.  建议新增 script/runtime/input\_adapter.lua
    职责：
    存储本帧/上一帧键鼠状态
    对外提供按下、按住、弹起语义
    吞掉 LOVE 事件差异

### 资源层

1.  script/resources/WDF.lua
    直接复用
    它已经能读 Header、索引和资源块
    第一里程碑不该重写它

2.  script/resources/gge\_resource\_class.lua
    第一阶段只做薄兼容
    不建议一上来大改全部调用方

3.  script/resources/resource\_class.lua
    这是资源缓存层的衔接点
    后续可以把 provider 挂到这里

4.  建议新增 script/resources/resource\_provider.lua
    定义统一资源接口

5.  建议新增 script/resources/wdf\_provider.lua
    用纯 Lua WDF 读取后端接 ResourceProvider

6.  建议新增 script/resources/path\_resolver.lua
    统一处理 image、wdf、程序目录相对路径、绝对路径

### 渲染对象

1.  建议新增 script/resources/love\_texture\_class.lua
    第一批只覆盖：
    初始化
    是否可用
    取宽度
    取高度
    取像素
    空白纹理
    渲染目标
    保存到文件
    释放

2.  script/resources/gge\_texture\_class.lua
    暂时作为旧实现保留
    后续再考虑切换 require 路径或加 backend selector

3.  建议新增 script/resources/love\_sprite\_class.lua
    第一批只覆盖：
    初始化
    置纹理
    置区域
    置颜色
    置中心
    置翻转
    显示
    取纹理
    取宽高

4.  script/resources/gge\_sprite\_class.lua
    作为旧实现基准参考
    当前大量业务依赖 :显示(x, y)
    所以 LoveSprite 接口必须尽量贴近它

5.  建议新增 script/resources/love\_text\_class.lua
    这里必须优先兼容 Core/Game/gge\_text\_class.lua 的高频接口：
    初始化
    显示
    置颜色
    置行宽
    置字间距
    置行间距
    置限制字数
    置样式
    置阴影颜色
    置描边颜色
    取宽高
    取宽度
    取高度

6.  Core/Game/gge\_text\_class.lua
    是文字兼容实现的直接参考
    尤其要注意：
    主场景初始化会一次性创建很多字体
    所以 LOVE 版本必须做字体缓存，否则启动阶段就会浪费大量资源

### 验证入口

1.  建议新增 script/test/smoke\_scene.lua
    第一里程碑不要直接拿完整业务主场景做第一验证
    先做一个最小冒烟场景，验证：
    清屏
    图片显示
    精灵显示
    中文文字
    鼠标点击
    退出链

## 为什么第一里程碑不能直接接完整主场景

我读完 script/global/main\_controller.lua 后，结论很明确：

1.  它初始化非常重
2.  一进来就会加载大量字体
3.  一进来就会创建大量资源对象
4.  一进来就会碰 UI、自适应、按钮、富文本、战斗文字、地图资源
5.  如果直接拿它做第一验证，问题会全部叠在一起，定位成本过高

所以第一里程碑应该分两段：

1.  先跑 smoke\_scene
2.  smoke\_scene 稳定后，再尝试接 Main.lua 的最小路径

这是控制风险，不是偷工。

## 第一里程碑的关键接口清单

### 引擎兼容层最小接口

1.  创建
2.  关闭
3.  置标题
4.  置图标
5.  垂直同步
6.  渲染开始
7.  渲染清除
8.  渲染结束
9.  置退出函数
10. 取鼠标坐标
11. 鼠标按下
12. 鼠标按住
13. 鼠标弹起
14. 按键按下
15. 按键按住
16. 按键弹起
17. 取鼠标滚轮
18. 取帧时间
19. 置宽高
20. 宽度
21. 高度
22. 宽度2
23. 高度2

### 资源层最小接口

1.  attachPack
2.  addPath
3.  exists
4.  getSize
5.  loadBytes

### 文字层最小接口

1.  创建字体
2.  显示文字
3.  取宽度
4.  取高度
5.  设置颜色
6.  设置描边
7.  设置阴影
8.  设置字间距
9.  设置行宽

## 第一里程碑验收标准

1.  能通过 LOVE2D 启动项目
2.  能创建窗口
3.  能设置标题和图标
4.  能清屏
5.  能显示至少一张磁盘图片
6.  能显示至少一张由字节构建的图片
7.  能显示至少一段中文文字
8.  能正确读取鼠标按下、按住、弹起
9.  能输出帧时间
10. 能触发退出函数链
11. README 有第一里程碑运行说明
12. 已知未实现能力有明确清单，而不是隐性缺失

## 当前已确认的高风险点

1.  引擎接口面很大
    项目里除了渲染，还大量依赖 引擎.取模型、引擎.取技能、引擎.取音效、引擎.取随机整数、引擎.按键弹起 等接口
    所以第一里程碑必须明确只覆盖“启动和最小显示”必需接口，其余先记录 stub

2.  主场景初始化过重
    script/global/main\_controller.lua 不是适合第一天就硬接的入口

3.  文字系统是刚需
    因为主场景初始化会立刻创建大量字体，如果文字兼容层不先成立，后面很多模块连初始化都过不去

4.  动画系统比表面复杂
    script/resources/animation\_resource.lua 说明项目自己的动画逻辑并不只是简单的 GGE Render，它已经包含：
    方向
    帧率
    帧缓存
    更新纹理
    当前帧推进
    所以后续第二里程碑应该优先复用这里的状态机逻辑，而不是重写整套动画行为

## 你现在可以直接拿这份清单交给执行代理

最合理的执行顺序就是：

1.  新建 LOVE 入口与 runtime
2.  抽 bootstrap
3.  做 engine\_compat 和 input\_adapter
4.  做 love\_text\_class
5.  做 love\_texture\_class
6.  做 love\_sprite\_class
7.  做 smoke\_scene
8.  再尝试接 Main.lua 最小路径

如果你要，我下一轮可以继续把这份第一里程碑再压一层，直接展开成“逐文件修改说明”，也就是每个新文件需要定义哪些函数、旧文件哪些地方只改入口不改业务。

***

## 第一里程碑目标

目标压缩成一句话：

让 LOVE2D 跑起一条最小闭环，能完成启动、清屏、显示图片、显示中文、响应鼠标、触发退出，而不是一上来就跑完整主场景或完整登录流程。

这一步的核心不是业务功能，而是宿主替换。

## 新增文件与职责

### 1. love\_main.lua

职责：
作为 LOVE2D 入口文件，接管 love.load、love.update、love.draw、love.quit 以及键鼠事件。

建议实现内容：

1.  在 love.load 中调用 bootstrap 初始化脚本环境
2.  构建 LOVE runtime
3.  初始化 engine\_compat 并挂到全局 引擎
4.  决定当前进入 smoke scene 还是 Main.lua 最小路径
5.  在 love.update 中刷新 input\_adapter 状态并驱动更新函数
6.  在 love.draw 中调用兼容的 渲染开始、渲染清除、渲染结束
7.  在 love.quit 中转发到 Main.lua 已注册的退出函数链

第一里程碑要求：
不要把复杂业务逻辑写进这个文件，只做宿主转发。

### 2. script/bootstrap/bootstrap.lua

职责：
从 Main/main.lua 抽出脚本环境初始化逻辑。

应迁移的逻辑：

1.  package.path 与 package.cpath 追加
2.  自定义脚本搜索器
3.  模块别名映射
4.  脚本文本读取
5.  utf8/ansi 兼容转换
6.  缺失全局回调
7.  探针日志

建议导出函数：

1.  initEnvironment
2.  loadMainChunk
3.  installGlobalFallback
4.  readScriptText
5.  resolveModule

注意点：

1.  不要继续依赖 lfs.chdir("..") 作为 LOVE 模式的目录切换方案
2.  \_\_gge.utf8toansi 与 \_\_gge.ansitoutf8 不存在时要有降级实现
3.  模块别名逻辑原样保留，先保证脚本能加载，再谈清理

### 3. script/runtime/love\_runtime.lua

职责：
实现新的宿主接口，代替 gge\_engine\_root.lua 的窗口与渲染生命周期能力。

建议导出的方法：

1.  createWindow
2.  setTitle
3.  setIcon
4.  setVsync
5.  beginFrame
6.  clearFrame
7.  endFrame
8.  setExitHandler
9.  quit
10. resize
11. getDeltaTime

内部映射：

1.  createWindow 对应 love.window\.setMode
2.  setTitle 对应 love.window\.setTitle
3.  clearFrame 对应 love.graphics.clear
4.  beginFrame 和 endFrame 第一阶段只做轻包装，不做复杂状态机
5.  quit 对应 love.event.quit 或 love.quit 语义包装

### 4. script/runtime/engine\_compat.lua

职责：
向旧业务层继续暴露 引擎.XXX 风格接口。

第一里程碑必须支持的接口：

1.  创建
2.  关闭
3.  置标题
4.  置图标
5.  垂直同步
6.  渲染开始
7.  渲染清除
8.  渲染结束
9.  置退出函数
10. 取鼠标坐标
11. 鼠标按下
12. 鼠标按住
13. 鼠标弹起
14. 按键按下
15. 按键按住
16. 按键弹起
17. 取鼠标滚轮
18. 取帧时间
19. 置宽高
20. 宽度
21. 高度
22. 宽度2
23. 高度2
24. 是否全屏

第一里程碑必须显式降级为兼容桩的接口：

1.  载入视频
2.  播放视频
3.  停止视频
4.  显示视频\_高级

原因已经在 script/bootstrap/title.lua 里确认：
标题场景依赖视频接口，但第一里程碑不应被视频播放阻塞。

兼容策略：

1.  返回空对象或 no-op
2.  第一次调用时写探针日志
3.  不允许静默吞掉导致排查困难

### 5. script/runtime/input\_adapter.lua

职责：
把 LOVE2D 事件模型转换成项目现有的轮询式输入查询模型。

建议内部状态：

1.  currentKeys
2.  previousKeys
3.  currentMouseButtons
4.  previousMouseButtons
5.  mouseX
6.  mouseY
7.  wheelDelta
8.  textBuffer

建议导出方法：

1.  beginFrame
2.  endFrame
3.  onKeyPressed
4.  onKeyReleased
5.  onMousePressed
6.  onMouseReleased
7.  onMouseMoved
8.  onWheelMoved
9.  onTextInput
10. isKeyPressed
11. isKeyDown
12. isKeyReleased
13. isMousePressed
14. isMouseDown
15. isMouseReleased
16. getMousePosition
17. getWheelDelta
18. consumeTextInput

这一层是必须项，因为我已经确认这些调用在启动与战斗脚本里大量存在：

1.  引擎.鼠标弹起
2.  引擎.鼠标按住
3.  引擎.按键弹起
4.  引擎.取鼠标滚轮

### 6. script/resources/resource\_provider.lua

职责：
定义资源访问统一接口，不让后续业务继续直接绑死在 GGE 资源 API 上。

第一里程碑先实现最小接口：

1.  addPath
2.  exists
3.  getSize
4.  loadBytes
5.  attachPack

先不要在这一层直接做全量纹理对象构造。

### 7. script/resources/wdf\_provider.lua

职责：
复用 script/resources/WDF.lua 做纯 Lua WDF 读取。

建议方法：

1.  attachPack
2.  hasHash
3.  readByHash
4.  readOffset
5.  listPack

实现原则：

1.  先以 Hash 读取为主
2.  先保证能读出非空字节
3.  第一里程碑不强求所有 WDF 私有资源都能立刻被 LOVE 解码

### 8. script/resources/path\_resolver.lua

职责：
统一处理资源路径归一化。

要覆盖的路径类型：

1.  image/... 磁盘资源
2.  wdf/... 资源路径
3.  程序目录相对路径
4.  绝对路径
5.  当前目录下 ini、ttf、png 等文件

这是为了把路径问题与资源解码问题分离开，不要混在一起排查。

### 9. script/resources/love\_texture\_class.lua

职责：
实现 LOVE 版纹理对象。

第一里程碑必须兼容的方法：

1.  初始化
2.  是否可用
3.  取宽度
4.  取高度
5.  取像素
6.  空白纹理
7.  渲染目标
8.  保存到文件
9.  释放

建议实现：

1.  从磁盘路径加载时使用 love.graphics.newImage
2.  从字节加载时使用 love.image.newImageData 再构造 Image
3.  渲染目标用 Canvas
4.  保留宽高缓存字段，避免重复查询

第一里程碑可以先弱化的方法：

1.  锁定
2.  解锁
3.  复制区域
4.  灰度级

这些不是最短闭环阻塞项。

### 10. script/resources/love\_sprite\_class.lua

职责：
实现 LOVE 版精灵对象，兼容 script/resources/gge\_sprite\_class.lua 的高频接口。

第一里程碑必须兼容的方法：

1.  初始化
2.  置纹理
3.  置区域
4.  置颜色
5.  置中心
6.  置翻转
7.  显示
8.  取纹理
9.  取宽度
10. 取高度

建议实现方式：

1.  显示 时直接调用 love.graphics.draw
2.  置区域 使用 Quad
3.  置中心 映射到 draw 的 origin 参数
4.  置翻转 通过 sx、sy 正负值实现
5.  置颜色 通过 love.graphics.setColor 包装

第一里程碑不要实现的复杂能力：

1.  四顶点拉伸变形
2.  高级包围盒
3.  全量 Z 轴排序
4.  批渲染系统

### 11. script/resources/love\_text\_class.lua

职责：
实现 LOVE 版字体与文字对象，兼容 Core/Game/gge\_text\_class.lua。

第一里程碑必须精准兼容的方法：

1.  初始化
2.  显示
3.  置颜色
4.  置描边颜色
5.  置字间距
6.  取宽高
7.  取宽度
8.  取高度

应同时提供基础实现的方法：

1.  置行宽
2.  置行间距
3.  置限制字数
4.  置样式
5.  置阴影颜色

关键实现要求：

1.  字体缓存必须做
2.  缓存键至少包含 字体路径、字号、粗体、描边、抗锯齿
3.  中文 UTF-8 显示必须正确
4.  宽度测量必须稳定

原因很明确：
script/global/main\_controller.lua 初始化阶段会创建大量字体对象，如果这里不做缓存，第一里程碑就会在初始化成本和行为一致性上失控。

### 12. script/test/smoke\_scene.lua

职责：
作为第一里程碑验证场景，不走完整业务链。

必须验证的内容：

1.  清屏
2.  显示一张磁盘图片
3.  显示一张由字节构造的图片
4.  显示一段中文
5.  显示当前鼠标坐标
6.  鼠标点击改变颜色或状态
7.  按 Esc 或关闭窗口触发退出链

这个文件的价值非常高，因为它把“宿主问题”和“业务问题”彻底分离。

## 现有文件的最小修改策略

### engine.lua

当前状态很简单，只是转发。

第一里程碑修改建议：

1.  保留对外入口名字不变
2.  内部增加 backend 选择逻辑
3.  默认可先硬编码切到 LOVE backend
4.  后续再扩成配置驱动

不要做的事：

1.  不要把整个 LOVE runtime 逻辑直接塞进这个文件
2.  不要在这里实现输入状态机或资源加载

### Main/main.lua

第一里程碑修改建议：

1.  只保留 legacy 路径职责
2.  把通用 bootstrap 逻辑迁出去
3.  让 LOVE 模式不再依赖这里的启动路径细节

要迁出的内容：

1.  package.path 设置
2.  package.cpath 设置
3.  模块搜索器
4.  编码兼容函数
5.  缺失全局回调
6.  主入口加载函数

### Main.lua

第一里程碑不要重写业务逻辑。

最小修改建议：

1.  保留现有 引擎(...) 调用形式
2.  允许在 LOVE 模式下挂一个阶段性开关
3.  在开关开启时，不立即进入完整主场景初始化
4.  可以改为先进入 smoke scene 或最小场景

原因：
Main.lua 后面会连带拉起主控、战斗、公告、退出流程。如果直接全放开，定位难度太高。

### script/bootstrap/title.lua

这是第一里程碑必须明确降级的文件。

已确认依赖：

1.  引擎.载入视频
2.  引擎.播放视频
3.  引擎.显示视频\_高级
4.  引擎.鼠标按住
5.  引擎.鼠标弹起

第一里程碑修改建议：

1.  LOVE 模式下视频接口不做真实播放
2.  直接显示静态背景 self.背景
3.  保留按钮更新和点击逻辑
4.  视频接口走 stub，不要让标题场景因为视频不可用而崩溃

### script/bootstrap/login.lua

这个文件不应纳入第一里程碑强制验收。

原因已经明确：

1.  它依赖 ggeui/loader\_class 输入框系统
2.  依赖焦点切换
3.  依赖文本输入控件
4.  依赖配置读写
5.  依赖按钮类与账号下拉逻辑

第一里程碑建议：

1.  不把 login 场景作为 LOVE 最小闭环必过项
2.  可以在 LOVE 模式下先跳过登录流程
3.  等第二里程碑再接输入框系统和 GUI 层

### script/bootstrap/notice.lua

这个文件属于“文字扩展验证”，不是第一批阻塞项。

原因：

1.  它依赖富文本
2.  依赖滚轮
3.  依赖文字布局和滚动
4.  依赖表情动画元素插入

第一里程碑建议：

1.  不阻塞基础文字系统落地
2.  等 LoveText 稳定后再拿它做扩展验证

### script/global/main\_controller.lua

这个文件第一里程碑只能当压力测试对象，不能当首批验收入口。

我补读之后，结论很明确：

1.  初始化过重
2.  一进来就创建大量字体
3.  一进来就加载大量资源
4.  一进来就依赖按钮、自适应、富文本、宠物、队伍、战斗文字等对象

第一里程碑建议：

1.  不以“完整 main\_controller 初始化成功”为交付门槛
2.  只要求 LoveText 能支撑其字体表初始化
3.  或在 LOVE 模式下给 main\_controller 增加临时短路开关，跳过重型初始化段

### Core/Game/gge\_text\_class.lua

这是 LoveText 的直接接口模板。

必须优先对齐的行为：

1.  显示
2.  置颜色
3.  置描边颜色
4.  置字间距
5.  取宽度
6.  取高度

这是第一里程碑最关键的兼容模板之一。

### script/resources/WDF.lua

第一里程碑直接复用，不改逻辑。

只需要在新 provider 里包装它，不要重写它。

### script/resources/animation\_resource.lua

第一里程碑不要改它。

我已经确认这个文件本身就有较完整的动画状态机：

1.  方向
2.  帧数
3.  当前帧
4.  帧率
5.  更新纹理
6.  显示
7.  换帧更新

这意味着第二里程碑最合理的方式不是重写动画逻辑，而是让它底下用 LOVE 纹理和 LOVE 精灵继续跑。

## 第一里程碑明确不做的内容

这部分一定要明确，否则执行时范围会膨胀。

1.  不实现真实视频播放
2.  不实现 ggeui 输入框系统
3.  不实现完整登录、注册、建角流程
4.  不实现完整 GUI manager/control 体系
5.  不实现完整富文本公告系统
6.  不实现完整主场景
7.  不实现完整地图
8.  不实现完整战斗
9.  不实现全部 引擎.取模型、引擎.取技能、引擎.取音效 等高层资源工厂

## 推荐交接给执行代理的实际顺序

1.  先建 love\_main.lua
2.  再建 script/bootstrap/bootstrap.lua
3.  再建 script/runtime/love\_runtime.lua
4.  再建 script/runtime/input\_adapter.lua
5.  再建 script/runtime/engine\_compat.lua
6.  再建 script/resources/love\_text\_class.lua
7.  再建 script/resources/love\_texture\_class.lua
8.  再建 script/resources/love\_sprite\_class.lua
9.  再建 script/resources/resource\_provider.lua
10. 再建 script/resources/wdf\_provider.lua
11. 再建 script/resources/path\_resolver.lua
12. 再建 script/test/smoke\_scene.lua
13. 最后才尝试接 Main.lua 的最小路径

## 第一里程碑验收口径

只要满足下面这些，就算第一里程碑完成：

1.  LOVE2D 能启动工程
2.  能看到窗口
3.  能设置标题
4.  能清屏
5.  能显示图片
6.  能显示中文
7.  能响应鼠标按下、按住、弹起
8.  能读到 WDF 字节
9.  退出时能走到退出函数链
10. README 有第一里程碑说明和已知缺口说明

我已经把这些补充同步进本次会话计划。下一步如果你继续要，我可以把这份逐文件说明再压成“执行任务单格式”，也就是：

1.  每个新文件的函数签名清单
2.  每个旧文件建议改动点
3.  每一步执行后的验证动作

这样就能直接给实现代理按单落地。

***

## 执行任务单

## A 组：宿主入口与运行时骨架

### 任务 A1

文件：计划新增 love\_main.lua

职责：
作为 LOVE2D 入口，承接所有 love 回调。

必须实现的函数：

1.  love.load
2.  love.update
3.  love.draw
4.  love.quit
5.  love.keypressed
6.  love.keyreleased
7.  love.mousepressed
8.  love.mousereleased
9.  love.mousemoved
10. love.wheelmoved
11. love.textinput

实现要求：

1.  love.load 中初始化 bootstrap、input\_adapter、engine\_compat
2.  决定进入 smoke scene 还是 Main.lua 最小路径
3.  love.update 中刷新输入状态并驱动更新
4.  love.draw 中调用统一渲染入口
5.  love.quit 中转发退出函数链

验收：

1.  LOVE2D 可创建窗口
2.  进入首帧 draw
3.  不依赖 GGE 主循环即可运行

### 任务 A2

文件：计划新增 script/runtime/love\_runtime.lua

职责：
提供 LOVE 版宿主能力，替代 gge\_engine\_root.lua 的窗口与帧封装。

必须实现的函数：

1.  createWindow
2.  setTitle
3.  setIcon
4.  setVsync
5.  beginFrame
6.  clearFrame
7.  endFrame
8.  setExitHandler
9.  getDeltaTime
10. quit
11. resize

实现要求：

1.  createWindow 映射到 love.window\.setMode
2.  setTitle 映射到 love.window\.setTitle
3.  clearFrame 映射到 love.graphics.clear
4.  beginFrame 和 endFrame 第一阶段只做轻包装
5.  quit 能触发退出回调

验收：

1.  engine\_compat 能通过本模块完成窗口创建
2.  标题、清屏、退出可正常工作

### 任务 A3

文件：engine.lua

改动目标：
从纯转发改为后端选择入口。

改动内容：

1.  保持外部调用语义不变
2.  内部支持选择 GGE backend 或 LOVE backend
3.  第一阶段可先硬编码走 LOVE backend

验收：

1.  Main.lua 中调用 引擎(...) 时能拿到 LOVE 兼容对象
2.  legacy 路径仍可保留备用

## B 组：脚本环境与全局兼容

### 任务 B1

文件：计划新增 script/bootstrap/bootstrap.lua

职责：
从 Main/main.lua 抽离脚本环境初始化逻辑。

必须实现的函数：

1.  initEnvironment
2.  installSearchers
3.  installGlobalFallback
4.  readScriptText
5.  loadScriptChunk
6.  loadMainChunk

迁移来源：

1.  package.path 设置
2.  package.cpath 设置
3.  自定义脚本搜索器
4.  编码兼容函数
5.  探针日志
6.  缺失全局回调

实现要求：

1.  LOVE 模式不依赖 lfs.chdir
2.  \_\_gge.utf8toansi 和 \_\_gge.ansitoutf8 缺失时有降级实现
3.  模块别名映射先完整保留

验收：

1.  能在 LOVE 模式加载 smoke scene
2.  能在 LOVE 模式加载 Main.lua
3.  不因编码兼容缺失而崩溃

### 任务 B2

文件：Main/main.lua

改动目标：
保留 legacy 入口，但把通用初始化改为调用 bootstrap。

改动内容：

1.  legacy 路径只做引导
2.  共享 bootstrap 初始化逻辑
3.  不复制新的环境初始化代码

验收：

1.  legacy 模式仍可运行
2.  LOVE 模式可复用同一套脚本初始化逻辑

## C 组：输入兼容层

### 任务 C1

文件：计划新增 script/runtime/input\_adapter.lua

职责：
将 LOVE 事件回调转换成项目现有的轮询式输入接口。

必须实现的函数：

1.  beginFrame
2.  endFrame
3.  onKeyPressed
4.  onKeyReleased
5.  onMousePressed
6.  onMouseReleased
7.  onMouseMoved
8.  onWheelMoved
9.  onTextInput
10. isKeyPressed
11. isKeyDown
12. isKeyReleased
13. isMousePressed
14. isMouseDown
15. isMouseReleased
16. getMousePosition
17. getWheelDelta
18. consumeTextBuffer

必须维护的状态：

1.  currentKeys
2.  previousKeys
3.  currentMouseButtons
4.  previousMouseButtons
5.  mouseX
6.  mouseY
7.  wheelDelta
8.  textBuffer

验收：

1.  鼠标按下语义正确
2.  鼠标按住语义正确
3.  鼠标弹起语义正确
4.  按键按下、按住、弹起语义正确
5.  滚轮数值每帧可读取

### 任务 C2

文件：计划新增 script/runtime/engine\_compat.lua

职责：
向旧业务暴露 引擎.XXX 接口。

必须实现的字段：

1.  宽度
2.  高度
3.  宽度2
4.  高度2
5.  是否全屏
6.  场景

必须实现的函数：

1.  创建
2.  关闭
3.  置标题
4.  置图标
5.  垂直同步
6.  渲染开始
7.  渲染清除
8.  渲染结束
9.  置退出函数
10. 取鼠标坐标
11. 鼠标按下
12. 鼠标按住
13. 鼠标弹起
14. 按键按下
15. 按键按住
16. 按键弹起
17. 取鼠标滚轮
18. 取帧时间
19. 置宽高

必须提供 stub 的函数：

1.  载入视频
2.  播放视频
3.  停止视频
4.  显示视频\_高级

实现要求：

1.  stub 不是空吞掉，要写一次探针
2.  第一阶段视频接口只保证不崩
3.  title 场景允许降级为静态背景

验收：

1.  script/bootstrap/title.lua 不因视频接口缺失崩溃
2.  smoke scene 的输入显示可运行

## D 组：资源读取最小闭环

### 任务 D1

文件：计划新增 script/resources/path\_resolver.lua

职责：
统一解析资源路径。

必须实现的函数：

1.  resolvePath
2.  isAbsolute
3.  normalizeSeparators
4.  join

验收：

1.  image 路径可解析
2.  字体路径可解析
3.  相对路径和绝对路径可统一处理

### 任务 D2

文件：计划新增 script/resources/resource\_provider.lua

职责：
定义统一资源接口。

第一阶段必须实现：

1.  addPath
2.  exists
3.  getSize
4.  loadBytes
5.  attachPack

实现要求：

1.  先定义稳定接口
2.  先支持磁盘资源与 WDF provider 挂接
3.  不在这层直接耦合 LOVE 图像对象

验收：

1.  磁盘资源可读
2.  provider 路径表生效

### 任务 D3

文件：计划新增 script/resources/wdf\_provider.lua

职责：
基于 script/resources/WDF.lua 提供纯 Lua WDF 读取能力。

必须实现的函数：

1.  attachPack
2.  readByHash
3.  readOffset
4.  has

实现要求：

1.  优先支持 Hash 读取
2.  返回非空字节流
3.  先不要求 LOVE 必然能直接解码所有 WDF 资源

验收：

1.  至少一个已知 WDF 资源块可被成功读出
2.  数据长度非零

### 任务 D4

文件：script/resources/gge\_resource\_class.lua

改动目标：
只做轻量兼容准备，不大改业务调用方。

改动内容：

1.  保留原接口名
2.  允许后续注入 provider 或 backend selector
3.  不在第一里程碑做全仓替换

验收：

1.  未来可挂接 love\_texture\_class 或 love\_sprite\_class
2.  当前 require 路径不被破坏

## E 组：基础渲染对象

### 任务 E1

文件：计划新增 script/resources/love\_texture\_class.lua

职责：
实现 LOVE 版纹理对象。

第一阶段必须实现的函数：

1.  初始化
2.  是否可用
3.  取宽度
4.  取高度
5.  取像素
6.  空白纹理
7.  渲染目标
8.  保存到文件
9.  释放

建议补充但可弱化的函数：

1.  锁定
2.  解锁
3.  复制
4.  复制区域
5.  灰度级

实现要求：

1.  磁盘路径和内存字节都能创建纹理
2.  渲染目标用 Canvas
3.  宽高缓存明确

验收：

1.  磁盘图片可被加载并显示
2.  内存字节图片可被加载并显示

### 任务 E2

文件：计划新增 script/resources/love\_sprite\_class.lua

职责：
实现 LOVE 版精灵对象。

第一阶段必须实现的函数：

1.  初始化
2.  置纹理
3.  置区域
4.  置颜色
5.  置中心
6.  置翻转
7.  显示
8.  取纹理
9.  取宽度
10. 取高度

可保留空壳的函数：

1.  置拉伸
2.  置顶点
3.  置混合
4.  取包围盒

实现要求：

1.  显示 直接调用 love.graphics.draw
2.  置区域 通过 Quad 实现
3.  置中心 映射 origin
4.  翻转 通过正负缩放实现

验收：

1.  裁剪显示正确
2.  翻转显示正确
3.  颜色变化正确

### 任务 E3

文件：计划新增 script/resources/love\_text\_class.lua

职责：
实现 LOVE 版字体与文字对象。

必须优先兼容的接口模板来源：
Core/Game/gge\_text\_class.lua

第一阶段必须实现的函数：

1.  初始化
2.  显示
3.  置颜色
4.  置行宽
5.  置字间距
6.  置行间距
7.  置限制字数
8.  置样式
9.  置阴影颜色
10. 置描边颜色
11. 取宽高
12. 取宽度
13. 取高度

必须实现的内部机制：

1.  字体缓存
2.  UTF-8 中文支持
3.  基础描边模拟
4.  基础阴影模拟

实现要求：

1.  字体缓存键至少包含 路径、字号、粗体、描边、抗锯齿
2.  宽高测量稳定
3.  先满足 script/global/main\_controller.lua 中字体表初始化承接需求

验收：

1.  中文文本可绘制
2.  文字宽度和高度计算可靠
3.  多个字体对象创建不会明显重复加载

## F 组：验证场景与最小业务接入

### 任务 F1

文件：计划新增 script/test/smoke\_scene.lua

职责：
作为第一里程碑最小闭环验证场景。

建议实现的函数：

1.  load
2.  update
3.  draw
4.  onQuit

场景内容：

1.  固定背景清屏
2.  显示一张磁盘图片
3.  显示一张字节构造图片
4.  显示一段中文
5.  显示鼠标坐标
6.  点击后切换颜色或提示文本

验收：

1.  不依赖 GUI
2.  不依赖视频
3.  不依赖主场景
4.  能完整验证最小显示与输入链

### 任务 F2

文件：Main.lua

改动目标：
在 LOVE 模式下允许最小路径启动，而不是立即进入完整 tp 初始化。

改动内容：

1.  新增阶段性模式开关
2.  LOVE 模式下优先可切到 smoke scene
3.  不让 login 或 main\_controller 阻塞第一里程碑

验收：

1.  Main.lua 在 LOVE 模式下可进入受控最小路径
2.  不因为完整业务初始化失败而中断第一里程碑

### 任务 F3

文件：script/bootstrap/title.lua

改动目标：
LOVE 模式下允许视频能力降级。

改动内容：

1.  载入视频、播放视频、显示视频\_高级 全部可为空实现
2.  保留静态背景显示
3.  保留按钮交互逻辑

验收：

1.  标题场景不因视频缺失崩溃
2.  鼠标按钮交互仍可工作

## G 组：第一阶段暂缓内容

这些内容要明确写入执行说明，防止实现代理顺手扩范围。

### 暂缓 G1

文件：script/bootstrap/login.lua

暂缓原因：

1.  依赖 ggeui 输入框系统
2.  依赖焦点切换
3.  依赖文本输入控件
4.  依赖配置读写与下拉账号逻辑

结论：
第一里程碑不以登录流程打通为目标。

### 暂缓 G2

文件：script/bootstrap/register.lua

暂缓原因：

1.  同样依赖输入框系统
2.  焦点与文本输入复杂
3.  不属于最小显示链闭环

### 暂缓 G3

文件：script/bootstrap/create.lua

暂缓原因：

1.  依赖视频
2.  依赖输入框
3.  依赖人物与模型工厂
4.  业务链过重

### 暂缓 G4

文件：script/bootstrap/notice.lua

暂缓原因：

1.  依赖富文本
2.  依赖滚轮
3.  依赖文字布局和滚动
4.  依赖表情动画元素

### 暂缓 G5

文件：script/global/main\_controller.lua

暂缓原因：

1.  初始化非常重
2.  字体、资源、UI、地图、战斗、按钮、富文本都同时启动
3.  不适合做第一里程碑首批验收入口

第一阶段只要求：

1.  LoveText 能支撑其字体表初始化需求
2.  或通过特性开关跳过重型初始化段

### 暂缓 G6

文件：script/resources/animation\_resource.lua

暂缓原因：

1.  文件本身已有较完整动画状态机
2.  第二里程碑更适合复用其逻辑，只替换底层纹理与精灵对象
3.  第一里程碑不应在这里扩大战线

## README 更新要求

文件：README.md

必须新增的内容：

1.  LOVE2D 启动方式
2.  LOVE 安装前提
3.  第一里程碑已支持功能
4.  第一里程碑未支持功能
5.  已知限制
6.  验证步骤
7.  退出与日志观察方式

验收：

1.  新接手的人不需要看对话也能启动第一里程碑
2.  已知缺口明确，不靠口头说明

## 第一里程碑最终验收单

执行完成后必须逐项打钩：

1.  LOVE2D 能启动工程
2.  窗口创建成功
3.  标题设置成功
4.  图标设置成功或有明确降级说明
5.  smoke scene 正常显示
6.  磁盘图片显示成功
7.  字节图片显示成功
8.  中文文字显示成功
9.  鼠标按下、按住、弹起正确
10. 滚轮数据可读
11. WDF provider 返回非空资源字节
12. 退出时回调链仍触发
13. README 已更新
14. 延后项清单已写清楚

## 建议的实际执行顺序

这是推荐落地顺序，不建议打乱：

1.  love\_main.lua
2.  script/bootstrap/bootstrap.lua
3.  script/runtime/love\_runtime.lua
4.  script/runtime/input\_adapter.lua
5.  script/runtime/engine\_compat.lua
6.  script/resources/love\_text\_class.lua
7.  script/resources/love\_texture\_class.lua
8.  script/resources/love\_sprite\_class.lua
9.  script/resources/path\_resolver.lua
10. script/resources/resource\_provider.lua
11. script/resources/wdf\_provider.lua
12. script/test/smoke\_scene.lua
13. 最后才尝试修改 Main.lua 接最小路径
14. 然后更新 README.md

我已经把这份执行任务单同步到会话计划里了。下一步如果你继续要，我可以把它再压成“实现清单模板”，即每个新文件给出建议的模块结构、字段名和函数签名命名方案，方便直接开始编码。

***

## 第一里程碑实现模板

## 1. LOVE 入口模块模板

文件：计划新增 love\_main.lua

建议模块结构：

1.  bootstrap
2.  runtime
3.  inputAdapter
4.  engineCompat
5.  currentScene

建议流程：

1.  love.load
    初始化脚本环境
    初始化 runtime
    初始化 inputAdapter
    初始化 engineCompat
    把 引擎 挂到全局
    加载 smoke scene 或 Main.lua 最小路径

2.  love.update
    刷新输入状态
    驱动当前场景 update
    若存在 更新函数 则调用

3.  love.draw
    调用 引擎.渲染开始
    调用 引擎.渲染清除
    调用当前场景 draw
    若存在 渲染函数 则调用
    调用 引擎.渲染结束

4.  love.quit
    转发退出回调链
    做探针记录

这一个文件里不要做的事：

1.  不要写资源解析细节
2.  不要写字体缓存
3.  不要写业务流程分支
4.  只做宿主调度

## 2. runtime 模块模板

文件：计划新增 script/runtime/love\_runtime.lua

建议对象字段：

1.  width
2.  height
3.  title
4.  fps
5.  showMouse
6.  vsync
7.  clearColor
8.  exitHandler
9.  dt

建议对象方法：

1.  createWindow
2.  setTitle
3.  setIcon
4.  setVsync
5.  beginFrame
6.  clearFrame
7.  endFrame
8.  setExitHandler
9.  getDeltaTime
10. getWindowSize
11. resize
12. quit

关键要求：

1.  宽高变化后要同步给兼容层
2.  clearColor 要有默认值
3.  quit 必须能触发 Main.lua 注册的退出逻辑

## 3. 输入模块模板

文件：计划新增 script/runtime/input\_adapter.lua

建议状态字段：

1.  currentKeys
2.  previousKeys
3.  currentMouseButtons
4.  previousMouseButtons
5.  mouseX
6.  mouseY
7.  wheelDelta
8.  textBuffer
9.  frameDt

建议方法：

1.  beginFrame
2.  endFrame
3.  onKeyPressed
4.  onKeyReleased
5.  onMousePressed
6.  onMouseReleased
7.  onMouseMoved
8.  onWheelMoved
9.  onTextInput
10. isKeyPressed
11. isKeyDown
12. isKeyReleased
13. isMousePressed
14. isMouseDown
15. isMouseReleased
16. getMousePosition
17. getWheelDelta
18. consumeTextBuffer

建议判定规则：

1.  Pressed = 当前帧 true 且上一帧 false
2.  Released = 当前帧 false 且上一帧 true
3.  Down = 当前帧 true

关键坑点：

1.  LOVE 的鼠标按钮编号必须和项目里的 左键、右键 统一映射
2.  不能直接用 LOVE 事件替代旧查询语义，否则 battle 和 bootstrap 代码会失效

## 4. 引擎兼容层模板

文件：计划新增 script/runtime/engine\_compat.lua

建议公开字段：

1.  宽度
2.  高度
3.  宽度2
4.  高度2
5.  是否全屏
6.  场景
7.  标题
8.  原始标题

建议内部字段：

1.  \_runtime
2.  \_input
3.  \_exitHandler
4.  \_frameTime
5.  \_loggedStubMethods

第一阶段必须实现的方法：

1.  创建
2.  关闭
3.  置标题
4.  置图标
5.  垂直同步
6.  渲染开始
7.  渲染清除
8.  渲染结束
9.  置退出函数
10. 取鼠标坐标
11. 鼠标按下
12. 鼠标按住
13. 鼠标弹起
14. 按键按下
15. 按键按住
16. 按键弹起
17. 取鼠标滚轮
18. 取帧时间
19. 置宽高
20. 置宽度
21. 置高度
22. 置全屏
23. 置新标题
24. 运行
25. 写日志

必须做成 stub 的方法：

1.  载入视频
2.  播放视频
3.  停止视频
4.  显示视频\_高级

stub 策略：

1.  返回空对象或 false
2.  第一次调用时写一次日志
3.  不允许静默失败

## 5. bootstrap 模块模板

文件：计划新增 script/bootstrap/bootstrap.lua

建议内部函数拆分：

1.  setupPackagePaths
2.  setupModuleAliases
3.  installSearcher
4.  normalizePath
5.  readTextFile
6.  loadLuaChunk
7.  installMissingGlobalFallback
8.  appendProbe

建议导出函数：

1.  initEnvironment
2.  loadMainChunk
3.  loadSceneChunk
4.  installGlobalFallback

迁移来源：
Main/main.lua

必须保留的兼容行为：

1.  模块别名表
2.  引擎 缺失全局兜底
3.  渲染函数 默认空实现
4.  更新函数 默认空实现
5.  引擎创建完成 默认空实现

## 6. 路径解析模块模板

文件：计划新增 script/resources/path\_resolver.lua

建议函数：

1.  normalizeSeparators
2.  isAbsolute
3.  join
4.  resolvePath
5.  exists

建议 roots 来源：

1.  项目根目录
2.  image 目录
3.  wdf 根目录
4.  data 目录

作用：
把字体路径、图片路径、配置路径统一处理，避免每个模块自己拼路径。

## 7. 资源访问模块模板

文件：计划新增 script/resources/resource\_provider.lua

建议字段：

1.  searchPaths
2.  packs
3.  resolver

建议函数：

1.  addPath
2.  attachPack
3.  exists
4.  getSize
5.  loadBytes
6.  loadBytesFromDisk
7.  loadBytesFromPacks

第一阶段策略：

1.  磁盘优先
2.  WDF 走单独 provider
3.  不在这层直接创建 LOVE 图像对象

## 8. WDF provider 模板

文件：计划新增 script/resources/wdf\_provider.lua

建议字段：

1.  packs

建议函数：

1.  attachPack
2.  getPack
3.  readByHash
4.  readOffset
5.  has

说明：

1.  第一阶段优先支持 Hash 读取
2.  名称映射问题后续再补
3.  不要在这里混入渲染逻辑

## 9. LOVE 纹理模块模板

文件：计划新增 script/resources/love\_texture\_class.lua

建议字段：

1.  image
2.  imageData
3.  canvas
4.  width
5.  height
6.  isOk
7.  sourceType

第一阶段必须实现的方法：

1.  初始化
2.  是否可用
3.  取宽度
4.  取高度
5.  取像素
6.  空白纹理
7.  渲染目标
8.  保存到文件
9.  释放
10. 取LoveImage
11. 取LoveCanvas

构造策略：

1.  source 是磁盘路径时直接构建 image
2.  source 是字节串时先构建 imageData 再构建 image
3.  source 是空时通过 空白纹理 或 渲染目标 生成

兼容边界：

1.  不提供 GGE 指针语义
2.  外部若查 取指针，后续可以加兼容壳，但第一阶段不应依赖它

## 10. LOVE 精灵模块模板

文件：计划新增 script/resources/love\_sprite\_class.lua

建议字段：

1.  texture
2.  quad
3.  color
4.  centerX
5.  centerY
6.  flipX
7.  flipY
8.  regionX
9.  regionY
10. regionW
11. regionH
12. width
13. height
14. x
15. y

第一阶段必须实现的方法：

1.  初始化
2.  置纹理
3.  置区域
4.  置颜色
5.  置中心
6.  置翻转
7.  显示
8.  取纹理
9.  取宽度
10. 取高度

第一阶段可空壳的方法：

1.  置拉伸
2.  置混合
3.  置顶点
4.  取包围盒

建议实现：

1.  置区域 用 Quad
2.  置中心 映射 draw 的 origin
3.  翻转 用 scale 正负值
4.  显示 走 love.graphics.draw

## 11. LOVE 文字模块模板

文件：计划新增 script/resources/love\_text\_class.lua

建议字段：

1.  fontFile
2.  fontSize
3.  bold
4.  canOutline
5.  antialias
6.  color
7.  shadowColor
8.  outlineColor
9.  lineWidth
10. charSpace
11. lineSpace
12. charLimit
13. align
14. font

建议静态缓存：

1.  fontCache

第一阶段必须实现的方法：

1.  初始化
2.  显示
3.  置颜色
4.  置行宽
5.  置字间距
6.  置行间距
7.  置限制字数
8.  置样式
9.  置阴影颜色
10. 置描边颜色
11. 取宽高
12. 取宽度
13. 取高度

实现提示：

1.  描边和阴影先用多次偏移绘制
2.  限制字数先做简单裁切
3.  LOVE 对字间距不友好，必要时逐字符绘制
4.  先保证中文显示与宽度测量正确

这一层最关键，因为 script/global/main\_controller.lua 启动就大量依赖字体对象。

## 12. 冒烟场景模板

文件：计划新增 script/test/smoke\_scene.lua

建议字段：

1.  backgroundColor
2.  diskTexture
3.  memoryTexture
4.  diskSprite
5.  memorySprite
6.  titleText
7.  statusText
8.  clickCount

建议函数：

1.  load
2.  update
3.  draw
4.  onQuit

建议显示内容：

1.  左上角中文标题
2.  中间一张磁盘图片
3.  旁边一张字节纹理
4.  底部鼠标坐标
5.  点击后状态文本变色
6.  Esc 或关闭时写退出日志

这是第一里程碑的主验收场，不是可选项。

## 旧文件最小改法模板

### Main.lua

建议改法：

1.  增加 LOVE 模式布尔开关
2.  在完整主场景初始化前判断
3.  若为 LOVE 第一里程碑模式，则切到 smoke scene 并提前退出重型初始化

目的：
保留 Main.lua 的入口地位，但避免它把第一阶段拖死。

### script/bootstrap/title.lua

建议改法：

1.  LOVE 模式检测视频接口是否是 stub
2.  若是 stub，则只显示静态背景
3.  按钮逻辑尽量不改

### script/resources/gge\_resource\_class.lua

建议改法：

1.  保留原接口
2.  增加未来 provider 注入点
3.  第一阶段不要直接全量改成 LOVE 后端

### README.md

建议新增章节：

1.  LOVE2D First Milestone
2.  运行方式
3.  已支持
4.  未支持
5.  已知限制
6.  验证步骤

## 实现时的明确边界

第一里程碑不要做：

1.  真视频播放
2.  ggeui 输入框系统
3.  login 全流程
4.  register 全流程
5.  create 全流程
6.  完整 GUI manager
7.  完整 main\_controller 运行
8.  完整动画接入
9.  完整战斗与地图接入

## 最后的推荐交付顺序

1.  love\_main.lua
2.  script/bootstrap/bootstrap.lua
3.  script/runtime/love\_runtime.lua
4.  script/runtime/input\_adapter.lua
5.  script/runtime/engine\_compat.lua
6.  script/resources/love\_text\_class.lua
7.  script/resources/love\_texture\_class.lua
8.  script/resources/love\_sprite\_class.lua
9.  script/resources/path\_resolver.lua
10. script/resources/resource\_provider.lua
11. script/resources/wdf\_provider.lua
12. script/test/smoke\_scene.lua
13. 修改 Main.lua 接最小路径
14. 修改 README.md

## 现在这份计划的状态

现在你已经有四层材料了：

1.  总方案
2.  第一里程碑
3.  逐文件修改说明
4.  实现清单模板

这已经足够交给另一个执行代理直接编码，不再需要补充范围定义。如果你还要继续，我下一步可以做两种深化之一：

1.  输出第二里程碑任务单
2.  输出第一里程碑的“风险清单与回退策略表”


    ***

## 第二里程碑目标

目标不是完整可玩，而是：

1.  进入真实场景骨架
2.  能显示地图地表块
3.  能显示至少一个真实动画对象
4.  能初始化主场景的字体与基础资源
5.  能有一个最小窗口/按钮体系承接 GUI

## 这次补调研得到的关键结论

### 1. 动画系统不该重写

script/resources/animation\_resource.lua 已经有完整状态机：

1.  方向
2.  帧数
3.  当前帧
4.  时间累积
5.  更新纹理
6.  换帧更新
7.  显示偏移

所以第二里程碑最合理的做法不是重写动画逻辑，而是：

1.  保留 animation\_resource.lua
2.  只替换它依赖的精灵与纹理承载对象
3.  保证 self.精灵:置纹理、self.精灵:显示 还能继续成立

### 2. loader\_class 才是真实资源总入口

script/resources/loader\_class.lua 不是普通辅助类，而是整个项目的资源总入口。

它现在直接绑定：

1.  gge\_texture\_class
2.  gge\_sprite\_class
3.  fmod\_class
4.  animation\_resource

这意味着第二里程碑必须处理它，否则主场景根本不可能接上 LOVE backend。

### 3. GUI 不是简单改绘制

Core/Game/gui/control\_class.lua 表明当前 GUI 不是纯 Lua 绘制，而是深度包在 C++ 对象上。

所以第二里程碑不能幻想“只换 Render 就够了”，而要明确：

1.  需要最小 Lua GUI control 骨架
2.  需要最小 Lua GUI manager 骨架
3.  先承接坐标、显示、可见性、简单点击
4.  不要一开始碰复杂编辑框和列表框

### 4. 地图系统要拆成两层

script/resources/map\_class.lua 不是简单一张大图，它已经有：

1.  视野预载
2.  分块纹理加载
3.  角色排序
4.  遮罩层
5.  云雾层
6.  飞行缩放
7.  切图保护和纹理回收

所以第二里程碑必须先拆目标：

1.  先做地表分块显示
2.  先做当前视野预载
3.  先做纹理缓存
4.  遮罩、云雾、飞行缩放先后置

## 第二里程碑执行任务单

## H 组：loader\_class 后端注入

### 任务 H1

文件：script/resources/loader\_class.lua

改动目标：
把资源对象创建从写死 require 改成通过 backend selector 分发。

建议新增内部工厂：

1.  createTexture
2.  createSprite
3.  createAudio
4.  createAnimation

第一批要承接的类型：

1.  网易WDF动画
2.  图片
3.  音乐
4.  网易假人动画

完成标准：

1.  loader\_class:载入 API 不变
2.  LOVE 模式下可返回 LOVE 版对象
3.  legacy 模式不被破坏

### 任务 H2

文件：计划新增 script/resources/backend\_selector.lua

建议函数：

1.  getTextureClass
2.  getSpriteClass
3.  getTextClass
4.  getAudioFactory
5.  getAnimationFactory
6.  isLoveBackend

作用：
所有资源对象创建统一从这里走，不再各文件自己决定 require 哪个实现。

## I 组：动画系统接入

### 任务 I1

文件：script/resources/animation\_resource.lua

改动目标：
不动状态机，只替换底层承载对象。

必须确认能继续成立的调用：

1.  self.精灵 = jls(...)
2.  self.精灵:置纹理(...)
3.  self.精灵:显示(...)
4.  self.精灵:置区域(...)
5.  self.精灵:置拉伸(...)
6.  self.精灵:置混合(...)
7.  self.精灵:置颜色(...)

完成标准：

1.  至少一个 WDF 动画可按帧推进
2.  可在 LOVE 模式真实显示

### 任务 I2

文件：建议继续审查 script/resources/SP.lua

目标：
确认 was:取纹理(frame) 的返回约定。

当前推测的关键约定是：

1.  返回值 \[1] 是纹理对象
2.  返回值 \[2]、\[3] 是绘制偏移

如果这个约定成立，就不要改 animation\_resource 本体，而是在 SP.lua 输出后做 LOVE 包装。

## J 组：地图系统最小接入

### 任务 J1

文件：script/resources/map\_class.lua

改动目标：
先跑通当前视野预载和基础地表块显示。

第一批重点函数：

1.  初始化
2.  预载当前视野
3.  加载
4.  重新加载
5.  后续显示主循环中的分块绘制段

第一阶段策略：

1.  保留 map:取纹理 接口
2.  LOVE 模式下增加分块纹理缓存
3.  不追求遮罩、云雾、飞行层细节一致

完成标准：

1.  地图能显示当前视野地表块
2.  移动视角时能补预载
3.  不出现大面积空白

### 任务 J2

文件：计划新增 script/resources/map\_tile\_cache.lua

建议函数：

1.  getTile
2.  releaseFarTiles
3.  preloadRange

作用：
避免 map\_class 在 LOVE 模式下频繁创建 tile 纹理对象。

## K 组：主场景初始化接入

### 任务 K1

文件：script/global/main\_controller.lua

改动目标：
让字体表、基础资源表、基础提示框初始化尽可能在 LOVE 模式下通过。

第一批要承接的对象：

1.  gge\_text\_class 对应到 love\_text\_class
2.  资源:载入(..., 图片)
3.  资源:载入(..., 网易WDF动画)
4.  简单按钮与提示框资源

建议新增阶段性开关：

1.  skipHeavySceneSystems
2.  skipBattleBootstrap
3.  skipFullGuiBootstrap

完成标准：

1.  字体表初始化成功
2.  基础资源初始化成功
3.  能进入一个受控显示循环

### 任务 K2

文件：建议观察性接入 script/bootstrap/notice.lua

目标：
在 LoveText 稳定后，拿一个真实文本界面做验证。

完成标准：

1.  至少一个真实业务文字界面可见
2.  不只是 smoke scene

## L 组：GUI 最小骨架

### 任务 L1

文件：计划新增 script/gui/love\_gui\_control.lua

第一批字段：

1.  id
2.  name
3.  x
4.  y
5.  width
6.  height
7.  visible
8.  enabled
9.  parent
10. children
11. tooltip

第一批方法：

1.  置ID
2.  取ID
3.  置名称
4.  取名称
5.  置坐标
6.  取坐标
7.  置宽度
8.  取宽度
9.  置高度
10. 取高度
11. 置可见
12. 是否可见
13. 置禁止
14. 是否禁止
15. 更新
16. 显示
17. 添加子控件
18. 命中测试

完成标准：

1.  能作为基础控件容器存在
2.  不依赖 **ggeGuiWindow**

### 任务 L2

文件：计划新增 script/gui/love\_gui\_manager.lua

建议方法：

1.  setRootWindow
2.  getRootWindow
3.  setFocusControl
4.  getFocusControl
5.  addModalWindow
6.  removeModalWindow
7.  update
8.  draw
9.  dispatchMouse
10. dispatchClick

完成标准：

1.  至少一个简单窗口和按钮可显示
2.  能响应点击
3.  能有基础焦点概念

### 任务 L3

文件：Core/Game/gui/manager.lua

改动目标：
LOVE 模式下转发到 Lua GUI manager，legacy 模式继续走原 C++ manager。

完成标准：

1.  主控初始化 require GUI manager 不崩
2.  GUI manager 至少能承接最小窗口/按钮体系

## 第二里程碑验收标准

完成后至少要满足：

1.  loader\_class 在 LOVE 模式下能加载真实资源
2.  animation\_resource 可真实推进并显示一段动画
3.  map\_class 可显示当前视野地表块
4.  main\_controller 字体表初始化通过
5.  至少一个真实业务文字界面可见
6.  最小 GUI 骨架可显示一个窗口和按钮并响应点击

## 第二里程碑风险控制

### 资源加载器风险

如果直接改 script/resources/loader\_class.lua 影响面太大：

1.  先新增 backend\_selector
2.  保留原变量名
3.  只把构造入口替换掉
4.  不动外部 API

### 动画风险

如果 SP.lua 输出的仍是 GGE 纹理：

1.  不要重写 animation\_resource
2.  在 SP.lua 输出后加包装层
3.  保住动画状态机主体

### 地图性能风险

如果地图分块渲染性能差：

1.  缩小预载范围
2.  优先加 tile cache
3.  先保证能显示，再做优化

### GUI 风险

如果 GUI 替代成本远超预期：

1.  先只做只读窗口和点击按钮
2.  编辑框、列表框、复杂子消息继续后置
3.  不要让 GUI 扩散成新的第一优先级阻塞

## 当前计划的层次

现在你手里已经有：

1.  总方案
2.  第一里程碑任务单
3.  第一里程碑实现模板
4.  第二里程碑任务单

这已经足够把整个“GGE 解析 + LOVE2D 渲染”迁移拆成可连续执行的两个阶段。

如果你继续，我建议下一步做这两个方向之一：

1.  输出第三里程碑
    重点会是 battle、notice、login/register/create、音频、GUI 扩展、退出与存档闭环

2.  输出整套风险与回退矩阵
    重点会是每个里程碑的失败点、观测信号、回退方式、阶段验收门槛

如果你只想把计划做到最适合交接，我更建议下一步做第 2 个。



***

## 第三里程碑

第三里程碑我已经补出来了，主题是：

从“能看见主场景骨架”推进到“能交互、能切流程、能退出并保存”。

这一阶段的核心不再是基础渲染，而是四条真正的业务闭环：

1.  战斗主循环
2.  登录/注册/建角表单链
3.  音频播放兼容
4.  退出与单机 SQLite 持久化

## 第三里程碑目标

目标不是完整还原所有功能，而是做到这些核心链条在 LOVE 模式下闭环：

1.  标题界面能切到登录或注册
2.  至少一个表单流程能输入、切焦点、提交
3.  至少一个最小战斗场景能进入并运行
4.  至少三类基础音效能播放
5.  退出时能走保存链
6.  再次启动后能验证保存结果

## 这次补调研后的关键判断

### 1. battle\_scene 是高耦合汇合点

script/battle/battle\_scene.lua 不只是“一个战斗画面”，它同时绑了：

1.  战斗背景
2.  字体
3.  丰富文本
4.  自动栏
5.  角色/宝宝面板
6.  战斗指令
7.  全屏法术动画
8.  临时音效工厂

这意味着第三里程碑不能指望一次性全开，而应该先做最小战斗闭环：

1.  背景
2.  回合文字
3.  基础按钮
4.  update/draw
5.  基础音效

### 2. register 和 create 不是普通 GUI，而是表单系统

script/bootstrap/register.lua 和 script/bootstrap/create.lua 都明确依赖：

1.  ggeui/loader\_class
2.  输入框控件
3.  焦点切换
4.  密码模式
5.  数字模式
6.  占位文本
7.  Tab 切换
8.  提交按钮

所以第三里程碑必须新增“表单子系统”这条线，而不是继续只靠最小 GUI 骨架。

### 3. 单机保存链最好不要重写

script/singleplayer/storage/sqlite\_repository.lua 本身已经很完整，里面处理了：

1.  路径标准化
2.  SQL 文本安全
3.  物品唯一标识
4.  仓库数据规范化
5.  角色外观与编号规范化
6.  SQLite 游标包装

因此第三里程碑的原则应当是：

1.  尽量不改 sqlite\_repository 本体
2.  重点保证 LOVE 的退出顺序仍然能调用到它
3.  修宿主时序，不修数据仓库逻辑

### 4. 音效库目前是全局 FMOD 表

script/game\_data\_center/sound\_library.lua 当前做法是：

1.  预加载大量 FMOD 音效对象
2.  用 引擎.临时取音效(...) 在战斗过程中触发播放

这说明第三里程碑不能只做“资源能读到音频文件”，还必须做“音频对象语义兼容”。

## 第三里程碑任务单

## M 组：战斗系统最小接入

### 任务 M1

文件：script/battle/battle\_scene.lua

改动目标：
先让 LOVE 模式下最小战斗循环成立。

第一批重点对象：

1.  self.战斗背景
2.  self.自动栏
3.  self.战斗信息提示
4.  self.战斗信息提示2
5.  self.自动战斗按钮
6.  self.观战按钮

建议新增阶段开关：

1.  skipFullBattleEffects
2.  skipComplexBattlePanels
3.  skipFullScreenSpells

完成标准：

1.  能进入战斗场景
2.  能看到背景
3.  能看到基础按钮
4.  能看到回合文字或提示
5.  update/draw 不崩溃

### 任务 M2

文件：战斗子模块群

范围：

1.  script/battle/battle\_auto\_bar.lua
2.  script/battle/battle\_command.lua
3.  角色/宝宝面板相关模块

策略：

1.  先接 auto\_bar
2.  再接 battle\_command
3.  最后接人物/宝宝面板

原因：
按钮和指令是最小交互链，面板是扩展显示层。

完成标准：

1.  最小战斗输入可响应
2.  基础自动栏按钮可工作

### 任务 M3

文件：战斗文字与提示链

目标：
接入战斗文字和提示背景。

依赖：

1.  love\_text\_class
2.  最小富文本能力

完成标准：

1.  回合提示可见
2.  等待提示可见
3.  战斗信息文本可显示

## N 组：表单输入控件最小承接

### 任务 N1

文件：计划新增 script/gui/love\_input\_control.lua

建议字段：

1.  text
2.  cursorIndex
3.  focused
4.  visible
5.  passwordMode
6.  numericMode
7.  maxChars
8.  textColor
9.  caretColor
10. placeholder

建议方法：

1.  置文本
2.  取文本
3.  置焦点
4.  置可视
5.  置限制字数
6.  置密码模式
7.  置正常模式
8.  置数字模式
9.  置文字颜色
10. 置光标颜色
11. 置坐标
12. 更新
13. 显示
14. 处理文本输入
15. 处理按键

完成标准：

1.  能承接 login/register/create 的最小输入需求

### 任务 N2

文件：ggeui/loader\_class 的 LOVE backend 或 wrapper

目标：
让 require ggeui/loader\_class 在 LOVE 模式下返回 Lua 控件工厂。

第一批必须支持：

1.  创建控件
2.  创建输入
3.  显示
4.  更新

完成标准：

1.  register.lua 可创建输入框
2.  create.lua 可创建名称输入框
3.  不依赖原 C++ 输入控件

### 任务 N3

文件：script/bootstrap/login.lua

改动目标：
恢复最小登录表单流程。

第一批保留行为：

1.  账号输入
2.  密码输入
3.  Tab 切焦点
4.  进入按钮触发
5.  配置读写

可暂缓行为：

1.  完整账号历史下拉滚动

完成标准：

1.  LOVE 模式下可输入账号密码
2.  可点击进入
3.  焦点切换正常

### 任务 N4

文件：script/bootstrap/register.lua

改动目标：
恢复最小注册表单流程。

第一批保留行为：

1.  账号输入
2.  密码输入
3.  确认密码输入
4.  安全码输入
5.  注册码输入
6.  Tab 切换
7.  基本校验
8.  发送注册数据

完成标准：

1.  LOVE 模式下可完成一轮本地注册交互

### 任务 N5

文件：script/bootstrap/create.lua

改动目标：
恢复建角名称输入和创建提交。

前置依赖：

1.  输入框
2.  模型显示
3.  基础按钮

第一批保留行为：

1.  名称输入
2.  随机名称
3.  角色切换
4.  创建提交

完成标准：

1.  可输入角色名
2.  可触发创建请求
3.  视频仍允许降级

## O 组：音频系统兼容

### 任务 O1

文件：计划新增 script/resources/love\_audio\_class.lua

目标：
替代 FMOD 类的最小播放语义。

第一批方法：

1.  初始化
2.  播放
3.  停止
4.  暂停
5.  置音量
6.  置位置
7.  是否播放中

完成标准：

1.  可作为 sound\_library 中音效对象的承载类

### 任务 O2

文件：script/game\_data\_center/sound\_library.lua

改动目标：
让音效表在 LOVE 模式下加载 LOVE 音频对象。

第一批重点：

1.  引擎.临时取音效(...)
2.  攻击音效
3.  挨打音效
4.  施法音效
5.  法术音效

完成标准：

1.  战斗时至少能听到攻击、施法、挨打三类音效

### 任务 O3

文件：script/resources/loader\_class.lua

改动目标：
统一“音乐”路径返回 LOVE 音频对象。

完成标准：

1.  资源:载入(file, 音乐) 返回的对象语义统一

## P 组：退出与持久化闭环

### 任务 P1

文件：Main.lua

重点函数：

1.  退出函数
2.  引擎关闭开始
3.  单机保存退出位置

目标：
确认 LOVE 模式的 quit 顺序不会跳过这些逻辑。

完成标准：

1.  退出探针日志清晰
2.  退出函数链完整执行

### 任务 P2

文件：

1.  script/singleplayer/storage/sqlite\_repository.lua
2.  text\_repository 对应模块

目标：
不重写仓库，只确认 LOVE 模式仍能走到：

1.  读取角色
2.  保存角色
3.  关闭仓库

完成标准：

1.  退出后实际有 SQLite 写入
2.  写入的至少一个字段可在重启后读回

### 任务 P3

文件：建议新增退出回归探针或脚本

目标：
每次退出时固定记录：

1.  账号
2.  角色ID
3.  地图
4.  坐标
5.  仓库写入结果

完成标准：

1.  退出回归不是靠人工猜
2.  有稳定观测输出

## Q 组：启动流程场景接入

### 任务 Q1

文件：script/bootstrap/title.lua

改动目标：
在视频保持降级的前提下，让三个按钮真正可用：

1.  进入游戏
2.  注册账号
3.  退出游戏

完成标准：

1.  LOVE 模式下可从标题切换到后续流程

### 任务 Q2

文件：

1.  script/bootstrap/select\_role.lua
2.  script/bootstrap/select\_role\_animation.lua

目标：
恢复角色选择和鼠标命中。

前置依赖：

1.  LOVE 动画对象
2.  鼠标命中
3.  基础按钮/精灵

完成标准：

1.  可进入角色选择
2.  可选中角色

### 任务 Q3

文件：script/bootstrap/region.lua

目标：
最小恢复选区点击和流程跳转。

完成标准：

1.  可在 LOVE 模式下从标题/登录流转到选区或后续流程

## 第三里程碑验收标准

完成后至少要满足：

1.  标题界面可切到登录或注册
2.  login、register、create 至少有一个完整表单流程能输入并提交
3.  可进入一个最小战斗场景
4.  战斗中可播放基础音效
5.  LOVE 退出时能触发单机保存链
6.  再次启动后能验证至少一项保存数据被读回

## 第三里程碑风险控制

### 表单风险

如果表单控件承接成本过高：

1.  先只打通 login
2.  再扩 register
3.  最后扩 create
4.  不要三者一起硬接

### 战斗风险

如果 script/battle/battle\_scene.lua 依赖面太大：

1.  先开 skipFullBattleEffects
2.  再开 skipComplexBattlePanels
3.  先保背景、文字、按钮、基础 update/draw

### 音频风险

如果 sound\_library 全量迁移成本过高：

1.  先支持攻击
2.  再支持施法
3.  再支持挨打
4.  背景音乐和低频法术后补

### 存档风险

如果 sqlite 仓库本身没问题，但 LOVE 退出顺序不稳定：

1.  优先修 love.quit 到 引擎关闭开始 的调度顺序
2.  不要先动 sqlite\_repository 本体

## 现在整套计划的状态

目前已经形成三层连续里程碑：

1.  第一里程碑：LOVE 最小可运行闭环
2.  第二里程碑：主场景可视化接入
3.  第三里程碑：可交互业务链与退出持久化闭环

这已经足够作为完整实施路线去交接和排期。

下一步如果你还要继续，我建议做这两个方向之一：

1.  输出第四里程碑
    重点会是完整 GUI 扩展、富文本公告、战斗特效细化、地图遮罩/云雾/飞行层、更多业务场景

2.  输出整套风险与回退矩阵
    重点会是每个里程碑的失败信号、观测方式、回退策略、阶段门禁

如果目的是让后续执行最稳，我更建议下一步做第 2 个。



***

## 第四里程碑

第四里程碑已经补出来了，定位非常明确：

不是继续解决“能不能跑”，而是补“像不像现在这个客户端”。

这一阶段的主题是体验一致性与高级表现补全，核心是把高频视觉链路从“有功能”推进到“有原味”。

## 第四里程碑目标

重点补五条链：

1.  富文本与公告系统
2.  地图高级表现
3.  全屏法术与高级战斗特效
4.  粒子与环境特效
5.  GUI 体验补全与设置联动

第四里程碑的验收标准不是像素级完全一致，而是：

1.  高频视觉表现接近现有客户端
2.  高频交互体验不再明显缺胳膊少腿
3.  剩余差异可以被明确记录，而不是隐性残缺

## 这次补调研后的关键判断

### 1. rich\_text 是核心，不该重写

script/system\_class/rich\_text.lua 已经不仅仅是“文本容器”，而是一个成熟的富文本布局器，里面已经包含：

1.  颜色标签
2.  元素表
3.  表情元素插入
4.  宽高测量
5.  自动换行
6.  滚动值
7.  行布局
8.  行数统计

所以第四里程碑最合理的方案不是重写一套富文本系统，而是：

1.  保留 rich\_text 的解析与布局逻辑
2.  把底层文字测量与元素绘制替换成 LOVE 后端
3.  让 notice 场景直接吃到成果

### 2. 公告页是富文本系统的真实验收场

script/bootstrap/notice.lua 已经明确依赖：

1.  rich\_text
2.  表情元素
3.  滚轮滚动
4.  长文本分页
5.  背景与按钮交互

所以第四里程碑里，公告页不是附带项，而是富文本系统是否真正可用的主验收项。

### 3. 地图的“像不像”主要取决于高级层

script/resources/map\_class.lua 的高频高级表现包括：

1.  遮罩层
2.  云雾层
3.  飞行高度缩放
4.  场景人物排序
5.  局部纹理回收
6.  变换矩阵

第二里程碑只需要把地表块画出来，但第四里程碑必须把这些高级层补起来，否则视觉差距会非常明显。

### 4. 粒子系统目前是硬断层

Core/Game/gge\_particle\_class.lua 几乎完全依赖原生粒子对象。

这意味着第四里程碑必须明确处理粒子问题，否则：

1.  技能效果会缺层
2.  地图环境效果会缺层
3.  某些 UI 或特效会无表现

最务实的方案不是一开始追求完全等价，而是：

1.  先做 LOVE 粒子兼容层
2.  无法等价时用帧动画或静态效果降级
3.  保证关键表现不直接消失

### 5. 全屏法术需要单独立项

通过 battle\_scene 和 legacy 对照可以确认，项目里已经有完整的全屏法术动画队列与开关逻辑。

因此第四里程碑要把“全屏法术”当成独立主线处理，而不是夹在战斗细节里随便补两笔。

## 第四里程碑任务单

## R 组：富文本与公告系统补全

### 任务 R1

文件：script/system\_class/rich\_text.lua

改动目标：
让 rich\_text 在 LOVE 模式下完整工作。

第一批重点能力：

1.  置文字
2.  添加元素
3.  添加文本
4.  滚动
5.  置宽度
6.  置高度
7.  显示表重算
8.  表情元素插入
9.  多色文本
10. 自动换行

实施原则：

1.  保留当前解析与布局逻辑
2.  只替换底层文字测量与元素绘制实现
3.  不要重写整套富文本引擎

完成标准：

1.  富文本能正确显示多色文本
2.  表情元素能插入
3.  滚动值与可见区域正确
4.  行数统计正确

### 任务 R2

文件：script/bootstrap/notice.lua

改动目标：
恢复公告页的真实使用体验。

第一批重点行为：

1.  公告内容切换
2.  富文本显示
3.  滚轮滚动
4.  按钮流转
5.  背景和标题显示

完成标准：

1.  长文本能滚动浏览
2.  表情元素能显示
3.  进入游戏、注册账号、退出按钮继续可用

### 任务 R3

文件：rich\_text 相关变体

范围建议进一步审查：

1.  rich\_text\_2
2.  new\_text\_class

目标：
决定这些变体是否统一接到同一套 LOVE 文本后端。

完成标准：

1.  文本系统不分裂成多套后端
2.  富文本与普通文本职责边界清楚

## S 组：地图高级表现补全

### 任务 S1

文件：script/resources/map\_class.lua

改动目标：
恢复地图高级视觉层。

第一批重点功能：

1.  取附近遮罩
2.  取遮罩
3.  Mask 对象显示
4.  安全置变换矩阵 对应的 LOVE 变换
5.  云雾背景与飘云动画
6.  飞行高度变化
7.  人物层级重排
8.  局部纹理回收

完成标准：

1.  遮罩层在人物前后关系上基本正确
2.  飞行场景缩放可见
3.  云雾层可见
4.  地图长期运行不会因为纹理回收失控而爆内存

### 任务 S2

文件：LOVE 变换矩阵适配模块

要覆盖的调用来源：

1.  script/bootstrap/start\_ui\_adapter.lua
2.  script/resources/map\_class.lua
3.  script/global/player.lua
4.  script/global/dummy\_role.lua

改动目标：
统一承接 引擎.置变换矩阵 相关语义。

完成标准：

1.  启动画面适配缩放正常
2.  飞行场景缩放正常
3.  角色/假人缩放变换正常

### 任务 S3

文件链：

1.  script/resources/MAP.lua
2.  script/resources/map\_class\_raw\.lua
3.  Glow 相关 map\_class

目标：
串通遮罩读取链，明确 LOVE 模式下遮罩资源从哪里取、怎么缓存、怎么显示。

完成标准：

1.  遮罩不再是永久缺失能力
2.  遮罩资源链路清晰，不靠零散特判

## T 组：全屏法术与高级战斗特效

### 任务 T1

文件：script/battle/battle\_scene.lua

改动目标：
恢复全屏法术动画队列与复杂技能表现。

第一批重点结构：

1.  self.全屏法术
2.  self.全屏法术动画
3.  取全屏法术
4.  动画更新与回收

完成标准：

1.  至少一类全屏法术能显示
2.  可按结束帧自动回收
3.  不会在动画队列里积压泄漏

### 任务 T2

文件：script/battle/battle\_scene\_legacy.lua

目标：
对照 legacy 版本，查漏补缺 battle\_scene 在 LOVE 接入时遗漏的高级表现分支。

完成标准：

1.  高频技能表现分支不漏
2.  不需要猜原始行为，直接以 legacy 为参照

### 任务 T3

文件：

1.  script/HMUI/settings.lua
2.  script/global/global\_config.lua

目标：
把全屏法术开关与 LOVE 模式的高级表现联动起来。

完成标准：

1.  设置项改动真实影响表现
2.  不是只改配置文件数字而没有后端联动

## U 组：粒子与环境特效系统

### 任务 U1

文件：计划新增 script/resources/love\_particle\_class.lua

目标：
承接 gge\_particle\_class 的最小语义。

第一批方法：

1.  初始化
2.  更新
3.  显示
4.  置坐标
5.  启动
6.  停止
7.  移动到
8.  置缩放
9.  置位移
10. 置跟踪
11. 置精灵

完成标准：

1.  至少一类粒子或环境特效在 LOVE 模式下可显示

### 任务 U2

文件：粒子调用点清单

目标：
筛出高频粒子优先迁移，而不是追求全量。

策略：

1.  优先技能高频特效
2.  再看地图环境特效
3.  最后看 UI 特效

完成标准：

1.  有明确优先级列表
2.  前 20% 高频特效先被接入

### 任务 U3

文件：降级策略文档或兼容层

目标：
对无法一比一还原的粒子效果提供降级方案。

降级方式可选：

1.  静态特效图
2.  帧动画
3.  简化粒子流

完成标准：

1.  关键技能不出现“完全无表现”
2.  降级是明确设计，不是临时凑合

## V 组：GUI 体验补全与设置联动

### 任务 V1

文件：

1.  love\_gui\_control
2.  love\_gui\_manager

改动目标：
从“最小骨架”扩到“能承接更多真实业务窗口”。

第一批扩展行为：

1.  tooltip
2.  滚轮
3.  列表滚动
4.  子消息转发
5.  焦点变化
6.  enabled/visible 状态联动

完成标准：

1.  更多业务窗口能稳定显示
2.  GUI 不再只适合最简单按钮场景

### 任务 V2

文件：script/HMUI/settings.lua

目标：
恢复高频设置项界面，并让设置真正联动后端。

第一批重点设置：

1.  全屏法术
2.  遮罩开关
3.  低配模式
4.  音效开关

完成标准：

1.  设置界面可交互
2.  设置改变会真实影响渲染和表现行为

### 任务 V3

目标：
统一 GUI、文本、精灵的绘制层与裁剪顺序。

原因：
如果 GUI 绘制、文本绘制、精灵绘制各自维护一套顺序和裁剪，后面维护成本会非常高。

完成标准：

1.  GUI 与文本/精灵的 draw 顺序稳定
2.  裁剪逻辑统一
3.  不出现明显的层级错乱

## 第四里程碑验收标准

完成后至少要满足：

1.  公告页可以正常浏览长文本
2.  rich\_text 能正确处理多色文本和表情元素
3.  地图遮罩和飞行缩放基本成立
4.  云雾层可见
5.  至少一类全屏法术可根据设置开关显示
6.  至少一类粒子或环境特效可显示
7.  HMUI 设置中的关键开关能真实联动后端

## 第四里程碑风险控制

### 富文本风险

如果 rich\_text 兼容成本过高：

1.  保留解析与布局
2.  只替换底层绘制
3.  不要从零写新的富文本引擎

### 地图性能风险

如果遮罩和云雾压力大：

1.  先做视野内缓存
2.  做延迟回收
3.  不要全图常驻

### 粒子风险

如果粒子无法快速等价迁移：

1.  先对关键技能做降级表现
2.  保证“有表现”
3.  再逐步提高还原度

### GUI 联动风险

如果设置界面和后端状态耦合太深：

1.  先打通设置项读写
2.  再打通后端状态联动
3.  最后补视觉一致性

## 当前计划层级

现在你手上的迁移计划已经是四个里程碑连续展开：

1.  第一里程碑：LOVE 最小可运行闭环
2.  第二里程碑：主场景可视化接入
3.  第三里程碑：可交互业务链与退出持久化闭环
4.  第四里程碑：体验一致性与高级表现补全

这已经足够作为完整的实施路线去交接、拆工和排期。

如果你继续要，我建议下一步做这两个方向之一：

1.  输出第五里程碑
    重点会是性能优化、资源回收策略、兼容层收敛、README/测试体系收尾、最终交付标准

2.  输出整套风险与回退矩阵
    重点会是每个里程碑的失败信号、观测方式、临时降级策略、回退门禁

如果目的是让团队直接执行更稳，我建议下一步先做第 2 个。



***

## 第五里程碑

第五里程碑已经补完，定位是整套迁移的收尾与交付阶段。

这一阶段不再重点新增大功能，而是把前四个里程碑形成的能力收敛成真正可交付、可维护、可验证的工程结果。

## 第五里程碑目标

核心目标有五个：

1.  性能收敛
2.  资源生命周期治理
3.  兼容层与技术债收敛
4.  自动检查与回归体系完善
5.  最终文档、门禁与回退机制补齐

这一阶段的验收标准不是“再多做几个功能”，而是：

1.  现有能力稳定
2.  可以重复验证
3.  有明确失败信号
4.  有明确回退路径
5.  可以正式交付

## 这次补充后的关键结论

### 1. 仓库已经有静态检查体系，不要另起炉灶

tools 目录里已经有这些脚本：

1.  tools/check\_require\_paths.ps1
2.  tools/verify\_module\_references.ps1
3.  tools/scan\_chinese\_identifiers.ps1
4.  tools/run\_migration\_checks.ps1

所以第五里程碑的正确做法不是新造一套独立校验体系，而是：

1.  复用现有脚本框架
2.  把 LOVE2D 迁移后的入口、backend selector、stub 状态和 README 完整性纳入进去
3.  做统一的一键检查入口

### 2. 现有仓库已经有阶段交付文档惯例

docs/delivery\_report\_20260405.md 已经说明项目有很成熟的阶段交付记录习惯。

所以 LOVE2D 迁移的最终交付也应该沿用这个套路：

1.  有交付摘要
2.  有完成事项
3.  有验证结果
4.  有遗留风险
5.  有明确勾选确认

### 3. README 现在还不是 LOVE 迁移交付文档

当前 README.md 主要还是中文英文化治理方向，不适合作为 LOVE2D 最终交付说明。

第五里程碑必须把 README 升级为真正的总入口文档，至少要覆盖：

1.  当前架构
2.  运行方式
3.  支持能力
4.  未支持能力
5.  验证方法
6.  维护建议

### 4. 探针和日志需要收敛，不要无限堆积

现在已有 codex\_runtime\_probe、codex\_unpacked\_probe 一类运行日志。

第五里程碑应做两件事：

1.  保留真正有价值的观测点
2.  去掉阶段性噪音探针

否则后面维护的人只会被大量临时调试信息干扰。

## 第五里程碑任务单

## W 组：性能与资源生命周期优化

### 任务 W1

目标：
建立 LOVE 运行时采样点。

建议采样内容：

1.  draw 调用次数
2.  每帧新建纹理数
3.  每帧新建字体数
4.  地图分块缓存命中率
5.  全屏法术动画队列长度
6.  粒子/特效活动数量

完成标准：

1.  有稳定采样输出
2.  可以比较优化前后差异

### 任务 W2

文件重点：

1.  love\_text\_class
2.  love\_texture\_class
3.  map\_tile\_cache

目标：
优化字体缓存与纹理缓存，降低 GC 压力。

完成标准：

1.  主场景与战斗场景切换时对象数量不会持续暴涨
2.  不再重复创建明显可复用的 LOVE 对象

### 任务 W3

文件重点：
script/resources/map\_class.lua

目标：
优化地图分块与遮罩回收策略。

完成标准：

1.  长时间跑图内存不持续膨胀
2.  不因频繁创建/释放 tile 导致卡顿尖峰

### 任务 W4

文件重点：
战斗全屏法术队列与粒子系统

目标：
确保动画与粒子结束后及时回收。

完成标准：

1.  连续施法后队列长度能回落
2.  长时间战斗不会出现明显积压

### 任务 W5

目标：
如有必要，利用已有低配模式和设置项做主动降级策略。

可降级对象：

1.  遮罩
2.  云雾
3.  粒子
4.  全屏法术

完成标准：

1.  低配模式能显著改善性能
2.  不会导致业务流程中断

## X 组：兼容层收敛与技术债整理

### 任务 X1

目标：
审计所有 backend selector、wrapper、stub。

分类结果应分为：

1.  必须长期保留
2.  可在交付前删除
3.  暂不删除但要写入已知限制

完成标准：

1.  不再存在来历不明的临时兼容代码
2.  兼容层职责边界清楚

### 任务 X2

目标：
清理阶段性开关。

重点对象：

1.  skipHeavySceneSystems
2.  skipFullBattleEffects
3.  skipComplexBattlePanels
4.  其他阶段性 fallback 开关

策略：

1.  仍需保留的迁入统一配置
2.  已无必要的删除

完成标准：

1.  配置面收敛
2.  运行路径不再高度分叉

### 任务 X3

目标：
收敛探针与日志。

重点：

1.  codex\_runtime\_probe
2.  codex\_unpacked\_probe
3.  其他阶段性探针

完成标准：

1.  保留正式诊断节点
2.  去除一次性调试噪音
3.  运行日志可读、可用于排障

### 任务 X4

目标：
输出技术债清单。

建议包含：

1.  未完全兼容的接口
2.  已降级的表现项
3.  仍依赖 legacy backend 的模块
4.  暂缓但可接受的问题

完成标准：

1.  后续维护者知道哪些问题是“已知未解决”
2.  不会把这些误判成新引入 bug

## Y 组：自动检查与回归体系

### 任务 Y1

文件：
tools/run\_migration\_checks.ps1 或新增 LOVE 回归入口

目标：
把 LOVE 迁移后的静态检查并入现有工具体系。

建议新增检查：

1.  LOVE 关键入口文件存在性
2.  backend selector 指向完整性
3.  stub 接口列表报告
4.  README 关键章节存在性

完成标准：

1.  一条命令可跑主要静态检查

### 任务 Y2

目标：
建立 LOVE 运行回归脚本或固定手工回归顺序。

覆盖流程建议：

1.  启动 smoke scene
2.  进入主场景
3.  打开公告
4.  打开设置
5.  走登录/注册/建角最小流程
6.  进入战斗
7.  退出并保存

完成标准：

1.  回归顺序固定
2.  不靠临场想到哪测到哪

### 任务 Y3

目标：
输出回归报告模板。

建议字段：

1.  测试日期
2.  测试环境
3.  通过项
4.  失败项
5.  日志或截图定位
6.  是否阻塞交付

完成标准：

1.  每次回归都有统一记录格式
2.  结果可追踪、可对比

### 任务 Y4

目标：
复用并扩展现有静态检查脚本。

重点脚本：

1.  tools/check\_require\_paths.ps1
2.  tools/verify\_module\_references.ps1
3.  tools/scan\_chinese\_identifiers.ps1

完成标准：

1.  LOVE 新增入口也被纳入检查
2.  工具体系不分裂

## Z 组：README、文档与最终交付资料

### 任务 Z1

文件：README.md

目标：
重写为 LOVE2D 迁移后的总入口文档。

建议章节：

1.  项目简介
2.  当前架构：GGE 解析 + LOVE2D 渲染
3.  运行前提
4.  启动方式：legacy / LOVE
5.  已支持能力
6.  未支持或已降级能力
7.  验证步骤
8.  已知问题
9.  维护建议

完成标准：

1.  README 可独立指导运行、验证、维护

### 任务 Z2

建议新增：
docs/love2d\_migration\_delivery\_report.md

目标：
形成 LOVE2D 迁移最终交付报告。

建议内容：

1.  各里程碑完成情况
2.  核心改动摘要
3.  验证结果
4.  剩余限制
5.  后续建议

完成标准：

1.  LOVE2D 迁移有独立交付报告
2.  不与中文英文化历史报告混在一起

### 任务 Z3

建议新增：
docs/love2d\_runbook.md

目标：
形成运行和验证手册。

建议内容：

1.  LOVE 安装位置要求
2.  启动方式
3.  常见问题排查
4.  probe/log 文件位置
5.  基础验证顺序

完成标准：

1.  新接手者可按手册独立运行与排障

### 任务 Z4

目标：
沿用现有阶段报告模板，补齐 LOVE 迁移最终版交付记录。

参考：
docs/delivery\_report\_20260405.md

完成标准：

1.  历史阶段与最终阶段文档链条连续

## AA 组：最终验收门禁与回退机制

### 任务 AA1

目标：
定义最终交付门禁清单。

建议最低门槛：

1.  程序可启动
2.  主场景可见
3.  公告/设置可打开
4.  登录/注册/建角至少一条表单链可用
5.  可进入战斗
6.  基础音效可播放
7.  退出可保存
8.  README 与交付文档完整

完成标准：

1.  有明确 Go / No-Go 标准

### 任务 AA2

目标：
定义失败信号与缺陷分级。

建议分级：

1.  P0
    启动崩溃
    主场景黑屏
    退出保存失败
2.  P1
    战斗不可进入
    表单不可输入
    地图表现严重错乱
3.  P2
    粒子缺失
    公告滚动异常
    云雾/遮罩/全屏法术降级

完成标准：

1.  交付时缺陷分级统一
2.  不会因为标准不清而争议

### 任务 AA3

目标：
定义回退路径。

回退维度建议：

1.  切回 legacy backend
2.  关闭全屏法术、粒子、遮罩等高级表现
3.  切回 smoke scene 或最小主场景路径

完成标准：

1.  最终验收失败时可快速降级
2.  不需要现场救火式修复

### 任务 AA4

目标：
定义最终人工验收顺序。

建议顺序：

1.  启动
2.  主场景
3.  公告/设置
4.  登录/注册/建角
5.  战斗
6.  退出保存
7.  重启验证

完成标准：

1.  最终演示和验收有统一顺序
2.  结果可复现

## 第五里程碑验收标准

完成后至少要满足：

1.  长时间运行主场景与地图切换后，资源曲线稳定
2.  高开销场景不再出现明显对象泄漏或持续积压
3.  一键检查入口可输出稳定结果
4.  README、runbook、交付报告齐全且一致
5.  可按门禁清单给出明确“可交付 / 不可交付”结论

## 第五里程碑风险控制

### 性能与功能冲突

如果性能优化与功能表现冲突：

1.  先保证流程稳定
2.  再追求表现一致
3.  必要时正式降级，不硬撑

### 高级表现不稳定

如果某些高级表现无法在收尾期稳定：

1.  正式降级
2.  写入 README 和交付报告
3.  不带病交付

### 自动化覆盖不足

如果运行回归难以完全自动化：

1.  至少建立固定人工验收手册
2.  建立统一报告模板
3.  保证结果可追踪

### 收尾阶段删除兼容层风险

如果删除 wrapper 或 stub 风险太大：

1.  不要在收尾期大规模删
2.  先标记技术债
3.  交付后再做二次清理更安全

## 现在整套计划的状态

目前你已经有完整五阶段路线：

1.  第一里程碑：LOVE 最小可运行闭环
2.  第二里程碑：主场景可视化接入
3.  第三里程碑：可交互业务链与退出持久化闭环
4.  第四里程碑：体验一致性与高级表现补全
5.  第五里程碑：性能收敛、验证体系与最终交付

这已经是一套完整的从 0 到交付的实施计划，足够细到代码层面，也足够拿去拆工、排期和交接。

如果你还要继续，我建议下一步做这两个方向之一：

1.  输出整套风险与回退矩阵
    适合直接给执行团队和验收方使用

2.  输出按周排期版
    把五个里程碑进一步拆成周任务、依赖和并行关系

如果只选一个，我建议先做第 1 个。



***

**风险矩阵**

1.  第一里程碑：LOVE 最小链路

*   核心风险：启动链、路径/编码兼容、最小纹理/文字/精灵实现、输入语义、退出保存链。
*   失败信号：无法进入首帧；smoke\_scene 黑屏；点击状态错误；退出后没有保存探针。
*   首选降级：切回 smoke\_scene 专用路径；视频和高级纹理能力全部降为 stub；先只保留窗口、清屏、图片、中文、基础点击。
*   回退落点：LOVE + smoke\_scene + 最小资源/文字/输入闭环。
*   放行条件：首帧稳定、最小图片和中文可见、点击可读、quit 链有日志。

1.  第二里程碑：主场景可视化与资源链接入

*   核心风险：loader\_class 资源链分叉；animation\_resource 有帧但不出图；map\_class 层级错乱；Lua GUI 骨架语义不稳。
*   失败信号：真实动画或纹理对象无法返回；地图显示错层严重；GUI 可加载但不可交互。
*   首选降级：只接图片和动画主路径；地图只保留地表块和基础角色；GUI 只保留窗口、按钮、标签。
*   回退落点：真实资源可加载 + 单窗口/单地图视野可显示。
*   放行条件：至少一条真实 WDF 动画可显示；地图基础块稳定；一个真实窗口和按钮可用。

1.  第三里程碑：交互流程、战斗、音频、持久化

*   核心风险：登录/注册/建角表单链；battle\_scene 耦合过大；audio 语义不一致；退出时序导致未落盘。
*   失败信号：表单无法输入或提交；退出后 SQLite 未写入；战斗不可进入；音效对象存在但播放异常。
*   首选降级：先只打通 login；战斗开启最小模式，关闭复杂面板和全屏特效；音频先保攻击/施法/挨打三类；优先修 quit 顺序，不动仓库结构。
*   回退落点：标题 -> 单一表单流程 -> 最小战斗壳 -> 退出保存。
*   放行条件：至少一条表单链可完整走通；最小战斗画面可见；至少一项关键数据可保存并重启读回。

1.  第四里程碑：体验补全与高级表现

*   核心风险：富文本和公告滚动；地图遮罩、云雾、飞行层；全屏法术、粒子、环境特效；设置项与后端联动。
*   失败信号：公告不可滚动或布局错乱；遮罩/层级大范围错误；特效残留导致掉帧；设置面板显示但不生效。
*   首选降级：富文本优先保内容和基础颜色；高级表现逐项开关接入；无法还原的特效统一用帧动画或静态效果替代；先保证设置写入与后端联动。
*   回退落点：主流程正确，高级表现可按开关降级。
*   放行条件：公告可读可滚；遮罩和飞行达到基本可接受；至少一类全屏法术和一类粒子可用，且能关闭降级。

1.  第五里程碑：性能、验证体系、最终交付

*   核心风险：兼容层和临时开关积累；没有采样点导致性能优化失真；自动检查和实际运行结论不一致；文档口径分裂。
*   失败信号：最终门禁仍有启动崩溃、黑屏、退出不保存；长时间运行后对象数和内存不回落；检查全绿但人工回归失败；文档未写清降级项。
*   首选降级：不在收尾阶段大规模删 wrapper；优先用缓存、对象复用、低配开关收敛性能；运行态缺口落到人工验收手册；README、runbook、delivery report 统一事实源。
*   回退落点：功能稳定优先、表现有限降级、边界明确可交付。
*   放行条件：Go/No-Go 门禁全部可复现；自动检查和人工回归各有一套稳定流程；三类文档内容一致。

**跨阶段执行规则**

1.  阻塞规则

*   任一里程碑存在 P0，不进入下一里程碑主体开发。
*   存在 P1 时，只允许做小范围探索，不切主路径。
*   P2 可以带入下一阶段，但必须进入技术债清单，并写明用户感知影响。

1.  统一回退规则

*   启动链失效时，第一目标永远是恢复最短可运行链路。
*   退出保存不可靠时，保存闭环立即升为阻塞问题。
*   高级表现导致性能雪崩时，先关高级表现，不为视觉一致性牺牲主流程。

1.  统一交付规则

*   每个里程碑都同步更新“已支持 / 未支持 / 已降级”。
*   每个里程碑都要留下最小可复现验证路径。
*   每个里程碑都要明确当前稳定回退点。

如果继续下一步，最合适的是：

1.  我把这份矩阵再展开成“P0/P1/P2 缺陷分级与处理 SLA”版本
2.  我把五个里程碑改写成“按周排期 + 并行依赖图”版本


    ***

