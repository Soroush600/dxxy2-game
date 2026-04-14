-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-14 09:13:52
local 快捷积分 = class()
local insert = table.insert
local tp
function 快捷积分:初始化(根)
	self.ID = 200
	self.x = 110
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "快捷积分"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 快捷积分:打开(内容)
	if self.可视 then
		--self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.x = 全局游戏宽度/2-200
		self.y = 全局游戏高度/2-150
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end



function 快捷积分:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应
	self.资源组={
	[1] = 资源:载入("image/000/20.png","图片"),
	[2] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000248),0,0,3,true,true),--关闭
	[3] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000247),0,0,3,true,true,"大雁积分"),
	[4] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000247),0,0,3,true,true,"孤竹积分"),
	[5] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000247),0,0,3,true,true,"地宫积分"),
	[6] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000247),0,0,3,true,true,"寻芳积分"),
	[7] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000247),0,0,3,true,true,"秦陵积分"),
	[8] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000247),0,0,3,true,true,"神都积分"),
	}
	self.资源组[3]:置偏移(4,-4)
	self.资源组[4]:置偏移(4,-4)
	self.资源组[5]:置偏移(4,-4)
	self.资源组[6]:置偏移(4,-4)
	self.资源组[7]:置偏移(4,-4)
	self.资源组[8]:置偏移(4,-4)
	for n=2,8 do
	 	self.资源组[n]:绑定窗口_(200)
	end
end
function 快捷积分:刷新(数据)

end
function 快捷积分:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)

	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+335,self.y+35)

	self.资源组[3]:显示(self.x+80,self.y+70,nil,9)
	self.资源组[4]:显示(self.x+230,self.y+70,nil,9)
	self.资源组[5]:显示(self.x+80,self.y+70+25,nil,9)
	self.资源组[6]:显示(self.x+230,self.y+70+25,nil,9)
	self.资源组[7]:显示(self.x+80,self.y+70+25*2,nil,9)
	self.资源组[8]:显示(self.x+230,self.y+70+25*2,nil,9)
	if  self.资源组[3]:事件判断() then
    发送数据(3781)
	elseif  self.资源组[4]:事件判断() then
    发送数据(3780)
	elseif  self.资源组[5]:事件判断() then
    发送数据(3782)
	elseif  self.资源组[6]:事件判断() then
    发送数据(3784)
	elseif  self.资源组[7]:事件判断() then
    发送数据(3783)
    elseif  self.资源组[8]:事件判断() then
    发送数据(3810)
    end
	if self.资源组[2]:事件判断() then
    self:打开()
	end
	--print(x-self.x,y-self.y)
end

function 快捷积分:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 快捷积分:初始移动(x,y)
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

function 快捷积分:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 快捷积分
