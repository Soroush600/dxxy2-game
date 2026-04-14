-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 支援列表 = class()
local insert = table.insert
local tp
local zts,zt
local bw = require("gge_bounding_box")(0,0,125,19)
function 支援列表:初始化(根)
	self.ID = 47
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "支援列表"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体_
	zts=tp.字体表.普通字体
end

function 支援列表:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.开始=1
		self.选中=0
		if tp.窗口.召唤兽属性栏.选中~=0 then
		    self.选中=tp.窗口.召唤兽属性栏.选中
		end
		self.x=tp.窗口.召唤兽属性栏.x+375
		self.y=tp.窗口.召唤兽属性栏.y
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 支援列表:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000012),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[4]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[5]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[6]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[7] = 按钮(自适应.创建(13,4,18,16,1,3),0,0,3,true,true,"顶"),
	[8] = 按钮(自适应.创建(13,4,18,16,1,3),0,0,3,true,true,"底"),
	[9] = 自适应.创建(13,4,18,17,1,3),
	[10] = 自适应.创建(4,1,127,19,1,3,nil,18),
	[11] = 自适应.创建(5,1,127,19,1,3,nil,18),
	[12] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	}
	for k=2,8 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[12]:绑定窗口_(self.ID)
	self.资源组[7]:置偏移(-6,-1)
	self.资源组[8]:置偏移(-6,-1)
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 支援列表:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[12]:更新(x,y)
	self.资源组[2]:显示(self.x+199,self.y+4)
	self.资源组[3]:显示(self.x+161,self.y+44)
	self.资源组[4]:显示(self.x+161,self.y+234)
	self.资源组[5]:显示(self.x+188,self.y+84)
	self.资源组[6]:显示(self.x+188,self.y+113)
	self.资源组[7]:显示(self.x+188,self.y+167,nil,4)
	self.资源组[8]:显示(self.x+188,self.y+196,nil,4)
	self.资源组[12]:显示(self.x+32,self.y+283,true,nil,nil,tp.队伍[1].锁定首发~=nil,2)
	local o = self.开始-1
	for i=1,10 do
		o=o+1
		if tp.队伍[1].宝宝列表[o]~=nil then
			bw:置坐标(self.x+30,self.y+29+i*20)
			if self.选中==o then
			   self.资源组[11]:显示(self.x+30,self.y+27+i*20)
			end
			if bw:检查点(x,y) then
			self.资源组[10]:显示(self.x+30,self.y+27+i*20)
			if 引擎.鼠标弹起(左键) then
			    if self.选中~=o then
			       self.选中=o
					if tp.窗口.召唤兽属性栏.可视 then
			           tp.窗口.召唤兽属性栏.选中=self.选中
			           tp.窗口.召唤兽属性栏:置形象()
					end
			    end
			end
			end
			self.资源组[9]:显示(self.x+34,self.y+28+i*20)
			if o<10 then
			zt:置颜色(0xFFBBA54B):显示(self.x+39,self.y+30+i*20,o)
			else
			zt:置颜色(0xFFBBA54B):显示(self.x+35,self.y+30+i*20,o)
			end
			zt:置颜色(白色)
			if self.选中==o then
			zts:置颜色(0xFFBBA54B)
			end
			zts:显示(self.x+54,self.y+29+i*20,tp.队伍[1].宝宝列表[o].名称)
			zts:置颜色(白色)
		end
	end
	if self.资源组[3]:事件判断() then
		if self.开始>1 then
		    self.开始=self.开始-1
		end

	elseif self.资源组[4]:事件判断() then
	 	if self.开始<#tp.队伍[1].宝宝列表-9 then
	 	    self.开始=self.开始+1
	 	end
	elseif self.资源组[5]:事件判断() then
		if self.选中>1 then
		    self:排序(-1)
		else
			tp.提示:写入("#Y/请先选择可上移的召唤兽。")
		end
	elseif self.资源组[12]:事件判断() then
		发送数据(123)
	elseif self.资源组[6]:事件判断() then
		if self.选中<#tp.队伍[1].宝宝列表 then
		   self:排序(1)
		else
			tp.提示:写入("#Y/请先选择可下移的召唤兽。")
		end
	elseif self.资源组[2]:事件判断() then
		self:打开()
		return
	end











	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end
function 支援列表:排序(类型)
--tp.队伍[1].宝宝列表
	local a = self.选中
	local b = self.选中+类型
	self.选中=self.选中+类型
	发送数据(5010,{a=a,b=b})
	local bbx = tp.队伍[1].宝宝列表
	local abs = bbx[a]
	local bbs = bbx[b]
	bbx[a] = bbs
	-- self.临时潜力[a] = bba
	-- self.预览属性[a] = bbc
	bbx[b] = abs

if tp.窗口.召唤兽属性栏.可视 then

tp.窗口.召唤兽属性栏:刷新按钮()
tp.窗口.召唤兽属性栏.选中=self.选中
end



end
function 支援列表:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 支援列表:初始移动(x,y)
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

function 支援列表:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 支援列表
