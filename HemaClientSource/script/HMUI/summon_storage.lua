-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 召唤兽仓库 = class()
local insert = table.insert
local tp
local zts,zts2,zts3,zts4
local bw = require("gge_bounding_box")(0,0,123,19)
local bw2 = require("gge_bounding_box")(0,0,10,19)
local box = 引擎.画矩形
--local bw = require("gge_bounding_box")(0,0,142,19)
function 召唤兽仓库:初始化(根)
	self.ID = 61
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "召唤兽仓库"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体
	zts2 = tp.字体表.普通字体_
	zts3 = tp.字体表.大话字体2
	zts4 = tp.字体表.大话字体8
	self.身上开始=1
	self.仓库开始=1
	self.仓库列表={}
	self.身上选中=0
	self.仓库选中=0
	self.银子消耗=0
end

function 召唤兽仓库:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
        self.仓库选中=0
        self.身上选中=0
        self.银子消耗=0
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end
function 召唤兽仓库:刷新仓库列表(内容)
	self.仓库列表=内容
	self.身上选中=0
	self.仓库选中=0
	self.银子消耗=0
	--table.print(self.仓库列表)
end
function 召唤兽仓库:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1] = 资源:载入('hmui.wdf',"网易WDF动画",0x00000120),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[4] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[5] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[6] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[7] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"  寄 存"),
	[8] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"免费取回"),
	[9] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"交换"),

	[10]=自适应.创建(13,4,18,17,1,3),



	}
	for k=2,9 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[7]:置偏移(3,-3)
	self.资源组[8]:置偏移(3,-3)
	self.资源组[9]:置偏移(3,-3)
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 召唤兽仓库:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[2]:显示(self.x+491,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+202,self.y+162)
	self.资源组[4]:显示(self.x+202,self.y+292)
	self.资源组[5]:显示(self.x+453,self.y+162)
	self.资源组[6]:显示(self.x+453,self.y+292)
	self.资源组[7]:显示(self.x+84,self.y+319,nil,3)
	self.资源组[8]:显示(self.x+329,self.y+319,nil,3)
	self.资源组[9]:显示(self.x+230,self.y+248,nil,3)
	zts3:显示(self.x+335,self.y+145,"召唤兽("..#self.仓库列表.."/10)")
	zts3:显示(self.x+92,self.y+120,"当前页："..tostring(self.仓库开始))
	local o = self.仓库开始-1
	for i=1,7 do
		o=o+1
		if self.仓库列表[o]~=nil then
			bw:置坐标(self.x+305,self.y+145+i*20)
			bw2:置坐标(self.x+305+126,self.y+145+i*20)
			if o==self.仓库选中 then
				box(self.x+297,self.y+144+i*20,self.x+297+154,self.y+144+i*20+20,0xFF6b797b)
			end
			if bw:检查点(x,y) then
			   box(self.x+297,self.y+144+i*20,self.x+297+154,self.y+144+i*20+20,0xFF498e81)
			   if 引擎.鼠标弹起(左键) then
			      self.仓库选中=o
			   end
			end
			if bw2:检查点(x,y) then
			   box(self.x+297,self.y+144+i*20,self.x+297+154,self.y+144+i*20+20,0xFF498e81)
			   if 引擎.鼠标弹起(左键) then
			       发送数据(133,{编号=o})
			   end

			end
			if o==self.仓库选中 then
				zts4:置颜色(0xFFBBA54B)
			else
				zts4:置颜色(白色)
			end
			self.资源组[10]:显示(self.x+300,self.y+146+i*20)
			self.资源组[10]:显示(self.x+430,self.y+146+i*20)

			zts2:置颜色(0xFFBBA54B)
			zts2:显示(self.x+432,self.y+148+i*20,"详")
			if o<10 then
				zts2:显示(self.x+305,self.y+148+i*20,o)--35-40
			else
		    	zts2:显示(self.x+301,self.y+148+i*20,o)
			end
			zts2:置颜色(白色)
			zts4:显示(self.x+320,self.y+145+i*20,self.仓库列表[o]) --52-145
		end
	end
	local 召唤兽携带上限 = 0
	if type(tp.队伍[1].上限限制) == "table" then
		召唤兽携带上限 = tonumber(tp.队伍[1].上限限制.召唤兽携带 or 0) or 0
	end
	zts3:显示(self.x+79,self.y+145,"召唤兽("..#tp.队伍[1].宝宝列表.."/"..召唤兽携带上限..")")
	local oo = self.身上开始-1
	for i=1,7 do
		oo=oo+1
		if tp.队伍[1].宝宝列表[oo]~=nil then
			bw:置坐标(self.x+52,self.y+145+i*20)
			bw2:置坐标(self.x+52+126,self.y+145+i*20)
			if oo==self.身上选中 then
				box(self.x+45,self.y+144+i*20,self.x+45+154,self.y+144+i*20+20,0xFF6b797b)
			end

			if bw2:检查点(x,y) then
			   box(self.x+45,self.y+144+i*20,self.x+45+154,self.y+144+i*20+20,0xFF498e81)
			   if 引擎.鼠标弹起(左键) then
					if tp.窗口.召唤兽提示栏.可视 then
						tp.窗口.召唤兽提示栏:刷新召唤兽信息(tp.队伍[1].宝宝列表[oo])
					else
						tp.窗口.召唤兽提示栏:打开(tp.队伍[1].宝宝列表[oo])
					end
			   end
			end
			if bw:检查点(x,y) then
			   box(self.x+45,self.y+144+i*20,self.x+45+154,self.y+144+i*20+20,0xFF498e81)
			   if 引擎.鼠标弹起(左键) then
			      self.身上选中=oo
			   end
			end
			if oo==self.身上选中 then
				zts4:置颜色(0xFFBBA54B)
			else
				zts4:置颜色(白色)
			end
			zts4:显示(self.x+67,self.y+145+i*20,tp.队伍[1].宝宝列表[oo].名称) --52-145

			self.资源组[10]:显示(self.x+48,self.y+146+i*20)
			self.资源组[10]:显示(self.x+178,self.y+146+i*20)
			zts2:置颜色(0xFFBBA54B)
			if oo<10 then
				zts2:显示(self.x+53,self.y+148+i*20,oo)--35-40
			else
		    	zts2:显示(self.x+49,self.y+148+i*20,oo)
			end
			zts2:显示(self.x+180,self.y+148+i*20,"详")
			zts2:置颜色(白色)
		end
	end
	if self.身上选中~=0 and tp.队伍[1].宝宝列表[self.身上选中]~=nil then
	    self.银子消耗=tp.队伍[1].宝宝列表[self.身上选中].等级*10000
	end
	if self.仓库选中==0 then
	    zts3:显示(self.x+310,self.y+220,"请选择仓库召唤兽")
	end
	if self.身上选中==0 then
	    zts3:显示(self.x+84,self.y+350,"请选择身上召唤兽")
	end
	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[7]:事件判断() then
	    if self.身上选中~=0 then
	        发送数据(130,{编号=self.身上选中})
	        --self.身上选中=0
	    else
	    	tp.提示:写入("#Y/请先选择要寄存的召唤兽。")
	    end
	elseif self.资源组[8]:事件判断() then
	    if self.仓库选中~=0 then
	        发送数据(131,{编号=self.仓库选中})
	        --self.仓库选中=0
	    else
	    	tp.提示:写入("#Y/请先选择要取回的召唤兽。")
	    end
	elseif self.资源组[9]:事件判断() then
	    if self.仓库选中~=0 and self.身上选中~=0 then
	        发送数据(132,{取出编号=self.仓库选中,存入编号=self.身上选中})
	        --self.仓库选中=0
	        --self.身上选中=0
	    else
	    	tp.提示:写入("#Y/交换前请先各选择一只仓库与身上的召唤兽。")
	    end
	elseif self.资源组[3]:事件判断() then
		if self.身上开始>1 then
		   self.身上开始=self.身上开始-1
		end
	elseif self.资源组[4]:事件判断() then
		if self.身上开始<#tp.队伍[1].宝宝列表-6 then
		   self.身上开始=self.身上开始+1
		end
	elseif self.资源组[5]:事件判断() then
		if self.仓库开始>1 then
		   self.仓库开始=self.仓库开始-1
		end
	elseif self.资源组[6]:事件判断() then
		if self.仓库开始<#self.仓库列表-6 then
		   self.仓库开始=self.仓库开始+1
		end
	end
	银两显示(zts,tp.金钱,self.x+344,self.y+110)
	银两显示(zts,self.银子消耗,self.x+145,self.y+110)

end

function 召唤兽仓库:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 召唤兽仓库:初始移动(x,y)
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

function 召唤兽仓库:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 召唤兽仓库
