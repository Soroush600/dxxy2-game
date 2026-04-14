--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-04-01 18:17:09
--======================================================================--
local collectgarbage = collectgarbage
local xys = 生成XY
local jr = require("script/global/dummy_role")
local wjtp = require("script/global/player")
local cs = require("script/scene/teleport_point")
local jl = require("script/resources/gge_sprite_class")
local tp = nil
local floor = math.floor
local lsph = nil
local insert = table.insert
--local ygs = 引擎.取野怪
--local mls = 引擎.取明雷
local zysj,zt,lsph
local BGM = 取Bgm
local cjs = 取场景等级
local jtus = 引擎.截图到纹理
local hmzb = 取画面坐标
local wj = 引擎.文件是否存在
local 场景类_地图 = class()

local function 当前是否夜晚()
	local 当日时间 = getTodayTimeStamp()
	local 当前时间 = os.time()
	local 天亮时间 = FormatTime(当日时间,0,6)
	local 天黑时间 = FormatTime(当日时间,0,19)
	return not (当前时间 >= 天亮时间 and 当前时间 <= 天黑时间)
end

local function 适配坐标(v,边界)
	v = floor(v or 0)
	if 边界 ~= nil and 边界 > 0 then
		if v <= 0 then
			return 0
		end
		if v * 20 <= 边界 then
			return v * 20
		end
		if v >= 边界 then
			return 边界 - 1
		end
		return v
	end
	return v * 20
end

local function 取地图边界(地图ID)
	local 配置 = 地图宽高表 and 地图宽高表[地图ID]
	if 配置 == nil then
		return 0, 0
	end
	return 配置.宽度 or 0, 配置.高度 or 0
end

local function 取统一场景编号(地图ID)
	if 地图ID == 14101 then
		return 1410
	elseif 地图ID == 11931 then
		return 1193
	elseif 地图ID == 12031 then
		return 1203
	end
	return 地图ID
end

local function 取实际场景文件编号(地图ID)
	if 地图ID == 1208 then
		return 1208
	end
	return 地图ID
end

function 场景类_地图:初始化(根)
	tp = 根
	zt = tp.字体表.描边字体
	self.战斗 ={}
	self.地图 = require("script/resources/map_class")(根,self)
	self.选中窗口 = 0
	self.移动窗口 = false
	self.抓取物品 = nil
	self.抓取物品ID = nil
	self.抓取物品注释 = nil
	self.战斗提示 = ""
	self.战斗提示时间 = 0
	self.过度纹理 = require("gge_texture_class")():渲染目标(全局游戏宽度,全局游戏高度)-- 创建一个截图的背景，实现官网的过度功能
	self.过度进度 = 155
	self.过度时间 = 30
	self.开启场景加载 = false
	self.屏幕坐标 = xys()
	self.滑屏 = xys()
	self.自由事件 = nil
	self.传送区 = nil
	self.传送时间 = 0
	self.当前刷新 = nil
	self.场景最低等级 = nil
	self.场景最高等级  = nil
	self.假人 = {}
	self.遮罩={}
	self.夜景河灯 = {}
end

function 场景类_地图:刷新夜景河灯()
	self.夜景河灯 = {}
	if tp.当前地图 ~= 1193 and tp.当前地图 ~= 11931 then
		return
	end
	if not 当前是否夜晚() then
		return
	end
	local 河灯坐标 = {
		{x = 62, y = 112}, {x = 78, y = 106}, {x = 94, y = 110}, {x = 111, y = 103},
		{x = 129, y = 109}, {x = 147, y = 101}, {x = 166, y = 107}, {x = 184, y = 98},
		{x = 202, y = 104}, {x = 221, y = 96}, {x = 239, y = 103}, {x = 257, y = 95},
		{x = 84, y = 132}, {x = 103, y = 138}, {x = 122, y = 129}, {x = 141, y = 136},
		{x = 161, y = 128}, {x = 179, y = 134}, {x = 198, y = 126}, {x = 217, y = 132},
		{x = 236, y = 124}, {x = 255, y = 130}, {x = 273, y = 121}, {x = 291, y = 127}
	}
	for i = 1, #河灯坐标 do
		local 动画 = tp:载入特效("宝莲灯",0.18)
		if 动画 ~= nil then
			self.夜景河灯[#self.夜景河灯 + 1] = {
				动画 = 动画,
				坐标 = xys(河灯坐标[i].x * 20, 河灯坐标[i].y * 20),
				偏移 = (i % 5) * 0.37
			}
		end
	end
