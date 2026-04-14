--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-03 13:12:00
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 摊位出售类 = class()
local tp,zts,zts1
local insert = table.insert
local qtx = 引擎.取大话头像
local mousea = 引擎.鼠标弹起
local mouses = 引擎.鼠标按住
local ceil = math.ceil

function 摊位出售类:初始化(根)
    self.ID = 36
	self.x = 155
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "摊位出售"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	--self.右键关闭=1

	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("摊位输入",0,0,100,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(12)
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(白色)
	self.输入框:置文字颜色(白色)
   	self.输入框1 = 总控件:创建输入("价格输入",0,0,100,14)
   	self.输入框1:置数字模式()
	self.输入框1:置可视(false,false)
	self.输入框1:置限制字数(11)
	self.输入框1:屏蔽快捷键(true)
	self.输入框1:置光标颜色(白色)
	self.输入框1:置文字颜色(-16777216)
	self.输入框2 = 总控件:创建输入("数量输入",0,0,50,14)
   	self.输入框2:置数字模式()
	self.输入框2:置可视(false,false)
	self.输入框2:置限制字数(9)
	self.输入框2:屏蔽快捷键(true)
	self.输入框2:置光标颜色(白色)
	self.输入框2:置文字颜色(白色)
end
function 摊位出售类:刷新道具资源()
	for q=1,120 do
		self.物品[q]:置物品(tp.道具列表[q])
	end
end
function 摊位出售类:刷新(名称,角色名称,id,物品数据,bb数据)
	self.上架物品=物品数据
	self.上架bb=bb数据
	self.物品={}
	self.bb选中=0
	self.物品选中=0
	self.格子:置物品()
	self.bb格子=nil
	for i=1,120 do
		self.物品[i] = tp._物品格子.创建(0,0,i,"给予_物品")
	end
	--发送数据(3699)
	for q=1,120 do
		self.物品[q]:置物品(tp.道具列表[q])
	end

	self.bb={}
	for i=1,#tp.队伍[1].宝宝列表 do
		local zy = qtx(tp.队伍[1].宝宝列表[i].模型)
		self.bb[i]=tp._按钮(tp.资源:载入(zy[5],"网易WDF动画",zy[1]),0,0,1,true,true)--,-tp.资源:载入(zy[5],"网易WDF动画",zy[1])
		self.bb[i]:绑定窗口_(self.ID)
		if self.上架bb[i]~=nil then
		   self.bb[i].卖=true
		end
	end
	if self.资源组~=nil then
		if self.操作类型=="道具" then
			if self.物品选中~=0 and self.上架物品[self.物品选中]~=nil then
			    self.资源组[7]:置文字("下架")
			else
			    self.资源组[7]:置文字("上架")
			end
		elseif self.操作类型=="召唤兽" then
			if self.bb选中~=0 and self.上架bb[self.bb选中]~=nil then
			    self.资源组[7]:置文字("下架")
			else
			    self.资源组[7]:置文字("上架")
			end
		end
	end

end

function 摊位出售类:打开(名称,角色名称,id,物品数据,bb数据)
	if self.可视 then
		self.可视 = false
		窗口音效(self.可视)
		self.输入框:置可视(false,false)
		self.输入框1:置可视(false,false)
		self.输入框2:置可视(false,false)
		self.选中背景=nil
		self.资源组=nil
		self.物品=nil
		return
	else
	   	self.开始=1
	   	self.bb开始=1
	   	self.道具栏状态=1
		insert(tp.窗口_,self)
		self:加载数据()
		self.上架物品=物品数据
		self.上架bb=bb数据
		local wp = tp._物品
		for q=1,120 do
			self.物品[q]:置物品(tp.道具列表[q])
            if self.上架物品[q]~=nil then
                self.物品[q].卖=true
            end
		end
		self.bb={}
		for i=1,#tp.队伍[1].宝宝列表 do
			local zy = qtx(tp.队伍[1].宝宝列表[i].模型)
			self.bb[i]=tp._按钮(tp.资源:载入(zy[5],"网易WDF动画",zy[1]),0,0,1,true,true)--,-tp.资源:载入(zy[5],"网易WDF动画",zy[1])
			self.bb[i]:绑定窗口_(self.ID)
			if self.上架bb[i]~=nil then
			   self.bb[i].卖=true
			end
		end
		self.操作类型="道具"
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	    self.输入框:置可视(true,true)
	    self.输入框:置文本(名称)
	    self.输入框1:置可视(true,true)
	    self.输入框1:置文本("")
	    self.bb选中=0
	    self.物品选中=0
	end
end
function 摊位出售类:加载数据()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	local zy = qtx(tp.队伍[1].模型)
	self.资源组 = {
		--[1] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000375),
		[1] = 资源:载入('mj.wdf',"网易WDF动画",0x00000069),
		[2] = 自适应.创建(6,1,46,46,3,9),
		[3] = 资源:载入(zy[5],"网易WDF动画",zy[1]),
		[4] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000373),
		[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[6]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"收摊"),
		[7]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"上架"),
		[8]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"更新"),
		[9]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"预览"),
		[10] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"更改"),
		-- [11] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"分  享"),
		-- [12] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"雇佣货郎"),
		-- [13] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"切换模式"),
		[14]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
		[15]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下返
		[16]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--无用
		[17]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000363),0,0,3,true,true),--缩进
		[18]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000364),0,0,3,true,true),--展开
		[19] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
		[20] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
		[21] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
		[22] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
		[23] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹5
	}
	self.资源组[6]:置偏移(3,-3)
	self.资源组[7]:置偏移(3,-3)
	self.资源组[8]:置偏移(3,-3)
	self.资源组[9]:置偏移(3,-3)
	self.资源组[10]:置偏移(-4,-2)
	--self.资源组[11]:置偏移(7,-2)
	--self.资源组[12]:置偏移(0,-2)
	--self.资源组[13]:置偏移(0,-2)
	for k=5,10 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	for k=14,23 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.物品={}
	self.格子= tp._物品格子.创建(0,0,1,"摆摊_物品")
	for i=1,120 do
		self.物品[i] = tp._物品格子.创建(0,0,i,"摆摊_物品")
	end
