-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 王元宝商店 = class()
local insert = table.insert
local mousea = 引擎.鼠标弹起
local mouses = 引擎.鼠标按住
local ceil = math.ceil
local tp
local zts
local 延时 = 0
local 商品库 = 商店数据
function 王元宝商店:初始化(根)
	self.ID = 49
	self.x = 113
	self.y = 53
	self.xx = 0
	self.yy = 0
	self.注释 = "王元宝商店"
	self.选中商品=0
	self.购买数量=1
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
end

function 王元宝商店:打开(事件)
	if self.可视 then
		self.窗口时间 = 0
		self.事件=nil
		--窗口音效(false)
		self.可视 = false
		self.输入框:置可视(false,false)
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self.事件="王元宝符文"
		self.输入框:置可视(true,true)
		self.输入框:置文本(1)
		self.选中商品=0
		self.总页数=0
		self.当前页数=1
		self.开始=1
		self:加载数据()
		for q=1,#商品库[self.事件] do
			self.物品[q]:置物品(商品库[self.事件][q])
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 王元宝商店:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000370),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"购买"),
	[4] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"符文"),
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"技能"),
	[6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000006),0,0,3,true,true),-- -》
	[7] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000007),0,0,3,true,true),-- 《-
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"兑换"),


	--[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"座驾"),
	}


	self.资源组[4]:置偏移(7,10)
	self.资源组[5]:置偏移(7,10)
	self.资源组[8]:置偏移(7,10)
	self.资源组[3]:置偏移(3,-3)
	for k=2,8 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,#商品库[self.事件] do
	self.物品[i] = 格子.创建(0,0,i,"王元宝商店_物品")
	end
	self.总页数=ceil(#商品库[self.事件]/48)
end
function 王元宝商店:显示(dt,x,y)
	local 单价 = 0
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[4]:更新(x,y,self.事件 ~="王元宝符文")
	self.资源组[5]:更新(x,y,self.事件 ~="王元宝技能")
	self.资源组[8]:更新(x,y,self.事件 ~="王元宝兑换")
	self.资源组[2]:显示(self.x+571,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+518,self.y+362,nil,3)
	self.资源组[4]:显示(self.x+30,self.y+40,nil,3,nil,self.事件 =="王元宝符文",2)
	self.资源组[5]:显示(self.x+105,self.y+40,nil,3,nil,self.事件 =="王元宝技能",2)
	self.资源组[8]:显示(self.x+180,self.y+40,nil,3,nil,self.事件 =="王元宝兑换",2)
	self.资源组[7]:显示(self.x+347,self.y+401)--347 401 413 401
	self.资源组[6]:显示(self.x+412,self.y+401)
	self.输入框:置坐标(self.x+525,self.y+333)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.输入框._已碰撞 then
		self.焦点 = true
	end
	if self.输入框:取文本() == "" then
		self.输入框:置文本(1)
	end
	if tonumber(self.输入框:取文本()) > 99 then
		self.输入框:置文本(99)
	end
	local 数量=tonumber(self.输入框:取文本())
	self.购买数量=数量
	local o = self.开始-1

	for h=1,6 do
		for l=1,8 do
			o = o + 1
			if self.物品[o]~=nil then
				self.物品[o]:置坐标(l * 51 - 34 + self.x+3,h * 51+self.y+30)
				self.物品[o]:显示(dt,x,y,self.鼠标)
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					if self.物品[o].物品 ~= nil then

						tp.提示:道具行囊(x,y,self.物品[o].物品)
						self.焦点 = true
						if mousea(0) then
							延时=0
							if self.物品[self.选中商品]~=nil then
							   self.物品[self.选中商品].确定=false
							end
							if self.选中商品==o then
								if self.购买数量<99 then
								   self.购买数量=self.购买数量+1
								   self.输入框:置文本(self.购买数量)
								end
							else
								self.选中商品=o
								self.购买数量=1
								self.输入框:置文本(self.购买数量)
							end
							if self.物品[self.选中商品]~=nil then
							   self.物品[self.选中商品].确定=true
							end
						end
						if mousea(1) then
							延时=0
							if self.选中商品==o then
								if self.购买数量>1 then
								   self.购买数量=self.购买数量-1
								   self.输入框:置文本(self.购买数量)
								end
							end
						end
						if mouses(0) then
							延时=延时+1
							if self.选中商品==o and 延时>30 then
								if self.购买数量<99 then
								   self.购买数量=self.购买数量+1
								   self.输入框:置文本(self.购买数量)
								end
							end
						end
						if mouses(1) then
							延时=延时+1
							if self.选中商品==o and 延时>30 then
								if self.购买数量>1 then
								   self.购买数量=self.购买数量-1
								   self.输入框:置文本(self.购买数量)
								end
							end
						end
					end
				end
			end
		end
	end
	if self.选中商品~=0 then
		if self.物品[self.选中商品]~=nil and self.物品[self.选中商品].物品~=nil then
		    单价=self.物品[self.选中商品].物品.价格
		    if self.事件 ~="王元宝兑换" then
				self.物品[self.选中商品]:置坐标(self.x+521,self.y+269)
				self.物品[self.选中商品]:显示(dt,x,y,self.鼠标)
				if self.物品[self.选中商品].焦点 and not tp.消息栏焦点 then
					if self.物品[self.选中商品].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[self.选中商品].物品)
					end
					if mousea(1) then
						self.选中商品=0
					end
				end
			else
				if self.物品[self.选中商品].物品.兑换模型~=nil then
				    self.物品[self.选中商品].物品.兑换模型:显示(self.x+521,self.y+269)
				end

		    end

		end
		zts:显示(self.x+530,self.y+333,数量)--530-333
	end
	银两显示(zts,单价,self.x+440,self.y+94)--440-94

	银两显示(zts,单价*数量,self.x+440,self.y+153)--440-153
	银两显示(zts,tp.金钱,self.x+75,self.y+404)--75-404
	zts:显示(self.x+378,self.y+403,self.当前页数.."/"..self.总页数)

	if self.资源组[3]:事件判断() then
		if self.选中商品~=0 and self.事件~=nil then
			if self.事件 =="王元宝兑换" then
				发送数据(32,{数量=数量,分组=self.事件,商品=self.选中商品})
			else
				if tp.金钱<数量*单价 then
			 		tp.提示:写入("#Y/当前银两不足。")
				else
					发送数据(32,{数量=数量,分组=self.事件,商品=self.选中商品})
				end
			end

		else
			tp.提示:写入("#Y/请先选择要购买的商品。")
		end
	elseif self.资源组[4]:事件判断() then
		self.事件 ="王元宝符文"
		self:切换商城()
	elseif self.资源组[8]:事件判断() then
		self.事件 ="王元宝兑换"
		self:切换商城()
	elseif self.资源组[5]:事件判断() then
		self.事件 ="王元宝技能"
		self:切换商城()
	elseif self.资源组[2]:事件判断() then
	    self:打开()
	    return
	elseif self.资源组[6]:事件判断() then
		if self.当前页数<self.总页数 then
			self.当前页数=self.当前页数+1
		    self.开始=48*self.当前页数-47
		end
	elseif self.资源组[7]:事件判断() then
		if self.当前页数>1 then
			self.当前页数=self.当前页数-1
		    self.开始=48*self.当前页数-47
		end


	end







	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end
function 王元宝商店:切换商城()
	self.选中商品=0
	self.购买数量=1
	self.输入框:置文本(self.购买数量)
	self.开始=1
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,#商品库[self.事件] do
	self.物品[i] = 格子.创建(0,0,i,"王元宝商店_物品")
	end
	self.总页数=ceil(#商品库[self.事件]/48)
	for q=1,#商品库[self.事件] do
		self.物品[q]:置物品(商品库[self.事件][q])
	end
	self.当前页数=1
	self.总页数=ceil(#商品库[self.事件]/48)







end
function 王元宝商店:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 王元宝商店:初始移动(x,y)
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

function 王元宝商店:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 王元宝商店