end

function 场景类_地图:显示夜景河灯(dt,偏移)
	if self.夜景河灯 == nil or #self.夜景河灯 == 0 then
		return
	end
	local 时间片 = os.clock()
	for i = 1, #self.夜景河灯 do
		local 河灯 = self.夜景河灯[i]
		if 河灯 ~= nil and 河灯.动画 ~= nil then
			河灯.动画:更新(dt)
			local 浮动 = math.sin(时间片 * 1.2 + 河灯.偏移) * 4
			河灯.动画:显示(河灯.坐标.x + 偏移.x, 河灯.坐标.y + 偏移.y + 浮动)
		end
	end
end

function 场景类_地图:刷新场景人物()
	self.场景人物 = {}
	insert(self.场景人物, self.人物)
	if self.假人 ~= nil and self.假人[tp.当前地图] ~= nil then
		for i=1,#self.假人[tp.当前地图] do
			if self.假人[tp.当前地图][i] ~= nil then
				insert(self.场景人物, self.假人[tp.当前地图][i])
			end
		end
	end
end

function 场景类_地图:转移(地图,X,Y)
	地图 = 取统一场景编号(地图)
	tp.进程 = 4
	zysj = 引擎.自由事件
	tp.角色坐标.x,tp.角色坐标.y = floor(X),floor(Y)
	self.滑屏.x,self.滑屏.y = floor(X),floor(Y)
	tp.当前地图 = 地图
	if tp.队伍 ~= nil and tp.队伍[1] ~= nil and tp.队伍[1].地图数据 ~= nil then
		tp.队伍[1].地图数据.编号 = 地图
	end
	-- print(地图)
	if tp.窗口.小地图.可视 then
	    tp.窗口.小地图:打开(9999999999999999999999)
	end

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

	if tp.当前地图==6293 or tp.当前地图==1296 then
		self.地图:加载(wdf配置.."/scene/1293.map")
	elseif tp.当前地图==2473 or tp.当前地图==3473  or tp.当前地图==4473 then
		self.地图:加载(wdf配置.."/scene/1473.map")
	elseif tp.当前地图==2225 then
		self.地图:加载(wdf配置.."/scene/1125.map")
	elseif tp.当前地图==1410 then
		if 夜景地图开关 == false then
			self.地图:加载(wdf配置.."/scene/1410.map", true) --白长安
		else
			self.地图:加载(wdf配置.."/scene/14101.map", true) --夜长安
		end
	elseif tp.当前地图==14101 then
		if 夜景地图开关 == false then
			self.地图:加载(wdf配置.."/scene/1410.map", true) --白长安
		else
			self.地图:加载(wdf配置.."/scene/14101.map", true) --夜长安
		end
	elseif tp.当前地图==1203 then
		if 夜景地图开关 == false then
			self.地图:加载(wdf配置.."/scene/1203.map", true) --白斧头帮
		else
			self.地图:加载(wdf配置.."/scene/12031.map", true) --夜斧头帮
		end
	elseif tp.当前地图==12031 then
		if 夜景地图开关 == false then
			self.地图:加载(wdf配置.."/scene/1203.map", true) --白斧头帮
		else
			self.地图:加载(wdf配置.."/scene/12031.map", true) --夜斧头帮
		end
	elseif tp.当前地图==1193 then
		if 夜景地图开关 == false then
			self.地图:加载(wdf配置.."/scene/1193.map", true) --白长安东
		else
			self.地图:加载(wdf配置.."/scene/11931.map", true) --夜长安东
		end
	elseif tp.当前地图==11931 then
		if 夜景地图开关 == false then
			self.地图:加载(wdf配置.."/scene/1193.map", true) --白长安东
		else
			self.地图:加载(wdf配置.."/scene/11931.map", true) --夜长安东
		end
	elseif tp.当前地图 == 1124 then
		self.地图:加载(wdf配置.."/scene/"..tp.当前地图..".map", true)
	elseif tp.当前地图 == 3239 then--新增后秦陵可打开
        self.地图:加载(wdf配置.."/scene/"..tp.当前地图..".map", true)
    elseif tp.当前地图 == 6010 then--新增后明堂可打开
        self.地图:加载(wdf配置.."/scene/"..tp.当前地图..".map", true)
	else
		local 场景文件编号 = 取实际场景文件编号(tp.当前地图)
		self.地图:加载(wdf配置.."/scene/"..场景文件编号..".map")
	end
	self.屏幕坐标 = hmzb(self.滑屏.x,self.滑屏.y,self.地图.宽度,self.地图.高度)

	self.人物 = require("script/global/character")(tp)
	tp.音乐 = tp.资源:载入(wdf配置.."/Audio/"..BGM(tp.当前地图)..".mp3","音乐",nil,tp.音量)
    if tp.音乐 ~= nil then
      if type(tp.音乐.播放) == "function" then
        tp.音乐:播放(true)
      elseif type(tp.音乐.play) == "function" then
        tp.音乐:play(true)
      end
      if type(tp.音乐.置音量) == "function" then
        tp.音乐:置音量(游戏音量)
      elseif type(tp.音乐.setVolume) == "function" then
        tp.音乐:setVolume(游戏音量)
      end
    end
	self.玩家 = {}
	self.传送 = {}
	self.遮罩={}
	self:设置假人()
	self:刷新场景人物()
	tp.窗口.时辰:刷新()
	self:刷新夜景河灯()
	jtus(self.过度纹理)
	self.过度精灵 = jl(self.过度纹理)
	self.过度进度 = 255
	self.过度时间 = 1
	tp.隐藏UI = true
	tp.恢复UI = true
	self.人物:停止移动()
	collectgarbage("collect")
