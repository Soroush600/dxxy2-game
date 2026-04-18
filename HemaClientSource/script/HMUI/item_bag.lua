--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-26 22:56:13
--======================================================================--
local tp
local mousea = 引擎.鼠标弹起
local insert = table.insert
local 场景类_道具行囊 = class()
local keyaz = 引擎.按键按住
local qmx = 引擎.取大话战斗模型
function 场景类_道具行囊:初始化(根)
	self.ID = 6
	self.x = 23
	self.y = 53
	self.xx = 0
	self.yy = 0
	self.注释 = "道具行囊"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.状态=1
	--self.当前包裹="道具"
	tp = 根
	self.装备坐标 = {x={23,81,23,81,23,81,252,310,252,310,252,310},y={45,45,101,101,157,157,45,45,101,101,157,157},xx={10,63,115},yy={144,144,144}}
	self.加入 = 0
	self.开始 = 1
	self.结束 = 24
	self.窗口时间 = 0
	tp._物品格子(0,0,i,"兼容",底图):置根(tp)
	zts = tp.字体表.描边字体
	字体1=tp.字体表.描边字体

	self.展示 = 0
end

function 场景类_道具行囊:打开()
	if self.可视 then
		窗口音效(false)
		self.可视 = false
		self.选中召唤兽 = nil
		self.加入 = nil
		self.物品 = nil
		self.资源组=nil

		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品 = nil
		tp.场景.抓取物品移动=nil
		tp.场景.抓取物品ID = nil
		tp.场景.抓取物品注释 = nil
		end

		return
	else
		insert(tp.窗口_,self)
		窗口音效(true)
		self.加入 = 0
		self:加载资源()
		--self.当前包裹="包裹"
		for i=1,12 do
			self.人物装备[i]:置物品(tp.队伍[1].装备[i])
		end
		--table.print(tp.道具列表)
		for q=1,144 do
			self.物品[q]:置物品(tp.道具列表[q])
		end
	    tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	   	self.存款判断=false

	    self.点击类型="道具"
	    if self.状态 ==6 then
	       self.点击类型="任务包裹"
	    end
	end
end

function 场景类_道具行囊:加载资源()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 武器种类 = "普通"
	if tp.队伍[1].装备[3]~=nil then
	   武器种类=tp.队伍[1].装备[3].种类
	end
	local zy = qmx(tp.队伍[1].模型,武器种类,tp.队伍[1].武器数据.光效)

	self.资源组 = {
		[1] = 资源:载入("image/000/18.png","图片"),
		[2] = 资源:载入(zy[8],"网易WDF动画",zy[5]),
		[3] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"整理"),
		[5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"星录"),
		[6] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"解锁"),--解锁
		[7] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"存款"),
		[8] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"摆摊"),
		[9] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"换装"),
		[10]= 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"清包"),
		[11] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000148),0,0,3,true,true),--任务
		[12] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
		[13] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
		[14] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
		[15] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
		[16] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹5
		[17] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),
		[18] = 资源:载入('nidvd.wdf',"网易WDF动画",0xAB000011),--存款ui
		[19] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000151),
		[21]=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true),--清包
		[22]=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true),--清包
		[23]=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true),--清包
		[24]=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true),--清包
		[25]=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true),--清包
		[26]=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true),--清包
	}
	for n=3,17 do
	 	self.资源组[n]:绑定窗口_(6)
	end
	self.资源组[21]:置文字("清空第一栏")
	self.资源组[22]:置文字("清空第二栏")
	self.资源组[23]:置文字("清空第三栏")
	self.资源组[24]:置文字("清空第四栏")
	self.资源组[25]:置文字("清空第五栏")
	self.资源组[26]:置文字(" 清空全部")
	self.清包按钮判断=false
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)
	self.资源组[6]:置偏移(-4,-1)
	self.资源组[7]:置偏移(-4,-1)
	self.资源组[8]:置偏移(3,-3)
	self.资源组[9]:置偏移(3,-3)
	self.资源组[10]:置偏移(-4,-1)
	self.资源组[21]:置偏移(-3,0)
	self.资源组[22]:置偏移(-3,0)
	self.资源组[23]:置偏移(-3,0)
	self.资源组[24]:置偏移(-3,0)
	self.资源组[25]:置偏移(-3,0)
	self.资源组[26]:置偏移(-3,0)
	local 格子 = tp._物品格子
	local 底图 = tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000150)
	--local 底图 = self.资源组[19]
	 self.人物装备 = {}
	 for i=1,12 do
	 	self.人物装备[i] = 格子(0,0,i,"道具行囊_人物装备",底图)
	 end
	self.物品 = {}
	for i=1,24 do
		self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	for i=25,48 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊2_物品")
	end
	for i=49,72 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊3_物品")
	end
	for i=73,96 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊4_物品")
	end
	for i=97,120 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊5_物品")
	end
	for i=121,144 do
	self.物品[i] = 格子.创建(0,0,i,"任务包裹_物品")
	end

