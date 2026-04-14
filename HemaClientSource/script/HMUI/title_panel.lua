-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 称谓 = class()
local insert = table.insert
local bw = require("gge_bounding_box")(0,0,184,20)
local mouseb = 引擎.鼠标弹起
local tp
local zts
function 称谓:初始化(根)
	self.ID = 50
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "称谓"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.选中=0
	self.开始=1
	tp = 根
	zts=tp.字体表.普通字体
end

function 称谓:打开()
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
		for i=1,#tp.队伍[1].称谓 do
			if tp.队伍[1].称谓[i]==tp.队伍[1].当前称谓  then
			    self.选中=i
			end
		end
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 称谓:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000010),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,100,26,1,3),0,0,3,true,true,"更改称谓"),
	[4]= 按钮(自适应.创建(12,4,100,26,1,3),0,0,3,true,true,"隐藏称谓"),
	[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"删除"),
	[6]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[8] = 自适应.创建(4,1,184,19,1,3,nil,20),
	[9] = 自适应.创建(5,1,184,19,1,3,nil,20),


	}
	self.资源组[3]:置偏移(3,-3)
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)
	for k=2,2 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
end
function 称谓:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[2]:显示(self.x+241,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+127,self.y+329,nil,3)--127-329   358 39-343
	self.资源组[4]:显示(self.x+127,self.y+358,nil,3)
	self.资源组[5]:显示(self.x+39,self.y+343,nil,3)
	self.资源组[6]:显示(self.x+216,self.y+88)--216-88 198
	self.资源组[7]:显示(self.x+216,self.y+198)
	zts:显示(self.x+104,self.y+48,tp.队伍[1].当前称谓)
	local o = self.开始-1
	for i=1,6 do--#tp.队伍[1].称谓
		o=o+1
		if tp.队伍[1].称谓[o]~=nil then
			bw:置坐标(self.x+30,self.y+72+i*20)
			if self.选中==o then
				self.资源组[9]:显示(self.x+30,self.y+72+i*20)
			end
			if tp.所在窗口==self.ID then
				if bw:检查点(x,y) then
					self.资源组[8]:显示(self.x+30,self.y+72+i*20)
				    if mouseb(0) then
				        self.选中=o
				    end
				end
			end
		    zts:显示(self.x+40,self.y+74+i*20,tp.队伍[1].称谓[o])
		end
	end

	if self.资源组[3]:事件判断() then
		if tp.队伍[1].称谓[self.选中]~=nil then
			tp.场景.人物.称谓偏移 = 生成XY(tp.字体表.人物字体_:取宽度(tp.队伍[1].称谓[self.选中]) / 2,-15)
			发送数据(31,{称谓ID=self.选中})
		else
			tp.提示:写入("#Y/请先选择要佩戴的称谓。")
		end
	elseif self.资源组[4]:事件判断() then
		tp.当前称谓 = "无称谓"
		发送数据(31,{称谓ID=0})
	elseif self.资源组[6]:事件判断() then
		if self.开始>1 then
		    self.开始=self.开始-1
		end
	elseif self.资源组[7]:事件判断() then
		if self.开始<#tp.队伍[1].称谓-5 then
		   self.开始=self.开始+1
		end
	elseif self.资源组[2]:事件判断() then
		self:打开()
		return false



	elseif self.资源组[5]:事件判断() then
		if tp.队伍[1].称谓[self.选中]~=nil then
        	发送数据(37,{称谓ID=self.选中})
		else
			tp.提示:写入("#Y/请先选择要删除的称谓。")
		end


	elseif self.资源组[7]:事件判断() then
		if tp.队伍[1].称谓[self.选中] == nil then

		end
	end
end

function 称谓:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 称谓:初始移动(x,y)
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

function 称谓:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 称谓
