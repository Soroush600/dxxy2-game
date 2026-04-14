-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 召唤兽染色 = class()
local insert = table.insert
local tp
local ani = 引擎.取大话战斗模型
function 召唤兽染色:初始化(根)
	self.ID = 19
	self.x = 347
	self.y = 35
	self.xx = 0
	self.yy = 0
	self.注释 = "召唤兽染色"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.染色方案=0
	self.染色组=0
	self.选中=0
	tp = 根
end

function 召唤兽染色:打开(选中)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		return
	else
		self.选中=选中
		insert(tp.窗口_,self)
		self:加载数据()

		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	end
end

function 召唤兽染色:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000015),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	}
	self.按钮组={}
	for i=1,147 do
		self.按钮组[i]=按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true,i)
	end
	if tp.队伍[1].宝宝列表[self.选中]~=nil then
		local n = ani(tp.队伍[1].宝宝列表[self.选中].模型)
	    self.资源组[3] = tp.资源:载入(n[8],"网易WDF动画",n[5])
	    self.资源组[4] = tp.资源:载入(n[8],"网易WDF动画",n[1])
	    self.资源组[3]:置方向(0)
	    self.资源组[4]:置方向(0)
	end
	for k=2,2 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
end

function 召唤兽染色:置染色()
self.资源组[3]:置染色(self.染色方案,self.染色组,self.染色组,self.染色组)
self.资源组[4]:置染色(self.染色方案,self.染色组,self.染色组,self.染色组)
end
function 召唤兽染色:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+361,self.y-1)--x=地图宽度-25
	local o = 0
	for l=1,14 do
		for h=1,14 do
			o=o+1
			if self.按钮组[o]~=nil then
				self.按钮组[o]:更新(x,y)
			    self.按钮组[o]:显示(self.x+120+l*20,self.y-15+h*20)
			    if self.按钮组[o]:事件判断() then
			    	if self.染色方案~=o then
			    	    self.染色方案=o
			    	    self.染色组=1
			    	elseif self.染色方案==o then
			    	    self.染色组=self.染色组+1
			    	end
			    	self:置染色()
			    end
			end
		end
	end
	if self.资源组[3]~=nil then
	   self.资源组[3]:更新(dt)
	   self.资源组[3]:显示(self.x+60,self.y+200)
	   self.资源组[4]:更新(dt)
	   self.资源组[4]:显示(self.x-103,self.y+200)
	end



	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 召唤兽染色:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 召唤兽染色:初始移动(x,y)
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

function 召唤兽染色:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 召唤兽染色