end
function 场景类_道具行囊:刷新动画()
	local 武器种类 = "普通"
	if tp.队伍[1].装备[3]~=nil then
	   武器种类=tp.队伍[1].装备[3].种类
	end
	local n = qmx(tp.队伍[1].模型,武器种类,tp.队伍[1].武器数据.光效)
	if self.资源组~=nil then
	    self.资源组[2] = tp.资源:载入(n[8],"网易WDF动画",n[5])
	end

end
function 场景类_道具行囊:刷新装备()
 	for i=1,12 do
 	   self.人物装备[i]:置物品(nil)
	   self.人物装备[i]:置物品(tp.队伍[1].装备[i])
	end
	self:刷新动画()
end

function 场景类_道具行囊:人物状态(方向)
	self.人物=1
	self.人物:置方向(方向)
end

function 场景类_道具行囊:刷新道具资源()
	for q=1,120 do
	  self.物品[q]:置物品(tp.道具列表[q])
	end
end
function 场景类_道具行囊:刷新任务道具资源()
	for q=121,144 do
	  self.物品[q]:置物品(tp.道具列表[q])
	end
end
function 场景类_道具行囊:显示(dt,x,y)
	右键弹起=false
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	if self.资源组[2]~=nil then
	self.资源组[2]:更新(dt)
	self.资源组[2]:显示(self.x+194,self.y+163)
	end
	if 摊位名称==nil then
		self.资源组[8]:置文字("摆摊")
	else
		self.资源组[8]:置文字("收摊")
	end
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[17]:更新(x,y)
    self.资源组[19]:更新(dt)
	self.资源组[3]:显示(self.x+361,self.y-1)
	local 关闭按钮显示x, 关闭按钮显示y = self.x + 361, self.y - 1
	local 关闭按钮宽, 关闭按钮高 = 20, 20
	if self.资源组[3] and self.资源组[3].动画 and self.资源组[3].动画.取宽度 and self.资源组[3].动画.取高度 then
		local w = tonumber(self.资源组[3].动画:取宽度()) or 0
		local h = tonumber(self.资源组[3].动画:取高度()) or 0
		if w > 0 then
			关闭按钮宽 = w
		end
		if h > 0 then
			关闭按钮高 = h
		end
	end
	local 关闭按钮命中 = 引擎.鼠标弹起(左键)
		and 鼠标.x >= 关闭按钮显示x and 鼠标.x <= 关闭按钮显示x + 关闭按钮宽
		and 鼠标.y >= 关闭按钮显示y and 鼠标.y <= 关闭按钮显示y + 关闭按钮高
	if 关闭按钮命中 then
		self:打开()
		return
	end
	self.资源组[4]:显示(self.x+215,self.y+241,nil,3)--整理
	self.资源组[5]:显示(self.x+290,self.y+241,nil,3)--星录
	self.资源组[6]:显示(self.x+212,self.y+193,nil,4)--解锁
	self.资源组[7]:显示(self.x+162,self.y+222,nil,4)--存款
	self.资源组[8]:显示(self.x+216,self.y+215,nil,3)--摆摊
	self.资源组[9]:显示(self.x+290,self.y+215,nil,3)--切换装备
	self.资源组[10]:显示(self.x+140,self.y+193,nil,4)--清包
	银两显示(字体1,tp.金钱,self.x+57,self.y+224)
	字体1:置颜色(白色)
	if tp.师贡==nil then--待删除
	tp.师贡=0
	end
	字体1:显示(self.x+57,self.y+248,tp.师贡)
	-- 单机固定全开 5 个包裹栏，不再依赖转生次数
	self.资源组[12]:更新(x,y,self.状态 ~=1)
	self.资源组[12]:显示(self.x+330,self.y+272,nil,nil,nil,self.状态 ==1,2)
	self.资源组[13]:更新(x,y,self.状态 ~=2)
	self.资源组[13]:显示(self.x+330,self.y+307,nil,nil,nil,self.状态 ==2,2)
	self.资源组[14]:更新(x,y,self.状态 ~=3)
	self.资源组[14]:显示(self.x+330,self.y+342,nil,nil,nil,self.状态 ==3,2)
	self.资源组[15]:更新(x,y,self.状态 ~=4)
	self.资源组[15]:显示(self.x+330,self.y+377,nil,nil,nil,self.状态 ==4,2)
	self.资源组[16]:更新(x,y,self.状态 ~=5)
	self.资源组[16]:显示(self.x+330,self.y+412,nil,nil,nil,self.状态 ==5,2)
	self.资源组[11]:更新(x,y,self.状态 ~=6)
	self.资源组[11]:显示(self.x+330,self.y+447,nil,nil,nil,self.状态 ==6,2)

	if self.资源组[11]:事件判断() then
	    self.状态=6
	    self.开始=121
	    self.结束=144
	    self.点击类型="任务包裹"
	elseif self.资源组[12]:事件判断() then
	    self.状态=1
	    self.开始=1
	    self.结束=24
	    self.点击类型="道具"
	elseif self.资源组[13]:事件判断() then
	    self.状态=2
	    self.开始=25
	    self.结束=48
	    self.点击类型="道具"
	elseif self.资源组[14]:事件判断() then
	    self.状态=3
	    self.开始=49
	    self.结束=72
	    self.点击类型="道具"
	elseif self.资源组[15]:事件判断() then
	    self.状态=4
	    self.开始=73
	    self.结束=96
	    self.点击类型="道具"
	elseif self.资源组[16]:事件判断() then
	    self.状态=5
	    self.开始=97
	    self.结束=120
	    self.点击类型="道具"
	elseif self.资源组[4]:事件判断() then
		发送数据(3714)
	elseif self.资源组[5]:事件判断() then
        发送数据(3778)
	elseif self.资源组[6]:事件判断() then
		发送数据(116,{事件="解锁"})
	elseif self.资源组[7]:事件判断() then
		self.存款判断= not self.存款判断
	elseif self.资源组[8]:事件判断() then
      		发送数据(3720)
    elseif self.资源组[9]:事件判断() then
            发送数据(120)
	elseif self.资源组[10]:事件判断() then
		if self.清包按钮判断  then
    		self.清包按钮判断 = false
    	else
           self.清包按钮判断 = true
    	end
	end
	if self.存款判断 then
		self.资源组[18]:显示(self.x+381,self.y)
		 self.资源组[17]:更新(x,y)
		self.资源组[17]:显示(self.x+381+216,self.y+4)
		银两显示(字体1,tp.存银,self.x+381+96,self.y+45)
		字体1:置颜色(白色)
		字体1:显示(self.x+381+96,self.y+75,"0")
		银两显示(字体1,tp.存银,self.x+381+96,self.y+102)
		if self.资源组[17]:事件判断() then
			self.存款判断= not self.存款判断
		end
	end










	for i=1,12 do
		self.人物装备[i]:置坐标(self.x+self.装备坐标.x[i],self.y+self.装备坐标.y[i],nil,nil,4,-1)
		self.人物装备[i]:显示(dt,x,y,self.鼠标,nil,1,-3)
		if self.人物装备[i].物品 ~= nil and self.人物装备[i].焦点 then
			tp.提示:道具行囊(x,y,self.人物装备[i].物品)
		end
		if self.人物装备[i].焦点 then
			self.焦点 = true
		end
			if not tp.消息栏焦点 then
				if tp.场景.抓取物品 == nil and self.人物装备[i].物品 ~= nil and self.人物装备[i].焦点   then
					if mousea(1) then
			    	发送数据(3704,{类型=self.点击类型,角色="主角",道具=i})--卸下装备
			    		return
					end
				end
		-- 事件开始
			if self.人物装备[i].事件 then
				if tp.场景.抓取物品 ~= nil  and self.人物装备[i].焦点 then --佩戴
					发送数据(3703,{类型=self.点击类型,角色="主角",道具=tp.场景.抓取物品ID})

					tp.场景.抓取物品 = nil
				    tp.场景.抓取物品ID = nil
				    tp.场景.抓取物品注释 = nil
				elseif self.人物装备[i].焦点 and tp.场景.抓取物品 == nil and self.人物装备[i].物品 ~= nil then--卸下
					发送数据(3704,{类型=self.点击类型,角色="主角",道具=i})

				end
			end
		end
		-- 事件结束
	end


	local 部位 = 1
	local o = self.开始-1

	for h=1,4 do
		for l=1,6 do
			o = o + 1
				--print(o)
			self.物品[o]:置坐标(l * 51 - 33 + self.x+4,h * 51 + 222 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					if 装备对比==1 then
						if self.物品[o].物品.总类~=2 then
						    tp.提示:道具行囊(x,y,self.物品[o].物品)
						else
							部位=self.物品[o].物品.分类
							if self.物品[o].物品.分类==9 then
							    if self.物品[o].物品.左右~=1 then
							        部位=10
							    end
							elseif  self.物品[o].物品.分类 >9 then
								部位=self.物品[o].物品.分类+1
							end
						    if self.人物装备[部位].物品~=nil then
						     tp.提示:道具行囊(x,y,self.物品[o].物品,nil,1,self.人物装备[部位].物品)
						    else
						    tp.提示:道具行囊(x,y,self.物品[o].物品)
						    end
						end
					else
						tp.提示:道具行囊(x,y,self.物品[o].物品)
					end
				end
				self.焦点 = true
			end

			if tp.场景.地图.抓取物品 == nil and self.物品[o].焦点 and self.物品[o].物品 ~= nil and (引擎.按键按住(KEY.SHIFT) and 引擎.鼠标弹起(左键))  then
				tp.场景.抓取物品 = nil
				tp.场景.抓取物品ID = nil
				tp.场景.抓取物品注释 = nil
				self.展示 = 1
				tp.窗口.消息框.超链接=self.物品[o].物品
				tp.窗口.消息框.输入:添加文本("［"..self.物品[o].物品.名称.."］")
				return
			elseif tp.场景.抓取物品 == nil and  self.物品[o].焦点 and self.物品[o].物品 ~= nil and (引擎.按键按住(KEY.SHIFT) and 引擎.鼠标弹起(右键))  then--
					if self.物品[o].物品.数量~=nil and self.物品[o].物品.数量>1 then
					    tp.窗口.拆分:打开(self.物品[o].物品,o,self.x,self.y)
					end
					return
			elseif  tp.场景.地图.抓取物品 == nil and self.物品[o]~=nil and self.物品[o].焦点 and self.物品[o].物品 ~= nil and not tp.消息栏焦点 and self.物品[o].物品.分类 <=12 and self.物品[o].物品.总类~=2 and self.物品[o].物品.总类~="坐骑饰品" then
			 	if 引擎.鼠标弹起(0x01) and 右键弹起==false then --右键使用道具
                    右键弹起=true
                   发送数据(3705,{类型=self.点击类型,编号=o})
                    return
			 	end

			elseif tp.场景.地图.抓取物品 == nil and self.物品[o].焦点 and self.物品[o].物品 ~= nil  then--穿戴装备
			 	if mousea(1) then
			 		if self.物品[o].物品.总类 == 2 then
			 			if  self.物品[o].物品.分类 < 13 then
			 				发送数据(3703,{类型=self.点击类型,角色="主角",道具=o})
		 				end
		 			end
				end
			end


			if self.物品[o].事件 then

				if tp.场景.抓取物品 == nil and self.物品[o].物品 ~= nil and 引擎.鼠标弹起(0x00)  then--点击拿起道具
                 	local 允许拿起=true
                 	if 允许拿起 then

					  	tp.场景.抓取物品 = self.物品[o].物品
					  	tp.场景.抓取物品移动 = {开关=true,x=x,y=y,x2=x,y2=y,限制=false}
					 	tp.场景.抓取物品ID = o
					 	tp.场景.抓取物品注释 = self.物品[o].注释
					 	self.物品[tp.场景.抓取物品ID].确定 = true
					 	self.物品[o]:置物品(nil)
					 	self.抓取类型=self.点击类型
					end
				elseif tp.场景.抓取物品 ~= nil and self.物品[o].物品 == nil and tp.场景.抓取物品注释~="任务包裹_物品" then
					发送数据(3701,{抓取id=tp.场景.抓取物品ID,放置id=o,放置类型=self.点击类型,抓取类型=self.抓取类型})
					self.物品[tp.场景.抓取物品ID].确定 = false
					tp.场景.抓取物品 = nil
					tp.场景.抓取物品移动=nil
					tp.场景.抓取物品ID = nil
					tp.场景.抓取物品注释 = nil
				elseif tp.场景.抓取物品 ~= nil and self.物品[o].物品 ~= nil and tp.场景.抓取物品注释~="任务包裹_物品" then
					local jy = self.物品[o].物品
					local jy1 = tp.场景.抓取物品
					local jy2 = tp.场景.抓取物品ID
					发送数据(3701,{抓取id=tp.场景.抓取物品ID,放置id=o,放置类型=self.点击类型,抓取类型=self.抓取类型})
					self.物品[tp.场景.抓取物品ID].确定 = false
					tp.场景.抓取物品 = nil
					tp.场景.抓取物品移动=nil
					tp.场景.抓取物品ID = nil
					tp.场景.抓取物品注释 = nil
				end
			end
	 	end
	end
    if self.清包按钮判断 then
    	self.资源组[21]:更新(x,y)
	    self.资源组[22]:更新(x,y)
	    self.资源组[23]:更新(x,y)
	    self.资源组[24]:更新(x,y)
	    self.资源组[25]:更新(x,y)
	    self.资源组[26]:更新(x,y)
		self.资源组[21]:显示(self.x+384,self.y,nil,4)
		self.资源组[22]:显示(self.x+384,self.y+21,nil,4)
		self.资源组[23]:显示(self.x+384,self.y+21*2,nil,4)
		self.资源组[24]:显示(self.x+384,self.y+21*3,nil,4)
		self.资源组[25]:显示(self.x+384,self.y+21*4,nil,4)
		self.资源组[26]:显示(self.x+384,self.y+21*5,nil,4)
        if self.资源组[21]:事件判断() then
	        tp.窗口.文本栏:载入("#R/将要清理第一栏物品栏,您确定要清理么？","清理1",true)
	    elseif self.资源组[22]:事件判断() then
	        tp.窗口.文本栏:载入("#R/将要清理第二栏物品栏,您确定要清理么？","清理2",true)
    	elseif self.资源组[23]:事件判断() then
    		tp.窗口.文本栏:载入("#R/将要清理第三栏物品栏,您确定要清理么？","清理3",true)
		elseif self.资源组[24]:事件判断() then
			tp.窗口.文本栏:载入("#R/将要清理第四栏物品栏,您确定要清理么？","清理4",true)
		elseif self.资源组[25]:事件判断() then
			tp.窗口.文本栏:载入("#R/将要清理第五栏物品栏,您确定要清理么？","清理5",true)
		elseif self.资源组[26]:事件判断() then
			tp.窗口.文本栏:载入("#R/将要清理全部栏物品栏,您确定要清理么？","清理全部",true)
		end
	end
	if self.资源组[12]:是否选中(x,y)  then
		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品移动.限制=true
		end
	elseif self.资源组[13]:是否选中(x,y) then
		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品移动.限制=true
		end
	elseif self.资源组[14]:是否选中(x,y) then
		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品移动.限制=true
		end
	elseif self.资源组[15]:是否选中(x,y) then
		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品移动.限制=true
		end
	elseif self.资源组[16]:是否选中(x,y) then
		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品移动.限制=true
		end
	else
		if tp.场景.抓取物品 ~= nil then
		tp.场景.抓取物品移动.限制=false
		end
	end
	if tp.场景.抓取物品 ~= nil and  引擎.鼠标弹起(右键)then
			self.物品[tp.场景.抓取物品ID].确定 = false
			self.物品[tp.场景.抓取物品ID]:置物品(tp.道具列表[tp.场景.抓取物品ID])
			tp.场景.抓取物品 = nil
			tp.场景.抓取物品移动=nil
			tp.场景.抓取物品ID = nil
			tp.场景.抓取物品注释 = nil
	elseif tp.场景.抓取物品 ~= nil and  mousea(0) and self.鼠标 and tp.场景.抓取物品移动.限制==false then
		if tp.场景.抓取物品移动.y2~=y or tp.场景.抓取物品移动.x2~=x  then
		    self.物品[tp.场景.抓取物品ID].确定 = false
			self.物品[tp.场景.抓取物品ID]:置物品(tp.道具列表[tp.场景.抓取物品ID])
			tp.场景.抓取物品 = nil
			tp.场景.抓取物品移动=nil
			tp.场景.抓取物品ID = nil
			tp.场景.抓取物品注释 = nil
		end
	end
	if self.资源组[3]:事件判断() then
	    self:打开()
	    return
	end
	if not self.鼠标  then
		if mousea(0)  then
			if tp.场景.抓取物品 ~= nil and not tp.窗口.文本栏.可视 then
				tp.窗口.文本栏:载入("#DH/物品#R/"..tp.场景.抓取物品.名称.."#DH/被丢弃后将会直接被删除且无法找回，您确定要丢弃这件物品吗?","丢弃物品",true)
			end
		end
	end
	--print(x-self.x,y-self.y)
end

function 场景类_道具行囊:刷新()

end

function 场景类_道具行囊:检查点(x,y)
	if self.可视 and self.资源组 ~= nil and ( self.资源组[1]:是否选中(x,y) or self.资源组[17]:是否选中(x,y)) then
	--or (self.清包按钮判断 and ( self.资源组[21]:是否选中(x,y) or self.资源组[22]:是否选中(x,y)or self.资源组[23]:是否选中(x,y)
			--or self.资源组[24]:是否选中(x,y)or self.资源组[25]:是否选中(x,y)or self.资源组[26]:是否选中(x,y))
		return true
	else
		return false
	end
end

function 场景类_道具行囊:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.可视 and self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_道具行囊:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end





return 场景类_道具行囊
