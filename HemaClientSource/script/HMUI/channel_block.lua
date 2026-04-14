-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 屏蔽频道 = class()
local insert = table.insert
local tp
local 频道={"dq","dw","sj","bp","zd","xt","td","lm","dm"}
function 屏蔽频道:初始化(根)
	self.ID = 53
	self.x = 294
	self.y = 120
	self.xx = 0
	self.yy = 0
	self.注释 = "屏蔽频道"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 屏蔽频道:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self.屏蔽频道1={}
		for i=1,9 do
			self.屏蔽频道1[频道[i]]=屏蔽频道1[频道[i]]
		end
		--self.屏蔽频道1=屏蔽频道1

		--频道
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 屏蔽频道:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000019),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[4] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[7] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[9] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[10] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[11] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	[12]= 按钮(自适应.创建(12,4,100,26,1,3),0,0,3,true,true,"保存设置"),








	}
	self.资源组[12]:置偏移(8,-3)
	for k=2,12 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 屏蔽频道:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[11]:更新(x,y)
	self.资源组[12]:更新(x,y)
	self.资源组[2]:显示(self.x+251,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+64,self.y+78,true,nil,nil,self.屏蔽频道1.dq ==true,2)
	self.资源组[4]:显示(self.x+163,self.y+78,true,nil,nil,self.屏蔽频道1.dw ==true,2)
	self.资源组[5]:显示(self.x+64,self.y+105,true,nil,nil,self.屏蔽频道1.sj ==true,2)
	self.资源组[6]:显示(self.x+163,self.y+105,true,nil,nil,self.屏蔽频道1.bp ==true,2)
	self.资源组[7]:显示(self.x+64,self.y+132,true,nil,nil,self.屏蔽频道1.zd ==true,2)
	self.资源组[8]:显示(self.x+163,self.y+132,true,nil,nil,self.屏蔽频道1.xt ==true,2)
	self.资源组[9]:显示(self.x+63,self.y+159,true,nil,nil,self.屏蔽频道1.td ==true,2)
	self.资源组[10]:显示(self.x+163,self.y+159,true,nil,nil,self.屏蔽频道1.lm ==true,2)
	self.资源组[11]:显示(self.x+63,self.y+187,true,nil,nil,self.屏蔽频道1.dm ==true,2)
	self.资源组[12]:显示(self.x+86,self.y+236,nil,3)
	if self.资源组[3]:事件判断() then
		if self.屏蔽频道1.dq==false then
		    self.屏蔽频道1.dq=true
		else
			self.屏蔽频道1.dq=false
		end
	elseif self.资源组[4]:事件判断() then
		if self.屏蔽频道1.dw==false then
		    self.屏蔽频道1.dw=true
		else
			self.屏蔽频道1.dw=false
		end
	elseif self.资源组[5]:事件判断() then
		if self.屏蔽频道1.sj==false then
		    self.屏蔽频道1.sj=true
		else
			self.屏蔽频道1.sj=false
		end
	elseif self.资源组[6]:事件判断() then
		if self.屏蔽频道1.bp==false then
		    self.屏蔽频道1.bp=true
		else
			self.屏蔽频道1.bp=false
		end
	elseif self.资源组[7]:事件判断() then
		if self.屏蔽频道1.zd==false then
		    self.屏蔽频道1.zd=true
		else
			self.屏蔽频道1.zd=false
		end
	elseif self.资源组[8]:事件判断() then
		if self.屏蔽频道1.xt==false then
		    self.屏蔽频道1.xt=true
		else
			self.屏蔽频道1.xt=false
		end
	elseif self.资源组[9]:事件判断() then
		if self.屏蔽频道1.td==false then
		    self.屏蔽频道1.td=true
		else
			self.屏蔽频道1.td=false
		end
	elseif self.资源组[10]:事件判断() then
		if self.屏蔽频道1.lm==false then
		    self.屏蔽频道1.lm=true
		else
			self.屏蔽频道1.lm=false
		end
	elseif self.资源组[11]:事件判断() then
		if self.屏蔽频道1.dm==false then
		    self.屏蔽频道1.dm=true
		else
			self.屏蔽频道1.dm=false
		end
	elseif self.资源组[12]:事件判断() then
		for i=1,9 do
			屏蔽频道1[频道[i]]=self.屏蔽频道1[频道[i]]
		end
	elseif self.资源组[2]:事件判断() then
		self:打开()
		return
	end



	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 屏蔽频道:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 屏蔽频道:初始移动(x,y)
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

function 屏蔽频道:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 屏蔽频道