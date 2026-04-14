--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-03 13:12:00
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 摊位购买类 = class()

local tp,zts,zts1
local insert = table.insert
local qtx = 引擎.取大话头像
local mousea = 引擎.鼠标弹起
local mouses = 引擎.鼠标按住
local ceil = math.ceil
local ys = 0


function 摊位购买类:初始化(根)
    self.ID = 37
	self.x = 155
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "摊位购买类"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
	self.bb={}
end



function 摊位购买类:刷新(名称,角色名称,id,物品数据,bb数据)
	self.bb选中=0
	self.物品选中=0
	self.购买数量=1
	self.bb格子=nil
	self.格子:置物品()
	for i=1,96 do
		if self.物品[i]~=nil then
			self.物品[i]:置物品()
		end
	end
	local o = 0
	for q=1,96 do
		if 物品数据[q]~=nil then
			o=o+1
			self.物品[o]:置物品(物品数据[q])
			self.物品[o].价格=物品数据[q].价格
			self.物品[o].编号=q
		end
	end
	self.bb={}
	for i=1,20 do
		if bb数据[i]~=nil then
		local zy = qtx(bb数据[i].模型)
		self.bb[#self.bb+1]=bb数据[i]
		self.bb[#self.bb].编号=i
		self.bb[#self.bb].头像=tp._按钮(tp.资源:载入(zy[5],"网易WDF动画",zy[1]),0,0,1,true,true)
		self.bb[#self.bb].头像:绑定窗口_(self.ID)
		end
	end
end

function 摊位购买类:打开(名称,角色名称,id,物品数据,bb数据,模型)
	if self.可视 then
	    self.bb选中=0
	    self.物品选中=0
		self.可视 = false
		self.选中背景 = nil
		self.资源组 = nil
		窗口音效(self.可视)
		--self.物品 = nil
		return
	else
		self.道具栏状态=1
		self.开始=1
		self.bb开始=1
		self.购买数量=1
		self.bb={}
		insert(tp.窗口_,self)
		self:加载数据(模型)
		self.操作类型="道具"
		self.bb选中=0
	    self.物品选中=0
	    self.商品单价=0
	    self.商品数量=0
	    self:刷新(名称,角色名称,id,物品数据,bb数据)
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	    self.摊位名称=名称
	end
end

function 摊位购买类:加载数据(模型)
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	local zy = qtx(模型)
	self.资源组 = {
		[1] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000378),
		[2] = 自适应.创建(6,1,46,46,3,9),
		[3] = 资源:载入(zy[5],"网易WDF动画",zy[1]),
		[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"购买"),
		[6] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"关注"),
		[7] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"切换模式"),
		[8] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"举报"),
		[9]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
		[10]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下返
		[11]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000363),0,0,3,true,true),--缩进
		[12]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000364),0,0,3,true,true),--展开
		[13] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
		[14] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
		[15] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
		[16] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	}
	self.资源组[5]:置偏移(3,-3)

	for k=4,16 do
	self.资源组[k]:绑定窗口_(self.ID)
	end


	self.物品={}
	self.格子= tp._物品格子.创建(0,0,1,"摆摊_物品")
	for i=1,96 do
		self.物品[i] = tp._物品格子.创建(0,0,i,"摆摊_物品")
	end
end

function 摊位购买类:更新(dt) end





