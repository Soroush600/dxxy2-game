--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-05-31 09:01:17
--======================================================================--
local 系统类_人物框 = class()

local floor = math.floor
local ceil = math.ceil
--local 矩阵 = require("gge_bounding_box")(0,0,115,95)
local tp
local insert = table.insert
local remove = table.remove
local mouseb = 引擎.鼠标弹起
local format = string.format
local tx = 引擎.取大话头像
local txk = 引擎.取头像框特效
local min = math.min
local 矩阵 = require("gge_bounding_box")(595+全局游戏x差,1,228,50)
local qwp = 引擎.取物品功效

local function 取单机服务()
	local service = rawget(_G, "单机服务")
	if type(service) == "table" then
		return service
	end
	local flow = package.loaded["script.bootstrap.love_flow_adapter"]
	if type(flow) ~= "table" then
		local ok, mod = pcall(require, "script.bootstrap.love_flow_adapter")
		if ok then
			flow = mod
		end
	end
	if type(flow) == "table" and type(flow.getLocalService) == "function" then
		local ok, svc = pcall(flow.getLocalService)
		if ok and type(svc) == "table" then
			return svc
		end
	end
	return nil
end

local function 同步人物补给数值(字段名, 数值)
	if tp == nil or type(tp.队伍) ~= "table" or type(tp.队伍[1]) ~= "table" then
		return
	end
	tp.队伍[1][字段名] = 数值
	local service = 取单机服务()
	if type(service) ~= "table" or type(service.状态) ~= "table" then
		return
	end
	local svcRole = nil
	if type(service.状态.取角色) == "function" then
		svcRole = service.状态:取角色()
	end
	if type(svcRole) ~= "table" then
		svcRole = tp.队伍[1]
		if type(service.状态.设置角色) == "function" then
			pcall(service.状态.设置角色, service.状态, svcRole)
		end
	end
	if type(svcRole) == "table" then
		svcRole[字段名] = 数值
	end
	if type(service.保存当前角色) == "function" then
		pcall(service.保存当前角色, service)
	end
end

local function 播放补给表现(动画名称)
	local love入口 = package.loaded["script.bootstrap.love_game_entry"]
	if type(love入口) == "table" then
		local 播放函数 = love入口.播放补给表现 or love入口.playQuickRecoverFx
		if type(播放函数) == "function" then
			local ok, 已处理 = pcall(播放函数, 动画名称)
			if ok and 已处理 ~= false then
				return
			end
		end
	end
	if tp == nil then
		return
	end
	if tp.音效开启 and tp.资源 ~= nil then
		local 音效 = tp.资源:载入(wdf配置.."/Audio/药品.mp3","音乐",nil)
		if 音效 ~= nil then
			音效:播放()
			音效:置音量(游戏音效)
		end
	end
	if tp.场景 ~= nil and tp.场景.人物 ~= nil and tp.场景.人物.加入动画 ~= nil then
		tp.场景.人物:加入动画(动画名称)
	end
end

local function 打开参战召唤兽属性窗()
	if tp == nil or type(tp.窗口) ~= "table" then
		return
	end
	if type(tp.窗口.召唤兽属性栏) ~= "table" or type(tp.窗口.召唤兽属性栏.打开) ~= "function" then
		return
	end
	local 打开编号 = 0
	if type(tp.队伍) == "table" and type(tp.队伍[1]) == "table" then
		local 认证码 = type(tp.队伍[1].参战宝宝) == "table" and tp.队伍[1].参战宝宝.认证码 or nil
		local 宝宝列表 = tp.队伍[1].宝宝列表
		if 认证码 ~= nil and type(宝宝列表) == "table" then
			for i = 1, #宝宝列表 do
				if type(宝宝列表[i]) == "table" and 宝宝列表[i].认证码 == 认证码 then
					打开编号 = i
					break
				end
			end
		end
	end
	if 打开编号 > 0 then
		tp.窗口.召唤兽属性栏:打开(打开编号)
		return
	end
	tp.窗口.召唤兽属性栏:打开()
end

local function 打开人物属性窗()
	if tp == nil then
		return
	end
	if not tp.战斗中 then
		if type(tp.窗口) ~= "table" or type(tp.窗口.人物状态栏) ~= "table" or type(tp.窗口.人物状态栏.打开) ~= "function" then
			return
		end
		if type(tp.窗口.人物状态栏.确保打开) == "function" then
			tp.窗口.人物状态栏:确保打开()
		elseif tp.窗口.人物状态栏.可视 ~= true then
			tp.窗口.人物状态栏:打开()
		end
	else
		发送数据(5517)
	end
