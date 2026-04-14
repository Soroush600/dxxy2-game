
local 好友列表 = class()
local insert = table.insert
local tp
local qtx = 引擎.取大话头像
local zts
local zt
local bw = require("gge_bounding_box")(0,0,130,29)
local mouseb = 引擎.鼠标弹起

local function 深拷贝数据(数据, 已拷贝)
	if type(数据) ~= "table" then
		return 数据
	end
	已拷贝 = 已拷贝 or {}
	if 已拷贝[数据] ~= nil then
		return 已拷贝[数据]
	end
	local 副本 = {}
	已拷贝[数据] = 副本
	for k, v in pairs(数据) do
		副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
	end
	return setmetatable(副本, getmetatable(数据))
end

local function 单机整理好友数据(内容)
	if not 单机模式 or type(内容) ~= "table" then
		return 内容
	end
	local 数据 = 深拷贝数据(内容)
	数据.好友 = 数据.好友 or {}
	for i = 1, #数据.好友 do
		数据.好友[i].在线 = false
	end
	return 数据
end

function 好友列表:初始化(根)
	self.ID = 27
	self.x = 855
	self.y = 95
	self.xx = 0
	self.yy = 0
	self.注释 = "好友列表"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.战斗显示=1
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体粗
	zt=tp.字体表.普通字体_
end

function 好友列表:打开(内容)
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.数据=单机整理好友数据(内容)
		self.开始=1
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 好友列表:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1] = 资源:载入("image/000/12.png","图片"),--底图
	[2] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000227),0,0,3,true,true),--关闭
	[3] = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000229),0,0,3,true,true),--查找好友
	[4] = 按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000228),0,0,3,true,true),--添加好友
	[5] = 自适应.创建(4,2,130,10,1,3,nil,20),
	[6] = 自适应.创建(4,2,130,19,1,3,nil,20),
	[13]=资源:载入("image/000/13.png","图片"),--好友
	[14]=资源:载入("image/000/14.png","图片"),--群聊
	[15]=资源:载入("image/000/15.png","图片")--语音
	}
	for k=2,4 do
	self.资源组[k]:绑定窗口_(self.ID)
	end



	self.好友列表={}
	for i=1,#self.数据.好友 do
		local zy=qtx(self.数据.好友[i].模型)
		self.好友列表[#self.好友列表+1]=资源:载入(zy[5],"网易WDF动画",zy[1])
	end

end

function 好友列表:刷新好友列表(内容)
	self.数据=单机整理好友数据(内容)
	self.好友列表={}
	for i=1,#self.数据.好友 do
		local zy=qtx(self.数据.好友[i].模型)
		self.好友列表[#self.好友列表+1]=tp.资源:载入(zy[5],"网易WDF动画",zy[1])
	end


end
function 好友列表:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[2]:显示(self.x+143,self.y+8)
	self.资源组[3]:显示(self.x+40,self.y+470)
	self.资源组[4]:显示(self.x+10,self.y+470)
    self.资源组[13]:显示(self.x+4,self.y+48)
    self.资源组[14]:显示(self.x+58,self.y+49)
    self.资源组[15]:显示(self.x+106,self.y+49)
	zts:置颜色(白色):显示(self.x+8,self.y+77,"我的好友["..#self.数据.好友.."]" )
  local o = self.开始-1
	for i=1,12 do
		o=o+1
		if self.好友列表[o]~=nil and self.数据.好友[o]~=nil then
      if  self.数据.好友[o].在线 then--
        zt:置颜色(0xfffcf75e):显示(self.x+38,self.y+71+i*30,self.数据.好友[o].名称)
        zt:置颜色(0xfffcf75e):显示(self.x+38,self.y+85+i*30,"在线")
      else
        zt:置颜色(0xff555555):显示(self.x+38,self.y+71+i*30,self.数据.好友[o].名称)
        zt:置颜色(0xff555555):显示(self.x+38,self.y+85+i*30,"离线")
      end
		   bw:置坐标(self.x+8,self.y+71+i*30)
		if bw:检查点(x,y) and tp.所在窗口==self.ID then
		   self.资源组[5]:显示(self.x+3,self.y+69+i*30)
		   self.资源组[6]:显示(self.x+3,self.y+79+i*30)
		   self.焦点=true
			if mouseb(0) then
			  tp.窗口.好友消息:打开(self.数据.好友[o])
		    elseif mouseb(1) then
		    	if tp.窗口.好友查看.可视==false then
		    	    tp.窗口.好友查看:打开(self.数据.好友[o])
		    	else
					tp.窗口.好友查看:刷新数据(self.数据.好友[o])
		    	end

			end
		end
		self.好友列表[o]:置拉伸(self.x+8,self.y+71+i*30,self.x+8+25,self.y+71+25+i*30)
		self.好友列表[o]:显示(self.x+8,self.y+71+i*30)
		end
	end

	if x>self.x+5 and x<self.x+225 and y> self.y+100 and y< self.y+457 then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.开始>1 then
				self.开始=self.开始-1
			end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.开始<#self.好友列表-11 then
				self.开始=self.开始+1
			end
		end
	end
	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		tp.窗口.查找好友:打开()
	elseif self.资源组[4]:事件判断() then
		tp.鼠标.置鼠标("添加")
	end

end


function 好友列表:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 好友列表:初始移动(x,y)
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

function 好友列表:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 好友列表

