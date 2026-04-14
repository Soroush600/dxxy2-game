--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2022-10-11 20:08:01
--======================================================================--
local 内存类_物品 = class()
local ceil = math.ceil

local floor = math.floor
local wps = 引擎.取大话物品
local typ = type
local random = 引擎.取随机整数
local 五行_ = {"金","木","水","火","土"}
local 变身卡种类 = {"人","兽","妖","鬼","神"}
local 套装图标 = Q_套装资源数据

local function 变身卡(模型)
	-- if 模型 == "大海龟" then
	-- 	return "大海龟","item.wdf",0x4A028BEE,0x3C7B89E8,nil,nil,20,1,3
	-- elseif 模型 == "巨蛙" then
	-- 	return "巨蛙","item.wdf",0x4A028BEE,0x98E3377F,nil,nil,20,1,3
	-- elseif 模型 == "海星" then
	-- 	return "海星","item.wd1",1241680878,3876179373,nil,nil,20,1,3,"item.wdf"
	-- elseif 模型 == "章鱼" then
	-- 	return "章鱼","item.wd1",1241680878,2880866697,nil,nil,20,1,3,"item.wdf"
	-- elseif 模型 == "浣熊" then
	-- 	return "浣熊","item.wd1",1241680878,2785980633,nil,nil,20,1,3,"item.wdf"
	-- elseif 模型 == "大蝙蝠" then
	-- 	return "大蝙蝠","item.wdf",1241680878,0x2481DFCC,nil,nil,20,1,3
	-- elseif 模型 == "赌徒" then
	-- 	return "赌徒","item.wdf",1241680878,0x6BE81A68,nil,nil,20,1,3
	-- elseif 模型 == "海毛虫" then
	-- 	return "海毛虫","item.wdf",1241680878,0x3BD0B554,nil,nil,20,1,3
	-- elseif 模型 == "护卫" then
	-- 	return "护卫","item.wdf",1241680878,0x7003F174,nil,nil,20,1,3
	-- elseif 模型 == "强盗" then
	-- 	return "强盗","item.wdf",1241680878,0xD5C2566E,nil,nil,20,1,3
	-- elseif 模型 == "山贼" then
	-- 	return "山贼","item.wdf",1241680878,0x5F7346A8,nil,nil,20,1,3
	-- elseif 模型 == "树怪" then
	-- 	return "树怪","item.wdf",1241680878,0x4ED5C9C4,nil,nil,20,1,3
	-- elseif 模型 == "野猪" then
	-- 	return "野猪","item.wdf",1241680878,0xEF3A830D,nil,nil,20,1,3
	-- end
end


local function 取套装效果(tz)
	-- if tz == "盘丝阵" or tz == "定心术" or tz == "极度疯狂" or tz == "金刚护法" or tz == "逆鳞" or tz == "生命之泉" or tz == "魔王回首" or tz == "幽冥鬼眼" or tz == "楚楚可怜" or tz == "百毒不侵" or tz == "变身" or tz == "普渡众生" or
	-- 	tz == "炼气化神" or tz == "修罗隐身" or tz == "杀气诀" or tz == "一苇渡江" or tz == "碎星诀" or tz == "明光宝烛" then
	-- 	return "附加状态"
	-- elseif tz == "知己知彼" or tz == "似玉生香" or tz == "三味真火" or tz == "日月乾坤" or tz == "镇妖" or tz == "尸腐毒" or tz == "阎罗令" or tz == "百万神兵" or tz == "勾魂" or tz == "判官令" or tz == "雷击" or tz == "魔音摄魂" or tz == "摄魄" or tz == "紧箍咒" or
	-- 	tz == "落岩" or tz == "含情脉脉" or tz == "日光华" or tz == "水攻" or tz == "唧唧歪歪" or tz == "靛沧海" or tz == "烈火" or tz == "催眠符" or tz == "龙卷雨击" or tz == "巨岩破" or tz == "奔雷咒" or tz == "失心符" or tz == "龙腾" or tz == "苍茫树" or tz == "泰山压顶" or
	-- 	tz == "落魄符" or tz == "龙吟" or tz == "地裂火" or tz == "水漫金山" or tz == "定身符" or tz == "五雷咒" or tz == "后发制人" or tz == "地狱烈火" or tz == "满天花雨" or tz == "飞砂走石" or tz == "横扫千军" or tz == "落叶萧萧" or tz == "尘土刃" or tz == "荆棘舞" or tz == "冰川怒" or tz == "夺命咒" or tz == "浪涌" or tz == "裂石" then
	-- 	return "法术追加"
	-- end
end

function 内存类_物品:初始化()

end

function 内存类_物品:置对象(名称,套装)
	local 道具
	local c = false

	if typ(名称) == "table" then
		print("内存类_物品:置对象typ(名称) == table")
		-- self.临时道具= wps(名称)
  		--       self.介绍 = 道具[1]
		-- self.总类 = 道具[2]
		-- self.分类 = 道具[3]
		-- self.子类 = 道具[4]
		-- 道具 = 名称
		-- self.名称 = 道具.名称
		-- c = true
		-- self.介绍 = 道具.介绍
		-- self.总类 = 道具.总类
		-- self.分类 = 道具.分类
		-- self.子类 = 道具.子类
		-- if  道具.总类 == 2 then
		-- 	self.级别限制 = 道具.级别限制
		-- 	self.角色限制 = 道具.角色限制
		-- 	self.性别限制 = 道具.性别限制
		-- 	self.级别限制 = 道具.级别限制
		-- end
		-- self.小模型 = 道具.小模型
		-- self.大模型 = 道具.大模型
		-- --print(道具.类型)
		-- if 道具.阶品 ~= nil then
		--     self.阶品 = 道具.阶品
		-- end
		-- if 道具.价格 ~= nil then
		--     self.价格 = 道具.价格
		-- end
		-- if 道具.气血 ~= nil then
		-- 	self.气血 = 道具.气血
		-- end
		-- if 道具.魔法 ~= nil then
		-- 	self.魔法 = 道具.魔法
		-- end
	else
		道具 = wps(名称)
		self.介绍 = 道具[1]
		self.总类 = 道具[2]
		self.分类 = 道具[3]
		self.子类 = 道具[4]
		self.名称 = 名称
		if 道具[2] == 2 then
			self.性别=道具[4]
			self.等级=道具[5]
			self.角色限制=道具[7]
		elseif 道具[2] == 5 then
			self.种类=变身卡种类[道具[4]]
			self.等级=道具[5]
			self.亲和力=道具[14]
			self.五行={}
			self.五行.金=道具[6]
			self.五行.木=道具[7]
			self.五行.水=道具[8]
			self.五行.火=道具[9]
			self.五行.土=道具[10]
		end
	end
	self.资源 = 道具[11]
	self.小模型资源 = 道具[12]
	self.大模型资源 = 道具[13]
	if 套装~=nil then
		local key = 套装.名称..self.分类
		--1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9左戒指// 10右戒指 11腰带 12护符
	    if 套装图标[key]~=nil then
	    	self.介绍 = 套装图标[key].说明
	    	self.资源 = 套装图标[key].资源包
			self.小模型资源 = 套装图标[key].小图标
			self.大模型资源 = 套装图标[key].大图标
	    end






	end


end

return 内存类_物品