end
function 摊位出售类:更新(dt) end


function 摊位出售类:取是否选中(id)
	for n, v in pairs(self.上架bb) do
		if  id==n then return true end
	end
	return false
end

function 摊位出售类:显示(dt,x,y)

	self.焦点=false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+22,self.y+31)
	self.资源组[3]:显示(self.x+25,self.y+34)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	-- self.资源组[11]:更新(x,y)
	-- self.资源组[12]:更新(x,y)
	-- self.资源组[13]:更新(x,y)
	self.资源组[14]:更新(x,y)
	self.资源组[15]:更新(x,y)
	self.资源组[19]:更新(x,y,self.道具栏状态~=1)
	self.资源组[5]:显示(self.x+371,self.y-1)
	self.资源组[6]:显示(self.x+291,self.y+42,nil,3)
	self.资源组[7]:显示(self.x+304,self.y+410,nil,3)
	self.资源组[8]:显示(self.x+304,self.y+437,nil,3)
	self.资源组[9]:显示(self.x+304,self.y+464,nil,3)
	self.资源组[10]:显示(self.x+249,self.y+47,nil,4)--249-47  165-93--235-93--305
	-- self.资源组[11]:显示(self.x+165,self.y+93,nil,4)
	-- self.资源组[12]:显示(self.x+235,self.y+93,nil,4)
	-- self.资源组[13]:显示(self.x+305,self.y+93,nil,4)
	self.资源组[14]:显示(self.x+366,self.y+349)--366-349 386
	self.资源组[15]:显示(self.x+366,self.y+386)
	self.资源组[18]:显示(self.x+380,self.y+209)--展开收缩
	self.资源组[19]:显示(self.x+331,self.y+117,nil,nil,nil,self.道具栏状态==1,2)--331-117
	if tp.队伍[1].转生==1 then
		self.资源组[20]:更新(x,y,self.道具栏状态~=2)
		self.资源组[20]:显示(self.x+331,self.y+117+35,nil,nil,nil,self.道具栏状态==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[20]:更新(x,y,self.道具栏状态~=2)
		self.资源组[21]:更新(x,y,self.道具栏状态~=3)
		self.资源组[20]:显示(self.x+331,self.y+117+35,nil,nil,nil,self.道具栏状态==2,2)
		self.资源组[21]:显示(self.x+331,self.y+117+70,nil,nil,nil,self.道具栏状态==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[20]:更新(x,y,self.道具栏状态~=2)
		self.资源组[21]:更新(x,y,self.道具栏状态~=3)
		self.资源组[22]:更新(x,y,self.道具栏状态~=4)
		self.资源组[23]:更新(x,y,self.道具栏状态~=5)
		self.资源组[20]:显示(self.x+331,self.y+117+35,nil,nil,nil,self.道具栏状态==2,2)
		self.资源组[21]:显示(self.x+331,self.y+117+70,nil,nil,nil,self.道具栏状态==3,2)
		self.资源组[22]:显示(self.x+331,self.y+117+105,nil,nil,nil,self.道具栏状态==4,2)
		self.资源组[23]:显示(self.x+331,self.y+117+140,nil,nil,nil,self.道具栏状态==5,2)

	end


	local o = self.开始-1

	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51+self.x-28,h * 51+self.y+66)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.上架物品[o]~=nil  then
			    self.资源组[4]:显示(l * 51+self.x-28,h * 51+self.y+66)
			end
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
					self.焦点 = true
					if mousea(0) then
						if self.物品[o].物品.不可交易~=nil or self.物品[o].物品.新手装备==true then
							tp.提示:写入("#Y/该物品禁止交易")
						else
							if self.物品选中~=o then
								self.操作类型="道具"
								self.bb格子=nil
								self.bb选中=0
								self.物品选中=o
								self.格子:置物品(tp.道具列表[o])
								if self.上架物品[o]~=nil  then
									self.输入框1:置文本(self.上架物品[o])
									self.资源组[7]:置文字("下架")
								else
									--self.输入框1:置文本("")
									self.资源组[7]:置文字("上架")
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
			self.bb[oo]:更新(x,y)
			self.资源组[2]:显示(self.x+i*57-31+3,self.y+354)
			self.bb[oo]:显示(self.x+i*57-25+3,self.y+359)
			if self.上架bb[oo]~=nil  then
			    self.资源组[4]:显示(self.x+i*57-25+3-5,self.y+359-5)
			end
			if self.bb[oo]:是否选中(x,y) then
				bb预览=oo
			end
			if self.bb[oo]:事件判断() then
				if tp.队伍[1].宝宝列表[oo].参战信息==nil then
					local zy=qtx(tp.队伍[1].宝宝列表[oo].模型)
					self.操作类型="召唤兽"
					self.物品选中=0
					self.格子:置物品()
					self.bb格子=tp.资源:载入(zy[5],"网易WDF动画",zy[1])
					self.bb选中=oo
					if self.上架bb[oo]~=nil  then
						self.输入框1:置文本(self.上架bb[oo])
						self.资源组[7]:置文字("下架")
					else
						--self.输入框1:置文本("")
						self.资源组[7]:置文字("上架")
					end
				else
					tp.提示:写入("#Y/参战的召唤兽无法上架！")
				end


			end
		end
	end

	self.格子:置坐标(self.x+25,self.y+412)
	self.格子:显示(dt,x,y,self.鼠标,1,nil,nil,1)
	if self.bb格子~=nil then
		self.资源组[2]:显示(self.x+29,self.y+415)
	   self.bb格子:显示(self.x+35,self.y+420)
	end
	if self.bb选中~=0 then
	    zts:显示(self.x+28,self.y+472,"1")
		if self.输入框1:取文本()~="" then
		银两显示(zts,self.输入框1:取文本()+0,self.x+134,self.y+443)
		end
	end
	if self.物品选中~=0 then
		if self.格子.物品~=nil and self.格子.物品.数量~=nil then
		   zts:显示(self.x+28,self.y+472,self.格子.物品.数量)
		   if self.输入框1:取文本()~="" then
		      银两显示(zts,self.输入框1:取文本()*self.格子.物品.数量,self.x+134,self.y+443)
		   end
		else
			zts:显示(self.x+28,self.y+472,"1")
			if self.输入框1:取文本()~="" then
			银两显示(zts,self.输入框1:取文本()+0,self.x+134,self.y+443)
			end
		end
	end

	--print(x-self.x,y-self.y)
	self.输入框:置坐标(self.x+75,self.y+49)
	self.输入框1:置坐标(self.x + 134,self.y + 417)
	self.控件类:更新(dt,x,y)
	if self.输入框._已碰撞 then
		self.焦点 = true
	end
	if self.输入框1._已碰撞 then
		self.焦点 = true
	end
	 self.控件类:显示(x,y)
	 银两显示(zts,tp.金钱,self.x+134,self.y+469)--134-469-443-417 28-472
	 if self.输入框1:取文本()~="" then
	  银两显示(zts,self.输入框1:取文本()+0,self.x + 134,self.y + 417)
	end
	if bb预览~=0 then
		tp.召唤兽提示:显示(dt,x,y,tp.队伍[1].宝宝列表[bb预览])
	end
	if self.资源组[7]:事件判断() then
		if self.操作类型=="召唤兽" then
			if self.bb选中==0 then
				tp.提示:写入("#Y/请先设置要出售的召唤兽")
				return
			end
		elseif self.操作类型=="道具" then
			if self.物品选中==0 then
				tp.提示:写入("#Y/请先设置要出售的物品")
				return
			end
		end
		if self.资源组[7].按钮文字=="上架" then
			if self.输入框1:取文本()=="" or self.输入框1:取文本()+0<=0 then
				tp.提示:写入("#Y/请先设置商品的单价")
				return
			end
			if self.操作类型=="召唤兽" then
				发送数据(3722,{bb=self.bb选中,价格=self.输入框1:取文本()})
			else
				发送数据(3722,{道具=self.物品选中,价格=self.输入框1:取文本()})
			end
		else
			if self.操作类型=="召唤兽" then
				发送数据(3723,{bb=self.bb选中})
			else
				发送数据(3723,{道具=self.物品选中})
			end
		end
	elseif self.资源组[6]:事件判断() then
	    发送数据(3724)
	elseif self.资源组[10]:事件判断() and self.输入框:取文本()~="" then
	 	发送数据(3721,{名称=self.输入框:取文本()})
	elseif self.资源组[10]:事件判断() then
		tp.提示:写入("#Y/请输入要搜索的摊位名称。")
	elseif self.资源组[5]:事件判断() then
	    self:打开()
	    return
	elseif self.资源组[19]:事件判断() then
		self.道具栏状态=1
		self.开始=1
	elseif self.资源组[20]:事件判断() then
		self.道具栏状态=2
		self.开始=25
	elseif self.资源组[21]:事件判断() then
		self.道具栏状态=3
		self.开始=49
	elseif self.资源组[22]:事件判断() then
		self.道具栏状态=4
		self.开始=73
	elseif self.资源组[23]:事件判断() then
		self.道具栏状态=5
		self.开始=97
	elseif self.资源组[14]:事件判断() then
		if self.bb开始>1 then
			self.bb开始=self.bb开始-6
			if self.bb开始<1 then
				self.bb开始=1
			end
		end
	elseif self.资源组[15]:事件判断() then
		if self.bb开始<ceil(#self.bb/6)*6-5 then
		    self.bb开始=self.bb开始+6
		    -- if self.bb开始> then
		    --     --do
		    -- end
		end





	end
end

function 摊位出售类:检查点(x,y)
	if self.可视 and self.资源组 ~=nil and self.资源组[1]:是否选中(x,y)  then
		return true
	else
		return false
	end
end

function 摊位出售类:初始移动(x,y)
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

function 摊位出售类:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 摊位出售类
