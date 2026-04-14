-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-03-22 18:19:31
local 仙器炼化 = class()
local insert = table.insert
local mousea = 引擎.鼠标弹起
local tp
local zts
local zts2
function 仙器炼化:初始化(根)
	self.ID = 29
	self.x = 224
	self.y = 100
	self.xx = 0
	self.yy = 0
	self.注释 = "仙器炼化"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.金钱消耗=0
	self.道具栏状态=1
	self.操作状态="仙器重铸"
	self.开始=1
	self.保留属性 = false
	tp = 根
	zts = tp.字体表.普通字体_
	zts2=tp.字体表.大话字体3
end

function 仙器炼化:打开(事件)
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
		if self.操作状态=="仙器重铸" then
			self.资源组[3]:置文字(" 重 炼")
		elseif self.操作状态=="仙器炼化" then
		    self.资源组[3]:置文字(" 炼 化")
		elseif self.操作状态=="灌输灵气" then
		    self.资源组[3]:置文字(" 灌 输")
		elseif self.操作状态=="仙器升级" then
		    self.资源组[3]:置文字(" 升 级")
		elseif self.操作状态=="神兵炼化" then
			self.资源组[3]:置文字(" 炼 化")
		elseif self.操作状态=="神兵炼化2" then
			self.资源组[3]:置文字(" 炼 化")
		elseif self.操作状态=="锻造特技" then
			self.资源组[3]:置文字(" 锻 造")
		elseif self.操作状态=="合成九煅毡" then
			self.资源组[3]:置文字(" 合 成")


		end
		self.道具栏状态 =1
		self.开始=1


		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    窗口音效(true)
	    self.可视 = true
	end
end

function 仙器炼化:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000340),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,80,26,1,3),0,0,3,true,true," 重 炼"),
	[4] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[5] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩
	--[4]=
	}
	for k=2,8 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(0,-3)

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

function 仙器炼化:刷新道具资源(限制)
	for q=1,96 do
		if self.格子[1]~=nil and self.格子[1].物品~=nil and self.格子[1].物品.记录编号==q then
		elseif self.格子[2]~=nil and self.格子[2].物品~=nil and self.格子[2].物品.记录编号==q then
		else
			self.物品[q]:置物品(tp.道具列表[q])
		end

	end
	-- self.格子[1]:置物品()
	-- self.格子[2]:置物品()
	--self.金钱消耗=0

