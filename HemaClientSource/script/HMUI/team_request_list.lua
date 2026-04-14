
local 队伍申请列表类 = class()
local insert = table.insert
local remove = table.remove
local floor = math.floor
local tp,zts,zts1
local bw = require("gge_bounding_box")(0,0,270,20)
local 颜色表 = 人物名称颜色表
local mouseb = 引擎.鼠标弹起

local function 单机提示队伍功能()
	return false
end

function 队伍申请列表类:初始化(根)
   self.ID = 12
	self.x = 160
	self.y = 80
	self.xx = 0
	self.yy = 0
	self.注释 = "队伍申请列表类"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	self.开始=1
	tp = 根
	--self.队伍格子 = {}
	zts=tp.字体表.普通字体16
end

function 队伍申请列表类:刷新(数据)
	self.队伍数据=数据
	self.选中人物=0
end

function 队伍申请列表类:打开(数据)
	if self.可视 then
		self.选中人物 = 0
		self.可视 = false
		self.资源组 = nil
		self.队伍数据={}
		self.开始=1
		窗口音效(false)
		return
	else
		insert(tp.窗口_,self)
		窗口音效(true)
		local 按钮 = tp._按钮
		local 自适应 = tp._dh自适应1
		self.开始=1
		self.资源组 = {
			[1] = tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000021),
			[2] = 按钮(tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
			[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"允许"),
			[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"拒绝"),
			[5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"清空"),
			[6] = 按钮(tp.资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--↑
			[7] = 按钮(tp.资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--↓
			[8] = 自适应.创建(4,1,270,19,1,3,nil,20),
			[9] = 自适应.创建(5,1,270,19,1,3,nil,20),
		}
		 for n=2,7 do
		 	if n>2 and n <6 then
		 	 self.资源组[n]:置偏移(3,-3)
		 	end
		 	self.资源组[n]:绑定窗口_(12)
		 end
		self.队伍数据=数据
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self.选中人物=0
	end
end
function 队伍申请列表类:更新(dt)end

function 队伍申请列表类:显示(dt,x,y)
	self.焦点=false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+325,self.y-1)
	self.资源组[3]:显示(self.x+41,self.y+237,nil,3)
	self.资源组[4]:显示(self.x+143,self.y+237,nil,3)
	self.资源组[5]:显示(self.x+245,self.y+237,nil,3)
	self.资源组[6]:显示(self.x+303,self.y+69)--303-69-209
	self.资源组[7]:显示(self.x+303,self.y+209)
	local o = self.开始-1
	local 点击事件=false
	for i=1,7 do
		o=o+1
		if self.队伍数据[o]~=nil  then
			bw:置坐标(self.x+28,self.y+54+i*21)
			if self.选中人物==o then
			    self.资源组[9]:显示(self.x+28,self.y+52+i*21)
			end
			if bw:检查点(x,y) then
				self.资源组[8]:显示(self.x+28,self.y+52+i*21)
				if mouseb(0) then
					if self.选中人物==o then
					self.选中人物=0
					else
					self.选中人物=o
					end
				end
			end
			zts:置颜色(颜色表[self.队伍数据[o].转生+1])
			if self.队伍数据[o].飞升~=nil then
			    zts:置颜色(ARGB(200,75,0,108))
			end
			zts:显示(self.x+48,self.y+54+i*21,self.队伍数据[o].名称)
			zts:显示(self.x+159,self.y+54+i*21,self.队伍数据[o].等级)
			zts:显示(self.x+225,self.y+54+i*21,self.队伍数据[o].种族)
			zts:显示(self.x+275,self.y+54+i*21,self.队伍数据[o].性别)
		end
	end
	if self.资源组[3]:事件判断() then --同意
		if self.选中人物==0 then
			tp.提示:写入("#Y/请先选择一条入队申请。")
			return
		end
		if 单机提示队伍功能() then
			return
		end
		发送数据(4004,{序列=self.选中人物})
		self.选中人物=0
	elseif self.资源组[4]:事件判断() then --拒绝
		if self.选中人物==0 then
			tp.提示:写入("#Y/请先选择一条入队申请。")
			return
		end
		if 单机提示队伍功能() then
			return
		end
		发送数据(4005,{序列=self.选中人物})
		self.选中人物=0
	elseif self.资源组[5]:事件判断() then --清空
		if 单机提示队伍功能() then
			return
		end
		发送数据(4014)
		self.开始=1
		self.选中人物=0
	end
	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[6]:事件判断() then
		if self.开始>1 then
		    self.开始=self.开始-1
		end

	elseif self.资源组[7]:事件判断() then
	   	if self.开始<#self.队伍数据 then
	   	    self.开始=self.开始+1
	   	end
	end
	if self.开始>#self.队伍数据 then
	    self.开始=#self.队伍数据
	end
end

function 队伍申请列表类:检查点(x,y)
	if self.可视 and self.资源组 ~=nil and  self.资源组[1]:是否选中(x,y)  then
		return true
	else
		return false
	end
end

function 队伍申请列表类:初始移动(x,y)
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

function 队伍申请列表类:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 队伍申请列表类
