-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 指定队长通知 = class()
local insert = table.insert
local tp

local function 单机提示队伍功能()
	return false
end

function 指定队长通知:初始化(根)
	self.ID = 39
	self.x = 255
	self.y = 234
	self.xx = 0
	self.yy = 0
	self.注释 = "指定队长通知"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 指定队长通知:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
		self.打开时间=os.time()
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 指定队长通知:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('mj.wdf',"网易WDF动画",0x00000068),--底图
	[2] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"确定"),
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"取消"),
	--[4] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x2F2C134B),0,0,3,true,true)
	}
	self.资源组[2]:置偏移(3,-3)
	self.资源组[3]:置偏移(3,-3)
	for k=2,3 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
end
function 指定队长通知:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[2]:显示(self.x+63,self.y+52,nil,3)--63-52 156
	self.资源组[3]:显示(self.x+156,self.y+52,nil,3)
	--self.资源组[4]:显示(x,y)

	if self.资源组[2]:事件判断() then
		if 单机提示队伍功能() then
			self:打开()
			return
		end
		发送数据(4015)
		self:打开()
	   return
	elseif self.资源组[3]:事件判断() then
	   self:打开()
	   return
	end
	if os.time()-self.打开时间>30 then
	    self:打开()
	    return
	end




end

function 指定队长通知:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 指定队长通知:初始移动(x,y)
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

function 指定队长通知:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 指定队长通知
