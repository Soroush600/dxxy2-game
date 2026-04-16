--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-05 13:57:11
--======================================================================--
local 系统类_消息框 = class()
local bw = require("gge_bounding_box")(0,0,19,19)
local bw1 = require("gge_bounding_box")(0,0,19,21)
local bw2 = require("gge_bounding_box")(0,0,12,12)
local bw3 = require("gge_bounding_box")(0,0,30,26)
local w = 440
local h = 127
local x = 0
local y = 0
local y2 = 0
local y1 = y
local xx,yy,yyy = 0,0,0
local tp
local floor  = math.floor
local mousea = 引擎.鼠标按下
local mouseb = 引擎.鼠标弹起
local keyb   = 引擎.按键按下
local format = string.format
local bbx = 引擎.画矩形
local loaderFactory = require("ggeui/loader_class")

if love and love.graphics then
	loaderFactory = require("script/gui/love_input_control").new
end

local function 深拷贝数据(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end
  local 副本 = {}
  已拷贝[数据] = 副本
  for k, v in pairs(数据) do
    副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end
wbgb按钮开关 =nil
local 定时清理=os.time()+10*60

local function 单机聊天已关闭(频道序列)
	return false
end

local function 设置右侧信息视图(self, 可视)
	外部分屏 = 可视 and true or false
	if 外部分屏 == true then
		self.丰富文本外框2:置高度(全局游戏高度/2-20)
		self.丰富文本外框3:置高度(全局游戏高度/2-20)
		if tp and tp.窗口 and tp.窗口.系统消息窗口 and type(tp.窗口.系统消息窗口.关闭) == "function" then
			tp.窗口.系统消息窗口:关闭()
		end
	else
		self.丰富文本外框:置高度(全局游戏高度-20)
		if self.丰富文本外框.滚动值 > 0 then
			self.丰富文本外框:滚动(-self.丰富文本外框.滚动值)
		end
		if self.丰富文本外框.滚动值 < #self.丰富文本外框.显示表 - floor(h/25) then
			self.丰富文本外框:滚动(self.丰富文本外框.滚动值)
		end
		if tp and tp.窗口 and tp.窗口.系统消息窗口
			and tp.窗口.系统消息窗口.可视 ~= true
			and type(tp.窗口.系统消息窗口.打开) == "function" then
			tp.窗口.系统消息窗口:打开()
		end
	end
	return 外部分屏
end

function 系统类_消息框:初始化(根)
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	self.丰富文本 =  根._丰富文本3(340,h-27)
	    :添加元素("xt",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000079)) --系统
		:添加元素("sj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000076)) --世界
		:添加元素("dq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000069)) --当前
		:添加元素("sl",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000077)) --私聊
		:添加元素("zd",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000066)) --战斗
		:添加元素("dm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000068)) --弹幕
		:添加元素("jj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000072)) --经济
		:添加元素("lm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000073)) --联盟
		:添加元素("my",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000074)) --贸易
		:添加元素("ql",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000075)) --群聊
		:添加元素("td",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000078)) --团队
		:添加元素("xx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000080)) --信息
		:添加元素("yx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000081)) --游侠
		:添加元素("gm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000065)) --GM
	    :添加元素("bp",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000067)) --帮派
	    :添加元素("dw",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000070)) --队伍
	    :添加元素("fq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000071)) --夫妻
	self.丰富文本外框 = 根._丰富文本3(250,h)
	    :添加元素("xt",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000079)) --系统
		:添加元素("sj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000076)) --世界
		:添加元素("dq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000069)) --当前
		:添加元素("sl",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000077)) --私聊
		:添加元素("zd",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000066)) --战斗
		:添加元素("dm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000068)) --弹幕
		:添加元素("jj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000072)) --经济
		:添加元素("lm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000073)) --联盟
		:添加元素("my",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000074)) --贸易
		:添加元素("ql",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000075)) --群聊
		:添加元素("td",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000078)) --团队
		:添加元素("xx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000080)) --信息
		:添加元素("yx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000081)) --游侠
		:添加元素("gm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000065)) --GM
	    :添加元素("bp",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000067)) --帮派
	    :添加元素("dw",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000070)) --队伍
	    :添加元素("fq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000071)) --夫妻
	self.丰富文本外框2 = 根._丰富文本3(250,h)
	    :添加元素("xt",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000079)) --系统
		:添加元素("sj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000076)) --世界
		:添加元素("dq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000069)) --当前
		:添加元素("sl",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000077)) --私聊
		:添加元素("zd",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000066)) --战斗
		:添加元素("dm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000068)) --弹幕
		:添加元素("jj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000072)) --经济
		:添加元素("lm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000073)) --联盟
		:添加元素("my",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000074)) --贸易
		:添加元素("ql",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000075)) --群聊
		:添加元素("td",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000078)) --团队
		:添加元素("xx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000080)) --信息
		:添加元素("yx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000081)) --游侠
		:添加元素("gm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000065)) --GM
	    :添加元素("bp",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000067)) --帮派
	    :添加元素("dw",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000070)) --队伍
	    :添加元素("fq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000071)) --夫妻
	self.丰富文本外框3 = 根._丰富文本3(250,h)
	    :添加元素("xt",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000079)) --系统
		:添加元素("sj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000076)) --世界
		:添加元素("dq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000069)) --当前
		:添加元素("sl",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000077)) --私聊
		:添加元素("zd",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000066)) --战斗
		:添加元素("dm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000068)) --弹幕
		:添加元素("jj",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000072)) --经济
		:添加元素("lm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000073)) --联盟
		:添加元素("my",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000074)) --贸易
		:添加元素("ql",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000075)) --群聊
		:添加元素("td",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000078)) --团队
		:添加元素("xx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000080)) --信息
		:添加元素("yx",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000081)) --游侠
		:添加元素("gm",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000065)) --GM
	    :添加元素("bp",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000067)) --帮派
	    :添加元素("dw",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000070)) --队伍
	    :添加元素("fq",资源:载入('dhdkt.wdf',"网易WDF动画",0x00000071)) --夫妻
	self.丰富文本外框3:置字间距(2)
	self.丰富文本外框2:置字间距(2)
	self.丰富文本外框:置字间距(2)
	self.精灵组框 = 根._dh自适应1.创建(1,1,1,1,3,9)
	self.精灵组框:置宽高(350,h-8)
	self.频道背景 = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000048)
	self.频道选择背景 = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000063)
	self.频道选择背景2 = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000064)
	self.输入背景 = 图像类("image/000/268.png")
	self.按钮_左拉 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000007),0,0,3,true)
	self.按钮_左拉2 = 按钮(资源:载入('hmui.wdf',"网易WDF动画",0x00000081),0,0,3,true)
	self.按钮_上拉 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000001),0,0,3,true)
	self.按钮_上拉2 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000028),0,0,3,true)
	self.按钮_下拉 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000003),0,0,3,true)
	self.按钮_下拉2 = 按钮(资源:载入('hmui.wdf',"网易WDF动画",0x00000028),0,0,3,true)
	self.按钮_上拉3 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000028),0,0,3,true)
	self.按钮_下拉3 = 按钮(资源:载入('hmui.wdf',"网易WDF动画",0x00000028),0,0,3,true)

	self.按钮_移动 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000039),0,0,1,true)
	self.按钮_加大 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000045),0,0,3,true)
	self.按钮_减小 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000026),0,0,3,true)
	self.按钮_屏蔽频道 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000052),0,0,3,true)--缺素材
	self.按钮_屏蔽频道2 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000027),0,0,3,true)--缺素材
	self.按钮_屏蔽左右 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000042),0,0,3,true)
	self.按钮_屏蔽左右2 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000044),0,0,3,true)
	--self.外部小背景 = 资源:载入('hmui.wdf',"网易WDF动画",00000072)
	self.按钮_背景切换 = 按钮(资源:载入('hmui.wdf',"网易WDF动画",0x00000087),0,0,3,true)
	self.按钮_分屏 = 按钮(资源:载入('hmui.wdf',"网易WDF动画",0x00000088),0,0,3,true)
	self.按钮_滚动开关 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000038),0,0,3,true)
	self.按钮_聊天记录 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000032),0,0,3,true)
	self.按钮_聊天记录2 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000029),0,0,3,true)
	self.按钮_搜索 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000046),0,0,3,true)
	self.按钮_搜索2 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000036),0,0,3,true)
	self.表情开关 = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000023)
	self.表情开关.当前帧 = 2
	self.表情开关:更新纹理()
