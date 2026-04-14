--======================================================================--
local 场景类_充值界面 = class()

local insert = table.insert
local mouses = 引擎.按键按住
local mousea = 引擎.按键按下
local min = math.min---数字中的最小值
local floor = math.floor--浮点数向下取整
local tp,充值界面字体1,充值界面字体2
local 坐标={x={151,227},y={176,176}}
local qz=math.floor
function 场景类_充值界面:初始化(根)
	self.ID = 4
	self.主背景宽度=500
    self.主背景高度=455
	self.x = qz((全局游戏宽度-500)/2)
    self.y = qz((全局游戏高度-455)/2)
	self.xx = 0
	self.yy = 0
	self.注释 = "充值界面"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应
	self.主背景 = 资源:载入('Mapping.wdf',"网易WDF动画",0x00000029)
	self.充值=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"充 值")
	self.购卡=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购 卡")
	self.交易=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"交 易")
	self.充值:置偏移(22,5)
	self.购卡:置偏移(22,5)
	self.交易:置偏移(22,5)
	self.圆钮={}
	self.圆钮选择={}
	for i=1,2 do
		self.圆钮[i]=资源:载入('Mapping.wdf',"网易WDF动画",0x00000030)
	end
	for i=1,2 do
		self.圆钮选择[i]=资源:载入('Mapping.wdf',"网易WDF动画",0x00000031)
	end

	--self.充值进度=资源:载入('Interface.wdb',"网易WDF动画",0x00001281)
	self.选择=0
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('CDK输入')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("卡号输入框",0,0,198,15)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(99)
	self.输入框:置英文模式()
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(0xffffffff)
	self.输入框:置文字颜色(0xffd8ccb8)

	self.密码输入框 = 总控件:创建输入("密码输入框",0,0,198,15)
	self.密码输入框:置可视(false,false)
	self.密码输入框:置限制字数(99)
	self.密码输入框:置英文模式()
	self.密码输入框:屏蔽快捷键(true)
	self.密码输入框:置光标颜色(0xffffffff)
	self.密码输入框:置文字颜色(0xffd8ccb8)
	充值界面字体1=tp.字体表.普通字体15号
	充值界面字体2=tp.字体表.普通字体12号
end

function 场景类_充值界面:打开(累计)
	if self.可视 then
		self.可视 = false
		self.输入框:置可视(false,false)
		self.密码输入框:置可视(false,false)
		self.输入框:置文本("")
		self.密码输入框:置文本("")
		return
	else
		self.累计=累计
		insert(tp.窗口_,self)
		self.输入框:置可视(true,true)
		self.密码输入框:置可视(true,true)
	    tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 场景类_充值界面:显示(dt,x,y)
	self.焦点 = false
	self.充值:更新(x,y)
	self.购卡:更新(x,y)
	self.交易:更新(x,y)
	self.主背景:显示(self.x,self.y)
	充值界面字体1:置颜色(0xffd8ccb8)
	充值界面字体1:显示(self.x+189,self.y+136,系统参数.账号)
	self.充值:显示(self.x+199,self.y+340,true,"大号")
	self.购卡:显示(self.x+352,self.y+105,true,"大号")
	self.交易:显示(self.x+242,self.y+105,true,"大号")
	for i=1,2 do
		self.圆钮[i]:显示(self.x+坐标.x[i],self.y+坐标.y[i])
		if self.圆钮[i]:是否选中(x,y) and 引擎.鼠标弹起(0) then
		    self.选择=i
		end
	end
	self.输入框:置坐标(self.x+170,self.y+250)
	self.密码输入框:置坐标(self.x+170,self.y+288)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.输入框._已碰撞 then
		self.焦点 = true
		if (mouses(KEY.CTRL) and mousea(KEY.V)) then
      		self.输入框:置文本(取剪贴板())
    	end
	elseif self.密码输入框._已碰撞 then
		self.焦点 = true
		if (mouses(KEY.CTRL) and mousea(KEY.V)) then
      		self.密码输入框:置文本(取剪贴板())
    	end
	end
	if self.选择==0 then
	    self.选择=1
	end
	if self.选择~=0 then
	    self.圆钮选择[self.选择]:显示(self.x+坐标.x[self.选择],self.y+坐标.y[self.选择])
	end
	if self.购卡:事件判断() then
		引擎.运行("www.baidu.com")
	elseif self.交易:事件判断() then
		self:打开()
		print("发送9.1序号给服务端")
		发送数据(9.1)
	elseif self.充值:事件判断() then
	    发送数据(100,{卡号=self.输入框:取文本(),卡密=self.密码输入框:取文本(),类型=self.选择})
	end
	充值界面字体1:显示(self.x+52,self.y+382,"累计")
	-- self.充值进度:置区域(0,0,min(floor(self.累计 / 8888 * 360),360),9)
	-- self.充值进度:显示(self.x+86,self.y+383)
	充值界面字体2:置颜色(白色)
	充值界面字体2:显示(self.x+100,self.y+382,""..self.累计.."")
end

function 场景类_充值界面:检查点(x,y)
	if self.主背景:是否选中(x,y) then
		return true
	end
end

function 场景类_充值界面:初始移动(x,y)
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

function 场景类_充值界面:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_充值界面