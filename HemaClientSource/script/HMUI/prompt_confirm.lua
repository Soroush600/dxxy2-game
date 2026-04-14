-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 提示确认 = class()
local insert = table.insert
local tp
local zt
function 提示确认:初始化(根)
	self.ID = 76
	self.x = (全局游戏宽度-553)/2
	self.y = (全局游戏高度-146)/2
	self.xx = 0
	self.yy = 0
	self.注释 = "提示确认"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体
		local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdlxx.wdf',"网易WDF动画",0x00000140),--底图
	[2] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"确认"),--关闭
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"取消"),--关闭
	}
	self.资源组[2]:置偏移(4,-1)
	self.资源组[3]:置偏移(4,-1)

	for d=2,3 do

	self.资源组[d]:绑定窗口_(self.ID)
	end
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('创建控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("密码",0,0,450,12,根)
	self.输入框:置可视(true,true)
	self.输入框:置限制字数(12)
	self.输入框:置数字模式()
	self.输入框:置光标颜色(4294967295)
	self.输入框:置文字颜色(4294967295)

end

function 提示确认:打开(事件)
	if self.可视 then
		self.窗口时间 = 0
		窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.输入框:置可视(false,false)
		return
	else
		self.事件=事件
		insert(tp.窗口_,self)

		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	    self.输入框:置可视(true,true)
	    self.输入框:置文本("")
	end
end


function 提示确认:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.输入框:置可视(true,true)
	self.输入框:置坐标(self.x+33,self.y+90)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+130,self.y+110,nil,3)
	self.资源组[3]:显示(self.x+350,self.y+110,nil,3)
		self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)

	if self.资源组[2]:事件判断() then
	   if self.输入框:取文本()=="" then
			tp.提示:写入("#Y/密码不能为空。")
		else
			解锁密码=self.输入框:取文本()
	        发送数据(117,{事件=self.事件,密码=解锁密码+0})
	        self:打开()
	    end

	elseif self.资源组[3]:事件判断() then
	    self:打开()
	end

end

function 提示确认:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 提示确认:初始移动(x,y)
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

function 提示确认:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 提示确认