end

function 场景类_地图:添加玩家(sj)
	--table.print(sj)
   	self.玩家[sj.id]=wjtp(sj)
	insert(self.场景人物, self.玩家[sj.id])
end

function 场景类_地图:删除玩家(角色ID)
	table.remove(self.玩家,角色ID)
	for i=1,#self.场景人物 do
		if self.场景人物[i]~=nil and self.场景人物[i].类型=="玩家" and self.场景人物[i].玩家ID~=nil and self.场景人物[i].玩家ID == 角色ID then
			table.remove(self.场景人物, i)
		end
	end
end

function 场景类_地图:玩家队长(角色ID,是否)
	self.玩家[角色ID].队长开关=是否
end

function 场景类_地图:玩家战斗(角色ID,是否)
	self.玩家[角色ID].战斗开关=是否
end

function 场景类_地图:更新行走(路径,行走玩家ID,行为)
	if self.玩家[行走玩家ID]~=nil and self.玩家[行走玩家ID].玩家ID~=nil and self.玩家[行走玩家ID].玩家ID == 行走玩家ID then
		local a = xys(floor(self.玩家[行走玩家ID].坐标.x / 20),floor(self.玩家[行走玩家ID].坐标.y / 20))
		路径.飞行=self.玩家[行走玩家ID].飞行
		if self.地图==nil then
		   return
		end
		if self.地图.寻路==nil then
		   return
		end


		 if a.x*20>tp.场景.地图.宽度 or a.y*20>tp.场景.地图.高度 then
		 else
	 		self.玩家[行走玩家ID].目标格子 = self.地图.寻路:寻路(a,路径)
			self.玩家[行走玩家ID].行走开关 = true
			self.玩家[行走玩家ID].行为=行为
		end
	end
end

function 场景类_地图:更新行走2(标识,行为,路径)
	local 编号 = 0
	for i,v in ipairs(self.场景人物) do
		if v and v.标识==标识 then
		   编号=i
		end
	end
	if self.场景人物[编号] then
	    self.场景人物[编号]:设置路径(路径.x,路径.y)
	end
end
function 场景类_地图:更新行走3(真实编号,行为,路径)
	local 编号 = 0
	for i,v in ipairs(self.场景人物) do
		if v and v.真实编号==真实编号 then
		   编号=i
		end
	end
	if self.场景人物[编号] then
	    self.场景人物[编号]:设置路径(路径.x,路径.y)
	end
