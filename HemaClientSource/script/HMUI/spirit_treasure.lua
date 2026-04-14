-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 灵宝 = class()
local insert = table.insert
local tp
local mousea = 引擎.鼠标弹起
local zts
local floor = math.floor
function 灵宝:初始化(根)
	self.ID = 19
	self.x = 110
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "灵宝"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.坐标组={[1]={x=38,y=90},[2]={x=89,y=116},[3]={x=141,y=142}}
	tp = 根
	zts=tp.字体表.普通字体
	self.介绍文本 = 根._丰富文本(145,149)
end

function 灵宝:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else

		self:加载数据()
		for i=1,24 do
			self.物品[i]:置物品(tp.法宝列表[i])
		end
		for i=1,3 do
			self.法宝[i]:置物品(tp.法宝[i])
		end
		self.介绍文本:清空()
		if tp.队伍[1].法宝抗性.等级~=nil then
			self.介绍文本:添加文本("#DH/怨气上限:500")
			self.介绍文本:添加文本("")
			self.介绍文本:添加文本(self:取法宝抗性介绍(tp.队伍[1].法宝抗性.类型))
		end


		insert(tp.窗口_,self)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 灵宝:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('mj.wdf',"网易WDF动画",0x00000119),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"补充灵气"),
	}
	self.资源组[2]:绑定窗口_(self.ID)
	self.资源组[3]:绑定窗口_(self.ID)
	self.资源组[3]:置偏移(3,-3)
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,24 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self.法宝 = {}
	for i=1,3 do
	self.法宝[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
end
function 灵宝:刷新佩戴法宝()
	for i=1,3 do
		self.法宝[i]:置物品(tp.法宝[i])
	end
end
function 灵宝:刷新法宝列表()
	for i=1,24 do
		self.物品[i]:置物品(tp.法宝列表[i])
	end
end
function 灵宝:刷新法宝抗性()
	self.介绍文本:清空()
	if tp.队伍[1].法宝抗性.类型~=nil then
		self.介绍文本:添加文本("#DH/怨气上限:500")
		self.介绍文本:添加文本("")
		self.介绍文本:添加文本(self:取法宝抗性介绍(tp.队伍[1].法宝抗性.类型))
	end
end
function 灵宝:取法宝抗性介绍(抗性)
	local 介绍 = ""
	if 抗性=="乾为天" then
		介绍="#DH/天地人三才定位构成乾卦，乾为天。你的封印抗性增加了"
	elseif 抗性=="坤为地"  then
		介绍="#DH/天地人三才定位构成坤卦，坤为地。你的混乱抗性增加了"
	elseif 抗性=="震为雷"  then
		介绍="#DH/天地人三才定位构成震卦，震为雷。你的雷系抗性增加了"
	elseif 抗性=="巽为风"  then
		介绍="#DH/天地人三才定位构成巽卦，巽为风。你的风系抗性增加了"
	elseif 抗性=="艮为山"  then
		介绍="#DH/天地人三才定位构成艮卦，艮为山。你的昏睡抗性增加了"
	elseif 抗性=="兑为泽"  then
		介绍="#DH/天地人三才定位构成兑卦，兑为泽。你的毒系抗性增加了"
	elseif 抗性=="坎为水"  then
		介绍="#DH/天地人三才定位构成坎卦，坎为水。你的水系抗性增加了"
	elseif 抗性=="离为火"  then
		介绍="#DH/天地人三才定位构成离卦，离为火。你的火系抗性增加了"
	end
	if tp.队伍[1].法宝抗性~=nil and tp.队伍[1].法宝抗性.等级~=nil then
	    介绍=介绍..floor(tp.队伍[1].法宝抗性.等级*0.4)*0.1 .."%"
	end
	return 介绍
end
function 灵宝:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[2]:显示(self.x+391,self.y)
	self.资源组[3]:显示(self.x+265,self.y+207,nil,3)
	local o = 0
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(self.x-6+l*51,self.y+190+h*51)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:法宝提示(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
				if mousea(1) then
					发送数据(3734,{编号=o})
				end
			end
	 	end
	end

	for i=1,3 do
		self.法宝[i]:置坐标(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)
		self.法宝[i]:显示(dt,x,y,self.鼠标)
		if self.法宝[i].焦点 and not tp.消息栏焦点 then
			if self.法宝[i].物品 ~= nil then
				tp.提示:法宝提示(x,y,self.法宝[i].物品)
			end
			self.焦点 = true
		end
		if self.法宝[i].焦点 and self.法宝[i].物品 ~= nil  then
			if mousea(1) then
				发送数据(3735,{编号=i})
			end
		end
	end
	self.介绍文本:显示(self.x+246,self.y+49)



	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		发送数据(3777.3)
	end
	--print(self.x,self.y)
--print(x-self.x,y-self.y)
end

function 灵宝:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 灵宝:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 灵宝:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 灵宝
