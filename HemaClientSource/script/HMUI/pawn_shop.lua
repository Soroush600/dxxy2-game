-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-04-13 21:43:05
local 当铺 = class()
local insert = table.insert
local tp
local mousea = 引擎.鼠标弹起
function 当铺:初始化(根)
	self.ID = 41
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "当铺"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.开始=1
	tp = 根
	zts = tp.字体表.描边字体
	字体1=tp.字体表.普通字体14号
end

function 当铺:打开(总数)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.仓库状态=1
		self.道具状态=1
		self.仓库数量=总数
		insert(tp.窗口_,self)
		self:加载数据()
		self:刷新包裹道具(1)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 当铺:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000001),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
	[4] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[5] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4

	[8] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[9] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[10] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[11] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[12] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[13]= 按钮(自适应.创建(12,4,40,26,1,3),0,0,3,true,true,"整理"),
	[14]= 按钮(自适应.创建(12,4,40,26,1,3),0,0,3,true,true,"整理"),
	}
	for k=2,14 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[13]:置偏移(-6,-3)
	self.资源组[14]:置偏移(-6,-3)
	 local 格子 = tp._物品格子
	 self.物品 = {}
	 for i=1,120 do
	 self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	 end
	 self.仓库物品={}
	 for i=1,24 do
	 self.仓库物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	 end
end


function 当铺:刷新仓库道具(item,页)
	if 页==nil then
	   页=1
	end
	self.仓库状态=页
	for i=1,24 do
	 	--if item[i]~=nil then
	 	    self.仓库物品[i]:置物品(item[i])
	 	--end
	end
end
function 当铺:同步包裹道具()
	for i=1,120 do
	 	if tp.道具列表[i]~=nil then
	 	    self.物品[i]:置物品(tp.道具列表[i])
	 	end
	end
end
function 当铺:刷新包裹道具(页)
	if 页==nil then
	   页=1
	end
	self.道具状态=页
	for i=1,120 do
	 	if tp.道具列表[i]~=nil then
	 	    self.物品[i]:置物品(tp.道具列表[i])
	 	end
	end
end

function 当铺:存入事件(道具)
	--self.仓库物品[道具]:置物品(tp.道具列表[内容.道具])
	self.物品[道具]:置物品()
	tp.道具列表[道具]=nil
end
function 当铺:取出事件(道具)
	self.仓库物品[道具]:置物品()
end