end
function 场景类_地图:改变飞行(ID,飞行)
	if self.玩家[ID]~=nil and self.玩家[ID].玩家ID~=nil and self.玩家[ID].玩家ID==ID then
		if self.玩家[ID].飞行~=飞行  then
			self.玩家[ID].飞行=飞行
			if self.玩家[ID].飞行 then
				self.玩家[ID].飞行层级=2
			end
			self.玩家[ID]:刷新动画()
		end
	end
end

-- function 场景类_地图:更新跟随玩家行走(路径,行走玩家ID,行为)
-- 	if self.玩家[行走玩家ID]~=nil and self.玩家[行走玩家ID].玩家ID~=nil and self.玩家[行走玩家ID].玩家ID == 行走玩家ID then
-- 		local a = xys(floor(self.玩家[行走玩家ID].坐标.x / 20),floor(self.玩家[行走玩家ID].坐标.y / 20))
-- 		if self.地图==nil then
-- 		   return
-- 		end
-- 		if self.地图.寻路==nil then
-- 		   return
-- 		end
-- 		--self.玩家[行走玩家ID].目标格子 = tp.场景.地图.寻路:寻路(a,路径)
-- 		if a.x*20>tp.场景.地图.宽度 or a.y*20>tp.场景.地图.高度 then
-- 		else
--  		self.玩家[行走玩家ID].目标格子 = self.地图.寻路:寻路(a,路径)
-- 		self.玩家[行走玩家ID].行走开关 = true
-- 		self.玩家[行走玩家ID].行为=行为
-- 		end
-- 	end
-- end



function 场景类_地图:设置传送(内容)
	local qcs = 场景取传送表
	local c = qcs(tp.当前地图)--内容
	if #c > 0 then
		for n=1,#c do
		 	self.传送[n] = cs(c[n].x,c[n].y,c[n].切换,n,c[n].显示)
		 	q = nil
		end
	end
end
-- function 场景类_地图:加入(内容)
-- insert(self.遮罩, 内容)
-- end
function 场景类_地图:设置假人(内容)
    self.玩家 = {}
	self.传送 = {}
	self.假人 = {}
	collectgarbage("collect")
	if type(场景取假人表) ~= "function" then
		pcall(require, "script/data_center/场景NPC")
	end
	local qjr = 场景取假人表
	local v = qjr(tp.当前地图,nil,1)--内容
	if self.假人[tp.当前地图] == nil then
		self.假人[tp.当前地图] = {}
		if #v > 0 then
			for n=1,#v do
				v[n].编号 = n
			    insert(self.假人[tp.当前地图],jr(v[n]))
			end
		end
	end


	self:刷新场景人物()
	-- for i=1,#lsb do
	-- 	if lsb[i].地图 == 地图 then
	-- 		local npc = jr(lsb[i])
	-- 		insert(self.假人[tp.当前底图],npc)
	-- 		insert(self.场景人物, npc)
	-- 	end
	-- end
end

function 场景类_地图:删除单位(编号)
	local 删除序列=0
	for n, v in pairs(tp.场景.场景人物) do
		if tp.场景.场景人物[n].真实编号==编号 then
			删除序列=编号
		end
	end
	if 删除序列~=0 then
		table.remove(tp.场景.场景人物,删除序列)
	end
	local 删除序列=0
	for n, v in pairs(self.假人[tp.当前地图]) do
		if self.假人[tp.当前地图][n].真实编号==编号 then
			删除序列=编号
		end
	end
	if 删除序列~=0 then
		table.remove(self.假人[tp.当前地图],删除序列)
	end
end