end
function 仙器炼化:显示(dt,x,y)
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
	self.资源组[2]:显示(self.x+351,self.y-1)
	self.资源组[3]:显示(self.x+272,self.y+123,nil,3)
	self.资源组[4]:显示(self.x+332,self.y+163,nil,nil,nil,self.道具栏状态 ==1,2)
	if tp.队伍[1].转生==1 then
	self.资源组[5]:显示(self.x+332,self.y+198,nil,nil,nil,self.道具栏状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
	self.资源组[5]:显示(self.x+332,self.y+198,nil,nil,nil,self.道具栏状态 ==2,2)
	self.资源组[6]:显示(self.x+332,self.y+233,nil,nil,nil,self.道具栏状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
	self.资源组[5]:显示(self.x+332,self.y+198,nil,nil,nil,self.道具栏状态 ==2,2)
	self.资源组[6]:显示(self.x+332,self.y+233,nil,nil,nil,self.道具栏状态 ==3,2)
	self.资源组[7]:显示(self.x+332,self.y+268,nil,nil,nil,self.道具栏状态 ==4,2)
	end
	self.资源组[8]:显示(self.x+30,self.y+137,nil,nil,nil,self.保留属性 ==true,2)

	zts2:置颜色(0xFFBBA54B):显示(self.x+156,self.y+8,self.操作状态)
	银两显示(zts,tp.金钱,self.x+243,self.y+96)
	银两显示(zts,self.金钱消耗,self.x+243,self.y+61)--消耗显示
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
	elseif self.资源组[8]:事件判断() then
		if self.保留属性 then
		    self.保留属性=false
		else
			 self.保留属性=true
		end
		self:金钱消耗计算()


	elseif self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
			if tp.金钱>=self.金钱消耗 then
			    if self.操作状态=="仙器重铸" then
			    	发送数据(4504,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号})
			    elseif self.操作状态=="仙器炼化" then
				    发送数据(4505,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号,保留=self.保留属性})
			    elseif self.操作状态=="灌输灵气" then
			    	if self.格子[2].物品.阶数<6 then
			    	    发送数据(3711,{装备格子=self.格子[2].物品.记录编号,材料格子=self.格子[1].物品.记录编号,保留=self.保留属性})
			    	else
			    		tp.提示:写入("#Y/当前仙器灵气已达到可灌输上限。")
			    	end
			    elseif self.操作状态=="仙器升级" then
			     	    发送数据(3712,{装备格子=self.格子[2].物品.记录编号,材料格子=self.格子[1].物品.记录编号})
				elseif self.操作状态=="神兵炼化" then
						发送数据(4506,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号,保留=self.保留属性})
				elseif self.操作状态=="神兵炼化2" then
						发送数据(4528,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号,保留=self.保留属性})
				elseif self.操作状态=="锻造特技" then
						发送数据(4529,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号,保留=self.保留属性})
				elseif self.操作状态=="合成九煅毡" then
					发送数据(3748,{装备格子=self.格子[1].物品.记录编号,材料格子=self.格子[2].物品.记录编号})
			    -- elseif self.操作状态=="神兵升级" then
			    --  	    发送数据(4507,{装备格子=self.格子[2].物品.记录编号,材料格子=self.格子[1].物品.记录编号})
				end
			else
				tp.提示:写入("#Y/当前银两不足。")
			end
		else
			tp.提示:写入("#Y/请先放入需要炼化的装备和材料。")
		end


		--self:打开()
	end

	if self.操作状态=="仙器重铸" then
	    zts:显示(self.x+45,self.y+54,"仙器")
	    zts:显示(self.x+115,self.y+54,"悔梦石")
	elseif self.操作状态=="仙器炼化" then
	    zts:显示(self.x+45,self.y+54,"仙器")
	    zts:显示(self.x+112,self.y+54,"1阶仙器")
	elseif self.操作状态=="灌输灵气" then
	    zts:显示(self.x+45,self.y+54,"八荒")
	    zts:显示(self.x+122,self.y+54,"仙器")
	elseif self.操作状态=="仙器升级" then
	    zts:显示(self.x+45,self.y+54,"八荒")
	    zts:显示(self.x+122,self.y+54,"矿石")
	elseif self.操作状态=="神兵炼化" or self.操作状态=="神兵炼化2" then
		zts:显示(self.x+45,self.y+54,"神兵")
	    zts:显示(self.x+122,self.y+54,"材料")
	elseif self.操作状态=="锻造特技"  then
		zts:显示(self.x+45,self.y+54,"装备")
	    zts:显示(self.x+122,self.y+54,"九段毡")
	elseif self.操作状态=="合成九煅毡"  then
		zts:显示(self.x+45,self.y+54,"九煅毡")
	    zts:显示(self.x+122,self.y+54,"九段毡")
	end


	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 31 + self.x+4,h * 51 + 112 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
				if mousea(1) then
					if self.操作状态=="仙器重铸" then
					    if self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级==18 then
					        self:设置格子(o,1)
					    elseif self.物品[o].物品.名称=="悔梦石" or self.物品[o].物品.名称=="高级悔梦石" then
					        self:设置格子(o,2)
					    end
					elseif self.操作状态=="仙器炼化" then
					    if self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级==18 and self.格子[1].物品==nil then
					        self:设置格子(o,1)
					    elseif self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级==18 and self.物品[o].物品.阶数==1 and self.格子[1].物品~=nil then
					        self:设置格子(o,2)
					    elseif self.物品[o].物品.名称=="仙器精华" then
					        self:设置格子(o,2)
					    end
					elseif self.操作状态=="灌输灵气" then
						if self.物品[o].物品.名称=="八荒遗风"then
							self:设置格子(o,1)
						elseif self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.仙器==true  and self.物品[o].物品.等级==18  then
							self:设置格子(o,2)
						end
					elseif self.操作状态=="仙器升级" then
						if self.物品[o].物品.名称=="八荒遗风"then
							self:设置格子(o,1)
						elseif self.物品[o].物品.名称=="千年寒铁" or self.物品[o].物品.名称=="天外飞石" or self.物品[o].物品.名称=="盘古精铁" or self.物品[o].物品.名称=="补天神石" or self.物品[o].物品.名称=="六魂之玉"then
							self:设置格子(o,2)
						end
					elseif self.操作状态=="神兵炼化" then
					    if self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级==17 then
					        self:设置格子(o,1)
					    elseif self.物品[o].物品.名称=="神兵石"  or self.物品[o].物品.名称=="神兵精华"then
					        self:设置格子(o,2)
					    end
				elseif self.操作状态=="神兵炼化2" then
					    if self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级==17 then
					        self:设置格子(o,1)
					    elseif self.物品[o].物品.名称=="神兵石"  then
					        self:设置格子(o,2)
					    end
				elseif self.操作状态=="锻造特技" then

					    if self.物品[o].物品.总类 == 2 and self.物品[o].物品.佩饰==nil  then
					        self:设置格子(o,1)
					    elseif self.物品[o].物品.名称=="破损九煅毡" or self.物品[o].物品.名称=="普通九煅毡" or self.物品[o].物品.名称=="优质九煅毡" or self.物品[o].物品.名称=="神品九煅毡"or self.物品[o].物品.名称=="特技符" then
					        self:设置格子(o,2)
					    end
				elseif self.操作状态=="合成九煅毡" then
					    if self.物品[o].物品.名称=="破损九煅毡" or self.物品[o].物品.名称=="普通九煅毡" or self.物品[o].物品.名称=="优质九煅毡" or self.物品[o].物品.名称=="神品九煅毡" then
					        if self.格子[1].物品==nil then
					            self:设置格子(o,1)
					        elseif self.格子[2].物品==nil then
					            self:设置格子(o,2)
					        end

					    end

					end
				end
			end
	 	end
	end

	for i=1,2 do
		self.格子[i]:置坐标(i * 77 + 31 + self.x-77,72 + self.y)
		self.格子[i]:显示(dt,x,y,self.鼠标,1)
		if self.格子[i].焦点 and not tp.消息栏焦点 then
			if self.格子[i].物品 ~= nil then
				tp.提示:道具行囊(x,y,self.格子[i].物品)
			end
			self.焦点 = true
		end
		if self.格子[i].焦点 and self.格子[i].物品 ~= nil  then
			if mousea(1) then
				if i==1 then
				    self.金钱消耗=0
				end
				self.物品[self.格子[i].物品.记录编号]:置物品(tp.道具列表[self.格子[i].物品.记录编号])
			    self.格子[i]:置物品()
			end
		end
	end










	--print(x-self.x,y-self.y)
