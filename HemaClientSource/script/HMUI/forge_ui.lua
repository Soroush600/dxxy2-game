-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 打造界面 = class()
local insert = table.insert
local mousea = 引擎.鼠标弹起
local zts
local zts2
local tp
function 打造界面:初始化(根)
	self.ID = 30
	self.x = 224
	self.y = 100
	self.xx = 0
	self.yy = 0
	self.注释 = "打造界面"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.金钱消耗=0
	self.道具栏状态=1
	self.操作状态="神兵升级"
	self.开始=1
	self.保留属性 = true
	tp = 根
	zts = tp.字体表.普通字体_
	zts2=tp.字体表.大话字体3
end

function 打造界面:打开(事件)
	if self.可视 then
		self.窗口时间 = 0
		self.道具栏状态 =1
		self.开始=1
		self.金钱消耗=0
		窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.操作状态=事件
		for q=1,96 do
			self.物品[q]:置物品(tp.道具列表[q])
		end
		self.道具栏状态 =1
		self.开始=1
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    窗口音效(true)
	    self.可视 = true
	end
end

function 打造界面:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000341),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"打造"),
	[4] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[5] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[8] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"修复"),
	--[4]=
	}

	self.资源组[3]:置偏移(3,-3)
	self.资源组[8]:置偏移(3,-3)
	local 格子 = tp._物品格子
	self.物品 = {}
	self.格子 = {}
	for n=1,2 do
	self.格子[n] = 格子.创建(0,0,n,"道具行囊_物品")
	end
	for i=1,96 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end

end

function 打造界面:刷新道具资源(限制)
	for q=1,96 do
		if self.格子[1]~=nil and self.格子[1].物品~=nil and self.格子[1].物品.记录编号==q then
		elseif self.格子[2]~=nil and self.格子[2].物品~=nil and self.格子[2].物品.记录编号==q then
		else
			self.物品[q]:置物品(tp.道具列表[q])
		end

	end
end