end

function 系统类_人物框:初始化(根)
	tp = 根
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	self.人物属性背景=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000030)
	self.人物血条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000034)
	self.人物蓝条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000035)
	self.人物绿条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000037)
	self.人物头背景=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000041)
	self.bb背景=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000040)----
	self.bb血条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000031)
	self.bb蓝条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000082)
	self.bb绿条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000047)
	self.摄妖香=资源:载入('dhdh.wdf',"网易WDF动画",0xB6F67D10)
	self.坐骑=资源:载入('dhdh.wdf',"网易WDF动画",0xBBE83D93)
	self.记忆角色 = {}
	self.宝宝头像背景 = tp._按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000083),0,0,1)
	self.人物头像背景 = {}
	self.小图标 = {
	资源:载入('hmui.wdf',"网易WDF动画",0x00000131),--1
	资源:载入('dhdh.wdf',"网易WDF动画",0xBBE83D93),--坐骑2
	资源:载入('dhdh.wdf',"网易WDF动画",0xB6F67D10),--摄妖香3
	资源:载入('hmui.wdf',"网易WDF动画",0x00000140),--红瓶4
	资源:载入('hmui.wdf',"网易WDF动画",0x00000139),--蓝瓶5
	资源:载入('hmui.wdf',"网易WDF动画",0x00000151),--双倍6
	资源:载入('hmui.wdf',"网易WDF动画",0x00000143),--变身卡7
	资源:载入('hmui.wdf',"网易WDF动画",0x00000125),--增益符文8
	资源:载入('hmui.wdf',"网易WDF动画",0x00000126),--抗性符文9
	资源:载入('hmui.wdf',"网易WDF动画",0x00000127),--强法符文10
	资源:载入('hmui.wdf',"网易WDF动画",0x00000130),--其它符文11



	}
	self.图标组 = {}
	self.焦点 = false
	self.队伍头像={}
	self.头像框={}
end



