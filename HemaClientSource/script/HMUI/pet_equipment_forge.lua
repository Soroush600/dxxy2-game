-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 宝宝装备打造 = class()
local insert = table.insert
local tp
local zt,zts
function 宝宝装备打造:初始化(根)
	self.ID = 65
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "宝宝装备打造"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体_
	zts=tp.字体表.普通字体
	self.状态=1
	self.选择开关=false
	self.物品开始=1
	self.类型选中=0
	self.分解数量=0
end

function 宝宝装备打造:打开()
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
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 宝宝装备打造:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('item.wdf',"网易WDF动画",0x00003781),--底图
	[2]=资源:载入('item.wdf',"网易WDF动画",0x00003782),--底图
	[3]=资源:载入('item.wdf',"网易WDF动画",0x00003787),--毓秀石
	[4]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00001738),0,0,1,true,true),
	[5]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00003362),0,0,1,true,true),
	[6]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00003380),0,0,1,true,true),
	[7]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00003400),0,0,1,true,true),
	[8]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00003372),0,0,1,true,true),
	[9]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00003390),0,0,1,true,true),
	[10]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00003406),0,0,1,true,true),
	[11]=按钮(资源:载入('item.wdf',"网易WDF动画",0x00000112),0,0,1,true,true),
	[12] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[13] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000007),0,0,3,true,true),--缩进
	[14] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000006),0,0,3,true,true),--展开
	[15]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"打造"),
	[16]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"分解"),
	[17] = 按钮(自适应.创建(13,4,61,16,1,3),0,0,3,true,true,"选择部位"),
	[18] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--打造
	[19] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--分解


	}





	for k=4,19 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,96 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self.格子 = {}
	for n=1,1 do
	self.格子[n] = 格子.创建(0,0,n,"道具行囊_物品")
	end
	self:刷新包裹道具()
end
function 宝宝装备打造:刷新包裹道具()
	self.格子[1]:置物品()
	for i=1,96 do
		self.物品[i]:置物品()
	 	if tp.道具列表[i]~=nil then
	 	    self.物品[i]:置物品(tp.道具列表[i])
	 	end
	end
