-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 取款 = class()
local insert = table.insert
local tp
local 取款字体1,取款字体2,取款标题
function 取款:初始化(根)
	self.ID = 74
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "取款"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 取款:打开(内容)
	if self.可视 then
		--self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.输入框:置可视(false,false)
		self.输入框:置焦点(false)
		self.资源组 = nil
		return
	else
		self.x = (全局游戏宽度-246)/2
		self.y = (全局游戏高度-337)/2
		insert(tp.窗口_,self)
		self:加载数据()
		self.取款=内容.存银
		self.银两=内容.银子
		self.类型=内容.类型
		self.输入框:置可视(true,true)
		self.输入框:置文本(0)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end



function 取款:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1] =资源:载入('nidvd.wdf',"网易WDF动画",0xAB0000D1),--底图
	[2] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"确定"),
	[4] = 按钮(自适应.创建(13,4,40,17,1,3),0,0,3,true,true,"最大"),
	}
	self.资源组[3]:置偏移(0,-3)
	self.资源组[4]:置偏移(0,-3)
	for n=2,4 do
	 	self.资源组[n]:绑定窗口_(74)
	end
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('存取控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("输入",17,-33,138,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(12)
	self.输入框:置光标颜色(-16777216)
	self.输入框:置文字颜色(0xffffffff)
	self.输入框:置数字模式()
	self.输入框:屏蔽快捷键(true)
	self.取款=0
	self.银两=0
	self.类型=1
	取款字体1=tp.字体表.普通字体14号
	取款字体2=tp.字体表.普通字体14号
	取款标题=tp.字体表.普通字体14号

end
function 取款:刷新(数据)
	--print("刷新")
	self.取款=数据.存银
	self.银两=数据.银子
end
function 取款:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+242,self.y-1)
	self.资源组[3]:显示(self.x+100,self.y+208,nil,3)

	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	self.输入框:置坐标(self.x+80,self.y+214)

	if self.输入框._已碰撞 then
		self.焦点 = true

	end
	取款字体1:置颜色(引擎.取金钱颜色(self.取款))
	取款字体1:显示(self.x+100,self.y+125,formatnumberthousands(self.取款))
	取款字体1:置颜色(引擎.取金钱颜色(self.银两))
	取款字体1:显示(self.x+100,self.y+70,formatnumberthousands(self.银两))

		if self.类型==1 then

		if self.输入框:取文本()~=nil and self.输入框:取文本()~="" and tonumber(self.输入框:取文本())>self.银两 then
		    self.输入框:置文本(self.银两)
		end
	else

		self.资源组[4]:显示(self.x+198,self.y+180,nil,4)
		if self.输入框:取文本()~=nil and self.输入框:取文本()~="" and tonumber(self.输入框:取文本())>self.取款 then
		    self.输入框:置文本(self.取款)
		end
	end
	if self.资源组[3]:事件判断() then
		if self.输入框:取文本()~=nil and self.输入框:取文本()~="" then
			发送数据(3774,{类型=self.类型,数额=tonumber(self.输入框:取文本())})
			self.输入框:置文本(0)
		else
			tp.提示:写入("#Y/请输入数额后再确认。")
		end
	elseif self.资源组[4]:事件判断() then
		if self.类型==1 then
	    	self.输入框:置文本(self.银两)
	    else
	    	self.输入框:置文本(self.取款)
	    end
	elseif self.资源组[2]:事件判断() then

    self:打开()
	end


end

function 取款:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 取款:初始移动(x,y)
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

function 取款:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 取款
