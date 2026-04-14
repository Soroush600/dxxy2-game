-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 输入栏2 = class()
local insert = table.insert
local tp
local zt
function 输入栏2:初始化(根)
	self.ID = 57
	self.x = 251
	self.y = 268
	self.xx = 0
	self.yy = 0
	self.注释 = "输入栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("改名",0,0,80,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(14)
	self.输入框:置光标颜色(白色)
	self.输入框:置文字颜色(白色)


end

function 输入栏2:打开(事件,提示)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		self.输入框:置可视(false,false)
		窗口音效(self.可视)
		return
	else
		self.事件=事件
		self.提示=提示
		self.输入框:置可视(true,true)
		self.输入框:置文本("")
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 输入栏2:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x1732C1EF),--底图1732C1EF--73D983B7
	[2]=资源:载入('dhdh.wdf',"网易WDF动画",0xF41D2923),--底图84E1B81C-300
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"确认"),--关闭
	}
	self.资源组[4]:置偏移(3,-3)
	for k=3,4 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 输入栏2:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+10,self.y+77)--x=地图宽度-25
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[3]:显示(self.x+313,self.y-1)
	self.资源组[4]:显示(self.x+267,self.y+74,nil,3)
	zt:显示(self.x+12,self.y+10,self.提示)
	self.输入框:置坐标(self.x+15,self.y+79)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.输入框._已碰撞 then
		self.焦点 = true
	end
	if self.资源组[4]:事件判断() then
	    if self.输入框:取文本()~="" and self.输入框:取文本()~=tp.队伍[1].名称 then
	        发送数据(122,{事件=self.事件,名称=self.输入框:取文本()})
	        self:打开()
	    elseif self.输入框:取文本()==tp.队伍[1].名称 then
	    	tp.提示:写入("#Y/请输入不同于当前角色名称的内容。")
	    else
	    	tp.提示:写入("#Y/请输入内容后再确认。")
	    end
	elseif self.资源组[3]:事件判断() then
	    self:打开()
	end
	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 输入栏2:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 输入栏2:初始移动(x,y)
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

function 输入栏2:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 输入栏2
