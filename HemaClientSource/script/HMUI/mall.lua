-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:24:54
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 商城 = class()
local insert = table.insert
local ceil = math.ceil
local zts
local zts2
local 商城分类 = {
[1]={"推荐"},--杂货
[2]={"综合"},--杂货
[3]={"座驾"},--杂货
[4]={"召唤兽"},--杂货
[5]={"材料"},--杂货
[6]={"礼包"},--杂货
[7]={"养育"},--杂货
[8]={"测试"},--杂货
}
local tp
local 商城数据 = 商城数据
function 商城:初始化(根)
	self.ID = 17
	self.x = 85
	self.y = 57
	self.xx = 0
	self.yy = 0
	self.注释 = "商城"
	self.可视 = false
	self.鼠标 = true
	self.当前页数=1
	self.状态=1
	self.子类=1
	self.总页数=1
	self.商品数据={}
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体__
	zts2=tp.字体表.大话字体3
end

function 商城:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.当前页数=1
		self.开始=1
		self.结束=10
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.开始 = 1
		self.结束 = 10
		local 购买组 = 商城分类[self.状态][self.子类]
		for q=1,#商城数据[购买组] do
			self.物品[q]:置物品(商城数据[购买组][q])
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 商城:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
		[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000358),--底图
		[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[3] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[4] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[5] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[6] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[7] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[8] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[9] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[10] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[11] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[12] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"购买"),
		[13] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"首页"),
		[14] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"末页"),
		[15] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"兑换"),
		[16] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0xCCE92099),0,0,3,true,true),--搜索
		[17] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000006),0,0,3,true,true),-- -》
		[18] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000007),0,0,3,true,true),-- 《-
		[19] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"杂货"),
		[20] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"综合"),
		[21] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"座驾"),
		[22] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"宝宝"),
		[23] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"材料"),
		[24] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"礼包"),
		[25] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"养育"),
		[26] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"测试"),
		[27] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"银币"),
		[28] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"仙玉"),
		[29] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"头像框"),
		[30] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"礼包"),--化形丹
		[31] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"内丹"),--幻色丹
		[32] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"材料"),--炼形丹
		[33] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"召唤兽"),--药品
		[34] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"装备"),
		[35] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"月令牌"),
		[36] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"幻肤"),
		[37] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000366),0,0,3,true,true,"其他"),
		[38]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000351),--底图
		[39]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000353),--底图
		[40]=图像类("image/000/3.png"),--底图
		[41]=图像类("image/000/4.png"),--底图
		[42]=图像类("image/000/5.png"),--底图
		[43]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000357),--底图


	}

	for k=2,37 do
		self.资源组[k]:绑定窗口_(17)
	end





	local 格子 = tp._物品格子
	self.物品 = {}
	local 购买组 = 商城分类[self.状态][self.子类]
	for i=1,#商城数据[购买组] do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self.总页数=ceil(#商城数据[购买组]/10)

	for i=3,15 do
	self.资源组[i]:置偏移(-4,-2)
	end
	for i=19,26 do
	self.资源组[i]:置偏移(7,10)
	end
	self.资源组[27]:置偏移(2,1)
	self.资源组[28]:置偏移(2,1)
	self.资源组[33]:置偏移(-5,1)
	self.资源组[34]:置偏移(2,1)
	self.资源组[36]:置偏移(2,1)
	self.资源组[37]:置偏移(2,1)
	self.资源组[29]:置偏移(-5,1)
	self.资源组[30]:置偏移(2,1)
	self.资源组[31]:置偏移(2,1)
	self.资源组[32]:置偏移(2,1)
	self.资源组[35]:置偏移(-5,1)
end
function 商城:切换子状态(状态)
	local 格子 = tp._物品格子
	self.物品 = {}
	local 购买组 = 商城分类[self.状态][self.子类]
	for i=1,#商城数据[购买组] do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self.总页数=ceil(#商城数据[购买组]/10)
	self.当前页数=1
	self.开始=1
	self.结束=10
	for q=1,#商城数据[购买组] do
		self.物品[q]:置物品(商城数据[购买组][q])
	end