function 打造界面:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[4]:更新(x,y,self.道具栏状态 ~=1)
	self.资源组[5]:更新(x,y,self.道具栏状态 ~=2)
	self.资源组[6]:更新(x,y,self.道具栏状态 ~=3)
	self.资源组[7]:更新(x,y,self.道具栏状态 ~=4)
	self.资源组[8]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+330,self.y-1)
	self.资源组[3]:显示(self.x+249,self.y+108,nil,3)
	self.资源组[4]:显示(self.x+322,self.y+169,nil,nil,nil,self.道具栏状态 ==1,2)
	if tp.队伍[1].转生==1 then
	self.资源组[5]:显示(self.x+322,self.y+204,nil,nil,nil,self.道具栏状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
	self.资源组[5]:显示(self.x+322,self.y+204,nil,nil,nil,self.道具栏状态 ==2,2)
	self.资源组[6]:显示(self.x+322,self.y+239,nil,nil,nil,self.道具栏状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
	self.资源组[5]:显示(self.x+322,self.y+204,nil,nil,nil,self.道具栏状态 ==2,2)
	self.资源组[6]:显示(self.x+322,self.y+239,nil,nil,nil,self.道具栏状态 ==3,2)
	self.资源组[7]:显示(self.x+322,self.y+274,nil,nil,nil,self.道具栏状态 ==4,2)
	end
	self.资源组[8]:显示(self.x+249,self.y+138,nil,3)

	--zts2:置颜色(0xFFBBA54B):显示(self.x+156,self.y+8,self.操作状态)
	银两显示(zts,tp.金钱,self.x+110,self.y+143)
	银两显示(zts,self.金钱消耗,self.x+110,self.y+120)--消耗显示
	--print(self.x,self.y)
	if self.资源组[4]:事件判断() then
		self.道具栏状态 =1
		self.开始=1
	elseif self.资源组[5]:事件判断() then
		self.道具栏状态 =2
		self.开始=25
	elseif self.资源组[6]:事件判断() then
		self.道具栏状态 =3
		self.开始=49
	elseif self.资源组[7]:事件判断() then
		self.道具栏状态 =4
		self.开始=73
	elseif self.资源组[8]:事件判断() then--修复

	elseif self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
			if tp.金钱>=self.金钱消耗 then
			    if self.操作状态=="神兵升级" then
			    	发送数据(4507,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号})
			    end
			end
		end
	end
	-- zts:置颜色(0xFF666666)
	-- if self.格子[1].物品==nil then
	-- zts::显示(dt,x,y,self.鼠标)
	-- end
	-- if self.格子[2].物品==nil then
	--     --do
	-- end
	-- zts:置颜色(白色)








	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 41 + self.x+4,h * 51 + 119 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
				if mousea(1) then
					if self.操作状态=="神兵升级" then
						if self.物品[o].物品.总类 == 2 and self.物品[o].物品.神兵 ==true and self.物品[o].物品.阶数 <=3 and self.格子[1].物品~=nil then
					        self:设置格子(o,2)
					    elseif self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级==17 then
					        self:设置格子(o,1)

					    elseif self.物品[o].物品.名称=="千年寒铁" or self.物品[o].物品.名称=="天外飞石" or self.物品[o].物品.名称=="盘古精铁" or self.物品[o].物品.名称=="补天神石" or self.物品[o].物品.名称=="六魂之玉" then
					        self:设置格子(o,2)

					    end
					end
				end
			end
	 	end
	end

	for i=1,2 do
		self.格子[i]:置坐标(i * 85 + 90 + self.x-85,46 + self.y)
		self.格子[i]:显示(dt,x,y,self.鼠标,1)
		if self.格子[i].焦点 and not tp.消息栏焦点 then
			if self.格子[i].物品 ~= nil then
				tp.提示:道具行囊(x,y,self.格子[i].物品)
			end
			self.焦点 = true
		end
		if self.格子[i].焦点 and self.格子[i].物品 ~= nil  then
			if mousea(1) then
				self.物品[self.格子[i].物品.记录编号]:置物品(tp.道具列表[self.格子[i].物品.记录编号])
			    self.格子[i]:置物品()
			    self.金钱消耗=0
			end
		end
	end
end
function 打造界面:设置格子(物品编号,格子)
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
	elseif 格子==2 then
		if self.物品[物品编号].物品.总类==2  then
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
		else
			if self.格子[格子].物品==nil then
			    self.格子[格子]:置物品(tp.道具列表[物品编号])
				self.格子[格子].物品.记录编号=物品编号
				if self.物品[物品编号].物品.数量~=nil then
					self.物品[物品编号].物品.数量=self.物品[物品编号].物品.数量-1
					if self.物品[物品编号].物品.数量<=0 then
					    self.物品[物品编号]:置物品()
					end
				else
				    self.物品[物品编号]:置物品()
				end

			else
				self.物品[self.格子[格子].物品.记录编号]:置物品(tp.道具列表[self.格子[格子].物品.记录编号])
				self.格子[格子]:置物品(tp.道具列表[物品编号])
				self.格子[格子].物品.记录编号=物品编号
				if self.物品[物品编号].物品.数量~=nil then
					self.物品[物品编号].物品.数量=self.物品[物品编号].物品.数量-1
					if self.物品[物品编号].物品.数量<=0 then
					    self.物品[物品编号]:置物品()
					end
				else
				    self.物品[物品编号]:置物品()
				end
			end
		end

	end
	if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
	    if self.格子[2].物品.总类==2 then
	        self.金钱消耗=100000
	    else

				self.金钱消耗=1*2^(self.格子[1].物品.阶数-1)*100000
				--1^self.格子[1].物品.阶数*100000

	    end
	else
		self.金钱消耗=0
	end
end
function 打造界面:清空格子(物品编号,格子)
	self.格子[1]:置物品()
	self.格子[2]:置物品()
	self.金钱消耗=0
end

function 打造界面:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 打造界面:初始移动(x,y)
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

function 打造界面:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 打造界面