function 系统类_人物框:显示(dt,x,y)
	self.焦点 = false
	self._悬浮提示文本 = nil
	local function 写入悬浮提示(富文本, 纯文本)
		if tp and tp.提示 and type(tp.提示.自定义) == "function" then
			pcall(tp.提示.自定义, tp.提示, x-42, y+27, 富文本)
		end
		self._悬浮提示文本 = 纯文本
	end

 self.人物属性背景:显示(758+全局游戏x差,0)
 self.人物血条:显示(758+全局游戏x差,20)
  self.人物蓝条:显示(758+全局游戏x差,35)
  self.人物绿条:显示(758+全局游戏x差,5)
  self.人物头背景:显示(706+全局游戏x差,0)
	-- if tp.队伍[1] ~= nil then
	-- 	if tp.队伍[1].最大经验 < 0 then
	-- 		tp.队伍[1].最大经验 = tp:取经验(1,tp.队伍[1].等级)
	-- 	end
	-- 	if tp.队伍[1].当前经验 < 0 then
	-- 		tp.队伍[1].当前经验 = tp.队伍[1].最大经验
	-- 	end
	-- 	if tp.队伍[1].参战宝宝.名称 ~= nil then
	-- 		if tp.队伍[1].参战宝宝.最大经验 < 0 then
	-- 			tp.队伍[1].参战宝宝.最大经验 = tp:取经验(2,tp.队伍[1].参战宝宝.等级)
	-- 		end
	-- 		if tp.队伍[1].参战宝宝.当前经验 < 0 then
	-- 			tp.队伍[1].参战宝宝.当前经验 = tp.队伍[1].参战宝宝.最大经验
	-- 		end
	-- 	end
	-- end

	if #tp.队伍数据 >= 1 and not tp.战斗中 then
		for i=1,#tp.队伍数据 do
			local 时装表 = type(tp.队伍数据[i].时装) == "table" and tp.队伍数据[i].时装 or {}

			if self.记忆角色[i+1] == nil or self.记忆角色[i+1] ~= tp.队伍数据[i].模型 then
				--table.print(tp.队伍数据)
				local 队伍模型 = type(tp.队伍数据[i].模型) == "string" and tp.队伍数据[i].模型 or ""
				local x = 队伍模型 ~= "" and tx(队伍模型) or nil
				if type(x) == "table" and x[5] ~= nil and x[1] ~= nil then
					self.人物头像背景[i+1] = tp._按钮(tp.资源:载入(x[5],"网易WDF动画",x[1]),0,0,1)
					self.记忆角色[i+1] = 队伍模型
				else
					self.人物头像背景[i+1] = tp._按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000083),0,0,1)
					self.记忆角色[i+1] = false
				end
				if 时装表[3]~=nil then
					local zy = txk(时装表[3].名称)
				    self.头像框[i+1]= tp.资源:载入(zy[2],"网易WDF动画",zy[1])
				else
					self.头像框[i+1]=nil
				end
			end
			self.人物头背景:显示(545-i*51+全局游戏x差,0)
			self.人物头像背景[i+1]:更新(x,y)
			self.人物头像背景[i+1]:显示(551-i*51+全局游戏x差,6,true)
			if self.头像框[i+1]~=nil then
			self.头像框[i+1]:更新(dt)
			self.头像框[i+1]:显示(545-i*51+全局游戏x差,0,true)
			end
			if self.人物头像背景[i+1]:是否选中(x,y) then
				self.焦点 = true
				tp.提示:自定义(x-62,y+10,"#Y名称:#W"..tp.队伍数据[i].名称.."\n#YID  :#W"..tp.队伍数据[i].id.."\n#Y等级:#W"..tp.队伍数据[i].等级.."级")
			end
			-- if 引擎.鼠标弹起(右键) then
			--     table.print(tp.队伍数据)
			--     print(tp.队伍[1].数字id)
			-- end
			if self.人物头像背景[i+1]:事件判断() and tp.队伍数据[i].id ~= tp.队伍[1].数字id and not tp.战斗中 then
				--print(777)
				if tp.鼠标.取当前()=="给予" then
		           	人物点击=true
		            发送数据(3716,{id=tp.队伍数据[i].id,名称=tp.队伍数据[i].名称,模型=tp.队伍数据[i].模型,等级=tp.队伍数据[i].等级,转生=tp.队伍数据[i].转生,飞升=tp.队伍数据[i].飞升,种族=tp.队伍数据[i].种族,性别=tp.队伍数据[i].性别,类型="玩家"})
		            tp.鼠标.还原鼠标()
	           	elseif tp.鼠标.取当前()=="交易" then
					人物点击=true
		            发送数据(3718,{id=tp.队伍数据[i].id,名称=tp.队伍数据[i].名称,模型=tp.队伍数据[i].模型,等级=tp.队伍数据[i].等级,转生=tp.队伍数据[i].转生,飞升=tp.队伍数据[i].飞升,种族=tp.队伍数据[i].种族,性别=tp.队伍数据[i].性别,类型="队伍"})
		            tp.鼠标.还原鼠标()
 elseif tp.鼠标.取当前()=="事件" then--and tp.队伍数据[i].召唤~=nil
		            	if tp.窗口.人物状态栏 and tp.窗口.人物状态栏.可视 then tp.窗口.人物状态栏:打开() end
		            	if tp.窗口.召唤兽属性栏 and tp.窗口.召唤兽属性栏.可视 then tp.窗口.召唤兽属性栏:打开() end
		            	if tp.窗口.宝宝技能栏 and tp.窗口.宝宝技能栏.可视 then tp.窗口.宝宝技能栏:打开() end
		            	if tp.窗口.给予 and tp.窗口.给予.可视 then tp.窗口.给予:打开() end

		            	if tp.窗口.排行榜 and tp.窗口.排行榜.可视 then tp.窗口.排行榜:打开() end
		        	发送数据(112,{数字id=tp.队伍数据[1].id,召唤id=tp.队伍数据[i].id}) ------------- 加招募

	            end
			elseif  self.人物头像背景[i+1]:事件判断() and tp.队伍数据[i].id ~= tp.队伍[1].数字id and tp.战斗中 then ------------- 加招募
				        --if 战斗命令类.操作对象~=nil then self.人物头像背景=操作对象头像背景 self.人物血条=操作对象血条  self.人物蓝条=操作对象蓝条  self.宝宝头像背景=操作对象宝宝头像背景 end
					    if tp.窗口.人物状态栏 and tp.窗口.人物状态栏.可视 then tp.窗口.人物状态栏:打开() end
		            	if tp.窗口.召唤兽属性栏 and tp.窗口.召唤兽属性栏.可视 then tp.窗口.召唤兽属性栏:打开() end
		            	if tp.窗口.宝宝技能栏 and tp.窗口.宝宝技能栏.可视 then tp.窗口.宝宝技能栏:打开() end

				       发送数据(112,{数字id=tp.队伍数据[1].id,召唤id=tp.队伍数据[i].id}) ------------- 加招募
		        	--tp.窗口.人物界面:打开({tp.队伍数据[i].名称,tp.队伍[1].数字id,tp.队伍数据[i].门派,tp.队伍数据[i].模型})
	            end
			end
	end
	if self.记忆角色[1] ~= tp.队伍[1].模型 then
		local 自己模型 = type(tp.队伍[1].模型) == "string" and tp.队伍[1].模型 or ""
		local s = 自己模型 ~= "" and tx(自己模型) or nil
		if type(s) == "table" and s[5] ~= nil and s[1] ~= nil then
			self.人物头像背景[1] = tp._按钮(tp.资源:载入(s[5],"网易WDF动画",s[1]),0,0,1)
			self.记忆角色[1] = 自己模型
		else
			self.人物头像背景[1] = tp._按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000083),0,0,1)
			self.记忆角色[1] = false
		end
		--print(tp.队伍[1].头像框)
		s = nil
	end
	 local 当前气血 = tonumber(tp.队伍[1].气血 or 0) or 0
	 local 最大气血 = tonumber(tp.队伍[1].最大气血 or 1) or 1
	 local 当前魔法 = tonumber(tp.队伍[1].魔法 or 0) or 0
	 local 最大魔法 = tonumber(tp.队伍[1].最大魔法 or 1) or 1
	 local 当前经验 = tonumber(tp.队伍[1].当前经验 or 0) or 0
	 local 最大经验 = tonumber(tp.队伍[1].最大经验 or 1) or 1
	 if 最大气血 <= 0 then 最大气血 = 1 end
	 if 最大魔法 <= 0 then 最大魔法 = 1 end
	 if 最大经验 <= 0 then 最大经验 = 1 end
	 self.人物血条:置区域(0,0,min(floor(当前气血 / 最大气血 * 78),78),12)
	 self.人物蓝条:置区域(0,0,min(floor(当前魔法 / 最大魔法 * 78),78),12)
	 self.人物绿条:置区域(0,0,min(floor(当前经验 / 最大经验 * 78),78),12)
	 if self.人物头像背景[1]:是否选中(x,y) then
	 	tp.提示:自定义(x-42,y+27,"快捷键:ALT+W")--########################################################?自己修改?##########################################
	 end
	 self.人物头像背景[1]:更新(x,y)
	 local 人物头像显示x, 人物头像显示y = 712+全局游戏x差, 6
	 local 人物头像宽, 人物头像高 = 42, 42
	 if self.人物头像背景[1] and self.人物头像背景[1].动画 and self.人物头像背景[1].动画.取宽度 and self.人物头像背景[1].动画.取高度 then
		local 显示宽度 = tonumber(self.人物头像背景[1].动画:取宽度()) or 0
		local 显示高度 = tonumber(self.人物头像背景[1].动画:取高度()) or 0
		if 显示宽度 > 0 then
			人物头像宽 = 显示宽度
		end
		if 显示高度 > 0 then
			人物头像高 = 显示高度
		end
	 end
	 local 人物头像命中 = 引擎.鼠标弹起(左键)
		and 鼠标.x >= 人物头像显示x and 鼠标.x <= 人物头像显示x + 人物头像宽
		and 鼠标.y >= 人物头像显示y and 鼠标.y <= 人物头像显示y + 人物头像高
	 if 人物头像命中 or self.人物头像背景[1]:事件判断() then
		打开人物属性窗()
	 end
	 self.人物头像背景[1]:显示(712+全局游戏x差,6,true)
	 if self.头像框[1]~=nil then
	    self.头像框[1]:更新(dt)
	    self.头像框[1]:显示(706+全局游戏x差,0,true)
	 end

	local 人物血条固定命中 = x >= 758+全局游戏x差 and x <= 758+全局游戏x差+78 and y >= 20 and y <= 32
	local 人物蓝条固定命中 = x >= 758+全局游戏x差 and x <= 758+全局游戏x差+78 and y >= 35 and y <= 47
	local 人物当前气血显示 = tonumber(tp.队伍[1].气血 or 0) or 0
	local 人物最大气血显示 = tonumber(tp.队伍[1].最大气血 or 0) or 0
	local 人物当前魔法显示 = tonumber(tp.队伍[1].魔法 or 0) or 0
	local 人物最大魔法显示 = tonumber(tp.队伍[1].最大魔法 or 0) or 0
	local 可显示人物条提示 = (not tp.选中UI) or 人物血条固定命中 or 人物蓝条固定命中
	if (self.人物血条:是否选中(x,y) or 人物血条固定命中) and 可显示人物条提示 then
		local 人物气血文本 = format("%d/%d",人物当前气血显示,人物最大气血显示)
		写入悬浮提示("#Y/"..人物气血文本, 人物气血文本)
		if mouseb(右键) and not tp.战斗中 and not tp.消息栏焦点 then
			local 最大气血值 = tonumber(tp.队伍[1].最大气血 or 0) or 0
			if 最大气血值 > 0 then
				同步人物补给数值("气血", 最大气血值)
				播放补给表现("加血")
			end
		end
	elseif (self.人物蓝条:是否选中(x,y) or 人物蓝条固定命中) and 可显示人物条提示 then
		local 人物魔法文本 = format("%d/%d",人物当前魔法显示,人物最大魔法显示)
		写入悬浮提示("#Y/"..人物魔法文本, 人物魔法文本)
		if mouseb(右键) and not tp.战斗中 and not tp.消息栏焦点 then
			local 最大魔法值 = tonumber(tp.队伍[1].最大魔法 or 0) or 0
			if 最大魔法值 > 0 then
				同步人物补给数值("魔法", 最大魔法值)
				播放补给表现("加蓝")
			end
		end
	elseif self.人物绿条:是否选中(x,y) and 可显示人物条提示 then
		--print(string.format("%.2f",9979999999*0.00000001).."亿")
		local 人物经验提示 = self:文字转换(当前经验).."/"..self:文字转换(最大经验)
		写入悬浮提示("#Y/"..人物经验提示, 人物经验提示)
	end
	local xx = 0
	local yy = 55
	for n=1,#self.图标组 do
		xx=xx+1
		if xx>5 then
		   xx=1
		   yy=yy+25
		end

		self.小图标[1]:显示(全局游戏宽度-xx*25,yy)
		self.图标组[n][1]:显示(全局游戏宽度-xx*25,yy)--附加物品效果显示
		if self.图标组[n][1]:是否选中(x,y) and not tp.选中UI then
			if self.图标组[n]~=nil and self.图标组[n][2]~=nil and (self.图标组[n][2]== "六脉化神丸剩余气血:" or self.图标组[n][2]== "玉枢返虚丸剩余魔法:" )then
				if self.图标组[n][2]~=nil and self.图标组[n][3]~=nil then
				   tp.提示:自定义(x-42,y+27,format("#Y/%s%d",self.图标组[n][2],self.图标组[n][3]))
				end
			else
				if self.图标组[n][2]~=nil and self.图标组[n][3]~=nil then
				   tp.提示:自定义(x-42,y+27,format("#Y/%s%d",self.图标组[n][2],self.图标组[n][3]).."#Y/分钟")
				end
				-- tp.提示:自定义(x-42,y+27,format("#Y/%s%d",self.图标组[n][2],tp.剧情进度[self.图标组[n][3]]))
			end

		end
		--xx = xx + 1
	end

   ---###################宠物显示#################
	if not tp.战斗中 then
	self.bb背景:显示(596+全局游戏x差,0)
	else
	self.bb背景:显示(0,0)
	end

	local cz = tp.队伍[1].参战宝宝
	if type(cz) == "table" and cz.名称 ~= nil then
		local 宝宝模型 = type(cz.模型) == "string" and cz.模型 or ""
		if 宝宝模型 ~= "" and self.记忆角色[7] ~= 宝宝模型 then
			local n = tx(宝宝模型)
			if type(n) == "table" and n[5] ~= nil and n[1] ~= nil then
				self.宝宝头像背景 = tp._按钮(tp.资源:载入(n[5],"网易WDF动画",n[1]),0,0,1)
				self.记忆角色[7] = 宝宝模型
			else
				self.宝宝头像背景 = tp._按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000083),0,0,1)
				self.记忆角色[7] = false
			end
		elseif 宝宝模型 == "" then
			self.宝宝头像背景 = tp._按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000083),0,0,1)
			self.记忆角色[7] = false
		end
		-- if cz.当前经验 >= cz.最大经验 and cz.等级 <= tp.队伍[1].等级+5 then
		-- 	cz:升级()
		-- end
		local 最大气血 = tonumber(cz.最大气血 or 0) or 0
		local 最大魔法 = tonumber(cz.最大魔法 or 0) or 0
		local 最大经验 = tonumber(cz.最大经验 or 0) or 0
		self.bb血条:置区域(0,0,最大气血 > 0 and min(floor((cz.气血 or 0) / 最大气血 * 64),64) or 0,10)
		self.bb蓝条:置区域(0,0,最大魔法 > 0 and min(floor((cz.魔法 or 0) / 最大魔法 * 64),64) or 0,10)
		self.bb绿条:置区域(0,0,最大经验 > 0 and min(floor((cz.当前经验 or 0) / 最大经验 * 64),64) or 0,10)
		if not tp.战斗中 then
		self.bb血条:显示(638+全局游戏x差,15)
		self.bb蓝条:显示(638+全局游戏x差,26)
		self.bb绿条:显示(638+全局游戏x差,4)
		else
		self.bb血条:显示(42,15)
		self.bb蓝条:显示(42,26)
		self.bb绿条:显示(42,4)
		end

		local 宝宝血条x = (not tp.战斗中) and (638+全局游戏x差) or 42
		local 宝宝血条固定命中 = x >= 宝宝血条x and x <= 宝宝血条x + 64 and y >= 15 and y <= 25
		local 宝宝蓝条固定命中 = x >= 宝宝血条x and x <= 宝宝血条x + 64 and y >= 26 and y <= 36
		local 宝宝绿条固定命中 = x >= 宝宝血条x and x <= 宝宝血条x + 64 and y >= 4 and y <= 14
		local 宝宝当前气血显示 = tonumber(cz.气血 or 0) or 0
		local 宝宝最大气血显示 = tonumber(cz.最大气血 or 0) or 0
		local 宝宝当前魔法显示 = tonumber(cz.魔法 or 0) or 0
		local 宝宝最大魔法显示 = tonumber(cz.最大魔法 or 0) or 0
		local 宝宝当前经验显示 = tonumber(cz.当前经验 or 0) or 0
		local 宝宝最大经验显示 = tonumber(cz.最大经验 or 0) or 0

		local 可显示宝宝条提示 = (not tp.选中UI) or 宝宝血条固定命中 or 宝宝蓝条固定命中 or 宝宝绿条固定命中
		if (self.bb血条:是否选中(x,y) or 宝宝血条固定命中) and 可显示宝宝条提示 then
			local 宝宝气血文本 = format("%d/%d",宝宝当前气血显示,宝宝最大气血显示)
			写入悬浮提示("#Y/"..宝宝气血文本, 宝宝气血文本)
			if mouseb(右键) and not tp.战斗中 and not tp.消息栏焦点 then
				local 宝宝最大气血值 = tonumber(cz.最大气血 or 0) or 0
				if 宝宝最大气血值 > 0 then
					cz.气血 = 宝宝最大气血值
					播放补给表现("加血")
				end
			end
		elseif (self.bb蓝条:是否选中(x,y) or 宝宝蓝条固定命中) and 可显示宝宝条提示 then
			local 宝宝魔法文本 = format("%d/%d",宝宝当前魔法显示,宝宝最大魔法显示)
			写入悬浮提示("#Y/"..宝宝魔法文本, 宝宝魔法文本)
			if mouseb(右键) and not tp.战斗中 and not tp.消息栏焦点 then
				local 宝宝最大魔法值 = tonumber(cz.最大魔法 or 0) or 0
				if 宝宝最大魔法值 > 0 then
					cz.魔法 = 宝宝最大魔法值
					播放补给表现("加蓝")
				end
			end
		elseif (self.bb绿条:是否选中(x,y) or 宝宝绿条固定命中) and 可显示宝宝条提示 then
			local 宝宝经验文本 = format("%d/%d",宝宝当前经验显示,宝宝最大经验显示)
			写入悬浮提示("#Y/"..宝宝经验文本, 宝宝经验文本)
		end
	else
		if self.记忆角色[7] ~= false then
			self.宝宝头像背景 = tp._按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000083),0,0,1)
			self.记忆角色[7] = false
		end
	 end
	local 宝宝头像显示x, 宝宝头像显示y = 599+全局游戏x差, 3
	local 宝宝头像宽, 宝宝头像高 = 42, 42
	if self.宝宝头像背景 and self.宝宝头像背景.动画 and self.宝宝头像背景.动画.取宽度 and self.宝宝头像背景.动画.取高度 then
		local 显示宽度 = tonumber(self.宝宝头像背景.动画:取宽度()) or 0
		local 显示高度 = tonumber(self.宝宝头像背景.动画:取高度()) or 0
		if 显示宽度 > 0 then
			宝宝头像宽 = 显示宽度
		end
		if 显示高度 > 0 then
			宝宝头像高 = 显示高度
		end
	end
	if tp.战斗中 then
		宝宝头像显示x, 宝宝头像显示y = 3, 3
	end
	self.宝宝头像背景:更新(x,y)
	local 宝宝头像命中 = 引擎.鼠标弹起(左键)
		and 鼠标.x >= 宝宝头像显示x and 鼠标.x <= 宝宝头像显示x + 宝宝头像宽
		and 鼠标.y >= 宝宝头像显示y and 鼠标.y <= 宝宝头像显示y + 宝宝头像高
	if 宝宝头像命中 then
		if not tp.战斗中  then
		    打开参战召唤兽属性窗()
		    发送数据(5001)
		else
		    发送数据(5519)
		end
	end
	if self.宝宝头像背景:是否选中(x,y) then
		tp.提示:自定义(x-42,y+27,"快捷键:ALT+O")--########################################################?自己修改?##########################################
	end
	self.宝宝头像背景:显示(宝宝头像显示x,宝宝头像显示y)
	if rawget(_G, "love") ~= nil and self._悬浮提示文本 ~= nil and tp and tp.字体表 and (tp.字体表.普通字体12号 or tp.字体表.普通字体) then
		local 悬浮字体 = tp.字体表.普通字体12号 or tp.字体表.普通字体
		local 文本宽 = 0
		if 悬浮字体.取宽度 then
			文本宽 = tonumber(悬浮字体:取宽度(self._悬浮提示文本)) or 0
		end
		if 文本宽 <= 0 then
			文本宽 = #tostring(self._悬浮提示文本) * 7
		end
		local 底框x, 底框y = x + 12, y + 10
		love.graphics.setColor(0,0,0,0.55)
		love.graphics.rectangle("fill", 底框x - 4, 底框y - 2, 文本宽 + 8, 18, 3, 3)
		love.graphics.setColor(1,1,1,1)
		悬浮字体:置颜色(白色)
		悬浮字体:显示(底框x,底框y,self._悬浮提示文本)
	end
