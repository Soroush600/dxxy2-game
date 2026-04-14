-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 帮派修正宗旨 = class()
local insert = table.insert
local tp

function 帮派修正宗旨:初始化(根)
	self.ID =79
	self.x = (全局游戏宽度-304)/2
	self.y = (全局游戏高度-213)/2
	self.xx = 0
	self.yy = 0
	self.注释 = "帮派修正宗旨"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 帮派修正宗旨:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		self.丰富文本:清空()
		self.输入框:置可视(false,false)
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    self.输入框:置可视(true,true)
	    self.输入框:置文本("")
    end
	    窗口音效(self.可视)

end

function 帮派修正宗旨:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('xjzy.wdf',"网易WDF动画",0x6CC21A29),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"确定修改")--关闭

	}
	for k=2,3 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(5,-3)
	self.丰富文本 =  require("script/system_class/rich_text")(275,180)
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('创建控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("修改内容",0,0,250,13)
	self.输入框:置可视(true,true)
	self.输入框:置限制字数(300)
	self.输入框:置光标颜色(4294967295)
	self.输入框:置文字颜色(4294967295)

end
function 帮派修正宗旨:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)

	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+279,self.y+4)
    self.资源组[3]:显示(self.x+110,self.y+177,nil,3)
    self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	self.输入框:置可视(true,true)
	self.输入框:置坐标(self.x+30,self.y+55)

	 if self.输入框._已碰撞 then
    self.焦点 = true
     end

	if  self.资源组[3]:事件判断() then
		if self.输入框:取文本()=="" then
			tp.提示:写入("#Y/请输入帮派宗旨后再确认。")
			return
		end
		发送数据(6105,{文本=self.输入框:取文本()})----------------------------
         self:打开()
	 end


end

function 帮派修正宗旨:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 帮派修正宗旨:初始移动(x,y)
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

function 帮派修正宗旨:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 帮派修正宗旨