--	self.动作开关 = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000024),0,0,1,true)
	self.控件类 = loaderFactory()
	local 总控件 = self.控件类:创建控件('创建控件')
	总控件:置可视(true,true)
	self.输入 = 总控件:创建输入("创建输入",47,600,330,14)
	self.输入:置可视(true,true)
	self.输入:置限制字数(120)
	self.输入:置光标颜色(4294967295)
	self.输入:置文字颜色(4294967295)
	self.频道={}
	self.x频道 = {"当前","队伍","帮派","世界"," GM","联盟","团队","群聊","传音"}
	for n=1,#self.x频道 do
	self.频道[n]=按钮类.创建("image/001/0015.png",3,self.x频道[n],3,nil,"白色2",13.5,nil,26)
	self.频道[n]:置偏移(0,-4) 
	end
	self.序列=1
	self.当前频道=self.x频道[self.序列]
	self.频道按钮=按钮类.创建("image/001/0015.png",3,self.当前频道,3,nil,"白色2",14,nil,24,5)
	self.频道按钮:置偏移(4,0) 
	self.频道开关=false
	self.按钮_移动.确定按下 = false
	self.移动 = false
	self.可移动 = false
	self.禁止 = false
	self.计时 = 0
	tp = 根
	self.发言记录={}
	self.拉拉=false
	self.超链接={}
	self.超链接记录={}
	self.包围盒 = require("gge_bounding_box_2")(0,455,10,10)
