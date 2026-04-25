--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19//

--======================================================================--
local 场景类_场景 = class()
local ceil = math.ceil
local floor = math.floor
local sort = table.sort
local require = require
local pairs = pairs
local insert = table.insert
local bs = require("script/resources/backend_selector")
local _isLove = bs.isLoveBackend()
local txk = 引擎.特效库
local mousea = 引擎.鼠标按下
local mouseb = 引擎.鼠标弹起
local ARGB = ARGB
local type = type
local remove = table.remove
local xys = 生成XY
local 杀星出现计时 = 0
local tp
local fsb
if not _isLove then
	fsb = require("script/resources/FSB")
end
local function 音效类_(文件号,资源包,子类)
local 当日时间 = getTodayTimeStamp()
	if not _isLove and 文件号 ~= nil and 文件号 ~= 0 and tp.系统设置.声音设置[4] then
		fsb(tp.资源:读数据(资源包,文件号)):播放(false)
	end
end
function 场景类_场景:初始化()
	--进入时 40M
	-- 初始化加载

	self.资源 = require("script/resources/loader_class")(self)
	self.资源:打开()
	local 资源 = self.资源
	if fsb then fsb(nil,nil,self) end
	-- 初始化缓存数据
	self.资源缓存 = {} -- 已加载的was资源将保存在这里，避免重复读取
	self._dh自适应1 = require("script/system_class/dhzsy1")
	self._滑块 =  require("script/system_class/slider")
	self._dh自适应 = require("script/system_class/dhzsy")
	self._按钮 = require("script/system_class/button")
	self._小型选项栏 = require("script/system_class/small_option_bar")
    local 当日时间 = getTodayTimeStamp()
	local 当前时间 = os.time()
	local 天亮时间 = FormatTime(当日时间,0,6)--自己定义天亮时间
	local 天黑时间 = FormatTime(当日时间,0,19)
	local 夜景地图开关 = false
	if 当前时间>=天亮时间 and 当前时间<=天黑时间 then
	    夜景地图开关 = false
	else
	    夜景地图开关 = true
	end
	--local bqs = {}
	self.包子表情动画 = {}
	for i=1,211 do
		if 表情数据库[i]~=nil then
		    self.包子表情动画[i-1] = 资源:载入('dhbq.wdf',"网易WDF动画",表情数据库[i])
		end

	end
    self.飞行=false
	self.飞行高度 = 1
	self.飞行冷却=0
	self._丰富文本 = require("script/system_class/rich_text")
	self._丰富文本2 = require("script/system_class/rich_text")
	self._丰富文本3 = require("script/system_class/new_text_class")
	-- self._丰富文本4 = require("script/system_class/new_text_class")
	-- self._丰富文本5 = require("script/system_class/new_text_class")
	-- self._丰富文本6 = require("script/system_class/new_text_class")
	self._列表 = require("script/system_class/list_view")
	-- 系统
	self._物品格子 = require("script/display/item_slot")
	self._技能格子 = require("script/display/skill_slot")
	-- 内存
	self._物品 = require("script/display/item")
	self._技能 = require("script/display/skill")
	self._宝宝 = require("script/attribute_control/pet")
	self._队伍 = require("script/attribute_control/team_memory")
	--加载WDF资源后 48M
	-- 初始化字体表
	local wz = _isLove and require("script/resources/love_text_class") or require("gge_text_class")
	self.文字类=wz
		self.字体表 = {
		普通字体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,false,false),
		普通字体_ = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",13,false,false,false),
		普通字体__ = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",12.5,false,false,false),
		普通字体16= wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,false,false),
		普通字体粗= wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,true,false,true),
		提示字体2 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",18,false,false,false),
		普通字体12号 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",12,false,false,false),
		普通字体14号 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,false,false),
		普通字体15号 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",12,false,false,false),
		simsun=wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",18,false,false,true),
		描边字体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,true,false),
		描边字体2 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,true,false),
		道具数量 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,false,true),
		道具字体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",21,true,false,true),
		人物字体 = wz.创建('wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf',16,false,false,true),
		人物字体_ = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,false,false),
		人物字体1 = wz.创建(wdf配置.."/font/simsun.ttc",16,false,false,true),--特大字体fzlbjw.ttf
		时间字体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 15,false,false,true),
		时间字体18 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 18,false,false,true),
		大话字体 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,true,true,false),
		大话字体1号 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,true,true,false),
		大话字体7 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,true,true,false),
		大话字体2 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 16,false,false,true),
		大话字体8 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 16,false,false,true),
		大话字体4 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 18,false,false,true),
		大话字体10 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 12,false,false,false),--按钮字体
		提示字体 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 18,false,false,true),--按钮字体
		大话字体3 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 16,false,false,true),
		大话字体6 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 14,false,false,true),
		大话字体5 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 32,true,false,true),
		大话字体7 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 25,false,false,true),
		方正简体14号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,false,true),
		汉仪楷体14号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,false,true),
		方正简体20号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",20,false,false,true),
		方正简体18号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",18,false,false,true),
		方正简体16号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,false,true),
		普通字体14号描边 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,true,false),
		汉仪楷体16号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,false,true),
        汉仪楷体18号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",18,false,false,true),
        汉仪楷体24号   = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",24,false,false,true),
        普通字体13号 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",13,false,false,false),
        普通字体15号粗体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",15,false,false,true),
        普通字体16号粗体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",16,false,false,true),
        普通字体27号粗体 = wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",30,false,false,true),
		战斗回合字体 =wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 18,false,false,true),
	}
	--加载字体表后 69M
	self.字体表.大话字体:置描边颜色(-16777216)--这个是字体颜色0xFFFF0000-16进制
	self.字体表.大话字体7:置描边颜色(-16777216)
	self.字体表.大话字体2:置颜色(0xFFBBA54B)
	self.字体表.大话字体3:置颜色(0xFFBBA54B)
	self.字体表.道具数量:置颜色(0xFF9f9890)
	self.字体表.时间字体:置颜色(0xFFc5c6c7)
	self.字体表.大话字体4:置颜色(0xFFBBA54B)
	摊位文字=wz.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,false,false)
	摊位文字:置颜色(0xFFBBA54B)
	名称字体=self.字体表.人物字体
	self.字体表.道具字体:置字间距(3.8)
	self.字体表.描边字体:置描边颜色(-16777216)
	self.字体表.描边字体:置颜色(4294967295)
	self.字体表.描边字体2:置描边颜色(-16777216)
	self.字体表.描边字体2:置颜色(0xFFBBA54B)
	self.字体表.提示字体:置颜色(4278255360)
	self.字体表.simsun:置颜色(白色)
	self.字体表.普通字体14号描边:置描边颜色(-16777216)

    --self.字体表.普通字体27号粗体:置颜色(0xFFBBA54B)

	local fc = self._dh自适应.创建()
	fc:加载(self)
	local fc = self._dh自适应1.创建()
	fc:加载(self)
	local fc = self._队伍()
	fc:置根(self)

	-- 初始化时间
	self.当前地图 = 0
	-- 初始化队伍打开
	self.队伍 = {}
	self.称谓 = {"梦幻测试"}
	self.当前称谓 = "无称谓"
	-- 初始化阵型
	self.阵型 = 1
	self.阵型表 = {[1]={"无阵型",true,0},[2]={"天覆阵",false,0},[3]={"地载阵",false,0},[4]={"风扬阵",false,0},[5]={"云垂阵",false,0},[6]={"龙飞阵",false,0},[7]={"虎翼阵",false,0},[8]={"鸟翔阵",false,0},[9]={"蛇蟠阵",false,0},[10]={"鹰啸阵",false,0},[11]={"雷绝阵",false,0}}
	self.地图 = nil
	-- 初始化宠物
	self.宠物 = {模型="生肖猪",名称="生肖猪",等级=1,最大等级=40,耐力=5,最大耐力=5,经验=1,最大经验=10,领养次数=0}
	-- 初始化游戏组件
	self.道具列表 = {}
	self.法宝列表 = {}
	self.法宝 = {}
	self.任务列表 = {}
	self.人物仓库 = {}
	self.召唤兽仓库 = {}
	self.道具仓库 = {}
	self.辅助技能 = {}
	self.房屋数据 = {}
	self.置顶特效={}
	self.金钱 = 0
	self.仙玉 = 0
	self.储备 = 0
	self.积分 = 3000
	self.存银 = 0
	self.摄妖香开启 = false
	self.摄妖香剩余功效时辰 = 0
	self.双倍剩余时间=0
	self.变身卡剩余时间=0
	self.红瓶子=0
	self.蓝瓶子=0
	self.强法符文时间=0
	self.抗性符文时间=0
	self.增益符文时间=0
	-- self.蓝瓶子=0
	-- self.蓝瓶子=0
	self.队伍数据={}
	-- 初始化剧情开关
	self.日常挂机={小鬼={开关=false,进度=0},鬼王={开关=false,进度=0},天庭={开关=false,进度=0},修罗={开关=false,进度=0},降魔={开关=false,进度=0},开启=false}
	self.剧情开关 = {宝图=false,抓鬼=false,师门=false,押镖=false,四季=false,十五门=false,保卫长安=false,进入副本=false,副本=false,跑环=false,跑环开始=false,十二生肖=false,飞升=false,禁止飞行=false,禁止Npc=false,帮派=nil,飞行=true,任务追踪=true}
	self.剧情进度 = {抓鬼=0,师门=0,押镖=0,剧情=0,十五门=0,抽奖次数=0,副本积分=0,四季积分=0,十五门积分=0,保卫长安积分=false}
	-- 加载资源
	self.战斗文字 = {{},{},{},{},{}}
	for n=1,10 do
		self.战斗文字[1][n] = 资源:载入('dhsz.wdf',"网易WDF动画",0x00000109)--伤害字
		self.战斗文字[1][n].当前帧 = n-1
		self.战斗文字[1][n]:更新纹理()
		self.战斗文字[2][n] = 资源:载入('dhsz.wdf',"网易WDF动画",0x00000110)--加血字
		self.战斗文字[2][n].当前帧 = n-1
		self.战斗文字[2][n]:更新纹理()
		self.战斗文字[3][n] = 资源:载入('dhsz.wdf',"网易WDF动画",0x00000112)--加血字
		self.战斗文字[3][n].当前帧 = n-1
		self.战斗文字[3][n]:更新纹理()
		-- self.战斗文字[4][n] =资源:载入('misc.wdf',"网易WDF动画",0x0512F7DA)--中 外红内白字
		-- self.战斗文字[4][n].当前帧 = n-1
		-- self.战斗文字[4][n]:更新纹理()
	end
	self.战斗文字[1][11]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000090)--伤害字-
	self.战斗文字[1][12]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000102)--伤害字狂暴
	self.战斗文字[1][13]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000104)--伤害字致命
	self.战斗文字[1][14]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000103)--伤害字吸收
	self.战斗文字[2][11]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000111)--加血字+
	self.战斗文字[3][11]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000113)--掉篮字-
	local szu={0x00C438F8,0x000B29F4,0xCCA124FE,0x8F1C6C0C,0x04DAF93C,0x05F22116,0x6F2478B4,0x193EE909,0x39A3DE45,0x4E832906}--读秒字体
	for i=1,10 do
		self.战斗文字[5][i] =资源:载入('dhsz.wdf',"网易WDF动画",szu[i])
	end

	local 背景资源 = {0x00000036,0x00000033,0x00000034,0x00000035,0x00000037,0x00000163,0x00000165,0x00000166}

	self.外部聊天框 = 资源:载入('mj.wdf',"网易WDF动画",背景资源[外置背景])--0x00000036
	self.外部条=资源:载入('hmui.wdf',"网易WDF动画",0x00000072)
	self.外部聊天框:置区域(0,0,360,全局游戏高度+全局游戏y差)--可以充填
	self.物品格子焦点_ = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000147)
	self.物品格子确定_ = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000146)
	self.物品格子禁止_ = 资源:载入('cestup.wdf',"网易WDF动画",0x4138B067)
    self.仙器标识 = 资源:载入("image/000/32.png","图片")
    self.神兵标识 = 资源:载入("image/000/33.png","图片")
	self.装备框_ = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000218)
	self.装备框2_ = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000219)
	self.装备框3_ = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000377)
	self.禁交易_ = 资源:载入('dhsz.wdf',"网易WDF动画",0x00000120)

	self.提示框 = self._dh自适应.创建(6,1,1,1,3,9)
    self.大话提示框 = self._dh自适应.创建(6,1,1,1,3,9)
	self.大话提示框1 = self._dh自适应1.创建(6,1,1,1,3,9)
	-- self.大话提示框2 = self._dh自适应.创建(6,1,1,1,3,9)
    self.队伍格子确定_ = 资源:载入('dhxui.wdf',"网易WDF动画",0x00000345)
	self.取消自动=self._按钮(self._dh自适应.创建(11,4,100,24,1,3),0,0,3,nil,nil,"关闭寻怪")
	self.取消自动:置偏移(5,-3)

	--摊位=资源:载入('dhdh.wdf',"网易WDF动画",0x00000374)
	摊位=资源:载入('dhxui.wdf',"网易WDF动画",0x00000520)
    -- 中摊位=资源:载入('addon.wdf',"网易WDF动画",0x6D33D98E)
    -- 大摊位=资源:载入('addon.wdf',"网易WDF动画",0x74786102)
	self.传送点 =  资源:载入('dhdh.wdf',"网易WDF动画",0x00000210)
	self.画线 = 资源:载入('cestup.wdf',"网易WDF动画",0xA1442425)

  if _isLove then
	-- LOVE 模式：跳过重度 GUI/FFI/网络/音频初始化
	local _noop = function() end
	local _stubMT = { __index = function(t, k)
		local v = rawget(t, k)
		if v ~= nil then return v end
		return _noop
	end }
	local love_audio = require("script/resources/love_audio_class")
	FMOD类2 = love_audio
	FMOD类3 = love_audio
	FMOD类4 = love_audio
	FMOD类5 = love_audio
	FMOD类6 = love_audio
	self.窗口 = {}
	self.窗口_ = {}

	-- Sprint 3: 窗口注册系统
	self.窗口系统 = {
		注册表 = {},  -- name → factory function
		实例 = {},    -- name → window instance (lazy-created)
	}
	function self.窗口系统:注册(name, factory)
		self.注册表[name] = factory
	end
	function self.窗口系统:创建(name, ...)
		local factory = self.注册表[name]
		if not factory then return nil end
		local win = factory(...)
		self.实例[name] = win
		return win
	end
	function self.窗口系统:打开(name, ...)
		local win = self.实例[name]
		if not win then
			win = self:创建(name, ...)
		end
		if win then
			if win.打开 then win:打开() else win._visible = true end
		end
		return win
	end
	function self.窗口系统:关闭(name)
		local win = self.实例[name]
		if win then
			if win.关闭 then win:关闭() else win._visible = false end
		end
	end
	function self.窗口系统:切换(name, ...)
		local win = self.实例[name]
		if not win then
			return self:打开(name, ...)
		end
		if win._visible then
			self:关闭(name)
		else
			self:打开(name, ...)
		end
		return win
	end
	function self.窗口系统:取窗口(name)
		return self.实例[name]
	end
	function self.窗口系统:预热(nameList)
		for _, name in ipairs(nameList) do
			if not self.实例[name] then
				self:创建(name)
			end
		end
	end
	图像类 = nil
	包围盒 = nil
	文字类 = wz
	按钮类 = nil
	self.角色坐标 = xys()
	self.进程 = 0
	self.战斗中 = false
	self.人物选中 = false
	self.选中UI = false
	self.隐藏UI = false
	self.禁止通行 = false
	self.消息栏焦点 = false
	self.按钮焦点 = false
	self.下一次确定 = false
	self.按下中 = false
	self.第一窗口移动中 = false
	self.第二窗口移动中 = false
	self.运行时间 = 0
	self.渐变音量 = 0
	self.音乐开启 = false
	self.音效开启 = false
	self.场景特效 = false
	self.称谓特效 = false
	self.足迹特效 = false
	self.光环特效 = false
	self.UI特效 = false
	self.翅膀特效 = false
	self.坐骑特效 = false
	self.快捷技能显示 = false
	self.第二次删除 = 0
	self.梦幻指引 = {}
	self.坐骑列表 = {}
	self.任务Npc = {}
	self.可对话 = true
	self.所在窗口 = 0
	self.队伍 = {}
	self.称谓 = {"LOVE测试"}
	self.当前称谓 = "无称谓"
	self.当前地图 = 0
	self.道具列表 = {}
	self.法宝列表 = {}
	self.法宝 = {}
	self.任务列表 = {}
	self.置顶特效 = {}
	self.金钱 = 0
	self.仙玉 = 0
	self.储备 = 0
	self.积分 = 0
	self.恢复UI = false
	self.场景黑屏保护帧数 = 0
	self.鼠标 = nil
	self.喊话 = nil
	self.飞行 = false
	self.飞行高度 = 1
	self.系统设置 = {声音设置 = {0,0,false,false}, 战斗设置 = {"一级药",30,30,true,true}}

	-- LOVE 模式: 继续创建启动链 UI (不再 early-return)
	self.窗口_ = {}
	-- 提前设置全局 tp, 版本, 图像类 — safecreate 的模块需要这些
	tp = self
	rawset(_G, "tp", self)
	if not rawget(_G, "版本") then rawset(_G, "版本", "LOVE2D-SP-1.0") end
	if not rawget(_G, "图像类") then
		图像类 = function(path)
			if type(path) ~= "string" or path == "" then
				return setmetatable({}, _stubMT)
			end
			local ok, image = pcall(function()
				return self.资源:载入(path, "图片")
			end)
			if ok and image then
				return image
			end
			return setmetatable({}, _stubMT)
		end
	end
	-- LOVE 模式下保持与经典链路一致: 按钮类使用 core_base/button_class
	-- 该按钮类依赖全局 包围盒, 这里一并补齐，避免频道按钮等文本按钮无法创建/显示
	if not rawget(_G, "包围盒") then
		包围盒 = require("script/core_base/bounding_box_class")
	end
	按钮类 = (function()
		local ok, m = pcall(require, "script/core_base/button_class")
		return ok and m or nil
	end)()

	local function makeStubUI(seed)
		return setmetatable(seed or {}, _stubMT)
	end

	-- LOVE 模式: 尝试加载真实 bootstrap 前台模块, 失败时回退 stub
	local _writeProbe = rawget(_G, "writeProbe") or function(text)
		pcall(function()
			if love and love.filesystem then
				love.filesystem.append("codex_love_probe.txt", os.date("[%Y-%m-%d %H:%M:%S] ") .. tostring(text) .. "\r\n")
			end
		end)
	end
	local function tryLoadBootstrap(modulePath, fallbackSeed)
		local ok, mod = pcall(require, modulePath)
		if ok and type(mod) == "table" and type(mod.创建) == "function" then
			local createOk, instance = pcall(mod.创建, self)
			if createOk and instance then
				_writeProbe("[bootstrap] loaded: " .. modulePath)
				return instance
			else
				_writeProbe("[bootstrap] 创建 failed: " .. modulePath .. " err=" .. tostring(instance))
			end
		else
			_writeProbe("[bootstrap] require failed: " .. modulePath .. " err=" .. tostring(mod))
		end
		return makeStubUI(fallbackSeed or {更新 = _noop, 显示 = _noop})
	end
	local function tryLoadGameplayWindow(name, modulePath, fallback)
		local function wrapRuntimeSafe(winName, instance)
			if type(instance) ~= "table" or type(instance.显示) ~= "function" then
				return instance
			end
			if instance.__love_safe_wrapped then
				return instance
			end
			local rawShow = instance.显示
			instance.__love_safe_wrapped = true
			instance.__love_runtime_disabled = false
			instance.显示 = function(selfWin, dt, x, y)
				if selfWin.__love_runtime_disabled then
					return
				end
				local okShow, errShow = pcall(rawShow, selfWin, dt, x, y)
				if not okShow then
					local _msg = "[game-window] runtime error: " .. tostring(winName) .. " err=" .. tostring(errShow)
					_writeProbe(_msg)
					pcall(function()
						local f = io.open("codex_runtime_probe.txt", "a")
						if f then
							f:write(os.date("[%Y-%m-%d %H:%M:%S] ") .. _msg .. "\r\n")
							f:close()
						end
					end)
					if tostring(winName) ~= "商店" then
						selfWin.__love_runtime_disabled = true
						selfWin.可视 = false
						_writeProbe("[game-window] runtime disabled: " .. tostring(winName))
					end
				end
			end
			return instance
		end
		local ok, mod = pcall(require, modulePath)
		if ok and type(mod) == "table" and type(mod.创建) == "function" then
			local createOk, instance = pcall(mod.创建, self)
			if createOk and instance then
				_writeProbe("[game-window] loaded: " .. name .. " <- " .. modulePath)
				return wrapRuntimeSafe(name, instance)
			end
			_writeProbe("[game-window] 创建 failed: " .. name .. " <- " .. modulePath .. " err=" .. tostring(instance))
		else
			_writeProbe("[game-window] require failed: " .. name .. " <- " .. modulePath .. " err=" .. tostring(mod))
		end
		return fallback
	end

	self.缓冲 = makeStubUI({更新 = _noop, 显示 = _noop})
	self.标题 = tryLoadBootstrap("script/bootstrap/title", {更新 = _noop, 显示 = _noop})
	self.公告 = tryLoadBootstrap("script/bootstrap/notice", {更新 = _noop, 显示 = _noop})
	self.注册 = makeStubUI({更新 = _noop, 显示 = _noop})
	self.分区 = tryLoadBootstrap("script/bootstrap/region", {更新 = _noop, 显示 = _noop})
	self.读取 = tryLoadBootstrap("script/bootstrap/select_role", {
		更新 = _noop,
		显示 = _noop,
		添加角色信息 = function(_, 角色列表)
			self._love角色列表 = 角色列表
		end,
	})
	self.退出 = tryLoadBootstrap("script/bootstrap/exit", {更新 = _noop, 显示 = _noop})
	local function tryLoadPrompt()
		local function _writeRuntimePrompt(line)
			pcall(function()
				local f = io.open("codex_runtime_probe.txt", "a")
				if f then
					f:write(os.date("[%Y-%m-%d %H:%M:%S] ") .. line .. "\r\n")
					f:close()
				end
			end)
		end
		local fallback = makeStubUI({
			更新 = _noop,
			显示 = _noop,
			道具行囊 = _noop,
			自定义 = _noop,
			写入 = _noop,
			寄存内容 = {},
			寄存内容2 = {},
		})
		local ok, mod = pcall(require, "script/display/prompt_class_1")
		if ok and type(mod) == "table" and type(mod.创建) == "function" then
			local okCreate, instance = pcall(mod.创建, self)
			if okCreate and instance then
				_writeProbe("[prompt] loaded: script/display/prompt_class_1")
				_writeRuntimePrompt("[prompt] loaded: script/display/prompt_class_1")
				if type(rawget(instance, "寄存内容")) ~= "table" then instance.寄存内容 = {} end
				if type(rawget(instance, "寄存内容2")) ~= "table" then instance.寄存内容2 = {} end
				return instance
			end
			_writeProbe("[prompt] 创建 failed: script/display/prompt_class_1 err=" .. tostring(instance))
			_writeRuntimePrompt("[prompt] create failed: script/display/prompt_class_1 err=" .. tostring(instance))
		else
			_writeProbe("[prompt] require failed: script/display/prompt_class_1 err=" .. tostring(mod))
			_writeRuntimePrompt("[prompt] require failed: script/display/prompt_class_1 err=" .. tostring(mod))
		end
		return fallback
	end
	self.提示 = tryLoadPrompt()
	if type(rawget(self.提示, "寄存内容")) ~= "table" then self.提示.寄存内容 = {} end
	if type(rawget(self.提示, "寄存内容2")) ~= "table" then self.提示.寄存内容2 = {} end

	-- 登录和创建角色: 首轮绕过 (依赖 ggeui 输入框)
	-- 用最小 stub 避免 nil 崩溃
	local function makeStubUI()
		return setmetatable({
		         账号输入框 = setmetatable({ 取文本 = function() return "" end }, _stubMT),
		         密码输入框 = setmetatable({ 取文本 = function() return "" end }, _stubMT)
		}, _stubMT)
	end
	self.登陆 = makeStubUI()
	self.创建 = makeStubUI()

	-- 鼠标和喊话
	local function makeCursorStub()
		return setmetatable({
			更新 = _noop,
			显示 = _noop,
			置鼠标 = _noop,
			还原鼠标 = _noop,
			取当前 = function() return "普通" end,
		}, _stubMT)
	end
	local function tryLoadLoveCursor()
		local okMod, mouseMod = pcall(require, "script/display/mouse")
		if okMod and type(mouseMod) == "table" and type(mouseMod.创建) == "function" then
			local okCreate, cursor = pcall(mouseMod.创建, self)
			if okCreate and cursor then
				_writeProbe("[cursor] loaded: script/display/mouse")
				return cursor
			end
			_writeProbe("[cursor] 创建 failed: script/display/mouse err=" .. tostring(cursor))
		else
			_writeProbe("[cursor] require failed: script/display/mouse err=" .. tostring(mouseMod))
		end
		return makeCursorStub()
	end
	self.鼠标 = tryLoadLoveCursor()
	self.喊话 = makeStubUI({更新 = _noop, 显示 = _noop})

	-- 提示音/窗口音 (LOVE audio)
	local love_audio = require("script/resources/love_audio_class")
	self.提示音 = love_audio(wdf配置.."/Audio/提示.wav",2,nil,nil,0)
	self.窗口音开 = love_audio(wdf配置.."/Audio/开启窗口.mp3",2,nil,nil,0)
	self.窗口音关 = love_audio(wdf配置.."/Audio/关闭窗口.mp3",2,nil,nil,0)

	-- 音乐
	self.音乐 = self.资源:载入(wdf配置.."/Audio/主题.mp3","音乐",nil)
	self.音乐开启 = false
	self.音效开启 = false

	-- 物品格子焦点占位 (进程4显示时访问)
	self.物品格子焦点_ = {
		更新 = function() end,
		显示 = function() end,
	}

	-- 场景占位 (进程4时 self.场景:显示 被调用)
	if not self.场景 then
		self.场景 = setmetatable({ 显示 = _noop, 过度精灵 = nil }, _stubMT)
	end

	-- 传送点占位 (显示函数全局调用 self.传送点:更新)
	self.传送点 = setmetatable({ 更新 = _noop, 显示 = _noop }, _stubMT)

	-- 日常挂机状态
	self.日常挂机 = {小鬼={开关=false,进度=0},鬼王={开关=false,进度=0},天庭={开关=false,进度=0},修罗={开关=false,进度=0},降魔={开关=false,进度=0},开启=false}

	-- 大话提示框 stub (进程4 提示寄存内容时调用)
	self.大话提示框 = setmetatable({ 置宽高 = _noop, 显示 = _noop }, _stubMT)

	-- 进程4 所需窗口对象集 (LOVE 真实窗口)
	local love_window = require("script/gui/love_window_class")
	local love_progress = require("script/gui/love_progress_class")
	local love_list = require("script/gui/love_list_class")
	local love_button = require("script/gui/love_button_class")

	local sw = love.graphics.getWidth()
	local sh = love.graphics.getHeight()

	-- Sprint 3: 窗口工厂注册
	self.窗口系统:注册("人物框", function()
		local win = love_window("人物框", 8, 72, 190, 120, {标题="人物信息", 可拖拽=true})
		win:置显示回调(function(w, dt)
			local ax, ay = w:取绝对坐标()
			love.graphics.setColor(0.9, 0.85, 0.7, 1)
			local p = tp.队伍 and tp.队伍[1]
			if p then
				love.graphics.print(string.format("名称: %s", tostring(p.名称 or "?")), ax+8, ay+30)
				love.graphics.print(string.format("等级: %s  门派: %s", tostring(p.等级 or "?"), tostring(p.门派 or "?")), ax+8, ay+50)
				love.graphics.setColor(0.2, 0.7, 0.2, 0.9)
				local hpRatio = (p.气血 or 0) / math.max(1, p.最大气血 or 1)
				love.graphics.rectangle("fill", ax+8, ay+72, 170*hpRatio, 14, 2, 2)
				love.graphics.setColor(0.2, 0.4, 0.8, 0.9)
				local mpRatio = (p.魔法 or 0) / math.max(1, p.最大魔法 or 1)
				love.graphics.rectangle("fill", ax+8, ay+90, 170*mpRatio, 14, 2, 2)
				love.graphics.setColor(1,1,1,0.7)
				love.graphics.print(string.format("HP %d/%d", p.气血 or 0, p.最大气血 or 0), ax+12, ay+71)
				love.graphics.print(string.format("MP %d/%d", p.魔法 or 0, p.最大魔法 or 0), ax+12, ay+89)
			end
			love.graphics.setColor(1,1,1,1)
		end)
		win._visible = true
		return win
	end)

	self.窗口系统:注册("快捷技能栏", function()
		local skillBarW = 400
		local win = love_window("快捷技能栏", (sw-skillBarW)/2, sh-60, skillBarW, 52, {标题="", 可拖拽=false})
		win._标题高度 = 0
		win:置显示回调(function(w, dt)
			local ax, ay = w:取绝对坐标()
			love.graphics.setColor(0.15, 0.15, 0.22, 0.9)
			love.graphics.rectangle("fill", ax, ay, skillBarW, 52, 4, 4)
			love.graphics.setColor(0.4, 0.4, 0.5, 0.8)
			love.graphics.rectangle("line", ax, ay, skillBarW, 52, 4, 4)
			for i = 0, 9 do
				local sx = ax + 5 + i * 39
				local sy = ay + 5
				love.graphics.setColor(0.25, 0.25, 0.35, 0.8)
				love.graphics.rectangle("fill", sx, sy, 36, 36, 3, 3)
				love.graphics.setColor(0.5, 0.5, 0.6, 0.6)
				love.graphics.rectangle("line", sx, sy, 36, 36, 3, 3)
				love.graphics.setColor(0.5, 0.5, 0.5, 0.4)
				love.graphics.print(tostring(i), sx + 14, sy + 10)
			end
			love.graphics.setColor(1,1,1,1)
		end)
		win._visible = true
		return win
	end)

	self.窗口系统:注册("小地图", function()
		local win = love_window("小地图", sw-160, 72, 150, 150, {标题="小地图", 可拖拽=true})
		win:置显示回调(function(w, dt)
			local ax, ay = w:取绝对坐标()
			love.graphics.setColor(0.1, 0.15, 0.1, 0.8)
			love.graphics.rectangle("fill", ax+4, ay+26, 142, 118)
			love.graphics.setColor(0.3, 0.6, 0.3, 0.5)
			love.graphics.rectangle("fill", ax+4, ay+26, 142, 118)
			love.graphics.setColor(0, 0.8, 1, 1)
			love.graphics.circle("fill", ax+75, ay+85, 4)
			love.graphics.setColor(1,1,1,0.6)
			love.graphics.print("地图:" .. tostring(tp.当前地图 or "?"), ax+8, ay+125)
			love.graphics.setColor(1,1,1,1)
		end)
		win._visible = true
		return win
	end)

	self.窗口系统:注册("消息框", function()
		local win = love_window("消息框", 8, sh-180, 280, 110, {标题="消息", 可拖拽=true})
		win._visible = true
		return win
	end)

	self.窗口系统:注册("任务追踪栏", function()
		local win = love_window("任务追踪栏", sw-180, 230, 170, 200, {标题="任务追踪", 可拖拽=true})
		win:置显示回调(function(w, dt)
			local ax, ay = w:取绝对坐标()
			love.graphics.setColor(0.9, 0.85, 0.6, 0.8)
			if tp.任务列表 and #tp.任务列表 > 0 then
				for i, q in ipairs(tp.任务列表) do
					love.graphics.print(tostring(q.名称 or "任务"..i), ax+8, ay+28+(i-1)*20)
				end
			else
				love.graphics.print("暂无任务", ax+8, ay+50)
			end
			love.graphics.setColor(1,1,1,1)
		end)
		win._visible = true
		return win
	end)

	self.窗口系统:注册("对话栏", function()
		local win = love_window("对话栏", 295, sh-180, sw-480, 110, {标题="", 可拖拽=false})
		win._标题高度 = 0
		win._对话内容 = {}
		win:置显示回调(function(w, dt)
			local ax, ay = w:取绝对坐标()
			love.graphics.setColor(0.1, 0.1, 0.15, 0.85)
			love.graphics.rectangle("fill", ax, ay, w._width, w._height, 3, 3)
			love.graphics.setColor(0.35, 0.35, 0.45, 0.7)
			love.graphics.rectangle("line", ax, ay, w._width, w._height, 3, 3)
			local msgs = w._对话内容 or {}
			local startIdx = math.max(1, #msgs - 5)
			love.graphics.setColor(0.9, 0.9, 0.9, 0.9)
			for i = startIdx, #msgs do
				love.graphics.print(tostring(msgs[i]), ax+6, ay+4+(i-startIdx)*18)
			end
			love.graphics.setColor(1,1,1,1)
		end)
		win._visible = true
		return win
	end)

	-- Sprint 3: 通过注册系统创建首批窗口 + 兼容引用
	self.窗口系统:预热({"人物框", "快捷技能栏", "小地图", "消息框", "任务追踪栏", "对话栏", "系统消息窗口"})
	self.窗口.人物框 = self.窗口系统:取窗口("人物框")
	self.窗口.快捷技能栏 = self.窗口系统:取窗口("快捷技能栏")
	self.窗口.小地图 = self.窗口系统:取窗口("小地图")
	self.窗口.消息框 = self.窗口系统:取窗口("消息框")
	self.窗口.任务追踪栏 = self.窗口系统:取窗口("任务追踪栏")
	self.窗口.对话栏 = self.窗口系统:取窗口("对话栏")
	self.窗口.系统消息窗口 = self.窗口系统:取窗口("系统消息窗口")

	-- 其余窗口保持stub
	local function makeWindowStub()
		return setmetatable({_visible = false, 显示 = _noop, 更新 = _noop}, _stubMT)
	end
	self.窗口.底图框 = makeWindowStub()
	self.窗口.时辰 = makeWindowStub()
	self.窗口.文本栏 = makeWindowStub()
	self.窗口.人物状态栏 = makeWindowStub()
	self.窗口.炼化通知 = makeWindowStub()
	self.窗口.系统消息窗口 = makeWindowStub()
	local function makeDialogStub()
		return setmetatable({
			可视 = false,
			显示 = _noop,
			打开 = _noop,
			关闭 = _noop,
			文本 = _noop,
			下一页 = _noop,
			事件解析 = _noop,
			检查点 = function() return false end,
			选项解析 = _noop,
			初始移动 = _noop,
			开始移动 = _noop,
			剧情对话回调 = _noop,
		}, _stubMT)
	end

	-- 优先接入 GGE 原生主场景窗口，失败则保留 LOVE/stub 回退
	self.窗口.人物框 = tryLoadGameplayWindow("人物框", "script/HMCJ/character_frame", self.窗口.人物框)
	self.窗口.小地图 = tryLoadGameplayWindow("小地图", "script/HMCJ/mini_map", self.窗口.小地图)
	self.窗口.时辰 = tryLoadGameplayWindow("时辰", "script/HMCJ/time_indicator", self.窗口.时辰)
	self.窗口.消息框 = tryLoadGameplayWindow("消息框", "script/HMCJ/chat_box", self.窗口.消息框)
	self.窗口.对话栏 = tryLoadGameplayWindow("对话栏", "script/HMCJ/dialog_bar", self.窗口.对话栏)
	self.窗口.任务追踪栏 = tryLoadGameplayWindow("任务追踪栏", "script/HMCJ/quest_tracker_bar", self.窗口.任务追踪栏)
	self.窗口.快捷技能栏 = tryLoadGameplayWindow("快捷技能栏", "script/HMCJ/quick_skill_bar", self.窗口.快捷技能栏)
	self.窗口.底图框 = tryLoadGameplayWindow("底图框", "script/HMCJ/bottom_frame", self.窗口.底图框)
	self.窗口.文本栏 = tryLoadGameplayWindow("文本栏", "script/display/text_bar_1", self.窗口.文本栏)
	self.窗口.人物状态栏 = tryLoadGameplayWindow("人物状态栏", "script/HMUI/character_status_bar", self.窗口.人物状态栏)
	self.窗口.系统消息窗口 = tryLoadGameplayWindow("系统消息窗口", "script/HMUI/system_message_window", self.窗口.系统消息窗口)
	self.窗口.对话栏 = makeDialogStub()
	self.窗口系统.实例["对话栏"] = self.窗口.对话栏

	-- LOVE 模式：按需懒加载 GGE 窗口，覆盖底图按钮/快捷键触发的弹窗链路
	local windowModuleMap = {
		["抗性栏"] = "script/HMUI/resistance_bar",
		["道具行囊"] = "script/HMUI/item_bag",
		["召唤兽属性栏"] = "script/HMUI/summon_status_bar",
		["宝宝抗性栏"] = "script/HMUI/pet_resistance_bar",
		["宝宝技能栏"] = "script/HMUI/pet_skill_bar",
		["人物技能栏"] = "script/HMUI/character_skill_bar",
		["队伍栏"] = "script/HMUI/team_bar",
		["队伍申请表"] = "script/HMUI/team_request_list",
		["世界大地图"] = "script/HMCJ/world_map",
		["作坊总管"] = "script/HMUI/workshop_manager",
		["作坊"] = "script/HMUI/workshop",
		["商城"] = "script/HMUI/mall",
		["七十二变"] = "script/HMUI/transformation_panel",
		["灵宝"] = "script/HMUI/spirit_treasure",
		["坐骑"] = "script/HMUI/mount",
		["转生"] = "script/HMUI/rebirth_ui",
		["今世来生"] = "script/HMUI/karma_panel",
		["召唤兽物品栏"] = "script/HMUI/summon_item_bar",
		["系统设置"] = "script/HMUI/settings",
		["内丹"] = "script/HMUI/neidan_panel",
		["退出游戏"] = "script/HMUI/exit_game",
		["好友列表"] = "script/HMUI/friend_list",
		["任务栏"] = "script/HMUI/quest_bar",
		["系统消息窗口"] = "script/HMUI/system_message_window",
		["仙器炼化"] = "script/HMUI/celestial_refining",
		["打造界面"] = "script/HMUI/forge_ui",
		["表情窗口"] = "script/HMUI/emoji_window",
		["确认购买"] = "script/HMUI/confirm_purchase",
		["给予"] = "script/HMUI/give_item",
		["变身卡商店"] = "script/HMUI/transform_card_shop",
		["商店"] = "script/HMUI/shop",
		["摊位出售"] = "script/HMUI/stall_sell_class",
		["摊位购买"] = "script/HMUI/stall_buy_class",
		["交易"] = "script/HMUI/trade_class",
		["移交队长通知"] = "script/HMUI/captain_notice",
		["召唤兽提示栏"] = "script/HMUI/summon_prompt_class",
		["当铺"] = "script/HMUI/pawn_shop",
		["坐骑技能"] = "script/HMUI/mount_skill",
		["帮派"] = "script/HMUI/guild",
		["入帮申请"] = "script/HMUI/guild_apply",
		["召唤兽染色"] = "script/HMUI/summon_dyeing",
		["炼妖"] = "script/HMUI/alchemy_ui",
		["支援列表"] = "script/HMUI/support_list",
		["王元宝商店"] = "script/HMUI/wang_yuanbao_shop",
		["称谓"] = "script/HMUI/title_panel",
		["好友查看"] = "script/HMUI/friend_view",
		["好友消息"] = "script/HMUI/friend_info",
		["屏蔽频道"] = "script/HMUI/channel_block",
		["兑换商店"] = "script/HMUI/exchange_shop",
		["拆分"] = "script/HMUI/split_dialog",
		["输入栏"] = "script/HMUI/input_bar",
		["输入栏2"] = "script/HMUI/input_bar_2",
		["皇宫挑战"] = "script/HMUI/palace_challenge",
		["查找好友"] = "script/HMUI/find_friend",
		["召唤兽仓库"] = "script/HMUI/summon_storage",
		["宝石处理"] = "script/HMUI/gem_processing",
		["装备镶嵌"] = "script/HMUI/equipment_inlay",
		["排行榜"] = "script/HMUI/ranking_list",
		["孩子界面"] = "script/HMUI/child_ui",
		["宝宝装备打造"] = "script/HMUI/pet_equipment_forge",
		["宝宝装备重铸"] = "script/HMUI/pet_equipment_recast",
		["孩子技能"] = "script/HMUI/child_skill",
		["日历"] = "script/HMUI/calendar",
		["组合输入框"] = "script/scene/composite_input_box",
		["一键召唤"] = "script/HMUI/one_click_summon",
		["天梯"] = "script/ui/ladder",
		["存款"] = "script/HMUI/deposit",
		["取款"] = "script/HMUI/withdraw",
		["飞行驭器"] = "script/HMUI/flying_mount",
		["提示确认"] = "script/HMUI/prompt_confirm",
		["提示确认1"] = "script/HMUI/prompt_confirm",
		["累计充值"] = "script/HMUI/cumulative_recharge_ui",
		["修改名称"] = "script/HMUI/rename_settings",
		["帮派修正宗旨"] = "script/HMUI/guild_notice_edit",
		["地煞星"] = "script/HMUI/evil_star",
		["星符重铸"] = "script/HMUI/star_talisman_recast",
		["星芒兑换"] = "script/HMUI/star_glow_exchange",
		["快捷积分商店"] = "script/HMUI/quick_points",
		["快捷日常"] = "script/HMUI/quick_daily",
		["月卡"] = "script/HMCJ/monthly_card",
		["烧香界面"] = "script/HMUI/incense_ui",
	}
	setmetatable(self.窗口, {
		__index = function(tbl, key)
			local modulePath = windowModuleMap[key]
			if not modulePath then
				return nil
			end
			local fallback = makeWindowStub()
			local win = tryLoadGameplayWindow(tostring(key), modulePath, fallback)
			rawset(tbl, key, win)
			return win
		end
	})

	-- 选中窗口和移动标志
	self.选中窗口 = 0
	self.移动窗口 = false
	self.禁止关闭 = false

	tp = self
	return
  end

	require("script/data_center/scene_npc")
	self.假人库 = require("script/global/dummy_role_control")(self)
	图像类 = require("gge_image_class_1")
	包围盒 = require("script/core_base/bounding_box_class")
	文字类 = require("gge_text_class")
	按钮类 = require("script/core_base/button_class")
	物品数据库=require("script/game_data_center/item_database").创建()
	--table.print(物品数据库)
	self.窗口 = {-------这面都是加载的
		小地图 = require("script/HMCJ/mini_map").创建(self),--ID1
		对话栏 = require("script/HMCJ/dialog_bar").创建(self),
		文本栏 = require("script/display/text_bar_1").创建(self),
		人物框 = require("script/HMCJ/character_frame").创建(self),
		时辰 = require("script/HMCJ/time_indicator").创建(self),
		消息框 = require("script/HMCJ/chat_box").创建(self),
		系统消息窗口 = require("script/HMUI/system_message_window").创建(self),
		快捷技能栏 = require("script/HMCJ/quick_skill_bar").创建(self),
		任务追踪栏 = require("script/HMCJ/quest_tracker_bar").创建(self),
		底图框 = require("script/HMCJ/bottom_frame").创建(self),
		人物状态栏 = require("script/HMUI/character_status_bar").创建(self),--ID4
		抗性栏 = require("script/HMUI/resistance_bar").创建(self),--ID5
		道具行囊 = require("script/HMUI/item_bag").创建(self),--ID6
		召唤兽属性栏 = require("script/HMUI/summon_status_bar").创建(self),--ID7
		宝宝抗性栏 = require("script/HMUI/pet_resistance_bar").创建(self),--ID8
		宝宝技能栏 = require("script/HMUI/pet_skill_bar").创建(self),--ID9
		人物技能栏 = require("script/HMUI/character_skill_bar").创建(self),--ID10
		队伍栏 = require("script/HMUI/team_bar").创建(self),--ID11
		队伍申请表 = require("script/HMUI/team_request_list").创建(self),--ID12
		世界大地图= require("script/HMCJ/world_map").创建(self),--ID13
		作坊总管= require("script/HMUI/workshop_manager").创建(self),--ID14
		作坊= require("script/HMUI/workshop").创建(self),--ID15
		炼化通知= require("script/HMUI/refining_result_panel").创建(self),--ID16
		商城= require("script/HMUI/mall").创建(self),--ID17
		七十二变= require("script/HMUI/transformation_panel").创建(self),--ID18
		灵宝= require("script/HMUI/spirit_treasure").创建(self),--ID19
		坐骑= require("script/HMUI/mount").创建(self),--ID20
		转生= require("script/HMUI/rebirth_ui").创建(self),--ID21
		今世来生= require("script/HMUI/karma_panel").创建(self),--ID22
		召唤兽物品栏= require("script/HMUI/summon_item_bar").创建(self),--ID23
		系统设置= require("script/HMUI/settings").创建(self),--ID24
		内丹= require("script/HMUI/neidan_panel").创建(self),--ID25
		退出游戏= require("script/HMUI/exit_game").创建(self),--ID26
		好友列表= require("script/HMUI/friend_list").创建(self),--ID27
		任务栏 = require("script/HMUI/quest_bar").创建(self),--ID28
		仙器炼化 = require("script/HMUI/celestial_refining").创建(self),--ID29
		打造界面 = require("script/HMUI/forge_ui").创建(self),--ID30
		表情窗口 = require("script/HMUI/emoji_window").创建(self),--ID31
		确认购买 = require("script/HMUI/confirm_purchase").创建(self),--ID32
		给予 = require("script/HMUI/give_item").创建(self),--ID33
		变身卡商店 = require("script/HMUI/transform_card_shop").创建(self),--ID34
		商店 = require("script/HMUI/shop").创建(self),--ID35
		摊位出售 = require("script/HMUI/stall_sell_class").创建(self),--ID36
		摊位购买 = require("script/HMUI/stall_buy_class").创建(self),--ID37
		交易 = require("script/HMUI/trade_class").创建(self),--ID38
		移交队长通知 = require("script/HMUI/captain_notice").创建(self),--ID39
		召唤兽提示栏 = require("script/HMUI/summon_prompt_class").创建(self),--ID40
		当铺 = require("script/HMUI/pawn_shop").创建(self),--ID41
		坐骑技能 = require("script/HMUI/mount_skill").创建(self),--ID42
		帮派 = require("script/HMUI/guild").创建(self),--ID43
		入帮申请 = require("script/HMUI/guild_apply").创建(self),--ID44
		召唤兽染色 = require("script/HMUI/summon_dyeing").创建(self),--ID45
		炼妖 = require("script/HMUI/alchemy_ui").创建(self),--ID46
		支援列表 = require("script/HMUI/support_list").创建(self),--ID47
		王元宝商店 = require("script/HMUI/wang_yuanbao_shop").创建(self),--ID49
		称谓 = require("script/HMUI/title_panel").创建(self),--50
		好友查看 = require("script/HMUI/friend_view").创建(self),--51
		好友消息 = require("script/HMUI/friend_info").创建(self),--52
		屏蔽频道 = require("script/HMUI/channel_block").创建(self),--53
		兑换商店 = require("script/HMUI/exchange_shop").创建(self),--54
		拆分 = require("script/HMUI/split_dialog").创建(self),--55
		输入栏 = require("script/HMUI/input_bar").创建(self),--56
		输入栏2 = require("script/HMUI/input_bar_2").创建(self),--57
		皇宫挑战 = require("script/HMUI/palace_challenge").创建(self),--58
		查找好友 = require("script/HMUI/find_friend").创建(self),--59
		召唤兽仓库 = require("script/HMUI/summon_storage").创建(self),--60
		宝石处理 = require("script/HMUI/gem_processing").创建(self),--61
		装备镶嵌 = require("script/HMUI/equipment_inlay").创建(self),--62
		排行榜 = require("script/HMUI/ranking_list").创建(self),--63
		孩子界面 = require("script/HMUI/child_ui").创建(self),--64
		宝宝装备打造 = require("script/HMUI/pet_equipment_forge").创建(self),--65
		宝宝装备重铸 = require("script/HMUI/pet_equipment_recast").创建(self),--66
		孩子技能 = require("script/HMUI/child_skill").创建(self),--67
		日历 = require("script/HMUI/calendar").创建(self),--68
		组合输入框 = require("script/scene/composite_input_box").创建(self),
		一键召唤 = require("script/HMUI/one_click_summon").创建(self),
		天梯 = require("script/ui/ladder").创建(self), --73
		存款 = require("script/HMUI/deposit").创建(self), --74
		取款 = require("script/HMUI/withdraw").创建(self), --74
		飞行驭器= require("script/HMUI/flying_mount").创建(self), --75
		提示确认= require("script/HMUI/prompt_confirm").创建(self), --76
		提示确认1= require("script/HMUI/prompt_confirm").创建(self), --76
		累计充值= require("script/HMUI/cumulative_recharge_ui").创建(self), --77
		修改名称= require("script/HMUI/rename_settings").创建(self), --78
		帮派修正宗旨= require("script/HMUI/guild_notice_edit").创建(self), --79
		地煞星 = require("script/HMUI/evil_star").创建(self),--80
		星符重铸 = require("script/HMUI/star_talisman_recast").创建(self),--81
		星芒兑换 = require("script/HMUI/star_glow_exchange").创建(self),--82
		快捷积分商店 = require("script/HMUI/quick_points").创建(self),--83
		快捷日常 = require("script/HMUI/quick_daily").创建(self),--84
		月卡 = require("script/HMCJ/monthly_card").创建(self),--88
		烧香界面 = require("script/HMUI/incense_ui").创建(self),--89
		-----------------------充值-----------------------
		-- 充值界面 = require("script/scene/recharge_ui").创建(self),
		-- 点卡交易 = require("script/scene/point_card_trade").创建(self),
		-----------------------充值-----------------------
    }

	--=========08开始
	require("script/global/global_config_2")
	-- 加载头文件
	ffi = require("ffi")
	f函数=require("Core/Game/ffi_function_2")

	FMOD类2	= require("fmod_class_5")
	FMOD类3  = require("fmod_class_5")
	FMOD类4	= require("script/resources/fmod_class")
	FMOD类5	= require("script/resources/fmod_class")
	FMOD类6	= require("script/resources/fmod_class")
	客户端=require("script/network/hp").创建()
	--=========08结束
	self.窗口_ = {}
	--self.战斗窗口_ = {}
	-- 初始化标题
	全局界面元素 = 读配置("./config.ini","mhxy","风格")
	if 全局界面元素=="经典红木" then
	self.缓冲 = require("script/bootstrap_legacy/buffer").创建(self)
	self.标题 = require("script/bootstrap_legacy/title").创建(self)
	self.公告 = require("script/bootstrap_legacy/notice").创建(self)
	self.注册 = require("script/bootstrap_legacy/register").创建(self)
	self.分区 = require("script/bootstrap_legacy/region").创建(self)
	self.登陆 = require("script/bootstrap_legacy/login").创建(self)
	self.创建 = require("script/bootstrap_legacy/create").创建(self)
	self.读取 = require("script/bootstrap_legacy/select_role").创建(self)
	self.退出 = require("script/bootstrap_legacy/exit").创建(self)
	self.提示 = require("script/display/prompt_class_1").创建(self)
	end
	-- 初始化鼠标
	self.鼠标 = require("script/display/mouse").创建(self)

	self.喊话 = require("script/display/shout").创建(self)
	self.召唤兽提示=require("script/display/summon_prompt_class").创建(self)
	self.自动日常脚本=require("script/global/auto_daily").创建(self)
	--self.屏幕= require("script/game_map/screen").创建(self)
	-- 角色坐标
	self.角色坐标 = xys()
	-- 初始化进程
	self.进程 = 0
	-- 系统设置
	-- self.系统设置 = {
	-- 	声音设置 = {0,0,true,true},
	-- 	战斗设置 = {"一级药",30,30,true,true}
	-- }

	self.音乐 = self.资源:载入(wdf配置.."/Audio/主题.mp3","音乐",nil)
	self.渐变音量 = 40
	self.战斗中 = false
	self.音乐开启 = 读配置("./config.ini","mhxy","音乐播放")
	self.音效开启 = 读配置("./config.ini","mhxy","音效开启")
	if self.音乐开启=="false" then
	    self.音乐开启=false
	else
		self.音乐开启=true
	end
	if self.音效开启=="false" then
	    self.音效开启=false
	else
		self.音效开启=true
	end
	self.场景特效 = false
	self.称谓特效 = true
	self.足迹特效 = true
	self.光环特效 = true
	self.UI特效 = false
	self.翅膀特效 = true
	self.坐骑特效 = true
	self.人物选中  = false
	self.选中UI  = false
	self.隐藏UI = false
	--self.第二场景开启 = false
	self.下一次确定 = false
	self.按钮焦点  = false
	self.禁止通行 = false
	self.消息栏焦点 = false
	self.快捷技能显示 = false
	self.按下中 = false
	self.第一窗口移动中 = false
	self.第二窗口移动中 = false
	self.第二次删除 = 0
	self.梦幻指引 = {}
	self.坐骑列表 = {}
	self.任务Npc = {}
	self.可对话=true
	-- self.临时Npc = {}
	系统参数.音量=self.音量
	--self.选中窗口 = 0
	self.所在窗口=0
	self.Npc任务事件 = nil -- 寄存押镖、送信之类的
	-- 初始化运行时间
	self.运行时间 = 0
	--self.音乐:置音量(80)
	self.恢复UI = false
	self.场景黑屏保护帧数 = 0
	self.提示音= FMOD类6(wdf配置.."/Audio/提示.wav",2,nil,nil,0 or 0)
	self.窗口音开= FMOD类5(wdf配置.."/Audio/开启窗口.mp3",2,nil,nil,0 or 0)
	self.窗口音关= FMOD类5(wdf配置.."/Audio/关闭窗口.mp3",2,nil,nil,0 or 0)








	tp = self
	-- self.进程=4
	-- if self.进程>3 then
	--     窗口标题.分区='本地测试'
	--     系统参数.服务器.ip,系统参数.服务器.端口='127.0.0.1' ,	8081
	--     客户端:连接处理(系统参数.服务器.ip,系统参数.服务器.端口)
	--     self.进程=7
	--     客户端:发送数据(1,'2.41@+@q970425@+@001002003@+@')
	--     self.进程=6
	--     窗口标题.名称='烟花哥灬'
	--     窗口标题.id=4
	--     系统参数.选中玩家id = 80069
	--     客户端:发送数据(4,80069)
	-- end
end

function 取随机数(a,b)
    return 引擎.取随机整数(a,b)
end


function 场景类_场景:关闭窗口()
	for i,v in pairs(self.窗口_) do
		if v.可视 then
			if v.ID ~= 3 then
				if v.ID == 4 or v.ID == 7 then
					v:打开()
				else
					v.可视 = false
				end
			end
		end
	end
	self.所在窗口=0
	self.选中窗口 = 0
	self.选中UI  = false
end





function 场景类_场景:可通行()
	return not 人物点击  and not self.人物选中 and not self.选中UI and not self.按钮焦点 and not self.消息栏焦点 and self.场景.抓取物品 == nil and not self.禁止通行 and not self.下一次确定 and not self.按下中 and not self.第一窗口移动中 and not self.第二窗口移动中
end
function 场景类_场景:可通行2()
	if self.窗口.消息框.拉拉==true  then
	   return false
	end
	return  true
end
function 场景类_场景:添加置顶特效(特效)
	local a = txk(特效)
	if a[2]==nil and a[1]==nil then
	    tp.窗口.消息框:添加文本("请截图给管理员,谢谢[ "..特效.." ]特效没技能素材","系统")
	end
	self.置顶特效[#self.置顶特效+1]={}
	self.置顶特效[#self.置顶特效].动画=self.资源:载入(a[2],"网易WDF动画",a[1])
	self.置顶特效[#self.置顶特效].x,self.置顶特效[#self.置顶特效].y=self:取特效坐标(特效)
	return
end

function 场景类_场景:取特效坐标(特效)
	local x,y = 0,0
	if  特效=="悟1" or 特效=="悟2"or 特效=="元旦" or 特效=="孤竹特效" then
	    x,y=400+全局游戏x差*0.5,280+全局游戏y差*0.5
	elseif  特效=="雷劫特效" then
		x,y=400+全局游戏x差*0.5,400+全局游戏y差*0.5
	-- elseif  特效=="火眼特效" then
	-- 	x,y=400+全局游戏x差*0.5,290+全局游戏y差*0.5
	end
	return x,y
end

function 场景类_场景:载入特效(特效,zl,ns)
	local a = txk(特效)
	if a[2]==nil and a[1]==nil then
	    tp.窗口.消息框:添加文本("请截图给管理员,谢谢[ "..特效.." ]特效没技能素材","系统")
	end

	return self.资源:载入(a[2],"网易WDF动画",a[1],zl,nil,ns,false)
end

function 场景类_场景:可操作()
	return not self.消息栏焦点 and not self.选中UI
end

function UI排序(a,b)
 	return a.窗口时间 < b.窗口时间
end
function 场景类_场景:取鼠标所在窗口id(x,y)
	if not self.隐藏UI  then--and not self.战斗中
		for n=#self.窗口_, 1,-1 do
	        if self.窗口_[n] and self.窗口_[n].可视 and self.窗口_[n]:检查点(x,y)  then
	        	--self.选中UI = true
				return self.窗口_[n].ID
	        end
		end
	end
	return 0
end
function 场景类_场景:取鼠标所在窗口(x,y)
	if not self.隐藏UI  then--and not self.战斗中
		for n=#self.窗口_, 1,-1 do
	        if self.窗口_[n] and self.窗口_[n].可视 and self.窗口_[n]:检查点(x,y)  then
	        	self.选中UI = true
	        	--print(self.窗口_[n].ID)
				return n
	        end
		end
	end
	return 0
end

local jz = 0

function 场景类_场景:显示(dt,x,y)
	-- if 检测开启 == 1 then
	-- 	if math.random(1, 1000) <= 10 then
	-- 		检测WPE(动态加密文本)
	-- 	    检测WPE2(动态加密文本)
	-- 	    检测WPE3(动态加密文本)
	--      	内存优化(动态加密文本)
	--  	end
	-- end

	全局时辰刷新()
	for i=0,211 do
		if self.包子表情动画[i]~=nil then
		    self.包子表情动画[i]:更新(dt)
		end
	end
	系统参数.时间=os.time()
	系统参数.时间2=os.clock ()
	self.传送点:更新(dt)
	if self.隐藏UI then
		self.选中UI = false
	end
	if self.进程 == 1 or self.进程 == 2 or self.进程 == 3 or self.进程 == 5 or self.进程 == 6 or self.进程 == 7 or self.进程 == 8 or self.进程 == 9 or self.进程2 == 1 then
		if self.进程 == 1 or self.进程 == 5 or self.进程 == 3 or self.进程 == 7 then
			self.标题:显示(dt,x,y)
		end
		if self.进程 == 2  then
			self.公告:显示(dt,x,y)
		elseif self.进程 == 3 then
			self.分区:显示(dt,x,y)
		elseif self.进程 == 5 then
			self.注册:显示(dt,x,y)
		elseif self.进程 == 6 then
			self.读取:显示(dt,x,y)
		elseif self.进程 == 7 then
			self.登陆:显示(dt,x,y)
		elseif self.进程 == 8 then
			self.创建:显示(dt,x,y)
		elseif self.进程 == 9 then
			self.退出:显示(dt,x,y)
		end
		if  self.进程2 == 1 then
			self.退出:显示(dt,x,y)
		end
	elseif self.进程 == 0 then
		self.缓冲:显示(dt,x,y)
	elseif self.进程 == 4 then
		self.场景:显示(dt,x,y)
		self.喊话:显示()

		if rawget(self.场景, '过度精灵') ~= nil then
			self.场景黑屏保护帧数 = (self.场景黑屏保护帧数 or 0) + 1
			self.场景.过度时间 = self.场景.过度时间 - 100
			if self.场景.过度时间 <= 0 then
				self.场景.过度进度 = self.场景.过度进度 - (self.场景.过度减少 or 50)
				self.场景.过度时间 = 0
				if self.场景.过度进度 <= 0 then
					self.场景.过度进度 = 0
				end
			end
			if self.场景黑屏保护帧数 >= 90 then
				self.场景.过度进度 = 0
			end
			if self.场景.过度进度 <= 240 then
				if self.恢复UI then
					self.隐藏UI = false
					self.恢复UI = false
				end
			end
			self.场景.过度精灵:置颜色(ARGB(self.场景.过度进度,255,255,255))
			self.场景.过度精灵:显示()
			if self.场景.过度进度 <= 0 then
				self.场景.过度精灵:释放()
				self.场景.过度精灵 = nil
				self.场景.过度减少 = nil
				self.场景黑屏保护帧数 = 0
			end
		else
			self.场景黑屏保护帧数 = 0
			if self.隐藏UI and self.恢复UI then
				self.隐藏UI = false
				self.恢复UI = false
			end
		end
		--游戏公告:显示(dt,x,y)
		self.窗口.消息框:显示(dt,x,y)
		if not self.隐藏UI then
			self.物品格子焦点_:更新(dt)
			self.窗口.人物框:显示(dt,x,y)
			self.窗口.底图框:显示(dt,x,y)
			self.窗口.快捷技能栏:显示(dt,x,y)
			if self.战斗中 then
				self:窗口显示2(dt,x,y)
			else
				self:窗口显示(dt,x,y)
				self.窗口.时辰:显示(dt,x,y)
				self.窗口.任务追踪栏:显示(dt,x,y)
				if tp.当前地图==6293 or tp.当前地图==5037  then
					if tp.水陆数据 ==nil then
					tp.水陆数据={总场次=0,胜利=0,连胜=0,失败=0,积分=0,准备="未准备"}
					end
					self.字体表.描边字体2:显示(0,60,"总场次："..tp.水陆数据.总场次)
					self.字体表.描边字体2:显示(0,60+15,"胜利："..tp.水陆数据.胜利)
					self.字体表.描边字体2:显示(0,60+15*2,"连胜："..tp.水陆数据.连胜)
					self.字体表.描边字体2:显示(0,60+15*3,"失败："..tp.水陆数据.失败)
					self.字体表.描边字体2:显示(0,60+15*4,"比武积分："..tp.水陆数据.积分)
				elseif tp.当前地图==2225  then
					傻逼治疗=傻逼治疗+1
					if 傻逼治疗>120 then
					   傻逼治疗=0
					   治疗疗程=治疗疗程+1
					   if 治疗疗程>10 then
					       治疗疗程=1
					   end
					   --tp.提示:写入(治疗药物[治疗疗程])
					end
				    --do
					--self.字体表.描边字体2:显示(0,60+15*5,"准备："..tp.水陆数据.准备)
				end
				-- if 战斗类.自动开关 then
				-- 	战斗类.自动栏.鼠标=false
				-- 	战斗类.自动栏:检查点(x,y)
				-- 	战斗类.自动栏:显示(dt,x,y)
				-- end
				if self.日常挂机.开启==true  then
					self.取消自动:更新1(x,y)
					self.取消自动:显示(720+全局游戏x差,438+全局游戏y差,nil,3)
					if self.取消自动:事件判断() then
						self.日常挂机.开启=false
						self.消息栏焦点 = false
						self.提示:写入("#Y/关闭自动日常")
					end
				end
			end

		end

		if rawget(self.场景, '抓取物品') ~= nil then
			if self.场景.抓取物品移动.开关==true then
			    self.场景.抓取物品移动.x=x
			    self.场景.抓取物品移动.y=y
			end
			if 引擎.鼠标弹起(左键) and self.场景.抓取物品移动.限制==false then
				if self.场景.抓取物品移动.y2~=y or self.场景.抓取物品移动.x2~=x  then
				    self.场景.抓取物品移动.开关=false
				end
			end
			--self.鼠标.置鼠标("事件")
			self.场景.抓取物品.小模型:显示(self.场景.抓取物品移动.x- 20,self.场景.抓取物品移动.y - 20)
		end
	end
	if #self.提示.寄存内容 > 0 then
		if self.提示.寄存内容.开启提示 then
			self.大话提示框:置宽高(self.提示.寄存内容.提示坐标[3]+15,self.提示.寄存内容.提示坐标[4]+12)
			self.大话提示框:显示(self.提示.寄存内容.提示坐标[1],self.提示.寄存内容.提示坐标[2])
			-- self.大话提示框1:置宽高(self.提示.寄存内容.提示坐标[3]+15,self.提示.寄存内容.提示坐标[4]+12)
			-- self.大话提示框1:显示(self.提示.寄存内容.提示坐标[1],self.提示.寄存内容.提示坐标[2])
			-- self.大话提示框2:置宽高(self.提示.寄存内容.提示坐标[3]+15,self.提示.寄存内容.提示坐标[4]+12)
			-- self.大话提示框2:显示(self.提示.寄存内容.提示坐标[1],self.提示.寄存内容.提示坐标[2])
		end
		for i=1,#self.提示.寄存内容 do
			if self.提示.寄存内容[i].内容 ~= nil and self.提示.寄存内容[i].图标~=nil then
			    self.提示.寄存内容[i].内容:显示(self.提示.寄存内容[i].x+65,self.提示.寄存内容[i].y)--说明
			elseif self.提示.寄存内容[i].内容 ~= nil  then
    			self.提示.寄存内容[i].内容:显示(self.提示.寄存内容[i].x,self.提示.寄存内容[i].y)
			else
				if self.提示.寄存内容[i].图标~=nil and self.提示.寄存内容[i].文字 ~= nil  then
				   self.提示.寄存内容[i].文字:置颜色(self.提示.寄存内容[i].颜色):显示(self.提示.寄存内容[i].坐标[1]+75,self.提示.寄存内容[i].坐标[2]-5,self.提示.寄存内容[i].文本)
				   self.提示.寄存内容[i].图标:显示(self.提示.寄存内容[i].坐标[1],self.提示.寄存内容[i].坐标[2])
				elseif self.提示.寄存内容[i].文字 ~= nil then
					self.提示.寄存内容[i].文字:置颜色(self.提示.寄存内容[i].颜色):显示(self.提示.寄存内容[i].坐标[1],self.提示.寄存内容[i].坐标[2],self.提示.寄存内容[i].文本)
				end
			end
		end
		self.提示:清空寄存()
	end
	if #self.提示.寄存内容2 > 0 then
		if self.提示.寄存内容2.开启提示 then
			self.大话提示框:置宽高(self.提示.寄存内容2.提示坐标[3]+15,self.提示.寄存内容2.提示坐标[4]+12)
			self.大话提示框:显示(self.提示.寄存内容2.提示坐标[1],self.提示.寄存内容2.提示坐标[2])
			-- self.大话提示框1:置宽高(self.提示.寄存内容2.提示坐标[3]+15,self.提示.寄存内容2.提示坐标[4]+12)
			-- self.大话提示框1:显示(self.提示.寄存内容2.提示坐标[1],self.提示.寄存内容2.提示坐标[2])
			-- self.大话提示框2:置宽高(self.提示.寄存内容.提示坐标[3]+15,self.提示.寄存内容.提示坐标[4]+12)
			-- self.大话提示框2:显示(self.提示.寄存内容.提示坐标[1],self.提示.寄存内容.提示坐标[2])
		end
		for i=1,#self.提示.寄存内容2 do
			if self.提示.寄存内容2[i].内容 ~= nil and self.提示.寄存内容2[i].图标~=nil then
			    self.提示.寄存内容2[i].内容:显示(self.提示.寄存内容2[i].x+65,self.提示.寄存内容2[i].y)--说明
			elseif self.提示.寄存内容2[i].内容 ~= nil  then
    			self.提示.寄存内容2[i].内容:显示(self.提示.寄存内容2[i].x,self.提示.寄存内容2[i].y)
			else
				if self.提示.寄存内容2[i].图标~=nil and self.提示.寄存内容2[i].文字 ~= nil  then
				   self.提示.寄存内容2[i].文字:置颜色(self.提示.寄存内容2[i].颜色):显示(self.提示.寄存内容2[i].坐标[1]+75,self.提示.寄存内容2[i].坐标[2]-5,self.提示.寄存内容2[i].文本)
				   self.提示.寄存内容2[i].图标:显示(self.提示.寄存内容2[i].坐标[1],self.提示.寄存内容2[i].坐标[2])
				elseif self.提示.寄存内容2[i].文字 ~= nil then
					self.提示.寄存内容2[i].文字:置颜色(self.提示.寄存内容2[i].颜色):显示(self.提示.寄存内容2[i].坐标[1],self.提示.寄存内容2[i].坐标[2],self.提示.寄存内容2[i].文本)
				end
			end
		end
		self.提示:清空寄存2()
	end
	for i=1,#self.置顶特效 do
		if self.置顶特效[i]~=nil then
		    self.置顶特效[i].动画:更新(dt)
		    self.置顶特效[i].动画:显示(self.置顶特效[i].x,self.置顶特效[i].y)
		   -- print(全局游戏宽度*0.5-self.置顶特效[i]:取宽度()*0.5,全局游戏高度*0.5-self.置顶特效[i]:取高度()*0.5)
		    if self.置顶特效[i].动画.当前帧>=self.置顶特效[i].动画.结束帧 then
		       table.remove(self.置顶特效, i)
		    end
		end
	end






	local love主场景锁定普通鼠标 = _isLove and tonumber(tp.进程 or 0) == 4 and not tp.战斗中
	if love主场景锁定普通鼠标 then
		if self.鼠标.取当前()=="事件" then
			self.鼠标.还原鼠标()
		end
	else
		if self.选中假人 and not tp.战斗中 then
			--if self.鼠标.取当前()~="添加" then
			    self.鼠标.置鼠标("事件")
			--end
		end
		if self.按钮焦点  and self.鼠标.取当前()~="捕捉"and self.鼠标.取当前()~="添加" and self.鼠标.取当前()~="保护" then
		   self.鼠标.置鼠标("事件")
		end
		if  self.鼠标.取当前()=="事件" and not self.按钮焦点 and not self.选中假人  then
		    self.鼠标.还原鼠标()
		end
	end
	--print(self.按钮焦点)
	self.提示:显示()
	self.鼠标:更新(dt,x,y)
	self.鼠标:显示(dt,x,y)

	self.选中UI = false
	if self.下一次确定 then
		self.选中UI = true
	end
	if self.选项栏选中 then
		self.第二次删除 = self.第二次删除 + 1
		if self.第二次删除 == 2 then
			self.第二次删除 = 0
			self.选项栏选中 = false
		end
	end
	self.禁止通行 = false
	self.按钮焦点 = false
	self.禁止关闭 = false
	self.消息栏焦点 = false
	if self.进程 == 1 or self.进程 == 2 or self.进程 == 3 or self.进程 == 5 or self.进程 == 6 or self.进程 == 7 or self.进程 == 8 or self.进程 == 9 then
		if self.渐变音量 < 游戏音量 then
			self.渐变音量 = self.渐变音量 + 2

			--self.音乐:置音量(self.渐变音量)
			--游戏音量=self.渐变音量
		end
	elseif self.进程 == 4 then
		if not self.隐藏UI then
			if self.窗口.对话栏.可视  then
				self.消息栏焦点 = true
			end
			if self.窗口.退出游戏 ~= nil and self.窗口.退出游戏.可视 then
				if mouseb(左键) or mouseb(右键) then
					local 窗口 = self.窗口.退出游戏
					if x >= 窗口.x + 420 and x <= 窗口.x + 470 and y >= 窗口.y and y <= 窗口.y + 36 then
						窗口:打开()
						return
					end
				end
			end
			--if not self.战斗中 then
				self.选中窗口 = self:取鼠标所在窗口(x,y)
				self.所在窗口 =self:取鼠标所在窗口id(x,y)

			--else


			--end
		end

		if self.日常挂机.开启==true and not self.战斗中 then
			self.消息栏焦点 = false
		    self.自动日常脚本:运行(self.日常挂机)
		end
	end





	if 窗口标题.分区=="本地测试" then
		self.字体表.描边字体:显示(0,100,"鼠标："..鼠标.x..","..鼠标.y)
		self.字体表.描边字体:显示(0,120,"角色坐标:"..math.floor(self.角色坐标.x)..","..math.floor(self.角色坐标.y))
		self.字体表.描边字体:显示(0,140,"地图："..tp.当前地图)
	end
end
function 场景类_场景:窗口显示2(dt,x,y)
	sort(self.窗口_,UI排序)
	for n=1,#self.窗口_ do
		if self.窗口_[n].可视 and self.窗口_[n].战斗显示~=nil then
			self.窗口_[n]:显示(dt,x,y)
			self.窗口_[n].焦点 = self.窗口_[n].焦点 or self.按钮焦点
			if self.窗口_[self.选中窗口] ~= nil and self.窗口_[self.选中窗口].ID == self.窗口_[n].ID and not self.按下中 then
				self.窗口_[n].鼠标 = true
				if mouseb(1) and self.窗口_[n].右键关闭==nil and self.抓取物品 == nil and not self.禁止关闭 and not self.消息栏焦点 and not self.窗口_[n].焦点1 then
					if 右键快捷关闭窗口==1 and not self.窗口_[n].焦点 then
						if self.窗口_[n].ID == 35 then
							local probe = rawget(_G, "writeProbe")
							local _line = os.date("[%Y-%m-%d %H:%M:%S] ") .. string.format("[main] right-close hit shop id=35 focus=%s forbidClose=%s msgFocus=%s", tostring(self.窗口_[n].焦点), tostring(self.禁止关闭), tostring(self.消息栏焦点)) .. "\r\n"
							if type(probe) == "function" then
								pcall(probe, string.format("[main] right-close hit shop id=35 focus=%s forbidClose=%s msgFocus=%s", tostring(self.窗口_[n].焦点), tostring(self.禁止关闭), tostring(self.消息栏焦点)))
							end
							pcall(function()
								local f = io.open("codex_runtime_probe.txt", "a")
								if f then f:write(_line) f:close() end
							end)
						end
					    self.窗口_[n]:打开()
					end
				end
			else
				if self.第一窗口移动中 == false then
					self.窗口_[n].鼠标 = false
				end
			end
		end
	end
	-- if mousea(0) and self.选中窗口 ~= 0  and self.窗口_[self.选中窗口]~=nil and self.窗口_[self.选中窗口].可移动 and not self.消息栏焦点 then
	-- 	--if x>全局游戏宽度 then
	-- 	--else
	-- 	self.窗口_[self.选中窗口]:初始移动(x,y)
	-- 	--end
	-- elseif mouseb(0)  or self.隐藏UI or self.消息栏焦点 then
	-- 	self.移动窗口 = false
	-- 	self.第一窗口移动中 = false
	-- end
	-- if self.移动窗口 and not self.隐藏UI and not self.消息栏焦点 and self.窗口_[#self.窗口_] then
	-- 	--if x>全局游戏宽度 then

	-- 	--else
	-- 	self.第一窗口移动中 = true
	-- 	self.窗口_[#self.窗口_]:开始移动(x,y)
	-- 	--end

	-- end
	-- for n=1,#self.窗口_ do
	-- 	if self.窗口_[n] and not self.窗口_[n].可视 then
	-- 		remove(self.窗口_,n)
	-- 	end
	-- end
end
function 场景类_场景:窗口显示(dt,x,y)
	sort(self.窗口_,UI排序)
	for n=1,#self.窗口_ do
		if self.窗口_[n].可视 then
			self.窗口_[n]:显示(dt,x,y)
			self.窗口_[n].焦点 = self.窗口_[n].焦点 or self.按钮焦点
			if self.窗口_[self.选中窗口] ~= nil and self.窗口_[self.选中窗口].ID == self.窗口_[n].ID and not self.按下中 then
				self.窗口_[n].鼠标 = true
				if mouseb(1) and self.窗口_[n].右键关闭==nil and self.抓取物品 == nil and not self.禁止关闭 and not self.消息栏焦点 and not self.窗口_[n].焦点1 then
					if self.窗口_[n].ID==15 then
					    if tp.窗口.炼化通知.可视 then
					       return
					    end
					elseif self.窗口_[n].ID==16 then
					    if tp.窗口.炼化通知.开关 then
					       return
					    end
					end
					--print(...)
					if 右键快捷关闭窗口==1 and not self.窗口_[n].焦点 and self.窗口_[n].ID~=501 then
						if self.窗口_[n].ID == 35 then
							local probe = rawget(_G, "writeProbe")
							local _line = os.date("[%Y-%m-%d %H:%M:%S] ") .. string.format("[main] right-close hit shop id=35 focus=%s forbidClose=%s msgFocus=%s", tostring(self.窗口_[n].焦点), tostring(self.禁止关闭), tostring(self.消息栏焦点)) .. "\r\n"
							if type(probe) == "function" then
								pcall(probe, string.format("[main] right-close hit shop id=35 focus=%s forbidClose=%s msgFocus=%s", tostring(self.窗口_[n].焦点), tostring(self.禁止关闭), tostring(self.消息栏焦点)))
							end
							pcall(function()
								local f = io.open("codex_runtime_probe.txt", "a")
								if f then f:write(_line) f:close() end
							end)
						end
					    self.窗口_[n]:打开()
					end
					--
				end
			else
				if self.第一窗口移动中 == false then
					self.窗口_[n].鼠标 = false
				end
			end
		end
	end
	if mousea(0) and self.选中窗口 ~= 0  and self.窗口_[self.选中窗口]~=nil and self.窗口_[self.选中窗口].可移动 and not self.消息栏焦点 then
		--if x>全局游戏宽度 then
		--else
		self.窗口_[self.选中窗口]:初始移动(x,y)
		--end
	elseif mouseb(0)  or self.隐藏UI or self.消息栏焦点 then
		self.移动窗口 = false
		self.第一窗口移动中 = false
	end
	if self.移动窗口 and not self.隐藏UI and not self.消息栏焦点 and self.窗口_[#self.窗口_] then
		--if x>全局游戏宽度 then

		--else
		self.第一窗口移动中 = true
		self.窗口_[#self.窗口_]:开始移动(x,y)
		--end

	end
	for n=1,#self.窗口_ do
		if self.窗口_[n] and not self.窗口_[n].可视 then
			remove(self.窗口_,n)
		end
	end
end
function 场景类_场景:取模型(ID)
	local 角色信息 = {}
	角色信息[1] = "飞燕女"
	角色信息[2] = "英女侠"
	角色信息[3] = "巫蛮儿"
	角色信息[4] = "逍遥生"
	角色信息[5] = "剑侠客"
	角色信息[6] = "狐美人"
	角色信息[7] = "骨精灵"
	角色信息[8] = "杀破狼"
	角色信息[9] = "巨魔王"
	角色信息[10] = "虎头怪"
	角色信息[11] = "舞天姬"
	角色信息[12] = "玄彩娥"
	角色信息[13] = "羽灵神"
	角色信息[14] = "神天兵"
	角色信息[15] = "龙太子"
	角色信息[16] = "桃夭夭"
	角色信息[17] = "偃无师"
	角色信息[18] = "鬼潇潇"
	return 角色信息[ID]
end

function 场景类_场景:队伍角色(模型)
	local 角色信息 = {
		飞燕女 = {模型="飞燕女",ID=1,染色方案=3,性别="女",种族="人",门派={"大唐官府","女儿村","方寸山","神木林"},武器={"双剑","环圈"}},
		英女侠 = {模型="英女侠",ID=2,染色方案=4,性别="女",种族="人",门派={"大唐官府","女儿村","方寸山","神木林"},武器={"双剑","鞭"}},
		巫蛮儿 = {模型="巫蛮儿",ID=3,染色方案=1,性别="女",种族="人",门派={"大唐官府","女儿村","方寸山","神木林"},武器={"宝珠","法杖"}},
		逍遥生 = {模型="逍遥生",ID=4,染色方案=1,性别="男",种族="人",门派={"大唐官府","化生寺","方寸山","神木林"},武器={"扇","剑"}},
		剑侠客 = {模型="剑侠客",ID=5,染色方案=2,性别="男",种族="人",门派={"大唐官府","化生寺","方寸山","神木林"},武器={"刀","剑"}},
		狐美人 = {模型="狐美人",ID=6,染色方案=7,性别="女",种族="魔",门派={"盘丝洞","阴曹地府","魔王寨","无底洞"},武器={"爪刺","鞭"}},
		骨精灵 = {模型="骨精灵",ID=7,染色方案=8,性别="女",种族="魔",门派={"盘丝洞","阴曹地府","魔王寨","无底洞"},武器={"魔棒","爪刺"}},
		杀破狼 = {模型="杀破狼",ID=8,染色方案=1,性别="男",种族="魔",门派={"狮驼岭","阴曹地府","魔王寨","无底洞"},武器={"宝珠","弓弩"}},
		巨魔王 = {模型="巨魔王",ID=9,染色方案=5,性别="男",种族="魔",门派={"狮驼岭","阴曹地府","魔王寨","无底洞"},武器={"刀","斧钺"}},
		虎头怪 = {模型="虎头怪",ID=10,染色方案=6,性别="男",种族="魔",门派={"狮驼岭","阴曹地府","魔王寨","无底洞"},武器={"斧钺","锤子"}},
		舞天姬 = {模型="舞天姬",ID=11,染色方案=11,性别="女",种族="仙",门派={"天宫","普陀山","龙宫","凌波城"},武器={"飘带","环圈"}},
		玄彩娥 = {模型="玄彩娥",ID=12,染色方案=12,性别="女",种族="仙",门派={"天宫","普陀山","龙宫","凌波城"},武器={"飘带","魔棒"}},
		羽灵神 = {模型="羽灵神",ID=13,染色方案=1,性别="男",种族="仙",门派={"天宫","普陀山","龙宫","凌波城"},武器={"法杖","弓弩"}},
		神天兵 = {模型="神天兵",ID=14,染色方案=9,性别="男",种族="仙",门派={"天宫","五庄观","龙宫","凌波城"},武器={"锤","枪矛"}},
		龙太子 = {模型="龙太子",ID=15,染色方案=10,性别="男",种族="仙",门派={"天宫","五庄观","龙宫","凌波城"},武器={"扇","枪矛"}},
		桃夭夭 = {模型="桃夭夭",ID=16,染色方案=1,性别="女",种族="仙",门派={"天宫","普陀山","龙宫","凌波城"},武器={"灯笼"}},
		偃无师 = {模型="偃无师",ID=17,染色方案=1,性别="男",种族="人",门派={"大唐官府","化生寺","方寸山","神木林"},武器={"剑","巨剑"}},
		鬼潇潇 = {模型="鬼潇潇",ID=18,染色方案=2,性别="女",种族="魔",门派={"盘丝洞","阴曹地府","魔王寨","无底洞"},武器={"爪刺","伞"}},
	}
	return 角色信息[模型]
end

function 场景类_场景:取初始属性(种族)
	local 属性 = {
		人 = {10,10,10,10,10},
		魔 = {12,11,11,8,8},
		仙 = {12,5,11,12,10},
	}
	return 属性[种族]
end


function 场景类_场景:取属性(种族,五维,技能)
	local 属性={}
	local 力量 = 五维[3]
	local 体力 = 五维[1]
	local 魔力 = 五维[2]
	local 耐力 = 五维[4]
	local 敏捷 = 五维[5]
	技能 = 技能 or {0,0,0,0}
	if 种族 =="人" or 种族 == 1 then
		属性={
					命中=ceil(力量*2+30),
					伤害=ceil(力量*0.67+39),
					防御=ceil(耐力*1.5),
					速度=ceil(敏捷),
					灵力=ceil(体力*0.3+魔力*0.7+耐力*0.2+力量*0.4),
					躲避=ceil(敏捷+10),
					气血=ceil((体力*5+100)*(1+技能[1]/100)+技能[3]*4),
					法力=ceil((魔力*3+80)*(1+技能[2]/100)),
		}
	elseif 种族 =="魔" or 种族 == 2 then
		属性={
					命中=ceil(力量*2.3+29),
					伤害=ceil(力量*0.77+39),
					防御=ceil(耐力*214/153),
					速度=ceil(敏捷),
					灵力=ceil(体力*0.3+魔力*0.7+耐力*0.2+力量*0.4-0.3),
					躲避=ceil(敏捷+10),
					气血=ceil((体力*6+100)*(1+技能[1]/100)+技能[3]*4),
					法力=ceil((魔力*2.5+80)*(1+技能[2]/100)),
		}
	elseif 种族 =="仙" or 种族 == 3 then
		属性={
					命中=ceil(力量*1.7+30),
					伤害=ceil(力量*0.57+39),
					防御=ceil(耐力*1.6),
					速度=ceil(敏捷),
					灵力=ceil(体力*0.3+魔力*0.7+耐力*0.2+力量*0.4-0.3),
					躲避=ceil(敏捷+10),
					气血=ceil((体力*4.5+100)*(1+技能[1]/100)+技能[3]*4),
					法力=ceil((魔力*3.5+80)*(1+技能[2]/100)),
		}
	elseif 种族 =="鬼" or 种族 == 4 then
		属性={
					命中=ceil(力量*1.7+30),
					伤害=ceil(力量*0.57+39),
					防御=ceil(耐力*1.6),
					速度=ceil(敏捷),
					灵力=ceil(体力*0.3+魔力*0.7+耐力*0.2+力量*0.4-0.3),
					躲避=ceil(敏捷+10),
					气血=ceil((体力*4.5+100)*(1+技能[1]/100)+技能[3]*4),
					法力=ceil((魔力*3.5+80)*(1+技能[2]/100)),
		}
	elseif 种族 =="龙" or 种族 == 5 then
		属性={
					命中=ceil(力量*1.7+30),
					伤害=ceil(力量*0.57+39),
					防御=ceil(耐力*1.6),
					速度=ceil(敏捷),
					灵力=ceil(体力*0.3+魔力*0.7+耐力*0.2+力量*0.4-0.3),
					躲避=ceil(敏捷+10),
					气血=ceil((体力*4.5+100)*(1+技能[1]/100)+技能[3]*4),
					法力=ceil((魔力*3.5+80)*(1+技能[2]/100)),
		}

















	end
	return 属性
end

function 场景类_场景:取经验(id,lv)
	local exp={}
	if id==1 then
		exp={
			40,110,237,450,779,1252,1898,2745,3822,5159,6784,8726,11013,13674,16739,20236,24194,28641,33606,39119,45208,
			51902,55229,67218,75899,85300,95450,106377,118110,130679,144112,158438,173685,189882,207059,225244,244466,264753,
			286134,308639,332296,357134,383181,410466,439019,468868,500042,532569,566478,601799,638560,676790,716517,757770,
			800579,844972,890978,938625,987942,1038959,1091704,1146206,1202493,1260594,1320539,1382356,1446074,1511721,1579326,
			1648919,1720528,1794182,1869909,1947738,2027699,2109820,2194130,2280657,2369431,2460479,2553832,2649518,2747565,
			2848003,2950859,3056164,3163946,3274233,3387055,3502439,3620416,3741014,3864261,3990187,4118819,4250188,4384322,
			4521249,4660999,4803599,4998571,5199419,5406260,5619213,5838397,6063933,6295941,6534544,6779867,7032035,7291172,
			7557407,7830869,8111686,8399990,8695912,8999586,9311145,9630726,9958463,10294496,10638964,10992005,11353761,11724374,
			12103988,12492748,12890799,13298287,13715362,14142172,14578867,15025600,15482522,15949788,16427552,16915970,17415202,
			17925402,18446732,18979354,19523428,20079116,20646584,21225998,43635044,44842648,46075148,47332886,48616200,74888148,
			76891401,78934581,81018219,83142835,85308969,87977421,89767944,92061870,146148764,150094780,154147340,158309318,
			162583669,166973428,171481711,176111717,180866734,185780135,240602904,533679362,819407100,1118169947, 1430306664,
			1756161225,2096082853
		}
	else
		exp={
			50,200,450,800,1250,1800,2450,3250,4050,5000,6050,7200,8450,9800,11250,12800,14450,16200,18050,20000,22050,24200,
			26450,28800,31250,33800,36450,39200,42050,45000,48050,51200,54450,57800,61250,64800,68450,72200,76050,80000,84050,
			88200,92450,96800,101250,105800,110450,115200,120050,125000,130050,135200,140450,145800,151250,156800,162450,
			168200,174050,180000,186050,192200,198450,204800,211250,217800,224450,231200,238050,245000,252050,259200,266450,
			273800,281250,288800,296450,304200,312050,320000,328050,336200,344450,352800,361250,369800,378450,387200,396050,
			405000,414050,423200,432450,441800,451250,460800,470450,480200,490050,500000,510050,520200,530450,540800,551250,
			561800,572450,583200,594050,605000,616050,627200,638450,649800,661250,672800,684450,696200,708050,720000,732050,
			744200,756450,768800,781250,793800,806450,819200,832050,845000,858050,871200,884450,897800,911250,924800,938450,
			952200,966050,980000,994050,1008200,1022450,1036800,1051250,1065800,1080450,1095200,1110050,1125000,1140050,1155200,
			1170450,1185800,1201250,1216800,1232450,1248200,1264050,1280000,1300000,1340000,1380000,1420000,1460000,1500000,1540000,
			1580000,1700000,1780000,1820000,1940000,2400000,2880000,3220000,4020000,4220000,4420000,4620000,5220000,5820000,6220000,
			7020000,8020000,9020000
		}
	end
	return exp[lv+1]
end






















function 场景类_场景:刷新队伍()
	if self.窗口.召唤兽属性栏.可视 then
		for s=1,7 do
			if self.队伍[1].宝宝列表[s] ~= nil then
				self.队伍[1].宝宝列表[s].潜力 = self.队伍[1].宝宝列表[s].潜力 + (self.窗口.召唤兽属性栏.临时潜力[s].体质 + self.窗口.召唤兽属性栏.临时潜力[s].魔力 + self.窗口.召唤兽属性栏.临时潜力[s].力量 + self.窗口.召唤兽属性栏.临时潜力[s].耐力 + self.窗口.召唤兽属性栏.临时潜力[s].敏捷)
			end
			--self.窗口.召唤兽属性栏.临时潜力[s] = {体质=0,魔力=0,力量=0,耐力=0,敏捷=0}
			self.窗口.召唤兽属性栏.预览属性[s] = {气血=0,魔法=0,伤害=0,速度=0,灵力=0,防御=0}
		end
	end
	if self.窗口.人物状态栏.可视 then
		local 临时潜力 = type(self.窗口.人物状态栏.临时潜力) == "table" and self.窗口.人物状态栏.临时潜力 or {}
		local 根骨 = tonumber(临时潜力.根骨 or 临时潜力.体质 or 0) or 0
		local 灵性 = tonumber(临时潜力.灵性 or 临时潜力.魔力 or 0) or 0
		local 力量 = tonumber(临时潜力.力量 or 0) or 0
		local 敏捷 = tonumber(临时潜力.敏捷 or 0) or 0
		self.队伍[1].潜力 = (tonumber(self.队伍[1].潜力 or 0) or 0) + 根骨 + 灵性 + 力量 + 敏捷
		self.窗口.人物状态栏.临时潜力 = {根骨=0,灵性=0,力量=0,敏捷=0}
		self.窗口.人物状态栏.预览属性 = {气血=0,魔法=0,命中=0,伤害=0,速度=0,灵力=0,防御=0,法伤=0,躲避=0}
	end
	self.窗口.人物状态栏:刷新()
	self.窗口.召唤兽属性栏:刷新()
	self.窗口.道具行囊:刷新()
end

function 场景类_场景:增加经验(exp,id,ts)
	if id == nil then
		for i=1,#self.队伍 do
			self.队伍[i].当前经验 = self.队伍[i].当前经验 + exp
			if self.队伍[i].参战宝宝.名称 ~= nil then
				self.队伍[i].参战宝宝.当前经验 = self.队伍[i].参战宝宝.当前经验 + exp
			end
		end
	else
		self.队伍[id].当前经验 = self.队伍[id].当前经验 + exp
		if self.队伍[id].参战宝宝.名称 ~= nil then
			self.队伍[id].参战宝宝.当前经验 = self.队伍[id].参战宝宝.当前经验 + exp
		end
	end
	if ts then
		self.提示:写入("#Y/你获得了#G/"..exp.."#Y/点经验")
	end
end

function 场景类_场景:平均等级()
	local dj = 0
	for i=1,#self.队伍 do
		dj = dj + self.队伍[i].等级
	end
	return floor(dj/#self.队伍)
end

function 场景类_场景:指定等级物品(lv,id)
	local wps = self.打造物品[id]
	local random = 引擎.取随机整数
	local ids = floor(lv/10+1)
	if id <= 18 and lv >= 90 and lv <= 140 then
		if ids <= 12 then
			ids = random(10,12)
		else
		    ids = random(13,15)
		end
	end
	wps = wps[ids]
	if type(wps) == "table" then
		wps = wps[random(1,2)]
	end
	return wps
end



function 场景类_场景:播放特效(地图,模型,名称,特效,帧率)
	if self.当前地图 == 地图 then
		for i=1,#self.场景.假人 do
			if self.场景.假人[i].模型 == 模型 and self.场景.假人[i].名称 == 名称 then
				self.场景.假人[i].特效 = self:载入特效(特效)
				self.场景.假人[i].帧率 = 帧率
				local mc = 引擎.取音效(特效)
				if mc ~= nil then
					音效类_(mc.文件,mc.资源)
				end
				break
			end
		end
	end
end







-- 领取任务模块


return 场景类_场景
