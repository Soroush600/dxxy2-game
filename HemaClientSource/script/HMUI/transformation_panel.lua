-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:05
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 七十二变 = class()
local insert = table.insert
local qwp = 引擎.取大话物品
local qmx = 引擎.取大话模型
local 种类 = {"人","兽","妖","鬼","神"}
local 五行 = {"金","木","水","火","土"}
local zts
local tp
function 七十二变:初始化(根)
	self.ID = 18
	self.x = 60
	self.y = 60
	self.xx = 0
	self.yy = 0
	self.注释 = "七十二变"
	self.可视 = false
	self.鼠标 = true
	self.开始=1
	self.选中=0
	self.临时数据={}
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
	self.介绍文本 = 根._丰富文本(120,315)
end

function 七十二变:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 七十二变:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000287),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"  使  用"),
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"取出卡片"),
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"购买变身卡"),
	[6]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--列表上返
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--列表下返
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--说明上返
	[9]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--说明下返
	[10]=自适应.创建(4,1,270,19,1,3,nil,18),
	[11]=自适应.创建(5,1,270,19,1,3,nil,18),

	}
	self.资源组[3]:置偏移(-5,-3)
	self.资源组[4]:置偏移(5,-3)
	self.资源组[5]:置偏移(5,-3)
	for k=2,9 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self:加载列表()
end

function 七十二变:加载列表()
	self.选中=0
	self.动画=nil
	self.卡片数据={}
	for i=1,#tp.队伍[1].卡册列表 do
		local wpxx = qwp(tp.队伍[1].卡册列表[i].名称)
		self.卡片数据[#self.卡片数据+1]={}
		for k,v in pairs(tp.队伍[1].卡册列表[i]) do
			self.卡片数据[#self.卡片数据][k]=v
		end
		self.卡片数据[#self.卡片数据].种类=wpxx[4]
		self.卡片数据[#self.卡片数据].介绍=wpxx[1]
		self.卡片数据[#self.卡片数据].等级=wpxx[5]
		self.卡片数据[#self.卡片数据].金=wpxx[6]
		self.卡片数据[#self.卡片数据].木=wpxx[7]
		self.卡片数据[#self.卡片数据].水=wpxx[8]
		self.卡片数据[#self.卡片数据].火=wpxx[9]
		self.卡片数据[#self.卡片数据].土=wpxx[10]
		self.卡片数据[#self.卡片数据].亲和力=wpxx[14]
		self.卡片数据[#self.卡片数据].按钮=按钮类.创建("image/001/0015.png",3,self.卡片数据[#self.卡片数据].名称,3,nil,"白色2",14,nil,170)
		self.卡片数据[#self.卡片数据].按钮:绑定窗口_(self.ID)
	end
end


function 七十二变:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+651,self.y-1)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[3]:显示(self.x+214,self.y+369,nil,3)--214-369-399--46-412
	self.资源组[4]:显示(self.x+214,self.y+399,nil,3)
	self.资源组[5]:显示(self.x+46,self.y+412,nil,3)
	self.资源组[6]:显示(self.x+634,self.y+78)--634-78-387 150
	self.资源组[7]:显示(self.x+634,self.y+387)
	self.资源组[8]:显示(self.x+150,self.y+78)
	self.资源组[9]:显示(self.x+150,self.y+387)
	if self.选中~=0 then
		if self.选中 >= self.开始 then
		   self.资源组[11]:显示(self.x+437-77,self.y+58+(self.选中-self.开始+1)*20)
		end

	end
	local o = self.开始-1
	for i=1,16 do
		o=o+1
		if self.卡片数据[o]~=nil then
			if self.卡片数据[o].按钮:是否选中(x,y) then
			self.资源组[10]:显示(self.x+437-77,self.y+58+i*20)
			end
			self.卡片数据[o].按钮:更新(dt)
			self.卡片数据[o].按钮:显示(self.x+440,self.y+61+i*20)
			zts:显示(self.x+557,self.y+61+i*20,self.卡片数据[o].亲和力)
			zts:显示(self.x+610,self.y+61+i*20,self.卡片数据[o].数量)
			if self.卡片数据[o].按钮:取是否单击() then
			    self:切换介绍(o)
			end
		end
	end
	self.介绍文本:显示(self.x+27,self.y+80)
	if self.动画~=nil then
		self.动画:更新(dt)
		self.动画:显示(self.x+265,self.y+225)
	end

















	if self.资源组[2]:事件判断() then
	    self:打开()
	    return
	elseif self.资源组[5]:事件判断() then
		tp.窗口.变身卡商店:打开()
	elseif self.资源组[6]:事件判断() then
		if self.开始>1 then
		   self.开始=self.开始-1
		end
	elseif self.资源组[7]:事件判断() then
		if self.开始<#self.卡片数据-15 then
		   self.开始=self.开始+1
		end
	elseif self.资源组[3]:事件判断() then--使用
		if self.选中~=0 then
			发送数据(6402,{编号=self.选中})
		else
			tp.提示:写入("#Y/请先选择要使用的变身卡。")
		end
	elseif self.资源组[4]:事件判断() then--取出
		if self.选中~=0 then
			发送数据(6403,{编号=self.选中})
		else
			tp.提示:写入("#Y/请先选择要取出的变身卡。")
		end
	end









end
local function 取五行(item)
	local 语组 = ""
	for i=1,5 do
		if item[五行[i]]~=nil and item[五行[i]]~=0 then
		    语组=语组..五行[i]..item[五行[i]]
		end
	end
	return 语组
end
local function 取变身卡属性类型(类型)
	if 类型=="气血"or 类型=="法力"or 类型=="速度"or 类型=="力量" then
	 return true
	end
	return false
end
function 七十二变:切换介绍(编号)
	self.选中=编号
	self.购买数量=1
	self.介绍文本:清空()
	self.介绍文本:添加文本(self.卡片数据[self.选中].介绍)
	self.介绍文本:添加文本("【等级】"..self.卡片数据[self.选中].等级)
	self.介绍文本:添加文本("【亲和力】"..self.卡片数据[self.选中].亲和力)
	self.介绍文本:添加文本("【种类】"..种类[self.卡片数据[self.选中].种类])
	local 名称 = self.卡片数据[self.选中].名称
	--local 序号 = self.卡片数据[self.选中].序号
	for i=1,#self.卡片数据[self.选中].属性 do
		if 取变身卡属性类型(self.卡片数据[self.选中].属性[i].类型) then
		self.介绍文本:添加文本("#YY/"..self.卡片数据[self.选中].属性[i].类型..":"..self.卡片数据[self.选中].属性[i].数值.."%")
		else
		self.介绍文本:添加文本("#GG/"..self.卡片数据[self.选中].属性[i].类型..":"..self.卡片数据[self.选中].属性[i].数值.."%")
		end
	end
	self.介绍文本:添加文本("#LL/持续时间: 60分钟")
	local 五行组 =  取五行(self.卡片数据[self.选中])
	self.介绍文本:添加文本("#YY/"..五行组)
	local zy = qmx(self.卡片数据[self.选中].模型)
	-- if self.介绍文本.行数量>10 then
	--     self.介绍文本:滚动(self.介绍文本.行数量-10)
	-- end
	-- local wpxx = qwp(名称)
	self.动画=nil
	self.动画=tp.资源:载入(zy[5],"网易WDF动画",zy[1])
end
function 七十二变:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 七十二变:初始移动(x,y)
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

function 七十二变:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 七十二变