function 场景类_地图:传送至(地图,坐标x,坐标y,fc)
	if fc ~= nil then
		地图 = 取统一场景编号(地图)
		tp.隐藏UI = true
		tp.恢复UI = true
		collectgarbage("collect")
		jtus(self.过度纹理)
		self.过度精灵 = jl(self.过度纹理)
		self.过度进度 = 255
		self.过度时间 = 1
		tp.当前地图 = 地图
		if tp.队伍 ~= nil and tp.队伍[1] ~= nil and tp.队伍[1].地图数据 ~= nil then
			tp.队伍[1].地图数据.编号 = 地图
		end
		if tp.窗口.小地图.可视 then
		    tp.窗口.小地图:打开(9999999999999999999999)
		end
		if tp.窗口.对话栏.可视 then
		    tp.窗口.对话栏:打开()
		end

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


		if tp.当前地图==6293 or tp.当前地图==1296 then
		   self.地图:加载(wdf配置.."/scene/1293.map")
		elseif tp.当前地图==2473 or tp.当前地图==3473  or tp.当前地图==4473 then
		   self.地图:加载(wdf配置.."/scene/1473.map")
		elseif tp.当前地图==2225 then
			self.地图:加载(wdf配置.."/scene/1125.map")
		elseif tp.当前地图==99999 then
		    self.地图:加载(wdf配置.."/scene/99999.map")
		elseif tp.当前地图==1410 then
			if 夜景地图开关 == false then
				self.地图:加载(wdf配置.."/scene/1410.map", true)
			else
				self.地图:加载(wdf配置.."/scene/14101.map", true)
			end
		elseif tp.当前地图==14101 then
			if 夜景地图开关 == false then
				self.地图:加载(wdf配置.."/scene/1410.map", true)
			else
				self.地图:加载(wdf配置.."/scene/14101.map", true)
			end
		elseif tp.当前地图==1203 then
			if 夜景地图开关 == false then
				self.地图:加载(wdf配置.."/scene/1203.map", true)
			else
				self.地图:加载(wdf配置.."/scene/12031.map", true)
			end
		elseif tp.当前地图==12031 then
			if 夜景地图开关 == false then
				self.地图:加载(wdf配置.."/scene/1203.map", true)
			else
				self.地图:加载(wdf配置.."/scene/12031.map", true)
			end
		elseif tp.当前地图==1193 then
			if 夜景地图开关 == false then
				self.地图:加载(wdf配置.."/scene/1193.map", true)
			else
				self.地图:加载(wdf配置.."/scene/11931.map", true)
			end
		elseif tp.当前地图==11931 then
			if 夜景地图开关 == false then
				self.地图:加载(wdf配置.."/scene/1193.map", true)
			else
				self.地图:加载(wdf配置.."/scene/11931.map", true)
			end
		elseif tp.当前地图 == 1124 then
			self.地图:加载(wdf配置.."/scene/"..tp.当前地图..".map", true)
		elseif tp.当前地图 == 3239 then--新增后秦陵可打开
        self.地图:加载(wdf配置.."/scene/"..tp.当前地图..".map", true)
        elseif tp.当前地图 == 6010 then--新增后秦陵可打开
        self.地图:加载(wdf配置.."/scene/"..tp.当前地图..".map", true)
		else
			local 场景文件编号 = 取实际场景文件编号(tp.当前地图)
			self.地图:加载(wdf配置.."/scene/"..场景文件编号..".map")
		end
		local 地图宽 = self.地图 and self.地图.宽度 or 0
		local 地图高 = self.地图 and self.地图.高度 or 0
		if 地图宽 <= 0 or 地图高 <= 0 then
			地图宽,地图高 = 取地图边界(tp.当前地图)
		end
		tp.角色坐标.x,tp.角色坐标.y = 适配坐标(坐标x, 地图宽), 适配坐标(坐标y, 地图高)
		self.地图.移动xy.x,self.地图.移动xy.y = tp.角色坐标.x,tp.角色坐标.y
		self.滑屏.x,self.滑屏.y = tp.角色坐标.x,tp.角色坐标.y
		-- tp.音乐:停止()
		-- tp.音乐 = tp.资源:载入(wdf配置.."/Audio/"..tp.当前地图..".mp3","音乐",nil,tp.音量)
		-- tp.音乐:播放(true)
		-- tp.音乐:置音量(游戏音量)
		self:传送指定()
		local 地图等级={}
		地图等级[1],地图等级[2]=cjs(tp.当前地图)
		if 地图等级[1]~=nil then
			tp.场景.场景最低等级=地图等级[1]
			tp.场景.场景最高等级=地图等级[2]
			tp.窗口.消息框:添加文本("#R/荒郊野外，此乃妖魔出没，杀人放火，寻仇抱怨的地方，行者一路多加小心！（你已进入PK场景）#23","xx")
		else
			tp.场景.场景最低等级=nil
			tp.场景.场景最高等级=nil
		end
		self.地图.屏幕=nil
		self.地图:刷新屏幕坐标(tp.角色坐标)
		self.屏幕坐标 = hmzb(tp.角色坐标.x,tp.角色坐标.y,self.地图.宽度,self.地图.高度)
		return
	end
	self.传送区 = {地图,坐标x,坐标y,fc}
