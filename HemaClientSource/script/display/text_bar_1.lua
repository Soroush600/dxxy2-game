--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-26 22:55:09
--======================================================================--
local 场景类_文本栏 = class()
local tp
local insert = table.insert
local _isLoveBackend = (love ~= nil and love.graphics ~= nil)

if _isLoveBackend then
	local function makeTextStub()
		return {
			可视 = false,
			显示 = function() end,
			载入 = function() end,
			检查点 = function() return false end,
			初始移动 = function() end,
			开始移动 = function() end,
			事件逻辑 = function() end,
		}
	end
	return {
		创建 = function()
			return makeTextStub()
		end,
	}
end

function 场景类_文本栏:初始化(根)
	self.ID = 3
	self.x = 345
	self.y = 252
	self.xx = 0
	self.yy = 0
	self.注释 = "文本栏"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应1
	self.资源组 = {
		[1] = 资源:载入('dhdh.wdf',"网易WDF动画",0x6286E0B4),
		[2]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"确认"),
		[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"取消"),
	}
	self.x = 全局游戏宽度/2-267
	self.y = 全局游戏高度/2-70
	self.介绍文本 = 根._丰富文本(525,139,根.字体表.普通字体)
	for n=2,3 do
		self.资源组[n]:置偏移(3,-3)
		self.资源组[n]:绑定窗口_(3)
		self.资源组[n]:文本栏按钮_(true)
	end
	self.窗口时间 = 0
	tp = 根
end

function 场景类_文本栏:载入(内容,回调,按钮,事件)
	if  self.可视 then
		self.文本 = nil
		self.介绍文本:清空()
		self.可视 = false
	else
		insert(tp.窗口_,self)
		self.文本 = {}
		self.文本.内容 = 内容
		self.文本.回调 = 回调
		self.文本.按钮 = 按钮
		self.文本.事件 = 事件
		self.介绍文本:清空()
		self.介绍文本:添加文本(内容)
		tp.运行时间 = tp.运行时间 + 3
		self.窗口时间 = tp.运行时间
		self.可视 = true
	end
end

function 场景类_文本栏:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	if self.资源组[2]:事件判断() then
		if self.文本.事件 ~= nil then
			self.文本.事件()
			self:载入()
			return false
		end
		self:事件逻辑(self.文本.回调)
		self.可视 = false
	elseif self.资源组[3]:事件判断() then
		if self.文本.回调 =="丢弃物品" then--"丢弃物品"
			if tp.场景.抓取物品注释 ~= "任务包裹_物品" then
				if tp.场景.抓取物品~=nil then
					tp.窗口.道具行囊.物品[tp.场景.抓取物品ID]:置物品(tp.场景.抓取物品)
					tp.窗口.道具行囊.物品[tp.场景.抓取物品ID].确定 = false
				end
			end
			tp.场景.抓取物品 = nil
			tp.场景.抓取物品ID = nil
			tp.场景.抓取物品注释 = nil
		end
		self.可视 = false
	end
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x + 160,self.y + 100,true,3)
	self.资源组[3]:显示(self.x + 324,self.y + 100,true,3)
	self.介绍文本:显示(self.x  + 12,self.y + 25)
end

function 场景类_文本栏:检查点(x,y)
	if self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 场景类_文本栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	self.窗口时间 = tp.运行时间
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end


function 场景类_文本栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

function 场景类_文本栏:事件逻辑(回调)
	if 回调 == "丢弃物品" then
		if tp.道具列表[tp.场景.抓取物品ID] == nil then
			tp.窗口.道具行囊.抓取物品 = nil
			tp.窗口.道具行囊.抓取物品ID = nil
			tp.窗口.道具行囊.抓取物品注释 = nil
		end
		if tp.场景.抓取物品注释 ~= "任务包裹_物品" then
			if tp.场景.抓取物品~=nil then
			    tp.窗口.道具行囊.物品[tp.场景.抓取物品ID].确定 = false
		  		发送数据(3702,{物品=tp.场景.抓取物品ID,类型=tp.窗口.道具行囊.点击类型})
			end
		end
		tp.场景.抓取物品 = nil
		tp.场景.抓取物品ID = nil
		tp.场景.抓取物品注释 = nil
	end
	if 回调=="清理1" then
	    发送数据(3773)
	elseif 回调=="清理2" then
	    发送数据(3785)
	elseif 回调=="清理3" then
	    发送数据(3786)
	elseif 回调=="清理4" then
	    发送数据(3787)
	elseif 回调=="清理5" then
	    发送数据(3788)
	elseif 回调=="清理全部" then
	    发送数据(3789)
	end
    if 回调=="取消" then
	   发送数据(3714)
	end
	if 回调 == "踢出人物" then
		tp.窗口.队伍栏:踢出队伍()
	end
	if 回调 == "储存召唤兽" then
		tp.窗口.召唤兽属性栏:存储()
	end

end

return 场景类_文本栏