end



function 系统类_消息框:显示(dt,mx,my)
	self.拉拉=false
	if 外部聊天框==false then
		if not tp.隐藏UI then
			self.可移动 = false
			self.可拉伸 = false
			self.按钮_左拉:更新(mx,my)
			self.按钮_上拉:更新(mx,my)
			self.按钮_下拉:更新(mx,my)
			self.按钮_移动:更新(mx,my)
			self.按钮_加大:更新(mx,my)
			self.按钮_减小:更新(mx,my)
			self.按钮_屏蔽频道:更新(mx,my)
			self.按钮_屏蔽左右:更新(mx,my)
			self.按钮_滚动开关:更新(mx,my)
			self.按钮_聊天记录:更新(mx,my)
			self.按钮_搜索:更新(mx,my)

			if self.按钮_左拉:事件判断() and not self.频道[self.序列]:是否选中(mx,my) and not self.频道开关 then
				-- LOVE2D 版本保持左下聊天输出区常驻，不切到右侧外部模式
				return
			elseif self.按钮_上拉:事件判断() and not self.频道开关 then
				if self.丰富文本.滚动值 < #self.丰富文本.显示表 - floor(h/25) then
					self.丰富文本:滚动(1)
				end
			elseif self.按钮_下拉:事件判断() and not self.频道开关 then
				if self.丰富文本.滚动值 > 0 then
					self.丰富文本:滚动(-1)
				end
			elseif (self.按钮_移动:是否选中(mx,my) or self.按钮_移动.确定按下) and not self.外部聊天 and not tp.选中UI then
				tp.按钮焦点 = true
				self.可移动 = true
				if mousea(0) and self.可移动 then
				    xx = mx - x
				    yy = my - y
				    self.移动 = true
				elseif mouseb(0) or tp.隐藏UI or tp.消息栏焦点 then
					self.移动 = false
				end
				if self.移动 and self.可移动 then
					x = mx - xx
					y = my - yy
					tp.选中UI = true
				end
			elseif self.按钮_加大:事件判断() then
				if h>=427 then
				return
				end
				h=h+20
				self.丰富文本:置高度(h-27)
				self.精灵组框:置宽高(350,h-8)
				y2=y2-20
			elseif self.按钮_减小:事件判断() then
				if h<=87 then
				return
				end
				h=h-20
				self.丰富文本:置高度(h-27)
				self.精灵组框:置宽高(350,h-8)
				y2=y2+20
			elseif self.按钮_滚动开关:事件判断() then
				if self.禁止 then
				self.禁止=false
				else
				self.禁止=true
				end
			elseif self.按钮_屏蔽频道:事件判断() then
				tp.窗口.屏蔽频道:打开()
			end
			self.精灵组框:显示(0+x,455+20+y+y2+全局游戏y差)
			self.丰富文本:显示(4+x,457+20+y+y2+全局游戏y差)
			self.按钮_左拉:显示(2+x,552+20+y+全局游戏y差)
			self.按钮_上拉:显示(22+x,552+20+y+全局游戏y差)
			self.按钮_下拉:显示(42+x,552+20+y+全局游戏y差)
			self.按钮_移动:显示(62+x,552+20+y+全局游戏y差)
			self.按钮_加大:显示(82+x,552+20+y+全局游戏y差)
			self.按钮_减小:显示(102+x,552+20+y+全局游戏y差)
			self.按钮_屏蔽频道:显示(122+x,552+20+y+全局游戏y差)
			self.按钮_屏蔽左右:显示(142+x,552+20+y+全局游戏y差)
			self.按钮_滚动开关:显示(162+x,552+20+y+全局游戏y差)
			self.按钮_聊天记录:显示(182+x,552+20+y+全局游戏y差)
			self.按钮_搜索:显示(202+x,552+20+y+全局游戏y差)
		end

	else
		if tp.外部聊天框~=nil then
			bbx(全局游戏宽度,0,全局游戏宽度+10,全局游戏高度,黑色)
		    tp.外部聊天框:显示(全局游戏宽度+2,0)
		    if tp.外部聊天框:是否选中(mx,my) then
		       	self.拉拉=true
		    end
		end
		tp.外部条:显示(全局游戏宽度,全局游戏高度-28)
		if 外部分屏==true then
		self.丰富文本外框3:更新(mx,my)
		self.丰富文本外框3:显示(全局游戏宽度+3,全局游戏高度/2)
		else
		self.丰富文本外框:更新(mx,my)
		self.丰富文本外框:显示(全局游戏宽度+3,2)
		end

		self.按钮_左拉2:更新(mx,my)
		self.按钮_上拉2:更新(mx,my)
		self.按钮_下拉2:更新(mx,my)
		self.按钮_屏蔽频道2:更新(mx,my)
		self.按钮_屏蔽左右2:更新(mx,my)
		self.按钮_背景切换:更新(mx,my)
		self.按钮_聊天记录2:更新(mx,my)
		self.按钮_搜索2:更新(mx,my)
		self.按钮_分屏:更新(mx,my)

		self.按钮_左拉2:显示(全局游戏宽度+3+2,全局游戏高度-21)
		self.按钮_上拉2:显示(全局游戏宽度+3+22,全局游戏高度-21)
		self.按钮_下拉2:显示(全局游戏宽度+3+42,全局游戏高度-21)
		self.按钮_屏蔽频道2:显示(全局游戏宽度+3+62,全局游戏高度-21)
		self.按钮_屏蔽左右2:显示(全局游戏宽度+3+82,全局游戏高度-21)
		self.按钮_背景切换:显示(全局游戏宽度+3+102,全局游戏高度-21)
		self.按钮_聊天记录2:显示(全局游戏宽度+3+122,全局游戏高度-21)
		self.按钮_搜索2:显示(全局游戏宽度+3+142,全局游戏高度-21)
		self.按钮_分屏:显示(全局游戏宽度+3+162,全局游戏高度-21)
	    if self.按钮_左拉2:事件判断()  then--关闭外部
			-- LOVE2D 版本不使用右侧外部聊天模式，这里保持无操作
			return
	    elseif self.按钮_下拉2:事件判断() then
	    	if 外部分屏==true then
				if self.丰富文本外框3.滚动值 > 0 then
					self.丰富文本外框3:滚动(-1)
				end
	    	else
				if self.丰富文本外框.滚动值 > 0 then
					self.丰富文本外框:滚动(-1)
				end
	    	end
	    elseif self.按钮_上拉2:事件判断() then
	    	if 外部分屏==true then
				if self.丰富文本外框3.滚动值 < #self.丰富文本外框3.显示表 - 16 then
					self.丰富文本外框3:滚动(1)
				end
	    	else
				if self.丰富文本外框.滚动值 < #self.丰富文本外框.显示表 - 24 then
					self.丰富文本外框:滚动(1)
				end
	    	end
	    elseif self.按钮_屏蔽频道2:事件判断()then
	        tp.窗口.屏蔽频道:打开()
	    elseif self.按钮_分屏:事件判断()then
	    	if 外部分屏==true then
				设置右侧信息视图(self, false)
	    	else
				设置右侧信息视图(self, true)
	    	end
	    elseif self.按钮_背景切换:事件判断()then
	        local 背景资源 = {0x00000036,0x00000033,0x00000034,0x00000035,0x00000037,0x00000163,0x00000165,0x00000166}
	        外置背景=外置背景+1
	        if 外置背景>8 then
	           外置背景=1
	        end
	        tp.外部聊天框=nil
	        tp.外部聊天框 = tp.资源:载入('mj.wdf',"网易WDF动画",背景资源[外置背景])
	        写配置("./config.ini","mhxy","外置背景",外置背景)
	    end
	    if 外部分屏==true then
			tp.外部条:显示(全局游戏宽度,全局游戏高度/2-28)
			self.按钮_上拉3:更新(mx,my)
			self.按钮_下拉3:更新(mx,my)
			self.按钮_上拉3:显示(全局游戏宽度+3+2,全局游戏高度/2-21)
			self.按钮_下拉3:显示(全局游戏宽度+3+22,全局游戏高度/2-21)
			self.丰富文本外框2:显示(全局游戏宽度+3,2)
			if self.按钮_上拉3:事件判断() then
				if self.丰富文本外框2.滚动值 < #self.丰富文本外框2.显示表 - 16 then
					self.丰富文本外框2:滚动(1)
				end
			elseif self.按钮_下拉3:事件判断() then
				if self.丰富文本外框2.滚动值 > 0 then
					self.丰富文本外框2:滚动(-1)
				end
			end


	    end



	end
	if not tp.隐藏UI then
		self.输入:置坐标(0,全局游戏y差)
		self.控件类:更新(dt,mx,my)
		if self.输入.是否焦点 ~= nil and self.输入:是否焦点() then
			tp.消息栏焦点 = true
		end
		self.输入背景:显示(41,575+20+全局游戏y差)
		self.频道背景:显示(0,575+20+全局游戏y差)
		self.控件类:显示(mx,my)
		self.表情开关:显示(423+全局游戏x差,572+48+全局游戏y差)
