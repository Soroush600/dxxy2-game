
local 快捷日常 = class()
local insert = table.insert
local tp
local zt,zts
function 快捷日常:初始化(根)
	self.ID = 201
	self.x = 110
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "快捷日常"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 快捷日常:打开(内容)
	if self.可视 then
		--self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.x = 全局游戏宽度/2-350
		self.y = 全局游戏高度/2-250
		insert(tp.窗口_,self)
		self:加载数据()
		self.数据=内容
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end



function 快捷日常:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1] = 资源:载入("image/000/22.png","图片"),
	[2] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
    [3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),
	[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),
	[5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),
	[6] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),
	[7] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),
	}
    for n=2,7 do
	 	self.资源组[n]:绑定窗口_(201)
	end
	for k=3,7 do
	 	self.资源组[k]:置偏移(3,-5)
	end
	zt=tp.字体表.普通字体14号
	zts=tp.字体表.汉仪楷体16号
end
function 快捷日常:刷新(数据)
   self.数据=数据
end
function 快捷日常:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+530,self.y+1)
	zts:置颜色(0xFFBBA54B):显示(self.x+97,self.y+92,"钟馗抓鬼")
	zts:置颜色(0xFFBBA54B):显示(self.x+97,self.y+152,"天庭除妖")
	zts:置颜色(0xFFBBA54B):显示(self.x+97,self.y+214,"超度鬼王")
	zts:置颜色(0xFFBBA54B):显示(self.x+97,self.y+276,"击退修罗")
	zts:置颜色(0xFFBBA54B):显示(self.x+97,self.y+336,"域外降魔")
	zt:置颜色(0xFFBBA54B):显示(self.x+97,self.y+117,"组队/单人           全天".."           已完成:"..self.数据.小鬼.."/".."1000")
	zt:置颜色(0xFFBBA54B):显示(self.x+97,self.y+178,"组队/单人           全天".."           已完成:"..self.数据.天庭.."/".."600")
	zt:置颜色(0xFFBBA54B):显示(self.x+97,self.y+239,"组队/单人           全天".."           已完成:"..self.数据.鬼王.."/".."800")
	zt:置颜色(0xFFBBA54B):显示(self.x+97,self.y+300,"组队/单人           全天".."           已完成:"..self.数据.修罗.."/".."1200")
	zt:置颜色(0xFFBBA54B):显示(self.x+97,self.y+361,"组队/单人           全天".."           已完成:"..self.数据.降魔.."/".."1200")
	self.资源组[3]:显示(self.x+466,self.y+98,nil,3)
	self.资源组[4]:显示(self.x+466,self.y+160,nil,3)
	self.资源组[5]:显示(self.x+466,self.y+220,nil,3)
	self.资源组[6]:显示(self.x+466,self.y+282,nil,3)
	self.资源组[7]:显示(self.x+466,self.y+344,nil,3)
    if  self.资源组[3]:事件判断() then
      if self.数据.小鬼>=1000 then
      	tp.提示:写入("#R/你今日的自动次数已用完，请明天再来。#24")
      else
       发送数据(3790)
      end
	elseif  self.资源组[4]:事件判断() then
       if self.数据.天庭>=600 then
      	tp.提示:写入("#R/你今日的自动次数已用完，请明天再来。#24")
      else
       发送数据(3791)
      end
	elseif  self.资源组[5]:事件判断() then
		if self.数据.鬼王>=800 then
      	tp.提示:写入("#R/你今日的自动次数已用完，请明天再来。#24")
      else
       发送数据(3792)
      end
	elseif  self.资源组[6]:事件判断() then
		if self.数据.修罗>=1200 then
      	tp.提示:写入("#R/你今日的自动次数已用完，请明天再来。#24")
      else
       发送数据(3793)
      end
	elseif  self.资源组[7]:事件判断() then
		if self.数据.降魔>=1200 then
      	tp.提示:写入("#R/你今日的自动次数已用完，请明天再来。#24")
      else
       发送数据(3794)
      end
    end
	if self.资源组[2]:事件判断() then
    self:打开()
	end
	--print(x-self.x,y-self.y)
end

function 快捷日常:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 快捷日常:初始移动(x,y)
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

function 快捷日常:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 快捷日常

