-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-05 01:05:48
local 炼妖 = class()
local insert = table.insert
local tp
local bw = require("gge_bounding_box")(0,0,140,19)
local qmx = 引擎.取大话模型
local zts,zt
local mouseb = 引擎.鼠标弹起
function 炼妖:初始化(根)
	self.ID = 46
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "炼妖"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.选中=0
	self.bb开始=1
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体
	zts=tp.字体表.普通字体_
end

function 炼妖:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.动画=nil
		return
	else
		self.bb开始=1
		self.开始=1
		self.选中=0
		self.物品选中=0
		self.道具栏状态=1
		self.炼妖属性=""
		insert(tp.窗口_,self)
		self:加载数据()
		self:刷新包裹道具()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 炼妖:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000011),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"炼妖"),
	[4]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[5]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[8] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[9] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[10] = 按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true),
	[11] = 自适应.创建(4,1,140,19,1,3,nil,20),
	[12] = 自适应.创建(5,1,140,19,1,3,nil,20),

	}
	for k=2,2 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,96 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
end
function 炼妖:刷新包裹道具()
	for i=1,96 do
	 	if tp.道具列表[i]~=nil then
	 	    self.物品[i]:置物品(tp.道具列表[i])
	 	end
	 	if self.物品选中==i and tp.道具列表[i]==nil then
	 	    self.物品选中=0
	 	end
	end