end
function 商城:切换状态(状态)
	local 格子 = tp._物品格子
	self.子类=1
	self.物品 = {}
	local 购买组 = 商城分类[self.状态][self.子类]
	for i=1,#商城数据[购买组] do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	self.物品[i]:置物品(商城数据[购买组][i])
	end
	self.总页数=ceil(#商城数据[购买组]/10)
	self.当前页数=1

	if self.状态==3 then
		self.开始=1
		self.结束=4
		self:刷新座驾动画(0)
	else
		self.座驾动画=nil
		self.开始=1
		self.结束=10
	end
	-- for q=1,#商城数据[购买组] do

	-- end
end
function 商城:刷新座驾动画(选中)
	local 资源 =  引擎.取大话模型(tp.队伍[1].模型)
	if 选中~=0 then
	资源 =  引擎.取大话模型(tp.队伍[1].模型,nil,nil,商城数据.座驾[选中].模型)
	end
	self.座驾动画=nil
	self.座驾动画=tp.资源:载入(资源[5],"网易WDF动画",资源[1])--底图
end

function 商城:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	---------------------------------物品显示------------------------------------------
	if self.状态~=3  then
		local h = 0
		local l = 0
		for i=self.开始,self.结束 do
			h=h+1
			if h==6 then
			   l = 1
			   h=1
			end
			if self.物品[i]~=nil then
				if self.物品[i].物品~=nil then

				self.物品[i]:置坐标(self.x+23+h*125-125,self.y+261+l*165-165)
				self.资源组[39]:显示(self.x+23+h*125-125,self.y+261+l*165-165)
				self.物品[i]:显示(dt,x,y,self.鼠标,1,nil,nil,1)
				self.资源组[38]:显示(self.x+23+h*125-125,self.y+261+l*165-165)
					if self.物品[i].焦点 and not tp.消息栏焦点 then
						if self.物品[i].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[i].物品)
						end
					self.焦点 = true
					end
				end
			end
		end
		---------------------------------------------------------------
		self.资源组[40]:显示(self.x,self.y)
		self.资源组[18]:显示(self.x+290,self.y+448)--292 448 --373
		self.资源组[17]:显示(self.x+373,self.y+448)
		self.资源组[14]:显示(self.x+393,self.y+448,nil,4)
		self.资源组[13]:显示(self.x+256,self.y+448,nil,4)
		self.资源组[13]:更新(x,y)
		self.资源组[14]:更新(x,y)
		self.资源组[17]:更新(x,y)
		self.资源组[18]:更新(x,y)

		--------------------------子类显示---------------------------------------
		if self.状态==1 then
			-- self.资源组[27]:显示(self.x+43,self.y+69,nil,3,nil,self.子类 ==1,2)
			-- self.资源组[28]:显示(self.x+103,self.y+69,nil,3,nil,self.子类 ==2,2)
			-- self.资源组[27]:更新(x,y)
			-- self.资源组[28]:更新(x,y)
		elseif self.状态==2 then
			-- self.资源组[30]:更新(x,y)
			-- self.资源组[31]:更新(x,y)
			-- self.资源组[32]:更新(x,y)
			-- self.资源组[33]:更新(x,y)
			-- self.资源组[34]:更新(x,y)
			-- self.资源组[35]:更新(x,y)
			-- self.资源组[36]:更新(x,y)
			-- self.资源组[37]:更新(x,y)
			-- self.资源组[30]:显示(self.x+43,self.y+69,nil,3,nil,self.子类 ==1,2)
			-- self.资源组[31]:显示(self.x+103,self.y+69,nil,3,nil,self.子类 ==2,2)
			-- self.资源组[32]:显示(self.x+163,self.y+69,nil,3,nil,self.子类 ==3,2)
			-- self.资源组[33]:显示(self.x+223,self.y+69,nil,3,nil,self.子类 ==4,2)
			-- self.资源组[34]:显示(self.x+283,self.y+69,nil,3,nil,self.子类 ==5,2)
			-- self.资源组[35]:显示(self.x+343,self.y+69,nil,3,nil,self.子类 ==6,2)
			-- self.资源组[36]:显示(self.x+403,self.y+69,nil,3,nil,self.子类 ==7,2)
			-- self.资源组[37]:显示(self.x+463,self.y+69,nil,3,nil,self.子类 ==8,2)
		end

		-- if self.资源组[30]:事件判断() then
		-- 	if self.子类~=1 then
		-- 	self.子类=1
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[31]:事件判断() then
		-- 	if self.子类~=2 then
		-- 	self.子类=2
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[32]:事件判断() then
		-- 	if self.子类~=3 then
		-- 	self.子类=3
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[33]:事件判断() then
		-- 	if self.子类~=4 then
		-- 	self.子类=4
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[34]:事件判断() then
		-- 	if self.子类~=5 then
		-- 	self.子类=5
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[35]:事件判断() then
		-- 	if self.子类~=6 then
		-- 	self.子类=6
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[36]:事件判断() then
		-- 	if self.子类~=7 then
		-- 	self.子类=7
		-- 	self:切换子状态()
		-- 	end
		-- elseif self.资源组[37]:事件判断() then
		-- 	if self.子类~=8 then
		-- 	self.子类=8
		-- 	self:切换子状态()
		-- 	end
		-- end
		if self.资源组[18]:事件判断() then--》
			if self.当前页数>1 then
			self.当前页数=self.当前页数-1
			self.开始=self.开始-10
			self.结束=self.结束-10
			end
		elseif self.资源组[17]:事件判断() then---<-
			if self.当前页数<self.总页数 then
			self.当前页数=self.当前页数+1
			self.开始=self.开始+10
			self.结束=self.结束+10
			end
		elseif self.资源组[13]:事件判断() then--首页
			if self.当前页数~=1 then
			self.当前页数=1
			self.开始=1
			self.结束=10
			end
		elseif self.资源组[14]:事件判断() then--末页
			if self.当前页数~=self.总页数 then
			self.当前页数=self.总页数
			self.开始=self.当前页数*10-10+1
			self.结束=self.当前页数*10
			end
		end
		self.资源组[41]:显示(self.x+309,self.y+448)
		zts:显示(self.x+329,self.y+451,self.当前页数.."/"..self.总页数)
		self.资源组[42]:显示(self.x+100,self.y+448)
		-- if self.状态==1 and self.子类==1 then
		-- 	zts2:显示(self.x+35,self.y+450,"拥有银币")
		-- 	银两显示(zts,tp.金钱,self.x+105,self.y+452)
		-- else
			zts2:显示(self.x+35,self.y+450,"拥有仙玉")
	    	银两显示(zts,tp.仙玉,self.x+105,self.y+452)
		--end
		local bh = self.开始-1
		local gman = 0
		for i=1,2 do
		 	for k=1,5 do
		 		bh=bh+1
		 		gman=gman+1
		 		if self.物品[bh]~=nil and self.物品[bh].物品~=nil then
		 			if self.物品[bh].物品.名称=="神秘蛋啊" then
					zts:显示(self.x+25+k*125-125,self.y+56+i*165,"神秘蛋")
		 			else
		 				zts:显示(self.x+25+k*125-125,self.y+56+i*165,self.物品[bh].物品.名称)
		 			end

				zts:置颜色(红色):显示(self.x+25+k*125-125,self.y+73+i*165,self.物品[bh].物品.价格)
				zts:置颜色(白色)
				self.资源组[gman+2]:更新(x,y)
				self.资源组[gman+2]:显示(self.x-17+k*125,self.y+71+i*165,nil,4)
					if self.资源组[gman+2]:事件判断() then
						 local 购买组 = 商城分类[self.状态][self.子类]
						 local 编号 = self.当前页数*10-10+gman
						 if self.物品[编号]~=nil and self.物品[编号].物品~=nil  then
						 	if tp.窗口.确认购买.可视==false then
								tp.窗口.确认购买:打开(编号,购买组,self.物品[编号].物品.名称,self.物品[编号].物品.价格)
								--tp.窗口.确认购买:打开()
						 	else
						 		tp.窗口.确认购买:打开()
						 		tp.窗口.确认购买:打开(编号,购买组,self.物品[编号].物品.名称,self.物品[编号].物品.价格)
						 		--tp.窗口.确认购买:打开()
						 	end

						 end
					end
				end
		 	end
		end
	elseif self.状态==3 then
		local bh = self.开始-1
		local gman = 0
		for h=1,2 do
			for l=1,2 do
				bh=bh+1
				gman=gman+1
				if self.物品[bh]~=nil then
					if self.物品[bh].物品~=nil then
						self.物品[bh]:置坐标(self.x+23+360+l*125-125,self.y+261+h*165-165-165)
						self.资源组[39]:显示(self.x+23+360+l*125-125,self.y+261+h*165-165-165)
						self.物品[bh]:显示(dt,x,y,self.鼠标,1,nil,nil,1)
						self.资源组[38]:显示(self.x+23+360+l*125-125,self.y+261+h*165-165-165)
						zts:显示(self.x+25+360+l*125-125,self.y+261+h*165-165-165+23+100,self.物品[bh].物品.名称)
						zts:置颜色(红色):显示(self.x+25+360+l*125-125,self.y+261+h*165-165-165+23+117,self.物品[bh].物品.价格.."仙玉")
						zts:置颜色(白色)
						self.资源组[gman+2]:更新(x,y)
						self.资源组[gman+2]:显示(self.x+48+360+l*125-125+62,self.y+261+h*165-165-165+23+115,nil,4)
						if self.资源组[gman+2]:事件判断() then
					 		local 购买组 = 商城分类[self.状态][self.子类]
							local 编号 = self.当前页数*10-10+gman
							if self.物品[编号]~=nil and self.物品[编号].物品~=nil  then
							 	if tp.窗口.确认购买.可视==false then
									tp.窗口.确认购买:打开(编号,购买组,self.物品[编号].物品.名称,self.物品[编号].物品.价格)
									--tp.窗口.确认购买:打开()
							 	else
							 		tp.窗口.确认购买:打开()
							 		tp.窗口.确认购买:打开(编号,购买组,self.物品[编号].物品.名称,self.物品[编号].物品.价格)
							 		--tp.窗口.确认购买:打开()
							 	end

						 	end
						end
						if self.物品[bh].焦点 and not tp.消息栏焦点 then
							if self.物品[bh].物品 ~= nil then
								tp.提示:道具行囊(x,y,self.物品[bh].物品)
								if 引擎.鼠标弹起(左键) then
								   self:刷新座驾动画(self.当前页数*10-10+gman)
								end
							end
						self.焦点 = true
						end
					end
				end
			end
		end


		-- local h = 0
		-- local l = 0
		-- for i=self.开始,self.结束 do
		-- 	h=h+1
		-- 	if h==1 then
		-- 	   l = 1
		-- 	   h=1
		-- 	end
		-- 	if self.物品[i]~=nil then
		-- 		if self.物品[i].物品~=nil then
		--
		--


		-- 		end
		-- 	end
		-- end














		self.资源组[43]:显示(self.x+30,self.y+96)
		if self.座驾动画~=nil then
			self.座驾动画:更新(dt)
			self.座驾动画:显示(self.x+190,self.y+336)
		end
		self.资源组[18]:显示(self.x+290,self.y+448)--292 448 --373
		self.资源组[17]:显示(self.x+373,self.y+448)
		self.资源组[14]:显示(self.x+393,self.y+448,nil,4)
		self.资源组[13]:显示(self.x+256,self.y+448,nil,4)
		self.资源组[13]:更新(x,y)
		self.资源组[14]:更新(x,y)
		self.资源组[17]:更新(x,y)
		self.资源组[18]:更新(x,y)
		self.资源组[41]:显示(self.x+309,self.y+448)
		zts:显示(self.x+329,self.y+451,self.当前页数.."/"..self.总页数)
		self.资源组[42]:显示(self.x+100,self.y+448)
		zts2:显示(self.x+35,self.y+450,"拥有仙玉")
	    银两显示(zts,tp.仙玉,self.x+105,self.y+452)
    --print(x-self.x,y-self.y)
	end
	self.资源组[2]:更新(x,y)
	self.资源组[2]:显示(self.x+631,self.y-1)
	if 开区测试==true then
		for i=1,8 do
		self.资源组[i+18]:更新(x,y,self.状态 ~=i)
		self.资源组[i+18]:显示(self.x-30+i*72,self.y+26,nil,3,nil,self.状态 ==i,2)
			if self.资源组[i+18]:事件判断() then
			    self.状态 =i
			    self:切换状态(i)
			end
		end
	else
		for i=1,7 do
		self.资源组[i+18]:更新(x,y,self.状态 ~=i)
		self.资源组[i+18]:显示(self.x-30+i*72,self.y+26,nil,3,nil,self.状态 ==i,2)
			if self.资源组[i+18]:事件判断() then
			    self.状态 =i
			    self:切换状态(i)
			end
		end
	end

	if self.资源组[2]:事件判断() then
		self:打开()
		return
	end
end

function 商城:检查点(x,y)--x*125
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 商城:初始移动(x,y)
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

function 商城:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 商城
