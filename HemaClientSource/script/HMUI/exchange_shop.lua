-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 兑换商店 = class()
local insert = table.insert
local mousea = 引擎.鼠标弹起
local mouses = 引擎.鼠标按住
local tp
local zts
local 延时 = 0
local 商品库 = 兑换数据库
function 兑换商店:初始化(根)
	self.ID = 54
	self.x = 235
	self.y = 85
	self.xx = 0
	self.yy = 0
	self.注释 = "兑换商店"
	self.选中商品=0
	self.购买数量=1
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.积分=0
	tp = 根
	zts=tp.字体表.普通字体
end

function 兑换商店:打开(事件)
	if self.可视 then
		self.窗口时间 = 0
		self.事件=nil
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self.事件=事件
		self.选中商品=0
		self.购买数量=1
		self.积分=tp.队伍[1].积分组[self.事件]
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

function 兑换商店:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000083),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 兑 换"),
	}
	self.资源组[3]:置偏移(0,-3)
	for k=2,3 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,24 do
	self.物品[i] = 格子.创建(0,0,i,"兑换商店_物品")
	end
end
function 兑换商店:刷新积分(积分)
tp.队伍[1].积分组=积分
self.积分=tp.队伍[1].积分组[self.事件]

end
function 兑换商店:显示(dt,x,y)
	local 单价 = 0
	local 当前积分 = self.积分 or 0
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[2]:显示(self.x+320,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+142,self.y+383,nil,3)
	local o = 0
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 36 + self.x+3,h * 51+self.y-8)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
					self.焦点 = true
					if mousea(0) then
						延时=0
						if self.选中商品==o then
							if self.购买数量<999 then
							   self.购买数量=self.购买数量+1
							end
						else
							if self.物品[self.选中商品]~=nil and self.物品[self.选中商品].物品~=nil  then
							   self.物品[self.选中商品].确定=false
							end

							self.选中商品=o
							self.物品[self.选中商品].确定=true
							self.购买数量=1
						end
					end
					if mousea(1) then
						延时=0
						if self.选中商品==o then
							if self.购买数量>1 then
							   self.购买数量=self.购买数量-1
							end
						end
					end
					if mouses(0) then
						延时=延时+1
						if self.选中商品==o and 延时>30 then
							if self.购买数量<999 then
							   self.购买数量=self.购买数量+1
							end
						end
					end
					if mouses(1) then
						延时=延时+1
						if self.选中商品==o and 延时>30 then
							if self.购买数量>1 then
							   self.购买数量=self.购买数量-1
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
		end
	end
	银两显示(zts,单价,self.x+142,self.y+273)--142-273 300 -327 354
	zts:显示(self.x+142,self.y+300,self.购买数量)
	银两显示(zts,单价*self.购买数量,self.x+142,self.y+327)
	银两显示(zts,当前积分,self.x+142,self.y+354)

	if self.资源组[3]:事件判断() then
		if self.选中商品~=0 and self.事件~=nil then
			if 当前积分<self.购买数量*单价 then
			 tp.提示:写入("#Y/当前积分不足。")
			else
				发送数据(27,{数量=self.购买数量,分组=self.事件,商品=self.选中商品})
			end
		else
			tp.提示:写入("#Y/请先选择要兑换的商品。")
		end
	elseif self.资源组[2]:事件判断() then
	    self:打开()
	    return
	end








	--print(x-self.x,y-self.y)
end

function 兑换商店:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 兑换商店:初始移动(x,y)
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

function 兑换商店:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 兑换商店
