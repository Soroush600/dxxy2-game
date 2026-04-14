-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 查找好友 = class()
local insert = table.insert
local tp
local zt
function 查找好友:初始化(根)
	self.ID = 59
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "查找好友"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	self.搜索结果={}
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.id输入框 = 总控件:创建输入("id输入",0,0,125,14)
	self.id输入框:置可视(false,false)
	self.id输入框:置限制字数(10)
	self.id输入框:置数字模式()
	self.id输入框:屏蔽快捷键(true)
	self.id输入框:置光标颜色(白色)
	self.id输入框:置文字颜色(白色)
	self.名称输入框 = 总控件:创建输入("名称",0,0,125,14)
	self.名称输入框:置可视(false,false)
	self.名称输入框:置限制字数(10)
	self.名称输入框:屏蔽快捷键(true)
	self.名称输入框:置光标颜色(白色)
	self.名称输入框:置文字颜色(白色)
	zt=tp.字体表.普通字体






end

function 查找好友:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.id输入框:置可视(false,false)
		self.id输入框:置焦点(false)
		self.名称输入框:置可视(false,false)
		self.名称输入框:置焦点(false)
		self.搜索结果={}
	    self.id输入框:置文本("")
	    self.名称输入框:置文本("")
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self.id输入框:置可视(true,true)
	    self.名称输入框:置可视(true,true)
	    窗口音效(self.可视)
	    -- self.搜索结果.id=123456
	    -- self.搜索结果.名称="发哈尽快"
	    -- self.搜索结果.转生=3
	    -- self.搜索结果.等级=104
	    -- self.搜索结果.性别="男"
	    -- self.搜索结果.种族="仙"
	end
end

function 查找好友:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000119),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"加为好友"),
	[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"搜索"),
	}
	for k=2,4 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(3,-3)
	self.资源组[4]:置偏移(3,-3)
end
function 查找好友:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+355,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+51,self.y+317,nil,3)
	self.资源组[4]:显示(self.x+253,self.y+97,nil,3)
	self.id输入框:置坐标(self.x+102,self.y+118)
	self.名称输入框:置坐标(self.x+102,self.y+88)
	self.控件类:更新(dt,x,y)
	if self.id输入框._已碰撞 or self.名称输入框._已碰撞  then
	self.焦点 = true
	end
	self.控件类:显示(x,y)
	if self.资源组[4]:事件判断() then
		if self.id输入框:取文本()~=""or self.名称输入框:取文本()~="" then
		    发送数据(128,{id=self.id输入框:取文本(),名称=self.名称输入框:取文本()})
		else
			tp.提示:写入("#Y/请输入查询条件。")
		end
	elseif self.资源组[3]:事件判断() then
		if self.搜索结果.id~=nil then
		   发送数据(21,{id=self.搜索结果.id+0,名称=self.搜索结果.名称,模型=self.搜索结果.模型,等级=self.搜索结果.等级,转生=self.搜索结果.转生,飞升=self.搜索结果.飞升,种族=self.搜索结果.种族,称谓=self.搜索结果.称谓,帮派=self.搜索结果.帮派,好友度=self.搜索结果.好友度})
		else
		   tp.提示:写入("#Y/请先搜索到目标好友后再执行添加。")
		end
	elseif self.资源组[2]:事件判断() then
		self:打开()
	end

	if self.搜索结果.id~=nil then
	   zt:显示(self.x+50,self.y+192,self.搜索结果.名称)
	   zt:显示(self.x+150,self.y+192,self.搜索结果.转生.."转"..self.搜索结果.等级.."级")
	   zt:显示(self.x+207,self.y+192,self.搜索结果.种族)
	   zt:显示(self.x+269,self.y+192,self.搜索结果.性别)
	end


	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end
function 查找好友:刷新查询结果(内容)
self.搜索结果={}
self.搜索结果=内容
end
function 查找好友:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 查找好友:初始移动(x,y)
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

function 查找好友:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 查找好友