end

function 场景类_地图:播放音乐(位置)
	local yu = BGM(tp.当前地图)
	writeProbe("[map-audio] 播放音乐: map=" .. tostring(tp.当前地图) .. " bgm=" .. tostring(yu) .. " musicOn=" .. tostring(tp.音乐开启) .. " volume=" .. tostring(游戏音量))
	tp.音乐 = tp.资源:载入(wdf配置.."/Audio/"..yu..".mp3","音乐",nil)
	tp.音乐:置音量(游戏音量)
	if 位置~=nil then tp.音乐:置位置(位置) end
		--tp.音乐:置音量(游戏音量)
	if 游戏音量>0 then
		tp.音乐:播放(true)
	end
end

function 场景类_地图:传送指定()
	local yu = BGM(tp.当前地图)
	writeProbe("[map-audio] 传送指定: map=" .. tostring(tp.当前地图) .. " bgm=" .. tostring(yu) .. " currentFile=" .. tostring(tp.音乐 and tp.音乐.文件 or nil))
	if tp.音乐.文件 ~= wdf配置.."/Audio/"..yu..".mp3" then
		if wj(wdf配置.."/Audio/"..yu..".mp3") then
			tp.音乐:停止()
			tp.音乐 = nil
			tp.音乐 = tp.资源:载入(wdf配置.."/Audio/"..yu..".mp3","音乐",nil)
		--	tp.音乐:置音量(游戏音量)
			if tp.音乐开启 then
				tp.音乐:播放(true)
				tp.音乐:置音量(游戏音量)
			end
		end
	end
	self.人物:停止移动()
	if self.人物.队长路径~=nil then
		self.人物.队长路径={}
		self.人物.队长路径总长=0
	end
	self.场景人物 = {}
	self.传送 = {}
	self.玩家 = {}
	self.地图.移动xy.x,self.地图.移动xy.y = tp.角色坐标.x,tp.角色坐标.y
	self.地图.屏幕=nil
	self.地图:刷新屏幕坐标(tp.角色坐标)
	self.屏幕坐标 = hmzb(tp.角色坐标.x,tp.角色坐标.y,self.地图.宽度,self.地图.高度)
	self:设置假人()
	self:刷新场景人物()
	tp.窗口.时辰:刷新()
end


function 场景类_地图:显示(dt,x,y)
	if self.人物 ~= nil and self.人物.移动 then
		self.人物:开始移动(self.屏幕坐标,dt)
	end
	self.地图.移动xy.x,self.地图.移动xy.y = tp.角色坐标.x,tp.角色坐标.y
	self.地图:刷新屏幕坐标(tp.角色坐标)
	self.屏幕坐标 = hmzb(tp.角色坐标.x,tp.角色坐标.y,self.地图.宽度,self.地图.高度)
	self.地图:显示(tp.角色坐标,self.屏幕坐标,x,y,dt)
	self:显示夜景河灯(dt,self.屏幕坐标)
	全局时辰刷新()
	if tp.战斗中 then
		战斗类:更新(dt,x,y)
		战斗类:显示(dt,x,y)
	end

	if self.传送~=nil and #self.传送~=nil then
		for n=1,#self.传送 do
			if self.传送[n] ~= nil then
				self.传送[n]:更新(dt,xx,yy,偏移)
			end
		end
	end
end

