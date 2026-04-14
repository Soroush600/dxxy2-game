-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 排行 = class()
local insert = table.insert
local tp
local zts
function 排行:初始化(根)
	self.ID = 48
	self.x = 0
	self.y = 0
	self.xx = 0
	self.yy = 0
	self.注释 = "排行"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
end

function 排行:打开(数据)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		return
	else
		self.临时数据=数据
		table.sort(self.临时数据,function(a,b) return a.初血>b.初血 end )
		self.开始=1
		self.状态=1
		insert(tp.窗口_,self)
		self:加载数据()

		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	end
end

function 排行:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0xDC217C1C),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"初血"),
	[4]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"初法"),
	[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"初攻"),
	[6]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"初敏"),
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--列表上返
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--列表下返
	}
	for k=2,8 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 排行:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	--self.资源组[2]:显示(self.x+361,self.y-1)--x=地图宽度-25
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[3]:显示(self.x+60,self.y+18)--60-18 260-18 460-18 660-18
	self.资源组[4]:显示(self.x+260,self.y+18)
	self.资源组[5]:显示(self.x+460,self.y+18)
	self.资源组[6]:显示(self.x+660,self.y+18)
	self.资源组[7]:显示(self.x+735,self.y+69)
	self.资源组[8]:显示(self.x+735,self.y+519)
	local o = self.开始-1
	for i=1,25 do
		o=o+1
		if self.临时数据[o]~=nil then
		    zts:显示(self.x+50,self.y+30+i*20,o.."  初血"..self.临时数据[o].初血.."         初法"..self.临时数据[o].初法.."         初攻"..self.临时数据[o].初攻.."        初敏"..self.临时数据[o].初敏.."        拥有id"..self.临时数据[o].id.."        拥有账号"..self.临时数据[o].账号)
		end

	end
	if self.资源组[7]:事件判断() then
		self.开始=self.开始-25
	elseif self.资源组[8]:事件判断() then
	    self.开始=self.开始+25
	elseif self.资源组[3]:事件判断() then
table.sort(self.临时数据,function(a,b) return a.初血>b.初血 end )
	elseif self.资源组[4]:事件判断() then
table.sort(self.临时数据,function(a,b) return a.初法>b.初法 end )
	elseif self.资源组[5]:事件判断() then
table.sort(self.临时数据,function(a,b) return a.初攻>b.初攻 end )
	elseif self.资源组[6]:事件判断() then
table.sort(self.临时数据,function(a,b) return a.初敏>b.初敏 end )
	end



	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 排行:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 排行:初始移动(x,y)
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

function 排行:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 排行