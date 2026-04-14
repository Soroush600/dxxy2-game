-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 皇宫挑战 = class()
local insert = table.insert
local tp
local zts
function 皇宫挑战:初始化(根)
	self.ID = 58
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "皇宫挑战"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.数额输入 = 总控件:创建输入("银两输入",0,0,240,14)
	self.数额输入:置可视(false,false)
	self.数额输入:置限制字数(10)
	self.数额输入:置数字模式()
	self.数额输入:屏蔽快捷键(true)
	self.数额输入:置光标颜色(白色)
	self.数额输入:置文字颜色(白色)
	self.id输入 = 总控件:创建输入("经验输入",0,0,240,14)
	self.id输入:置可视(false,false)
	self.id输入:置限制字数(10)
	self.id输入:置数字模式()
	self.id输入:屏蔽快捷键(true)
	self.id输入:置光标颜色(白色)
	self.id输入:置文字颜色(白色)
	self.内容输入 = 总控件:创建输入("战书",0,0,305,14)
	self.内容输入:置可视(false,false)
	self.内容输入:置限制字数(40)
	self.内容输入:置光标颜色(白色)
	self.内容输入:置文字颜色(白色)
	self.类型=1
	self.数额=0





end

function 皇宫挑战:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.数额输入:置可视(false,false)
		self.id输入:置可视(false,false)
		self.内容输入:置可视(false,false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.数额输入:置可视(true,true)
		self.id输入:置可视(true,true)
		self.内容输入:置可视(true,true)
		self.数额输入:置文本("")
		self.id输入:置文本("")
		self.内容输入:置文本("尔等敢应战否？")
		self:加载数据()
		self.类型=1
		self.数额=0
		insert(tp.窗口_,self)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 皇宫挑战:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000118),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,80,26,1,3),0,0,3,true,true,"确 定"),
	[4] = 按钮(自适应.创建(12,4,80,26,1,3),0,0,3,true,true,"取 消"),
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--银子
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--经验
	[7] = 图像类("image/000/7.png")

	}
	for k=2,6 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(7,-3)
	self.资源组[4]:置偏移(7,-3)

	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 皇宫挑战:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y,self.类型 ~=1)
	self.资源组[6]:更新(x,y,self.类型 ~=2)
	self.资源组[2]:显示(self.x+391,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+88,self.y+345,nil,3)--88-345 --242-345
	self.资源组[4]:显示(self.x+242,self.y+345,nil,3)
	self.资源组[5]:显示(self.x+61,self.y+99,nil,nil,nil,self.类型 ==1,2)
	self.资源组[6]:显示(self.x+150,self.y+99,nil,nil,nil,self.类型 ==2,2)

	self.id输入:置坐标(self.x+220,self.y+40)
	self.数额输入:置坐标(self.x+68,self.y+126)
	self.内容输入:置坐标(self.x+60,self.y+220)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	self.资源组[7]:显示(self.x+65,self.y+125)
	银两显示(zts,tp.金钱,self.x+294,self.y+126)
	if self.数额输入:取文本()~="" then
	   self.数额=self.数额输入:取文本()+0
	end
	if self.数额>0 then
		银两显示(zts,self.数额,self.x+67,self.y+126)
	end
	if self.id输入._已碰撞  or self.数额输入._已碰撞  or self.内容输入._已碰撞  then
		self.焦点 = true
	end
	if 	self.资源组[5]:事件判断() then
		self.类型=1
	elseif	self.资源组[6]:事件判断() then
		self.类型=2
	elseif	self.资源组[3]:事件判断() then
		if self.id输入:取文本()=="" then
			tp.提示:写入("#Y/请输入正确的玩家ID。")
		   return
		end
		if self.数额输入:取文本()=="" then
			tp.提示:写入("#Y/请输入下注数额。")
		   return
		end
		发送数据(125,{类型=self.类型,数额=self.数额,邀战id=self.id输入:取文本(),战书内容=self.内容输入:取文本()})
	elseif	self.资源组[4]:事件判断() or 	self.资源组[2]:事件判断() then
		self:打开()
	end




	--print(x-self.x,y-self.y)
end

function 皇宫挑战:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 皇宫挑战:初始移动(x,y)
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

function 皇宫挑战:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 皇宫挑战