function 刷新道具逻辑(物品,指定ID,及时刷新) -- 及时刷新物品逻辑
	if tp.消息栏焦点 then
		return
	end
	-- 及时刷新有关道具的数据
	if 物品 ~= nil or 及时刷新 ~= nil then
		tp.道具列表[指定ID] = 物品
	end
	if tp.窗口.道具行囊.可视 then
		tp.窗口.道具行囊.物品[指定ID]:置物品(tp.道具列表[指定ID])
	end
	if tp.窗口.作坊.可视 then
		tp.窗口.作坊.物品[指定ID]:置物品(tp.道具列表[指定ID])
	end
end
function 刷新道具(限制) -- 及时刷新物品逻辑
	if tp.消息栏焦点 then
		return
	end
	-- 及时刷新有关道具的数据

	if tp.窗口.道具行囊.可视 then
		tp.窗口.道具行囊:刷新道具资源(限制)

	end
	if tp.窗口.作坊.可视 then
		tp.窗口.作坊:刷新道具资源(限制)
	end
	if tp.窗口.召唤兽物品栏.可视 then
		tp.窗口.召唤兽物品栏:刷新道具资源(限制)
	end
	if tp.窗口.仙器炼化.可视 then
		tp.窗口.仙器炼化:刷新道具资源(限制)
	end
	if tp.窗口.打造界面.可视 then
		tp.窗口.打造界面:刷新道具资源(限制)
	end
	if tp.窗口.摊位出售.可视 then
		tp.窗口.摊位出售:刷新道具资源(限制)
	end
	if tp.窗口.当铺.可视 then
		tp.窗口.当铺:同步包裹道具()
	end
	if tp.窗口.炼妖.可视 then
		tp.窗口.炼妖:刷新包裹道具()
	end
	if tp.窗口.宝石处理.可视 then
		tp.窗口.宝石处理:刷新宝石()
	end
	if tp.窗口.装备镶嵌.可视 then
		tp.窗口.装备镶嵌:被动刷新()
	end
	if tp.窗口.孩子界面.可视 then
	   tp.窗口.孩子界面:刷新包裹道具()
	end
	if tp.窗口.宝宝装备打造.可视 then
	   tp.窗口.宝宝装备打造:刷新包裹道具()
	end
	if tp.窗口.宝宝装备重铸.可视 then
	   tp.窗口.宝宝装备重铸:刷新包裹道具()
	end
	-- if tp.窗口.打造.可视 then
	-- 	tp.窗口.打造.物品[指定ID]:置物品(tp.道具列表[指定ID])
	-- end
	-- if tp.窗口.装备开运.可视 then
	-- 	tp.窗口.装备开运.物品[指定ID]:置物品(tp.道具列表[指定ID])
	-- end
	-- if tp.窗口.符石合成.可视 then
	-- 	tp.窗口.符石合成.物品[指定ID]:置物品(tp.道具列表[指定ID])
	-- end
	-- if tp.窗口.合成.可视 and 指定ID <= 20 then
	-- 	tp.窗口.合成.物品[指定ID]:置物品(tp.道具列表[指定ID])
	-- end
	-- if tp.窗口.出售.可视 then
	-- 	tp.窗口.出售.物品[指定ID]:置物品(tp.道具列表[指定ID])
	-- end
	-- if tp.窗口.道具仓库.可视 then
	-- 	tp.窗口.道具仓库.物品[指定ID]:置物品(tp.道具列表[指定ID])
	-- end
end

------------天涯相随----------------
function 场景类_地图:天涯事件(标识,事件,关联id)
	local 编号 = 0
	for i,v in ipairs(self.场景人物) do
		if v and v.标识==标识 then
		   编号=i
		   break
		end
	end
	local 关联单位=0
	if 关联id then
		for i,v in ipairs(self.场景人物) do
			if v and v.标识==关联id then
			   关联单位=i
				break
			end
		end
	end

	if self.场景人物[编号] then
	    self.场景人物[编号]:触发事件(事件,关联单位)--self.场景人物[编号]:触发事件(事件,关联单位)
	end
end
function 场景类_地图:解除天涯事件(标识,事件)
	local 编号 = 0
	for i,v in ipairs(self.场景人物) do
		if v and v.标识==标识 then
		   编号=i
		end
	end
	if self.场景人物[编号] then
	    self.场景人物[编号]:解除事件(事件)
	end
end
------------天涯相随----------------

return 场景类_地图
