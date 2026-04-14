-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 宝石处理类 = class()
local insert = table.insert
local tp
local zts
function 宝石处理类:初始化(根)
	self.ID = 61
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "宝石处理类"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	self.状态=1
	self.选中宝石={}
	self.宝石坐标组={[1]={x=106,x2=185,y=87},[2]={x=64,x2=153,y=116},[3]={x=105,x2=185,y=91}}
	self.随机重铸=0
	self.指定类型=0
	zts=tp.字体表.普通字体
end

function 宝石处理类:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.选中宝石={}
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.状态=1
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 宝石处理类:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]	= 资源:载入('hmui.wdf',"网易WDF动画",0x00000148),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]	= 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"合成"),
	[4] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"重铸"),
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"鉴定"),
	[6] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"合成"),
	[7] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"重铸"),
	[8] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"鉴定"),
	[9] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"重选类型"),
	[10] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--随机
	[11] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--指定
	[12] = 资源:载入('item.wdf',"网易WDF动画",0x00003650),--底图		 [12] = 0x00003650,赤焰石
	[13] = 资源:载入('item.wdf',"网易WDF动画",0x00003771),--底图紫烟石		 [12] = 0x00003771,
	[14] = 资源:载入('item.wdf',"网易WDF动画",0x00003659),--底图孔雀石		 [12] = 0x00003659,
	[15] = 资源:载入('item.wdf',"网易WDF动画",0x00003665),--底图落星石		 [12] = 0x00003665,
	[16] = 资源:载入('item.wdf',"网易WDF动画",0x00003668),--底图沐阳石		 [12] = 0x00003668,
	[17] = 资源:载入('item.wdf',"网易WDF动画",0x00003653),--底图芙蓉石		 [12] = 0x00003653,
	[18] = 资源:载入('item.wdf',"网易WDF动画",0x00003662),--底图琉璃石		 [12] = 0x00003662,
	[19] = 资源:载入('item.wdf',"网易WDF动画",0x00003656),--底图寒山石		 [12] = 0x00003656,
	[20] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"一键升级"),--按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"一键合成"),
	[21] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"炼化"),
	[22] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"炼化"),
	}
	for k=2,11 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[20]:绑定窗口_(self.ID)
	self.资源组[21]:绑定窗口_(self.ID)
	self.资源组[22]:绑定窗口_(self.ID)
	self.资源组[3]:置偏移(2,1)
	self.资源组[4]:置偏移(2,1)
	self.资源组[5]:置偏移(2,1)
	self.资源组[21]:置偏移(2,1)
	self.资源组[20]:置偏移(3,-3)
	self.资源组[6]:置偏移(3,-3)
	self.资源组[22]:置偏移(3,-3)
	self.资源组[7]:置偏移(3,-3)
	self.资源组[8]:置偏移(3,-3)
	self.资源组[9]:置偏移(0,-1)
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,24 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self:刷新宝石()




end
function 宝石处理类:刷新宝石()
	if self.物品==nil then
	   return
	end
	for i=1,24 do
		self.物品[i]:置物品()
	end
	self.选中宝石={}
	local 数量 = 0
	for i=1,120 do
		if tp.道具列表[i]~=nil and tp.道具列表[i].总类==7 and 数量<24 then
			数量=数量+1
		    self.物品[数量]:置物品(tp.道具列表[i])
		    self.物品[数量].物品.记录编号=i
		end
	end
end

function 宝石处理类:切换状态()
	if self.状态==1 or self.状态==3 then
		self.资源组[1]	= tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000148)
	elseif self.状态==2 then
		self.资源组[1]	= tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000147)
	else
		self.资源组[1]	= tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000146)
	end
	self.选中宝石={}
end
function 宝石处理类:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	--self.资源组[5]:更新(x,y)
	self.资源组[21]:更新(x,y)

	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+331,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+27,self.y+32,nil,3,nil,self.状态 ==1,2)
	self.资源组[4]:显示(self.x+87,self.y+32,nil,3,nil,self.状态 ==2,2)
	self.资源组[21]:显示(self.x+147,self.y+32,nil,3,nil,self.状态 ==3,2)
	--self.资源组[5]:显示(self.x+207,self.y+32,nil,3,nil,self.状态 ==4,2)
	if self.资源组[3]:事件判断() then
		self.状态=1
		self:切换状态()
	elseif self.资源组[4]:事件判断() then
		self.状态=2
		self:切换状态()
	elseif self.资源组[21]:事件判断() then
		self.状态=3
		self:切换状态()
	-- elseif self.资源组[5]:事件判断() then
	-- 	self.状态=4
	-- 	self:切换状态()
	end
	local o = 0
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			if self.选中宝石[1]~=nil and self.选中宝石[1]==o then
				self.物品[o]:置坐标(self.x+self.宝石坐标组[self.状态].x,self.y+self.宝石坐标组[self.状态].y)--106-87--106-116--105-91
			elseif self.选中宝石[2]~=nil and self.选中宝石[2]==o then
			    self.物品[o]:置坐标(self.x+self.宝石坐标组[self.状态].x2,self.y+self.宝石坐标组[self.状态].y)
			else
				self.物品[o]:置坐标(l * 51 +self.x+24-51,h * 51+self.y+223-51)
			end
			self.物品[o]:显示(dt,x,y,self.鼠标,1)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
					if 引擎.鼠标弹起(左键) then
						if self.选中宝石[1]~=nil and self.选中宝石[1]==o then
						    self.选中宝石[1]=nil
						elseif self.选中宝石[2]~=nil and self.选中宝石[2]==o  then
							self.选中宝石[2]=nil
						elseif self.选中宝石[1]==nil then
							self.选中宝石[1]=o
						elseif self.选中宝石[2]==nil then
							self.选中宝石[2]=o
						end
					end
				end
			end
		end
	end