end
function 仙器炼化:设置格子(物品编号,格子)
	if 物品编号==nil then
	   self.格子[1]:置物品()
	   self.格子[2]:置物品()
	   return
	end



	if 格子==1 then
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

		-- if self.操作状态~="灌输灵气"then
		--     self.金钱消耗=self.格子[格子].物品.阶数*200000
		-- end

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
					if self.操作状态=="锻造特技"  then
						self.物品[物品编号].物品.数量=self.物品[物品编号].物品.数量-3
					else
						self.物品[物品编号].物品.数量=self.物品[物品编号].物品.数量-1
					end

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


	self:金钱消耗计算()
end


function 仙器炼化:金钱消耗计算()
	self.金钱消耗=0
	if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
		if self.操作状态=="仙器重铸" then
			self.金钱消耗=200000
		elseif self.操作状态=="仙器炼化" then
			self.金钱消耗=100000
			if 	self.保留属性 ==true then
				self.金钱消耗=1000000
			end

		elseif self.操作状态=="灌输灵气" then
		  	self.金钱消耗 = 100000
			if self.格子[1].物品.阶数==2 then
			self.金钱消耗 = 250000
			elseif self.格子[1].物品.阶数==3 then
			self.金钱消耗 = 800000
			elseif self.格子[1].物品.阶数==4 then
			self.金钱消耗 = 1600000
			elseif self.格子[1].物品.阶数==5 then
			self.金钱消耗 = 3200000
			end
		elseif self.操作状态=="仙器升级" then
			self.金钱消耗=1500000
			if self.格子[1].物品.阶数==2 then
			self.金钱消耗 = 2800000
			elseif self.格子[1].物品.阶数==3 then
			self.金钱消耗 = 6000000
			elseif self.格子[1].物品.阶数==4 then
			self.金钱消耗 = 12000000
			elseif self.格子[1].物品.阶数==5 then
			self.金钱消耗 = 24000000
			end
		elseif self.操作状态=="神兵炼化" then
			self.金钱消耗=150000
		elseif self.操作状态=="神兵炼化2" then
			self.金钱消耗=150000
			if self.保留属性 == true then
			    self.金钱消耗=1500000
			end

		elseif self.操作状态=="合成九煅毡" then
			if self.格子[1].物品.名称=="破损九煅毡" then
			    self.金钱消耗=50000
			elseif self.格子[1].物品.名称=="普通九煅毡" then
			    self.金钱消耗=100000
			elseif self.格子[1].物品.名称=="优质九煅毡" then
				self.金钱消耗=200000
			end
		elseif self.操作状态=="锻造特技" then
			if self.格子[1].物品.仙器~=nil then
				self.金钱消耗=200000
			elseif self.格子[1].物品.神兵~=nil then
				self.金钱消耗=150000
			elseif self.格子[1].物品.护符~=nil then
				self.金钱消耗=100000
			else
				self.金钱消耗=50000
			end
			if 	self.保留属性 == true then
				if self.格子[1].物品.仙器~=nil then
					self.金钱消耗=self.金钱消耗+200000
				elseif self.格子[1].物品.神兵~=nil then
					self.金钱消耗=self.金钱消耗+150000
				elseif self.格子[1].物品.护符~=nil then
					self.金钱消耗=self.金钱消耗+100000
				else
					self.金钱消耗=self.金钱消耗+50000
				end
			end
		end
	end
