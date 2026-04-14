--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-14 23:23:33
--======================================================================--
local 数据库  	 = class()
local floor   	 = math.floor
local insert  	 = table.insert
local remove 	 = table.remove
local pairs   	 = pairs
local random  	 = 引擎.取随机整数
local random1 	 = 引擎.取随机小数
local dszb    	 = 引擎.取点
local djg    	 = 引擎.取等级怪
local drs     	 = 引擎.取敌人信息
local 假人最终库 = require("script/global/dummy_role")
------------天涯相随----------------
local 天涯小孩 = require("script/global/tianya_companion")
------------天涯相随----------------
local tp 		 = nil
local os 		 = os

function 数据库:初始化(根)
	tp = 根
end

function 数据库:添加地图单位(数据)
	if 数据.变异 ~= nil and 数据.变异 and 染色信息[数据.模型]~=nil  then
		数据.染色方案 = 染色信息[数据.模型].id
		数据.染色组 = 染色信息[数据.模型].方案
	end

	local jr = {
	境外怪物移动=数据.境外怪物移动,
	国境怪物移动=数据.国境怪物移动,

	行走开关=数据.行走开关,

	可移动=数据.可移动,

	站点=数据.站点,
	气血=数据.气血,
	最大气血=数据.最大气血,
------------天涯相随----------------
	天涯=数据.天涯,
	状态=数据.状态,
------------天涯相随----------------
	锦衣=数据.锦衣,
	染色组=数据.染色组,
	染色方案=数据.染色方案,
	方向1=数据.方向,
	武器=数据.武器,
	武器染色方案=数据.武器染色方案,
	武器染色组=数据.武器染色组,
	称谓=数据.称谓,
	名称=数据.名称,
	X=数据.x,
	Y=数据.y,
	编号=数据.编号,
	真实编号=数据.编号,
	id=数据.id,
	模型=数据.模型,
	方向=数据.方向 or random(0,3),
	事件ID=等级,
	执行事件=数据.事件,
	显示饰品=数据.显示饰品,
	领取人id=数据.领取人id or 0,
	喊话=数据.喊话}
------------天涯相随----------------
	if 数据.天涯 then
	    jr = 天涯小孩(jr)
	else
		jr = 假人最终库(jr)
	end
------------天涯相随----------------
    insert(tp.场景.场景人物,jr)
end

function 数据库:更改地图单位(数据)
	for i=1,#tp.场景.场景人物 do
		local v = tp.场景.场景人物[i]
		if v.名称 == 数据.名称 and v.编号 == 数据.编号 then
			remove(tp.场景.场景人物,i)
			break
		end
	end
	if 数据.变异 ~= nil and 数据.变异 and 染色信息[数据.模型]~=nil  then
		数据.染色方案 = 染色信息[数据.模型].id
		数据.染色组 = 染色信息[数据.模型].方案
	end
	local jr = {行走开关=数据.行走开关,锦衣=数据.锦衣,染色组=数据.染色组,染色方案=数据.染色方案,方向1=数据.方向,武器=数据.武器,武器染色方案=数据.武器染色方案,武器染色组=数据.武器染色组,称谓=数据.称谓,名称=数据.名称,X=数据.x,Y=数据.y,编号=数据.编号,真实编号=数据.编号,id=数据.id,模型=数据.模型,方向=数据.方向 or random(0,3),事件ID=等级,执行事件=数据.事件,显示饰品=数据.显示饰品,领取人id=数据.领取人id or 0,喊话=数据.喊话}
	local jr = 假人最终库(jr)
	insert(tp.场景.场景人物,jr)
end

function 数据库:删除指定Npc(地图,名称,模型,事件ID,编号,执行事件)
	local xx
	local yy
	for i=1,#tp.场景.场景人物 do
		local v = tp.场景.场景人物[i]
		if (名称 == nil or v.名称 == 名称) and (模型 == nil or v.模型 == 模型) and (事件ID == nil or v.事件ID == 事件ID) and (编号 == nil or v.真实编号 == 编号) and (执行事件 == nil or v.执行事件 == 执行事件) then
			remove(tp.场景.场景人物,i)
			break
		end
	end
	return {xx,yy}
end

function 数据库:删除副本Npc()
	for s=1,5 do
		for i,v in pairs(tp.场景.假人) do
			if v.执行事件 == "副本" then
				remove(tp.场景.假人,i)
			end
		end
		for i,v in pairs(tp.场景.场景人物) do
			if v.执行事件 == "副本" then
				remove(tp.场景.场景人物,i)
			end
		end
	end
end

function 数据库:第三类假人()
	local n = {}
	n[1205] = {}
	n[1205][1] = {名称="蚩尤",模型="蚩尤_旧",X=64,Y=46,真实编号=1,编号=1,方向=0,事件ID="蚩尤",执行事件="世界BOOS"}
	return n
end

function 数据库:取宝图坐标()
	local 地图范围 = {1091}
	local 最终地图 = 地图范围[random(1,#地图范围)]
	local 点 = dszb(最终地图)
	local 位置 = 点[random(1,#点)]
	local xx = 位置[1]
	local yy = 位置[2]
	return {最终地图,xx,yy}
end

function 数据库:生成临时假人(地图,模型组,名称组,数量,执行事件1)
	local b = {}
	local xx,yy
	local mmx,mmy = floor(tp.场景.地图.宽度/20),floor(tp.场景.地图.高度/20)
	for i=1,数量 do
		while true do
			xx = random(3,mmx)
			yy = random(3,mmy)
			if tp.场景.地图.寻路:检查点(xx,yy) then
				break
			end
		end
		local vs = random(1,#模型组)
		local mx = 模型组[vs]
		local mc;
		if 名称组 ~= nil then
			mc = 名称组[vs]
		end
		if mc == nil then
			mc = mx
		end
		local jr = {名称=mc,X=xx,Y=yy,编号=i,真实编号=i,模型=mx,方向=random(0,3),事件ID=地图,执行事件=执行事件1}
		insert(b,jr)
	end
	return b
end


return 数据库