function 当铺:显示(dt,x,y)
	--print(self.x,self.y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y,self.仓库状态~=1)
	self.资源组[13]:更新(x,y)
	self.资源组[13]:显示(self.x+345,self.y+210,nil,3)
	self.资源组[14]:更新(x,y)
	self.资源组[14]:显示(self.x+345,self.y+420,nil,3)
	self.资源组[2]:显示(self.x+371,self.y-1)
	self.资源组[3]:显示(self.x+346,self.y+35,nil,nil,nil,self.仓库状态 ==1,2)
	if self.仓库数量==2 then
		self.资源组[4]:更新(x,y,self.仓库状态~=2)
		self.资源组[4]:显示(self.x+346,self.y+70,nil,nil,nil,self.仓库状态 ==2,2)
	elseif self.仓库数量==3 then
		self.资源组[4]:更新(x,y,self.仓库状态~=2)
		self.资源组[5]:更新(x,y,self.仓库状态~=3)
		self.资源组[4]:显示(self.x+346,self.y+70,nil,nil,nil,self.仓库状态 ==2,2)
		self.资源组[5]:显示(self.x+346,self.y+105,nil,nil,nil,self.仓库状态 ==3,2)
	elseif self.仓库数量==4 then
		self.资源组[4]:更新(x,y,self.仓库状态~=2)
		self.资源组[5]:更新(x,y,self.仓库状态~=3)
		self.资源组[6]:更新(x,y,self.仓库状态~=4)
		self.资源组[4]:显示(self.x+346,self.y+70,nil,nil,nil,self.仓库状态 ==2,2)
		self.资源组[5]:显示(self.x+346,self.y+105,nil,nil,nil,self.仓库状态 ==3,2)
		self.资源组[6]:显示(self.x+346,self.y+140,nil,nil,nil,self.仓库状态 ==4,2)
	elseif self.仓库数量==5 then
		self.资源组[4]:更新(x,y,self.仓库状态~=2)
		self.资源组[5]:更新(x,y,self.仓库状态~=3)
		self.资源组[6]:更新(x,y,self.仓库状态~=4)
		self.资源组[7]:更新(x,y,self.仓库状态~=5)
		self.资源组[4]:显示(self.x+346,self.y+70,nil,nil,nil,self.仓库状态 ==2,2)
		self.资源组[5]:显示(self.x+346,self.y+105,nil,nil,nil,self.仓库状态 ==3,2)
		self.资源组[6]:显示(self.x+346,self.y+140,nil,nil,nil,self.仓库状态 ==4,2)
		self.资源组[7]:显示(self.x+346,self.y+175,nil,nil,nil,self.仓库状态 ==5,2)
	end


	self.资源组[8]:更新(x,y,self.道具状态~=1)
	self.资源组[8]:显示(self.x+347,self.y+246,nil,nil,nil,self.道具状态 ==1,2)
	zts = zts or tp.字体表.描边字体
	zts:显示(self.x+86,self.y+126,"当前仓库页："..tostring(self.仓库状态 or 1))
	if tp.队伍[1].转生==1 then
		self.资源组[9]:更新(x,y,self.道具状态~=2)
		self.资源组[9]:显示(self.x+347,self.y+281,nil,nil,nil,self.道具状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[9]:更新(x,y,self.道具状态~=2)
		self.资源组[10]:更新(x,y,self.道具状态~=3)
		self.资源组[9]:显示(self.x+347,self.y+281,nil,nil,nil,self.道具状态 ==2,2)
		self.资源组[10]:显示(self.x+347,self.y+316,nil,nil,nil,self.道具状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[9]:更新(x,y,self.道具状态~=2)
		self.资源组[10]:更新(x,y,self.道具状态~=3)
		self.资源组[11]:更新(x,y,self.道具状态~=4)
		self.资源组[12]:更新(x,y,self.道具状态~=5)
		self.资源组[9]:显示(self.x+347,self.y+281,nil,nil,nil,self.道具状态 ==2,2)
		self.资源组[10]:显示(self.x+347,self.y+316,nil,nil,nil,self.道具状态 ==3,2)
		self.资源组[11]:显示(self.x+347,self.y+351,nil,nil,nil,self.道具状态 ==4,2)
		self.资源组[12]:显示(self.x+347,self.y+386,nil,nil,nil,self.道具状态 ==5,2)
	end

	local o = self.开始-1

	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51+self.x-12,h * 51+self.y+195)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].物品~=nil then
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					if self.物品[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[o].物品)
					end
					self.焦点 = true
					if mousea(1) then
						发送数据(3730,{物品=o,页数=self.仓库状态})
					end
				end
			end
		end
	end

	local oo = 0

	for h=1,4 do
		for l=1,6 do
			oo = oo + 1
			self.仓库物品[oo]:置坐标(l * 51+self.x-13,h * 51+self.y-16)
			self.仓库物品[oo]:显示(dt,x,y,self.鼠标)
			if self.仓库物品[oo].焦点 and not tp.消息栏焦点 then
				if self.仓库物品[oo].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.仓库物品[oo].物品)
				end
				self.焦点 = true
				if mousea(1) then
					发送数据(3731,{物品=oo,页数=self.仓库状态})
				end
			end
		end
	end




if self.资源组[2]:事件判断() then
	self:打开()
    return
elseif self.资源组[3]:事件判断() then
	发送数据(3729,{页数=1})

elseif self.资源组[4]:事件判断() then
	发送数据(3729,{页数=2})

elseif self.资源组[5]:事件判断() then
	发送数据(3729,{页数=3})

elseif self.资源组[6]:事件判断() then
	发送数据(3729,{页数=4})

elseif self.资源组[7]:事件判断() then
	发送数据(3729,{页数=5})


elseif self.资源组[8]:事件判断() then
	self.道具状态=1
	self.开始=1
elseif self.资源组[9]:事件判断() then
	self.道具状态=2
	self.开始=25
elseif self.资源组[10]:事件判断() then
	self.道具状态=3
	self.开始=49
elseif self.资源组[11]:事件判断() then
	self.道具状态=4
	self.开始=73
elseif self.资源组[12]:事件判断() then
	self.道具状态=5
	self.开始=97
elseif self.资源组[13]:事件判断() then
	发送数据(3791.1,{页数=self.仓库状态,总数=self.仓库数量})
elseif self.资源组[14]:事件判断() then
	发送数据(3714)
end






	--print(self.x,self.y)

end

function 当铺:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 当铺:初始移动(x,y)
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

function 当铺:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 当铺
