-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2022-01-17 14:12:48
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2021-11-23 00:19:25
local 孩子界面 = class()
local insert = table.insert
local tp
local qmx = 引擎.取大话模型
local bw = require("gge_bounding_box")(0,0,60,19)
local box = 引擎.画矩形
local zt,zts4
local 属性表 = {"气质","悟性","智力","耐力","内力","亲密","孝心","疲劳","阶段","状态"}
local 阶段啊 = {"婴儿","儿童","青年","成年"}
local mousea = 引擎.鼠标弹起
function 孩子界面:初始化(根)
	self.ID = 19
	self.x = 195
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "孩子界面"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	self.选中=0
	zts4 = tp.字体表.大话字体8
	zt = tp.字体表.普通字体
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('召唤兽总控件')
	总控件:置可视(true,true)
	self.名称输入框 = 总控件:创建输入("名称输入",0,0,100,14)
	self.名称输入框:置可视(false,false)
	self.名称输入框:置限制字数(16)
	self.名称输入框:置光标颜色(4294967295)
	self.名称输入框:置文字颜色(绿色)
	self.道具状态=1
	self.开始=1
	self.装备坐标组={[1]={x=322,y=41},[2]={x=259,y=99},[3]={x=259,y=41},[4]={x=259,y=156}}
	--self.名称输入框:置文字2()
end

function 孩子界面:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.选中 = 0
		self.可视 = false
		self.名称输入框:置可视(false,false)
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
		for i=1,#tp.队伍[1].孩子列表 do
			if tp.队伍[1].孩子列表[i] ~= nil and tp.队伍[1].孩子列表[i].参战 ~= nil then
				self.选中 = i
				self.名称输入框:置文本(tp.队伍[1].孩子列表[self.选中].名称)
				self.名称输入框:置可视(true,true)
				self:刷新孩子动画()
				--self.拽拖计次 = 0
				break
			end
		end
	    --self:刷新孩子动画()
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 孩子界面:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000186),--资源:载入('hmui.wdf',"网易WDF动画",0x00000178),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"休息"),
	[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"参战"),
	[5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"改名"),
	[6] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"使用"),
	[7] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"天资1"),
	[8] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"天资2"),
	[9] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"天资3"),
	[10] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
	[11] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[12] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[13] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4


	}
	for k=2,13 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(3,-3)
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)
	self.资源组[6]:置偏移(3,-3)
	 local 格子 = tp._物品格子
	 self.物品 = {}
	 for i=1,96 do
	 self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	 end
	 self.装备 = {}
	 for i=1,4 do
	 self.装备[i] = 格子.创建(0,0,i,"道具行囊_物品")
	 end
self:刷新包裹道具()










end
function 孩子界面:刷新包裹道具()
	for i=1,96 do
		self.物品[i]:置物品()
	 	if tp.道具列表[i]~=nil then
	 	    self.物品[i]:置物品(tp.道具列表[i])
	 	end
	end
end
function 孩子界面:刷新装备()
	if tp.队伍[1].孩子列表[self.选中]~=nil then
		for i=1,4 do
			self.装备[i]:置物品()
		 	if tp.队伍[1].孩子列表[self.选中].装备数据[i]~=nil then
		 	    self.装备[i]:置物品(tp.队伍[1].孩子列表[self.选中].装备数据[i])
		 	end
		end
	end

end
function 孩子界面:刷新孩子动画()

	self.资源组[15]=nil
	if tp.队伍[1].孩子列表[self.选中]~=nil then
		local zy = qmx(tp.队伍[1].孩子列表[self.选中].性别.."宝宝")
		if tp.队伍[1].孩子列表[self.选中].装备数据[1]~=nil then
		    zy = qmx(tp.队伍[1].孩子列表[self.选中].性别.."宝宝",tp.队伍[1].孩子列表[self.选中].装备数据[1].名称)
		end
		self.资源组[15]=tp.资源:载入(zy[5],"网易WDF动画",zy[1])
 		self.名称输入框:置文本(tp.队伍[1].孩子列表[self.选中].名称)
 		self.名称输入框:置可视(true,true)
 		self:刷新装备()
	end