function 摊位购买类:显示(dt,x,y)
	self.焦点=false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+22,self.y+31)
	self.资源组[3]:显示(self.x+25,self.y+34)
	self.资源组[4]:显示(self.x+371,self.y-1)--关闭
	self.资源组[5]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[12]:更新(x,y)

	self.资源组[5]:显示(self.x+304,self.y+434,nil,3)
	self.资源组[9]:显示(self.x+366,self.y+349)--366-349 386
	self.资源组[10]:显示(self.x+366,self.y+386)
	self.资源组[12]:显示(self.x+380,self.y+209)
	self.资源组[13]:更新(x,y,self.道具栏状态~=1)
	self.资源组[14]:更新(x,y,self.道具栏状态~=2)
	self.资源组[15]:更新(x,y,self.道具栏状态~=3)
	self.资源组[16]:更新(x,y,self.道具栏状态~=4)
	self.资源组[13]:显示(self.x+331,self.y+117,nil,nil,nil,self.道具栏状态==1,2)
	self.资源组[14]:显示(self.x+331,self.y+117+35,nil,nil,nil,self.道具栏状态==2,2)
	self.资源组[15]:显示(self.x+331,self.y+117+70,nil,nil,nil,self.道具栏状态==3,2)
	self.资源组[16]:显示(self.x+331,self.y+117+105,nil,nil,nil,self.道具栏状态==4,2)
	local o = self.开始-1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51+self.x-28,h * 51+self.y+66)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
					self.焦点 = true
					if mousea(0) then
						ys=0
						if self.物品选中~=o then
							self.操作类型="道具"
							self.bb格子=nil
							self.bb选中=0
							self.物品选中=o
							if self.物品[o].物品.数量~=nil then
							    self.购买数量=1
							else
								self.购买数量=1
							end
							self.格子:置物品(self.物品[o].物品)
						elseif self.物品选中==o  then
							if self.物品[o].物品.数量~=nil then
								if self.购买数量<self.物品[o].物品.数量 then
								    self.购买数量=self.购买数量+1
								end
							end
						end
					elseif mousea(1) then
						ys=0
						if self.物品选中==o then
							if self.购买数量>1 then
							    self.购买数量=self.购买数量-1
							end
						end
					end
					if mouses(1) then
						if self.物品选中==o then
							ys=ys+1
							if ys>30 and self.购买数量>1 then
							    self.购买数量=self.购买数量-1
							end
						end
					elseif mouses(0) then
						if self.物品选中==o then
							ys=ys+1
							if ys>30 then
								if self.物品[o].物品.数量~=nil and self.购买数量<self.物品[o].物品.数量 then
									self.购买数量=self.购买数量+1
									--ys=0
								end

							end
						end
					end
				end
			end
		end
	end

	local oo = self.bb开始-1
	local bb预览 = 0
	for i=1,6 do
		oo=oo+1
		if self.bb[oo]~=nil then
			self.bb[oo].头像:更新(x,y)
			self.资源组[2]:显示(self.x+i*57-31+3,self.y+354)
			self.bb[oo].头像:显示(self.x+i*57-25+3,self.y+359)
			if self.bb[oo].头像:是否选中(x,y) then
			    bb预览=oo
			end

			if self.bb[oo].头像:事件判断() then
				local zy=qtx(self.bb[oo].模型)
				self.操作类型="召唤兽"
				self.购买数量=1
				self.物品选中=0
				self.格子:置物品()
				self.bb格子=tp.资源:载入(zy[5],"网易WDF动画",zy[1])
				self.bb选中=oo
			end
		end
	end
	if self.bb选中~=0 then
	    zts:显示(self.x+28,self.y+472,"1")
		银两显示(zts,self.bb[self.bb选中].价格,self.x+134,self.y+417)
		银两显示(zts,self.bb[self.bb选中].价格,self.x+134,self.y+443)
	end
	if self.物品选中~=0 then
		if self.格子.物品~=nil  then
		   zts:显示(self.x+28,self.y+472,self.购买数量)
			银两显示(zts,self.格子.物品.价格,self.x+134,self.y+417)
			银两显示(zts,self.格子.物品.价格*self.购买数量,self.x+134,self.y+443)
		else
			zts:显示(self.x+28,self.y+472,self.购买数量)
			银两显示(zts,self.格子.物品.价格,self.x+134,self.y+417)
			银两显示(zts,self.格子.物品.价格,self.x+134,self.y+443)
		end
	end
	self.格子:置坐标(self.x+25,self.y+412)
	self.格子:显示(dt,x,y,self.鼠标,1,nil,nil,1)
	if self.bb格子~=nil then
		self.资源组[2]:显示(self.x+29,self.y+415)
	   self.bb格子:显示(self.x+35,self.y+420)
	end

	银两显示(zts,tp.金钱,self.x+134,self.y+469)
	zts:显示(self.x+75,self.y+49,self.摊位名称)

	if bb预览~=0 then
		tp.召唤兽提示:显示(dt,x,y,self.bb[bb预览])
	end












	if self.资源组[5]:事件判断() then
		if self.操作类型=="召唤兽" then
			if self.bb选中==0 then
				tp.提示:写入("#Y/请先选择要购买的召唤兽。")
				return
			end
		elseif self.操作类型=="道具" then
			if self.物品选中==0 then
				tp.提示:写入("#Y/请先选择要购买的物品。")
				return
			end
		end
		if self.操作类型=="召唤兽" then
			发送数据(3726,{bb=self.bb[self.bb选中].编号})
		else
			发送数据(3726,{道具=self.物品[self.物品选中].编号,数量=self.购买数量})
		end
	elseif self.资源组[13]:事件判断() then
		self.道具栏状态=1
		self.开始=1
	elseif self.资源组[14]:事件判断() then
		self.道具栏状态=2
		self.开始=25
	elseif self.资源组[15]:事件判断() then
		self.道具栏状态=3
		self.开始=49
	elseif self.资源组[16]:事件判断() then
		self.道具栏状态=4
		self.开始=73
	elseif self.资源组[9]:事件判断() then
		if self.bb开始>1 then
			self.bb开始=self.bb开始-6
			if self.bb开始<1 then
				self.bb开始=1
			end
		end
	elseif self.资源组[10]:事件判断() then
		if self.bb开始<ceil(#self.bb/6)*6-5 then
		    self.bb开始=self.bb开始+6
		end
	elseif self.资源组[4]:事件判断() then
		self:打开()
		return
	end
end

function 摊位购买类:检查点(x,y)
	if self.可视 and self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	else
		return false
	end
end

function 摊位购买类:初始移动(x,y)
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

function 摊位购买类:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 摊位购买类
