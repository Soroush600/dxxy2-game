--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2022-01-18 14:15:54
--======================================================================--
local 内存类_队伍 = class()
local jnzb = require("script/display/skill")
local floor = math.floor
local ceil = math.ceil
local insert = table.insert
local remove = table.remove
local tp

local function deepCopyData(数据, 已拷贝)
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
		副本[deepCopyData(k, 已拷贝)] = deepCopyData(v, 已拷贝)
	end
	return setmetatable(副本, getmetatable(数据))
end

function 内存类_队伍:初始化()
	self.等级 = 0
	self.名称 = ""
	self.性别 = 0
	self.模型 = ""
	self.种族 = ""
	self.称谓 = "无称谓"
	self.帮派 = "无帮派"
	self.门派 = "无门派"
	self.人气 = 600
	self.门贡 = 0
	self.帮贡 = 0
	self.气血 = 0
	self.魔法 = 0
	self.愤怒 = 0
	self.活力 = 100
	self.体力 = 100
	self.命中 = 0
	self.伤害 = 0
	self.防御 = 0
	self.速度 = 0
	self.躲避 = 0
	self.灵力 = 0
	self.法伤 = 0
	self.法防 = 0
	self.体质 = 0
	self.魔力 = 0
	self.力量 = 0
	self.耐力 = 0
	self.敏捷 = 0
	self.潜力 = 0
	self.坐骑 = {}
	self.最大体力 = 100
	self.最大活力 = 100
	self.最大气血 = 0
	self.最大魔法 = 0
	self.当前经验 = 0
	self.最大经验 = 0
	self.地图数据 = {x = 0, y = 0}
	self.角色坐标 = {x = 0, y = 0}
	self.宝宝列表 = {}
	self.坐骑列表 = {}
	self.卡册列表 = {}
	self.玉符列表 = {}
	self.孩子列表 = {}
	self.参战宝宝 = {}
	self.可选门派 = {}
	self.法宝列表 = {}
	self.当前称谓=""
	self.装备 = {}
	self.法宝 = {}
	self.人物技能 = {}
	self.特殊技能 = {}
	self.快捷技能 = {}
	self.装备属性 = {气血=0,魔法=0,命中=0,伤害=0,防御=0,速度=0,躲避=0,灵力=0,体质=0,魔力=0,力量=0,耐力=0,敏捷=0,月饼=0,乾元丹=0,附加乾元丹=0,剩余乾元丹=0,可换乾元丹=0}
	self.技能属性 = {气血=0,魔法=0,命中=0,伤害=0,防御=0,速度=0,躲避=0,灵力=0,体质=0,魔力=0,力量=0,耐力=0,敏捷=0}
	self.临时属性 = {气血=0,魔法=0,命中=0,伤害=0,防御=0,速度=0,躲避=0,灵力=0,体质=0,魔力=0,力量=0,耐力=0,敏捷=0}
	self.人物状态 = {}
	self.变身 = {}
	self.默认技能 = false
	self.可持有武器 = nil
	self.自动 = nil
	self.默认技能 = nil
end

function 内存类_队伍:刷新宝宝技能()
	local skillName = ""
	for n=1,#self.宝宝列表 do
		if self.宝宝列表[n]~=nil and type(self.宝宝列表[n].技能) == "table" and #self.宝宝列表[n].技能>0 then
		    for i=1,#self.宝宝列表[n].技能 do
				skillName=self.宝宝列表[n].技能[i]
				self.宝宝列表[n].技能[i]=tp._技能.创建()
				self.宝宝列表[n].技能[i]:置对象(skillName,2)
			end
		end
	end
end

function 内存类_队伍:重置属性(属性)
	for n, v in pairs(属性) do
		if type(n)~="function" and type(n)~="运行父函数" and n~="存档数据" and n~="宝宝列表"and n~="坐骑"  then
			if type(n)=="table" then ----------
				self[n]=deepCopyData(v)
			else
				self[n]=v
			end
		end
	end
	if type(self.地图数据) ~= "table" then
		self.地图数据 = {}
	end
	self.地图数据.x = tonumber(self.地图数据.x or (self.角色坐标 and self.角色坐标.x) or 0) or 0
	self.地图数据.y = tonumber(self.地图数据.y or (self.角色坐标 and self.角色坐标.y) or 0) or 0
	self.角色坐标={x=self.地图数据.x,y=self.地图数据.y}
	self.当前称谓=self.当前称谓
	tp.当前称谓=self.当前称谓
end

function 内存类_队伍:置根(根)
	tp = 根
end









return 内存类_队伍