end
function 孩子界面:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[2]:显示(self.x+368,self.y+5)
	local 关闭按钮显示x, 关闭按钮显示y = self.x + 368, self.y + 5
	local 关闭按钮宽, 关闭按钮高 = 20, 20
	if self.资源组[2] and self.资源组[2].动画 and self.资源组[2].动画.取宽度 and self.资源组[2].动画.取高度 then
		local w = tonumber(self.资源组[2].动画:取宽度()) or 0
		local h = tonumber(self.资源组[2].动画:取高度()) or 0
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
	if 关闭按钮命中 or self.资源组[2]:事件判断() then
		self:打开()
		return
	end

	for i=1,3 do
		if tp.队伍[1].孩子列表[i]~=nil then
			bw:置坐标(self.x+174,self.y+36+i*20-20)
			if self.选中==i then
				box(self.x+174,self.y+36+i*20-20,self.x+174+60,self.y+36+i*20,0xFF6b797b)
			end
			if bw:检查点(x,y) then
				box(self.x+174,self.y+36+i*20-20,self.x+174+60,self.y+36+i*20,0xFF498e81)
			    if 引擎.鼠标弹起(左键) then
			        self.选中=i
			        self:刷新孩子动画()
			    end
			end
			if tp.队伍[1].孩子列表[i].参战==nil then
				zts4:显示(self.x+176,self.y+38+i*20-20,tp.队伍[1].孩子列表[i].名称)
			else
				zts4:显示(self.x+176,self.y+38+i*20-20,tp.队伍[1].孩子列表[i].名称.."(*)")
			end

		end
	end

	if tp.队伍[1].孩子列表[self.选中]~=nil then
		if self.资源组[15]~=nil then
		    self.资源组[15]:更新(dt)
		    self.资源组[15]:显示(self.x+349,self.y+178)
		end
		self.名称输入框:置坐标(self.x+152,self.y+166)
		self.控件类:更新(dt,x,y)
		self.控件类:显示(dt,x,y)
		if self.名称输入框._已碰撞 then
			self.焦点 = true
		end
		self.资源组[3]:更新(x,y)
		self.资源组[4]:更新(x,y)
		self.资源组[5]:更新(x,y)
		self.资源组[6]:更新(x,y)
		self.资源组[3]:显示(self.x+104,self.y+190,nil,3)
		self.资源组[4]:显示(self.x+104,self.y+220,nil,3)
		self.资源组[5]:显示(self.x+179,self.y+190,nil,3)
		self.资源组[6]:显示(self.x+179,self.y+220,nil,3)

		for i=1,#tp.队伍[1].孩子列表[self.选中].技能 do
			self.资源组[6+i]:更新(x,y)
			self.资源组[6+i]:显示(self.x+35,self.y+159+i*30-30,nil,3)
			if self.资源组[6+i]:是否选中(x,y) then
			    tp.提示:自定义(x+5,y+35,tp.队伍[1].孩子列表[self.选中].技能[i])
			end
			if self.资源组[6+i]:事件判断(x,y) then
				if not tp.窗口.孩子技能.可视 then

				    tp.窗口.孩子技能:打开(tp.队伍[1].孩子列表[self.选中].技能[i],tp.队伍[1].孩子列表[self.选中].评价,tp.队伍[1].孩子列表[self.选中].亲密,tp.队伍[1].孩子列表[self.选中].孝心)
				else
					tp.窗口.孩子技能:打开()
					tp.窗口.孩子技能:打开(tp.队伍[1].孩子列表[self.选中].技能[i],tp.队伍[1].孩子列表[self.选中].评价,tp.队伍[1].孩子列表[self.选中].亲密,tp.队伍[1].孩子列表[self.选中].孝心)
				    --tp.窗口.孩子技能:刷新介绍(tp.队伍[1].孩子列表[self.选中].技能[i],tp.队伍[1].孩子列表[self.选中].评价,tp.队伍[1].孩子列表[self.选中].亲密,tp.队伍[1].孩子列表[self.选中].孝心)
				end

			end
		end
		zt:置颜色(绿色)
		local ob = 0
		for n=1,2 do
			for i=1,5 do
				ob=ob+1
				zt:显示(self.x+22+n*75-75,self.y+41+i*22-22,属性表[ob])
				if tp.队伍[1].孩子列表[self.选中].装备属性[属性表[ob]]==nil then
					if 属性表[ob]=="阶段" then
						local jd = tp.队伍[1].孩子列表[self.选中][属性表[ob]]
						zt:显示(self.x+57+n*82-82,self.y+43+i*22-22,阶段啊[jd])
					else
						zt:显示(self.x+57+n*82-82,self.y+43+i*22-22,tp.队伍[1].孩子列表[self.选中][属性表[ob]])
					end
				else
					zt:显示(self.x+57+n*82-82,self.y+43+i*22-22,tp.队伍[1].孩子列表[self.选中][属性表[ob]]+tp.队伍[1].孩子列表[self.选中].装备属性[属性表[ob]])
				end
			end
		end
		zt:置颜色(黄色)
		zt:显示(self.x+109,self.y+166,"乳名:")
		zt:显示(self.x+293,self.y+222,"评价:"..tp.队伍[1].孩子列表[self.选中].评价)
		zt:置颜色(白色)
		for i=1,4 do
			self.装备[i]:置坐标(self.x+self.装备坐标组[i].x,self.y+self.装备坐标组[i].y)
			self.装备[i]:显示(dt,x,y,self.鼠标)
			if self.装备[i].物品~=nil then
				if self.装备[i].焦点 and not tp.消息栏焦点 then
					if self.装备[i].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.装备[i].物品)
					end
					self.焦点 = true
					if mousea(1) then
						发送数据(3747,{编号=i,选中=self.选中})
					end
				end
			end



		end









		if self.资源组[4]:事件判断() then
		   if self.选中==0 then
		   		tp.提示:写入("#Y/请先选择一个孩子。")
		   else
		   		发送数据(6352,{序列=self.选中})
		   end
		elseif self.资源组[3]:事件判断() then
		    if self.选中==0 then
		    	tp.提示:写入("#Y/请先选择一个孩子。")
		    else
		    	发送数据(6353,{序列=self.选中})
		    end
		elseif self.资源组[5]:事件判断() then
			if self.名称输入框:取文本()=="" then
				tp.提示:写入("#Y/孩子名称不能为空。")
			elseif self.选中==0 then
				tp.提示:写入("#Y/请先选择一个孩子。")
			else
		    发送数据(6354,{序列=self.选中,名称=self.名称输入框:取文本()})
			end



		end

	end

		self.资源组[10]:更新(x,y,self.道具状态~=1)
		self.资源组[10]:显示(self.x+364,self.y+253,nil,nil,nil,self.道具状态 ==1,2)
	if tp.队伍[1].转生==1 then
		self.资源组[11]:更新(x,y,self.道具状态~=2)
		self.资源组[11]:显示(self.x+364,self.y+253+35,nil,nil,nil,self.道具状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[11]:更新(x,y,self.道具状态~=2)
		self.资源组[12]:更新(x,y,self.道具状态~=3)
		self.资源组[11]:显示(self.x+364,self.y+253+35,nil,nil,nil,self.道具状态 ==2,2)
		self.资源组[12]:显示(self.x+364,self.y+253+35*2,nil,nil,nil,self.道具状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[11]:更新(x,y,self.道具状态~=2)
		self.资源组[12]:更新(x,y,self.道具状态~=3)
		self.资源组[13]:更新(x,y,self.道具状态~=4)
		self.资源组[11]:显示(self.x+364,self.y+253+35,nil,nil,nil,self.道具状态 ==2,2)
		self.资源组[12]:显示(self.x+364,self.y+253+35*2,nil,nil,nil,self.道具状态 ==3,2)
		self.资源组[13]:显示(self.x+364,self.y+253+35*3,nil,nil,nil,self.道具状态 ==4,2)
	end
	local o = self.开始-1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51+self.x+34-51,h * 51+self.y-51+254)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].物品~=nil then
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					if self.物品[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[o].物品)
					end
					self.焦点 = true
					if mousea(1) then
						if self.物品[o].物品.总类==12 then
							发送数据(3746,{编号=o,选中=self.选中})
						else
							发送数据(3745,{编号=o,选中=self.选中})
						end
					end
				end
			end
		end
	end










	if self.资源组[10]:事件判断() then
		self.道具状态=1
		self.开始=1
	elseif self.资源组[11]:事件判断() then
		self.道具状态=2
		self.开始=25
	elseif self.资源组[12]:事件判断() then
		self.道具状态=3
		self.开始=49
	elseif self.资源组[13]:事件判断() then
		self.道具状态=4
		self.开始=73
	end
	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 孩子界面:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 孩子界面:初始移动(x,y)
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

function 孩子界面:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 孩子界面
