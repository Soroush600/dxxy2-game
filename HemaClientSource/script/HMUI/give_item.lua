-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-20 12:27:54
local 给予类 = class()
local insert = table.insert
local floor = math.floor
local mousea = 引擎.鼠标弹起
local zts
local tp
function 给予类:初始化(根)
	self.ID = 33
	self.x = 250+floor(全局游戏x差/2)
	self.y = 120+floor(全局游戏y差/2)
	self.xx = 0
	self.yy = 0
	self.注释 = "给予类"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.包裹栏=1
	self.可移动 = true
	self.窗口时间 = 0
	self.选中=0
	self.开始=1
	self.银子=0
  	self.控件类 = require("ggeui/loader_class")()
  	self.控件类1 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	local 总控件1 = self.控件类1:创建控件('给予总控件1')
	总控件:置可视(true,true)
	总控件1:置可视(true,true)
	self.输入框 = 总控件:创建输入("数量输入",0,0,100,14)
	self.输入框:置数字模式()
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(5)

	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(0xFFFFFFFF)
	self.输入框:置文字颜色(0xFFFFFFFF)
	self.输入框2 = 总控件1:创建输入("银子输入",0,0,100,14)
	self.输入框2:置数字模式()
	self.输入框2:置可视(false,false)
	self.输入框2:置限制字数(9)
	self.输入框2:屏蔽快捷键(true)
	self.输入框2:置光标颜色(0xFFFFFFFF)
	self.输入框2:置文字颜色(白色)
	tp = 根
	zts=tp.字体表.大话字体3
end

function 给予类:打开(对象名称)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.开始=1
		self.可视 = false
		窗口音效(self.可视)
		self.物品 = nil
		self.输入框:置可视(false,false)
		self.输入框2:置可视(false,false)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.包裹栏=1
		self.开始=1
		self.选中=0
		self.名称=对象名称
		for q=1,120 do
		self.物品[q]:置物品(tp.道具列表[q])
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 给予类:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000348),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"给予"),
	[4] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
	[5] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[8] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹5
	}
	for k=2,8 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(3,-3)
	self.输入框:置可视(true,true)
	self.输入框:置文本(0)
	self.输入框2:置可视(true,true)
	self.输入框2:置文本("0")
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,120 do
	self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
end

function 给予类:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+341,self.y-1)
	self.资源组[3]:显示(self.x+268,self.y+285,nil,3)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y,self.包裹栏~=1)
	self.资源组[4]:显示(self.x+329,self.y+60,nil,nil,nil,self.包裹栏 ==1,2)
	if tp.队伍[1].转生==1 then
		self.资源组[5]:更新(x,y,self.包裹栏~=2)
		self.资源组[5]:显示(self.x+329,self.y+95,nil,nil,nil,self.包裹栏 ==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[5]:更新(x,y,self.包裹栏~=2)
		self.资源组[6]:更新(x,y,self.包裹栏~=3)
		self.资源组[5]:显示(self.x+329,self.y+95,nil,nil,nil,self.包裹栏 ==2,2)
		self.资源组[6]:显示(self.x+329,self.y+130,nil,nil,nil,self.包裹栏 ==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[5]:更新(x,y,self.包裹栏~=2)
		self.资源组[6]:更新(x,y,self.包裹栏~=3)
		self.资源组[7]:更新(x,y,self.包裹栏~=4)
		self.资源组[8]:更新(x,y,self.包裹栏~=5)
		self.资源组[5]:显示(self.x+329,self.y+95,nil,nil,nil,self.包裹栏 ==2,2)
		self.资源组[6]:显示(self.x+329,self.y+130,nil,nil,nil,self.包裹栏 ==3,2)
		self.资源组[7]:显示(self.x+329,self.y+165,nil,nil,nil,self.包裹栏 ==4,2)
		self.资源组[8]:显示(self.x+329,self.y+200,nil,nil,nil,self.包裹栏 ==5,2)
	end


	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 31 + self.x+1,h * 51 + 8 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
				if mousea(0) then
					--if self.物品[o].物品.不可交易==nil then
						if self.选中~=0 and self.选中~=o then
						    self.物品[self.选中].确定 = false
							self.选中=o
							self.物品[self.选中].确定 = true
						elseif self.选中==o then
							self.物品[self.选中].确定 = false
						    self.选中=0
						else
							self.选中=o
							self.物品[self.选中].确定 = true
						end
						if self.选中~=0 then
							if self.物品[self.选中].物品.数量~=nil then
							    self.输入框:置文本(self.物品[self.选中].物品.数量)
							else
							   self.输入框:置文本("1")
							end
						else
							self.输入框:置文本("")
						end

					--else
						--tp.提示:写入("#Y/该物品禁止交易")
					--end
				elseif mousea(1) then
					if self.选中~=0 then
					   self.物品[self.选中].确定 = false
					   self.选中=0
					   self.输入框:置文本("0")
					end
				end
			end
	 	end
	end

	if self.选中~=0 and self.物品[self.选中].物品~=nil then
		if self.输入框:取文本()~="" then
			if self.物品[self.选中].物品.数量==nil and self.输入框:取文本()+0~=1 then
			    tp.提示:写入("#Y/当前物品数量不足。")
			    self.输入框:置文本("1")
			elseif self.物品[self.选中].物品.数量~=nil and self.输入框:取文本()+0>self.物品[self.选中].物品.数量 then
			    tp.提示:写入("#Y/当前物品数量不足。")
			    self.输入框:置文本(self.物品[self.选中].物品.数量)
			end
		end
	end
	if self.输入框2:取文本()~="0"and self.输入框2:取文本()~="" then--
		if self.输入框2:取文本()+0>tp.金钱 then
           self.输入框2:置文本(tp.金钱)
		end
		self.银子=self.输入框2:取文本()+0
		银两显示(nil,self.银子,self.x+83,self.y+308)
	end
	self.输入框:置坐标(self.x+83,self.y+282)
	self.输入框2:置坐标(self.x+83,self.y+310)
    self.控件类:显示(x,y)
	self.控件类:更新(dt,x,y)
	self.控件类1:更新(dt,x,y)
	if self.输入框._已碰撞 then
	 	self.焦点 = true
	elseif self.输入框2._已碰撞 then
		self.焦点 = true
	end
	if self.资源组[3]:事件判断() then
		if self.选中~=0 or self.银子>0 then
			if self.输入框:取文本()~="" and self.输入框2:取文本()~=""  then
			发送数据(3715,{格子=self.选中,数量=self.输入框:取文本()+0,银子=self.输入框2:取文本()+0})
			self:打开()
			return
			else
				tp.提示:写入("#Y/请先填写给予数量和银两。")
			end
		else
		    tp.提示:写入("#Y/你想给对方点什么呢？")
		end

	elseif self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[4]:事件判断() then
		self.包裹栏=1
		self.开始=1
	elseif self.资源组[5]:事件判断() then
		self.包裹栏=2
		self.开始=25
	elseif self.资源组[6]:事件判断() then
		self.包裹栏=3
		self.开始=49
	elseif self.资源组[7]:事件判断() then
		self.包裹栏=4
		self.开始=73
	elseif self.资源组[8]:事件判断() then
		self.包裹栏=5
		self.开始=97
	end

	zts:置颜色(红色):显示(self.x+26,self.y+339,"对 象")
	zts:置颜色(0xFFBBA54B)
	zts:显示(self.x+76,self.y+339,self.名称)
	--print(x-self.x,y-self.y)
end

function 给予类:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 给予类:初始移动(x,y)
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

function 给予类:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 给予类