--		self.动作开关:更新(mx,my)
--		self.动作开关:显示(411,572+20+全局游戏y差)
		self.频道按钮:更新()
		if self.频道按钮:是否选中(mx,my) then
			self.频道按钮:文字点击动态()
			tp.按钮焦点 = true
			if 引擎.鼠标弹起(左键) then
				if self.频道开关 then
				self.频道开关=false
				else
				self.频道开关=true
				end
			end
		end
		self.频道按钮:显示(2,579+20+全局游戏y差,1)
		if self.表情开关:是否选中(mx,my) then
			tp.按钮焦点 = true
			if self.表情开关.当前帧 ~= 1 then
			self.表情开关.当前帧 = 1
			self.表情开关:更新纹理()
			end
			if 引擎.鼠标弹起(左键) then
			    tp.窗口.表情窗口:打开()
			end
		else
			if self.表情开关.当前帧 ~= 2 then
			self.表情开关.当前帧 = 2
			self.表情开关:更新纹理()
			end
		end
		if self.频道开关 then
			self.频道选择背景:显示(0,394+20+全局游戏y差)
			for i=1,9 do
				self.频道[i]:更新()
				if self.频道[i]:是否选中(mx,my) then
					self.频道[i]:文字点击动态()
					self.频道选择背景2:显示(2,379+20+i*19+全局游戏y差)
					if 引擎.鼠标弹起(左键) then
					 self:切换频道(i)
					end
				end
				self.频道[i]:显示(11,382+20+i*19+全局游戏y差,1)
			end
		end
		if  keyb(KEY.ENTER) and (not tp.窗口.好友消息 or tp.窗口.好友消息.可视==false) then-- 发送消息
			if self.输入:取文本() == "" then
				tp.提示:写入("#Y/温馨提示：你还未输入内容")
			else
				发送数据(6001,{频道=self.序列,文本=self.输入:取文本(),超链接=self.超链接})
				self.发言记录[#self.发言记录+1]=self.输入:取文本()
				self.超链接记录[#self.超链接记录+1] = self.超链接
				if #self.发言记录>20 then
	             table.remove(self.发言记录,1)
	             table.remove(self.超链接记录,1)
				end
				self.发言序列=#self.发言记录
				self.输入:置文本("")
				self.上次链接数据 = 深拷贝数据(self.超链接)
				self.超链接 = {}
				tp.窗口.道具行囊.展示 = 0
			end
		end
		if 引擎.按键弹起(键盘符号.上) and self.发言序列~=nil then
			if self.发言序列<=1 then
				self.输入:置文本(self.发言记录[1])
				return
			end

			self.输入:置文本(self.发言记录[self.发言序列])
			self.超链接 = self.超链接记录[self.发言序列]
			self.发言序列=self.发言序列-1


		elseif 引擎.按键弹起(键盘符号.下) and self.发言序列~=nil then
			if self.发言序列>=#self.发言记录 then
				self.发言序列=#self.发言记录
				self.输入:置文本(self.发言记录[self.发言序列])
				return
			end
			self.发言序列=self.发言序列+1
			self.输入:置文本(self.发言记录[self.发言序列])
		end
		if tp.下一次确定 then
			self.计时 = self.计时 + 1
			if self.计时 == 10 then
				self.计时 = 0
				tp.下一次确定 = false
			end
		end
	end
    if 定时清理-os.time()<=0 then
       self.丰富文本:清空()
       self.丰富文本外框:清空()
       self.丰富文本外框2:清空()
       self.丰富文本外框3:清空()
       定时清理=os.time()+10*60
    end

end
function 系统类_消息框:切换频道(频道)
	self.频道开关=false
	self.序列=频道
	self.当前频道=self.x频道[self.序列]
	self.频道按钮:置文字内容(self.当前频道)

end
function 系统类_消息框:添加文本(文本,频道,超链,id,个性)
	if self.禁止 then
		return
	end
	tp.系统消息窗口 = tp.窗口 and tp.窗口.系统消息窗口 or tp.系统消息窗口
	if tp.系统消息窗口 and type(tp.系统消息窗口.接收消息) == "function" then
		tp.系统消息窗口:接收消息(文本, 频道, 超链)
	end
	if 频道 == "" or 频道==nil then
		self.丰富文本:添加文本(文本)
		self.丰富文本外框:添加文本(文本)
	else
		if 屏蔽频道1[频道]~=nil and  屏蔽频道1[频道]==false then
		    return
		end
		self.丰富文本:添加文本("#"..(频道 or "系统").."/#W/"..文本,超链)
		self.丰富文本外框:添加文本("#"..(频道 or "系统").."/#W/"..文本,超链)
		if 频道=="xt" or 频道=="xx"  then
		   self.丰富文本外框2:添加文本("#"..(频道 or "系统").."/#W/"..文本,超链)
		else
			self.丰富文本外框3:添加文本("#"..(频道 or "系统").."/#W/"..文本,超链)
		end
	end
	local channel = tostring(频道 or "")
	if (channel == "系统" or channel == "xt" or channel == "信息" or channel == "xx") and tp.系统消息窗口 and not tp.系统消息窗口.可视 then
		tp.系统消息窗口:打开()
	end
end

function 系统类_消息框:清空内容()
	self.丰富文本:清空()
	self.丰富文本外框:清空()
end

function 系统类_消息框:设置右侧信息视图可视(可视)
	return 设置右侧信息视图(self, 可视)
end

function 系统类_消息框:是否右侧信息视图可视()
	return 外部分屏 == true
end

function 系统类_消息框:取高度()
	return h
end

function 系统类_消息框:命中区域(mx,my)
	local gy = tonumber(全局游戏y差 or 0) or 0
	local panelX = 0 + x
	local panelY = 455 + 20 + y + y2 + gy
	local panelW = 350
	local panelH = h - 8
	if mx >= panelX and mx <= panelX + panelW and my >= panelY and my <= panelY + panelH then
		return true
	end
	local buttonY = 552 + 20 + y + gy
	if mx >= panelX and mx <= panelX + 220 and my >= buttonY and my <= buttonY + 24 then
		return true
	end
	local inputY = 575 + 20 + gy
	if mx >= 0 and mx <= 440 and my >= inputY and my <= inputY + 26 then
		return true
	end
	if self.频道开关 then
		local menuY = 394 + 20 + gy
		if mx >= 0 and mx <= 180 and my >= menuY and my <= menuY + 220 then
			return true
		end
	end
	return false
end

function 系统类_消息框:检查点()
	if self.精灵组框:是否选中(鼠标.x,鼠标.y) or self.丰富文本:检查鼠标() then
		return true
	else
		return false
	end
end
return 系统类_消息框