end
function 炼妖:置动画()
	self.动画=nil
	if self.选中~=0 and tp.队伍[1].宝宝列表[self.选中]~=nil then
	   local 当前宝宝 = tp.队伍[1].宝宝列表[self.选中]
	   local 模型 = type(当前宝宝.模型) == "string" and 当前宝宝.模型 or ""
	   local 化形 = type(当前宝宝.化形) == "string" and 当前宝宝.化形 or nil
	   local 染色组 = type(当前宝宝.染色组) == "table" and 当前宝宝.染色组 or {0,0,0}
	   local function 安全取模型动画(名称)
	   	if type(名称) ~= "string" or 名称 == "" then
	   		return nil
	   	end
	   	local 结果 = qmx(名称)
	   	if type(结果) ~= "table" then
	   		return nil
	   	end
	   	return 结果
	   end
	   local zy = 安全取模型动画(模型 ~= "" and 模型 or 化形)
	   if zy == nil then
	   	return
	   end
	   if 化形~=nil then
	       zy = 安全取模型动画(化形) or zy
	   end
	   self.动画=tp.资源:载入(zy[5],"网易WDF动画",zy[1])
 		if 当前宝宝.染色方案~=nil and 当前宝宝.化形==nil then
 		    self.动画:置染色(tp.队伍[1].宝宝列表[self.选中].染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
 		end
	end
end
function 炼妖:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y,self.道具栏状态 ~=1)
	self.资源组[2]:显示(self.x+511,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+233,self.y+179,nil,3)
	self.资源组[4]:显示(self.x+167,self.y+281)
	self.资源组[5]:显示(self.x+167,self.y+447)
	self.资源组[6]:显示(self.x+502,self.y+262,nil,nil,nil,self.道具栏状态 ==1,2)
	if tp.队伍[1].转生==1 then
		self.资源组[7]:更新(x,y,self.道具栏状态 ~=2)
		self.资源组[7]:显示(self.x+502,self.y+262+35,nil,nil,nil,self.道具栏状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[7]:更新(x,y,self.道具栏状态 ~=2)
		self.资源组[8]:更新(x,y,self.道具栏状态 ~=3)
		self.资源组[7]:显示(self.x+502,self.y+262+35,nil,nil,nil,self.道具栏状态 ==2,2)
    	self.资源组[8]:显示(self.x+502,self.y+262+35*2,nil,nil,nil,self.道具栏状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[7]:更新(x,y,self.道具栏状态 ~=2)
		self.资源组[8]:更新(x,y,self.道具栏状态 ~=3)
		self.资源组[9]:更新(x,y,self.道具栏状态 ~=4)
		self.资源组[7]:显示(self.x+502,self.y+262+35,nil,nil,nil,self.道具栏状态 ==2,2)
		self.资源组[8]:显示(self.x+502,self.y+262+35*2,nil,nil,nil,self.道具栏状态 ==3,2)
    	self.资源组[9]:显示(self.x+502,self.y+262+35*3,nil,nil,nil,self.道具栏状态 ==4,2)
	end

	if self.资源组[6]:事件判断() then
	    self.道具栏状态=1
	    self.开始=1
	elseif self.资源组[7]:事件判断() then
	    self.道具栏状态=2
	    self.开始=25
	elseif self.资源组[8]:事件判断() then
	    self.道具栏状态=3
	    self.开始=49
	elseif self.资源组[9]:事件判断() then
	    self.道具栏状态=4
	    self.开始=73

	elseif self.资源组[4]:事件判断() then
		if self.bb开始>1 then
		    self.bb开始=self.bb开始-1
		end
	elseif self.资源组[5]:事件判断() then
		if self.bb开始<#tp.队伍[1].宝宝列表-8 then
		    self.bb开始=self.bb开始+1
		end
	end
	local oo = self.bb开始-1
	for i=1,9 do
		oo=oo+1
		if tp.队伍[1].宝宝列表[oo]~=nil then
			if oo==self.选中 then
			    self.资源组[12]:显示(self.x+25,self.y+262+i*20)
			    zt:置颜色(0xFFBBA54B)
			end
			bw:置坐标(self.x+35,self.y+266+i*20)
			if bw:检查点(x,y) then
			   self.资源组[11]:显示(self.x+25,self.y+262+i*20)
			   if mouseb(0) then
			   	if self.选中~=oo then
			   	    self.选中=oo
			   	    self:置动画()
			   	end
			   end
			end
			self.资源组[10]:显示(self.x+30,self.y+263+i*20)
			if oo<10 then
			    zts:置颜色(0xFFBBA54B):显示(self.x+35,self.y+266+i*20,oo)
			else
			    zts:置颜色(0xFFBBA54B):显示(self.x+31,self.y+266+i*20,oo)
			end

			zts:置颜色(白色)
		    zt:显示(self.x+50,self.y+264+i*20,tp.队伍[1].宝宝列表[oo].名称)
		    zt:置颜色(白色)
		end
	end
	local o = self.开始-1

	for h=1,4 do
		for l=1,6 do
			o = o + 1
			if o~=self.物品选中 then
				self.物品[o]:置坐标(l * 51+self.x+143,h * 51+self.y+211)
				self.物品[o]:显示(dt,x,y,self.鼠标)
				if self.物品[o].物品~=nil then
					if self.物品[o].焦点 and not tp.消息栏焦点 then
						if self.物品[o].物品 ~= nil then
							tp.提示:道具行囊(x,y,self.物品[o].物品)
						end
						self.焦点 = true
					   	if mouseb(0) and self:炼妖物品(self.物品[o].物品.名称,self.物品[o].物品.参数) then
					   		if self.物品选中~=o then
					   		    self.物品选中=o
					   		end
					   end
					end
				end
			end
		end
	end
	if self.物品选中~=0 then
		self.物品[self.物品选中]:置坐标(self.x+236,self.y+104)
		self.物品[self.物品选中]:显示(dt,x,y,self.鼠标)
		if self.物品[self.物品选中].焦点 and not tp.消息栏焦点 then
			if self.物品[self.物品选中].物品 ~= nil then
				tp.提示:道具行囊(x,y,self.物品[self.物品选中].物品)
			end
			self.焦点 = true
			if mouseb(0) then
			self.物品选中=0
			end
		end
	end
	if self.动画~=nil then
	   self.动画:更新(dt)
	   self.动画:显示(self.x+90,self.y+230)
	end
	if self.选中~=0 then
	    zts:显示(self.x+281,self.y+218,(tp.队伍[1].宝宝列表[self.选中].炼妖次数 or 0))
	end
	if self.资源组[2]:事件判断() then
	    self:打开()
	elseif self.资源组[3]:事件判断() then
		if self.选中~=0 and self.物品选中~=0  then
			发送数据(5009,{格子=self.物品选中,验证码=tp.队伍[1].宝宝列表[self.选中].认证码})
		else
		   tp.提示:写入("#Y/请先选择召唤兽和炼妖物品。")
		end
	end

	if self.炼妖属性~="" then
	   zt:显示(self.x+381,self.y+144,self.炼妖属性)
	end




	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end
function 炼妖:炼妖物品(名称,参数)
	local 属性表={武帝袍="物理吸收",云罗帐="抗封印",雪蟾蜍="抗中毒",灵犀角="抗混乱",五溪散="抗昏睡",烈焰砂="抗火",霄汉鼎="抗风",沧海珠="抗水",蓝田玉="抗雷",辟邪珠="抗鬼火",忆梦符="抗遗忘"}




	if 名称=="武帝袍" or 名称=="云罗帐" or 名称=="雪蟾蜍" or 名称=="灵犀角" or 名称=="五溪散" or 名称=="烈焰砂" or 名称=="霄汉鼎"
	or 名称=="沧海珠" or 名称=="蓝田玉" or 名称=="盘古石" or 名称=="辟邪珠" or 名称=="忆梦符" or 名称=="卧龙丹" then
		if 名称~="盘古石" and 名称~="卧龙丹" then
		    self.炼妖属性=属性表[名称].." +"..参数.."%"
		elseif 名称=="盘古石"  then
		    self.炼妖属性="抗仙法 +"..(参数-2)*0.5 .."%"
		else
			self.炼妖属性=""
		end






		return true
	end
		return false
end
function 炼妖:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 炼妖:初始移动(x,y)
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

function 炼妖:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 炼妖
