-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-08 13:11:01
local 宝宝装备重铸 = class()
local insert = table.insert
local tp
local mousea = 引擎.鼠标弹起
function 宝宝装备重铸:初始化(根)
	self.ID = 66
	self.x = 277
	self.y = 130
	self.xx = 0
	self.yy = 0
	self.注释 = "宝宝装备重铸"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.道具状态=1
	self.开始=1
	self.选中物品=0
	tp = 根
end

function 宝宝装备重铸:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)

		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.物品=nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 宝宝装备重铸:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000179),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"重铸"),
	[4] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
	[5] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	}
	for k=2,7 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,96 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self:刷新包裹道具()
end
function 宝宝装备重铸:刷新包裹道具()
	local p = 0
	for i=1,96 do
		self.物品[i]:置物品()
	 	if tp.道具列表[i]~=nil and tp.道具列表[i].总类==12 then
	 		p=p+1
	 	    self.物品[p]:置物品(tp.道具列表[i])
	 	    self.物品[p].物品.真实编号=i
	 	end
	end
end
function 宝宝装备重铸:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[2]:显示(self.x+331,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+143,self.y+271,nil,3)
	self.资源组[4]:更新(x,y,self.道具状态~=1)
	self.资源组[4]:显示(self.x+328,self.y+46,nil,nil,nil,self.道具状态 ==1,2)
	if tp.队伍[1].转生==1 then
		self.资源组[5]:更新(x,y,self.道具状态~=2)
		self.资源组[5]:显示(self.x+328,self.y+46+35,nil,nil,nil,self.道具状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[5]:更新(x,y,self.道具状态~=2)
		self.资源组[6]:更新(x,y,self.道具状态~=3)
		self.资源组[5]:显示(self.x+328,self.y+46+35,nil,nil,nil,self.道具状态 ==2,2)
		self.资源组[6]:显示(self.x+328,self.y+46+35*2,nil,nil,nil,self.道具状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[5]:更新(x,y,self.道具状态~=2)
		self.资源组[6]:更新(x,y,self.道具状态~=3)
		self.资源组[7]:更新(x,y,self.道具状态~=4)
		self.资源组[5]:显示(self.x+328,self.y+46+35,nil,nil,nil,self.道具状态 ==2,2)
		self.资源组[6]:显示(self.x+328,self.y+46+35*2,nil,nil,nil,self.道具状态 ==3,2)
		self.资源组[7]:显示(self.x+328,self.y+46+35*3,nil,nil,nil,self.道具状态 ==4,2)
	end

	local o = self.开始-1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51+self.x+21-51,h * 51+self.y-51+46)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].物品~=nil then
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					if self.物品[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[o].物品)
					end
					self.焦点 = true
					if mousea(0) then
						if self.物品[o].物品.总类==12 then
							if self.选中物品==0 then
								self.选中物品=o
							    self.物品[self.选中物品].确定=true
							elseif self.选中物品==o then
							    self.物品[self.选中物品].确定=false
							    self.选中物品=0
							else
							    self.物品[self.选中物品].确定=false
							    self.选中物品=o
							    self.物品[self.选中物品].确定=true
							end
						end

					end
				end
			end
		end
	end
	if not self.焦点 then
		if self.选中物品~=0 and self.物品[self.选中物品].物品~=nil and self:检查点(x,y)then
		    tp.提示:道具行囊(x,y,self.物品[self.选中物品].物品)
		end
	end
	if 	self.资源组[3]:事件判断(x,y) then
		if self.选中物品~=0 then
			if self.物品[self.选中物品].物品~=nil and self.物品[self.选中物品].物品.总类==12 then
				if #self.物品[self.选中物品].物品.基础属性<=2 then
					local 事件 = function()
						发送数据(4527,{格子=self.物品[self.选中物品].物品.真实编号})
						return
					end
					tp.窗口.文本栏:载入("该属性较好，你确定继续重铸吗？",nil,true,事件)
				else
					发送数据(4527,{格子=self.物品[self.选中物品].物品.真实编号})
				end
			else
				tp.提示:写入("#Y/请先选择可重铸的宝宝装备。")
			end
		else
			tp.提示:写入("#Y/请先选择要重铸的装备。")
		end
	elseif 	self.资源组[2]:事件判断(x,y) then
	    self:打开()
	end
--	print(x-self.x,y-self.y)
end

function 宝宝装备重铸:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 宝宝装备重铸:初始移动(x,y)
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

function 宝宝装备重铸:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 宝宝装备重铸
