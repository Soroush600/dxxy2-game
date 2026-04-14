
local 确认购买 = class()
local insert = table.insert
local keyaz = 引擎.按键按住
local zts
local zts2
local zts3
local tp
function 确认购买:初始化(根)
	self.ID = 32
	self.x = 216
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "确认购买"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.计时器=0
	self.窗口时间 = 0
	tp = 根
	zts2 =tp.字体表.大话字体4
	zts3 =tp.字体表.描边字体
	zts =tp.字体表.普通字体
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('商城购买')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("数量输入",0,0,70,15)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(8)
	self.输入框:置数字模式()
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(0xffffffff)
	self.输入框:置文字颜色(0xffffffff)
end

function 确认购买:打开(编号,购买分组,名称,单价,数量)
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		self.输入框:置可视(false,false)
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.输入框:置可视(true,true)
	    self.输入框:置文本(1)
		self.购买编号=编号
		self.购买分组=购买分组
		self.购买名称=名称
		self.单价=单价
		self.消耗类型="仙玉"
		self.计时器=0
		insert(tp.窗口_,self)
		self:加载数据()

		local n = 引擎.取大话物品(名称)
		self.资源组[6]=tp.资源:载入(n[11],"网易WDF动画",n[13])
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end




function 确认购买:刷新商品数据(编号,购买分组,名称,单价,数量)
		self.资源组[6]=nil
		local n = 引擎.取大话物品(名称)
		self.资源组[6]=tp.资源:载入(n[11],"网易WDF动画",n[13])
		self.计时器=0
		self.购买编号=编号
		self.购买分组=购买分组
		self.购买名称=名称
		self.单价=单价
		self.消耗类型="仙玉"



end

function 确认购买:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000318),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000045),0,0,3,true,true),--+
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000026),0,0,3,true,true),---
	[5] = 按钮(自适应.创建(12,4,100,26,1,3),0,0,3,true,true,"确认购买"),--确认购买
	}
	for k=2,5 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[5]:置偏移(5,-2)
end
function 确认购买:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[2]:显示(self.x+371,self.y-1)
	self.输入框:置坐标(self.x+164,self.y+331)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.输入框._已碰撞 then
		self.焦点 = true
	end
	if self.输入框:取文本() == "" then
			self.输入框:置文本(1)
		end
		if tonumber(self.输入框:取文本()) > 9999 then
			self.输入框:置文本(9999)
		end
 local 数量=tonumber(self.输入框:取文本())
	local py = 0
	if #self.购买名称>10 then
	    py=(#self.购买名称-10)*4
	end
	zts2:置颜色(黄色)
	zts2:显示(self.x+95-py,self.y+57,"您确定购买")
	zts2:显示(self.x+187+#self.购买名称*9-py,self.y+57,"吗？")
	zts2:置颜色(绿色)
	zts2:显示(self.x+187-py,self.y+57,self.购买名称)
	zts2:显示(self.x+210,self.y+285,self.单价..self.消耗类型)
	zts2:置颜色(白色)
	zts2:显示(self.x+118,self.y+285,"原价(单价)")
	zts2:置颜色(0xFFBBA54B)
	zts:置颜色(0xFF9f9f9f):显示(self.x+152,self.y+244,"暂无可用优惠")
	银两显示(zts,数量*self.单价,self.x+165,self.y+360)
	if self.消耗类型=="银子" then
		银两显示(zts,tp.金钱,self.x+165,self.y+392)
	else
		银两显示(zts,tp.仙玉,self.x+165,self.y+392)
	end
	if self.资源组[6]~=nil then
	self.资源组[6]:显示(self.x+125,self.y+75)
	end
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[3]:显示(self.x+285,self.y+326)
	self.资源组[4]:显示(self.x+265,self.y+326)
	self.资源组[5]:显示(self.x+148,self.y+437,nil,3)
	if self.资源组[2]:事件判断() then
	   self:打开()
	   return
	elseif self.资源组[3]:事件判断() then
		if 数量<9999 then
		    数量=数量+1
		    self.输入框:置文本(数量)
		    if 数量>9999 then
		        数量=self.输入框:置文本(9999)
		    end
		end
	elseif self.资源组[4]:事件判断() then
		if 数量>1 then
		    数量=数量-1
		    self.输入框:置文本(数量)
		    if 数量<1 then
		        数量=self.输入框:置文本(1)
		    end
		end
	elseif self.资源组[5]:事件判断() then
		发送数据(30,{商品编号=self.购买编号,商品组号=self.购买分组,名称=self.购买名称,数量=数量})
		self:打开()
	   return
	end



end

function 确认购买:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 确认购买:初始移动(x,y)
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

function 确认购买:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 确认购买
