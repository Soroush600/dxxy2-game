-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 拆分 = class()
local insert = table.insert
local tp
local zts
function 拆分:初始化(根)
	self.ID = 55
	self.x = 135
	self.y = 247
	self.xx = 0
	self.yy = 0
	self.注释 = "拆分"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.最大数量=0
	self.拆分数量=0
	tp = 根
	zts=tp.字体表.普通字体
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("银两输入",0,0,80,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(3)
	self.输入框:置数字模式()
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(白色)
	self.输入框:置文字颜色(白色)







end

function 拆分:打开(物品,格子,x,y)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.输入框:置可视(false,false)
		self.资源组 = nil
		return
	else
		if 物品.数量==nil or 物品.数量<=1 then
		    return
		end
		self.x=x+112
		self.y=y+200
		self.输入框:置可视(true,true)
		self.输入框:置文本("1")
		self.拆分数量=1
		self.格子=格子
		self.最大数量=物品.数量
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 拆分:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000089),--底图
	[2] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"拆分"),
	}

	self.资源组[2]:置偏移(3,-3)


	for k=2,2 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 拆分:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[2]:显示(self.x+115,self.y+32,nil,3)--x=地图宽度-25
	--print(self.x,self.y)
	self.输入框:置坐标(self.x+26,self.y+37)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.资源组[2]:事件判断() then
		if self.输入框:取文本()~="" and self.输入框:取文本()+0<self.最大数量  and self.输入框:取文本()+0>0 then
		    发送数据(3733,{数量=self.输入框:取文本()+0,格子=self.格子})
		    self:打开()
		else
			tp.提示:写入("#Y/请输入正确的拆分数量。")
		end
	end
	if self.输入框._已碰撞 then
		self.焦点 = true
	end
end

function 拆分:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 拆分:初始移动(x,y)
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

function 拆分:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 拆分