end
function 系统类_人物框:文字转换(数额)
	if 数额>1499999999 then
	    return string.format("%.2f",数额*0.00000001).."亿"
	end
	return 数额
end
function 系统类_人物框:加入小图标信息(方式,提示信息,变量)
	for n=1,#self.图标组 do
		if self.图标组[n][4] == 方式 then
			return
		end
	end
	--print(提示信息,变量,方式)
	insert(self.图标组,{self.小图标[方式],提示信息,变量,方式})
end
function 系统类_人物框:修改小图标信息(方式,提示信息,变量)
	for n=1,#self.图标组 do
		if self.图标组[n][4] == 方式 then
			self.图标组[n][2]=提示信息
			self.图标组[n][3]=变量
			return
		end
	end
	--print(提示信息,变量,方式)
	--insert(self.图标组,{self.小图标[方式],提示信息,变量,方式})
end
function 系统类_人物框:删除小图标信息(方式)
	for n=1,#self.图标组 do
		if self.图标组[n][4] == 方式 then
			remove(self.图标组,n)
			break
		end
	end
end

function 系统类_人物框:切换分辨率()
	矩阵:置坐标(594+全局游戏x差,1)
end
function 系统类_人物框:检查点(x,y)
	return 矩阵:检查点(x,y) or self.焦点
end

return 系统类_人物框