end
function 仙器炼化:清空格子()
	self.格子[1]:置物品()
	self.格子[2]:置物品()
	self.金钱消耗=0
end

function 仙器炼化:清空格子2()
	if self.格子[1].物品~=nil then
		local wp =self.格子[1].物品.记录编号
		if self.物品[wp].物品~=nil then
			if self.物品[wp].物品.数量~=nil then
				self.物品[wp].物品.数量=self.物品[wp].物品.数量-1
				if self.物品[wp].物品.数量<=0 then
				    self.物品[wp]:置物品()
				end
			else
	 			self.物品[wp]:置物品()
			end
		else
			self.格子[1]:置物品()
		end
	end
	if self.格子[2].物品~=nil then
		local wp2 =self.格子[2].物品.记录编号
		if self.物品[wp2].物品~=nil then
			if self.物品[wp2].物品.数量~=nil then
				self.物品[wp2].物品.数量=self.物品[wp2].物品.数量-1
				if self.物品[wp2].物品.数量<=0 then
				    self.物品[wp2]:置物品()
				end
			else
	 			self.物品[wp2]:置物品()
			end
		else
			self.格子[2]:置物品()
		end
	end

end

function 仙器炼化:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 仙器炼化:初始移动(x,y)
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

function 仙器炼化:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 仙器炼化