end
function 宝宝装备打造:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[12]:更新(x,y)
	self.资源组[13]:更新(x,y)
	self.资源组[14]:更新(x,y)
	self.资源组[18]:更新(x,y,self.状态 ~=1)
	self.资源组[19]:更新(x,y,self.状态 ~=2)
	self.资源组[12]:显示(self.x+331,self.y-1)
	self.资源组[13]:显示(self.x+294,self.y+393)
	self.资源组[14]:显示(self.x+315,self.y+393)
	self.资源组[18]:显示(self.x+87,self.y+63,nil,nil,nil,self.状态 ==1,2)
	self.资源组[19]:显示(self.x+188,self.y+63,nil,nil,nil,self.状态 ==2,2)
	银两显示(zts,tp.金钱,self.x+156,self.y+211)
	if self.状态==1 then
		self.资源组[17]:更新(x,y)
		if self.选择开关==false then
		    self.资源组[15]:更新(x,y)
		end
		self.资源组[15]:显示(self.x+157,self.y+238,nil,3)
		self.资源组[17]:显示(self.x+212,self.y+153,nil,4)
		银两显示(zts,5000000,self.x+156,self.y+188)
		self.资源组[3]:显示(self.x+100,self.y+100)
		zt:置颜色(红色)
		zt:显示(self.x+117,self.y+156,"30")
		zt:置颜色(白色)
		if self.类型选中~=0 then
		    self.资源组[self.类型选中+3]:显示(self.x+215,self.y+96)
		end

		if self.选择开关==true then
			self.资源组[2]:显示(self.x+125,self.y+171)
			self.资源组[4]:更新(x,y)
			self.资源组[5]:更新(x,y)
			self.资源组[6]:更新(x,y)
			self.资源组[7]:更新(x,y)
			self.资源组[8]:更新(x,y)
			self.资源组[9]:更新(x,y)
			self.资源组[10]:更新(x,y)
			self.资源组[4]:显示(self.x+137,self.y+185)
			self.资源组[5]:显示(self.x+137+50,self.y+185)
			self.资源组[6]:显示(self.x+137+100,self.y+185)
			self.资源组[7]:显示(self.x+137+150,self.y+185)
			self.资源组[8]:显示(self.x+137,self.y+185+50)
			self.资源组[9]:显示(self.x+137+50,self.y+185+50)
			self.资源组[10]:显示(self.x+137+100,self.y+185+50)
			if self.资源组[4]:事件判断() then
				self.类型选中=1
				self.选择开关=false
			elseif self.资源组[5]:事件判断() then
				self.类型选中=2
				self.选择开关=false
			elseif self.资源组[6]:事件判断() then
				self.类型选中=3
				self.选择开关=false
			elseif self.资源组[7]:事件判断() then
				self.类型选中=4
				self.选择开关=false
			elseif self.资源组[8]:事件判断() then
				self.类型选中=5
				self.选择开关=false
			elseif self.资源组[9]:事件判断() then
				self.类型选中=6
				self.选择开关=false
			elseif self.资源组[10]:事件判断() then
				self.类型选中=7
				self.选择开关=false

			end
		end

		if self.资源组[17]:事件判断() then
			if self.选择开关==false then
		       self.选择开关=true
			else
		   		self.选择开关=false
			end
		elseif self.资源组[15]:事件判断() then
			if self.类型选中==0 then
				tp.提示:写入("#Y/请先选择要打造的宝宝装备类型。")
			else
		    	发送数据(4525,{类型=self.类型选中})
			end
		end
	elseif self.状态==2 then
		银两显示(zts,0,self.x+156,self.y+188)
		self.资源组[3]:显示(self.x+100,self.y+100)
		self.资源组[16]:更新(x,y)
		self.资源组[16]:显示(self.x+157,self.y+238,nil,3)
		zt:置颜色(红色)
		zt:显示(self.x+117,self.y+156,self.分解数量)
		zt:置颜色(白色)
		self.格子[1]:置坐标(self.x+214,self.y+96)
		self.格子[1]:显示(dt,x,y,self.鼠标)
		if self.格子[1].物品~=nil then
			if self.格子[1].焦点 and not tp.消息栏焦点 then
				if self.格子[1].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.格子[1].物品)
					if 引擎.鼠标弹起(右键) then
						self:取消格子(1)
					end
				end
				self.焦点 = true
			end
		end
		if self.资源组[16]:事件判断() then
			if self.格子[1].物品~=nil then
			    发送数据(4526,{格子=self.格子[1].物品.记录编号})
			else
				tp.提示:写入("#Y/请先放入要打造的宝宝装备材料。")
			end

		end


	end
	local o = self.物品开始-1
	for h=1,2 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51+self.x+25-51,h * 51+self.y+287-51)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].物品~=nil then
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					if self.物品[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[o].物品)
					end
					if 引擎.鼠标弹起(右键) then
						if self.状态==2 and self.物品[o].物品.总类==12 then
							self:设置格子(o,1)
						end
					end
					self.焦点 = true
				end
			end
		end
	end
	if self.资源组[13]:事件判断() then
		if self.物品开始>1 then
		  self.物品开始=self.物品开始-12
		end
	elseif self.资源组[14]:事件判断() then
		if self.物品开始<96-12 then
		  self.物品开始=self.物品开始+12
		end
	elseif self.资源组[18]:事件判断() then
		self.状态 =1
	elseif self.资源组[19]:事件判断() then
		self.状态 =2
	elseif self.资源组[12]:事件判断() then
		self:打开()
	end
	--print(self.x,self.y)
end
function 宝宝装备打造:设置格子(物品编号,格子)
	if 格子==1 then
		if self.格子[格子].物品==nil then
		    self.格子[格子]:置物品(tp.道具列表[物品编号])
			self.格子[格子].物品.记录编号=物品编号
			self.物品[物品编号]:置物品()
		else
			self.物品[self.格子[格子].物品.记录编号]:置物品(tp.道具列表[self.格子[格子].物品.记录编号])
			self.格子[格子]:置物品(tp.道具列表[物品编号])
			self.格子[格子].物品.记录编号=物品编号
			self.物品[物品编号]:置物品()
		end
	end
	local bb = {2,5,30}
	self.分解数量=bb[self.格子[格子].物品.等级]

end
function 宝宝装备打造:取消格子(格子)
	if 格子==1 then
		if self.格子[格子].物品==nil then
			self.格子[格子]:置物品()
		else
			self.物品[self.格子[1].物品.记录编号]:置物品(tp.道具列表[self.格子[格子].物品.记录编号])
			self.格子[格子]:置物品()
		end
	end
	self.分解数量=0
end


function 宝宝装备打造:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 宝宝装备打造:初始移动(x,y)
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

function 宝宝装备打造:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 宝宝装备打造