--148-174
	local 银子消耗 = 0
	if self.状态==1 then
		self.资源组[6]:更新(x,y)
		self.资源组[6]:显示(self.x+148,self.y+192,nil,3)
		self.资源组[20]:更新(x,y)
		self.资源组[20]:显示(self.x+30,self.y+192,nil,3)
		if self.选中宝石[1]~=nil  and self.物品[self.选中宝石[1]]~=nil and self.物品[self.选中宝石[1]].物品~=nil then
		    银子消耗=self.物品[self.选中宝石[1]].物品.等级*100000
		end


		银两显示(zts,tp.金钱,self.x+148,self.y+174)--154
		银两显示(zts,银子消耗,self.x+148,self.y+154)--154
		if self.资源组[6]:事件判断() then
		    if self.选中宝石[1]~=nil and  self.选中宝石[2]~=nil then
		       发送数据(3736,{格子1=self.物品[self.选中宝石[1]].物品.记录编号,格子2=self.物品[self.选中宝石[2]].物品.记录编号})
		    else
		       tp.提示:写入("#Y/请先选择两颗需要合成的宝石。")
		    end
		elseif self.资源组[20]:事件判断() then
			发送数据(3757)
		end
	elseif self.状态==2 then
		self.资源组[7]:更新(x,y)
		self.资源组[9]:更新(x,y)
		self.资源组[7]:显示(self.x+107,self.y+186,nil,3)
		self.资源组[9]:显示(self.x+230,self.y+173,nil,4)
		self.资源组[10]:更新(x,y,self.随机重铸 ~=0)
		self.资源组[11]:更新(x,y,self.指定类型 ==0)
		self.资源组[10]:显示(self.x+50,self.y+63,nil,nil,nil,self.随机重铸 ==0,2)--50-63 190
		self.资源组[11]:显示(self.x+190,self.y+63,nil,nil,nil,self.指定类型 ~=0,2)
		if self.资源组[11]:事件判断() then
		   self.指定类型=1
		   self.随机重铸=1
		elseif self.资源组[10]:事件判断()  then
		   self.指定类型=0
		   self.随机重铸=0
		elseif self.资源组[9]:事件判断()  then
			if self.随机重铸~=0 then
			   self.指定类型=self.指定类型+1
			   if self.指定类型>8 then
			      self.指定类型=1
			   end
			else
				self.随机重铸=1
				self.指定类型=1
			end
		elseif self.资源组[7]:事件判断()  then
		    if self.选中宝石[1]~=nil and  self.选中宝石[2]~=nil then
		       发送数据(3743,{格子1=self.物品[self.选中宝石[1]].物品.记录编号,格子2=self.物品[self.选中宝石[2]].物品.记录编号,指定=self.指定类型})
		    else
		       tp.提示:写入("#Y/请先选择两颗需要重铸的宝石。")
		    end


		end
		if self.指定类型~=0 then
		  self.资源组[self.指定类型+11]:显示(self.x+239,self.y+116)
		end

	elseif self.状态==3 then
		self.资源组[22]:更新(x,y)
		self.资源组[22]:显示(self.x+148,self.y+192,nil,3)
		if self.选中宝石[1]~=nil  and self.物品[self.选中宝石[1]]~=nil and self.物品[self.选中宝石[1]].物品~=nil then
		    银子消耗=self.物品[self.选中宝石[1]].物品.等级*100000
		end
		银两显示(zts,tp.金钱,self.x+148,self.y+174)
		银两显示(zts,银子消耗,self.x+148,self.y+154)--154
		if self.资源组[22]:事件判断() then
		    if self.选中宝石[1]~=nil and  self.选中宝石[2]~=nil then
		       发送数据(3744,{格子1=self.物品[self.选中宝石[1]].物品.记录编号,格子2=self.物品[self.选中宝石[2]].物品.记录编号})
		    else
		       tp.提示:写入("#Y/请先选择两颗需要洗炼的宝石。")
		    end
		end
	elseif self.状态==4 then
		self.资源组[8]:更新(x,y)
		self.资源组[8]:显示(self.x+146,self.y+186,nil,3)
	end

	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 宝石处理类:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 宝石处理类:初始移动(x,y)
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

function 宝石处理类:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 宝石处理类
