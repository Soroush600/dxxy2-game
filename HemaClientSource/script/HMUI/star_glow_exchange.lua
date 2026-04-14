-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-21 02:04:57
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 星芒兑换 = class()
local insert = table.insert
local tp,格子,星芒兑换标题,星芒兑换字体1,星芒兑换字体2,星芒兑换字体3,星芒兑换字体4
local 兑换消耗={随机地煞星符=50,炼星石=50,演星册=30,观星册=15,易象符=5,浑天石=5}

function 星芒兑换:初始化(根)
	self.ID = 51
	self.x = 160
	self.y = 160
	self.xx = 0
	self.yy = 0
	self.注释 = "星芒兑换"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	tp = 根
	格子 = tp._物品格子
	星芒兑换字体1=tp.字体表.汉仪楷体18号
	星芒兑换字体2=tp.字体表.普通字体13号
	星芒兑换字体3=tp.字体表.普通字体27号粗体
	星芒兑换字体4=tp.字体表.普通字体14号

	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("摊位输入",0,0,100,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(12)
	self.输入框:置数字模式()
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(白色)
	self.输入框:置文字颜色(白色)
end

function 星芒兑换:打开(数据)
	if self.可视 then
		self.输入框:置可视(false,false)
		self.可视 = false
		return
	else
		self.x = ((全局游戏宽度-382)/2)
		self.y = ((全局游戏高度-325)/2)
		self.数据=数据
		self.物品 = {}
		for i=1,#self.数据 do
			self.物品[i] = 格子.创建(0,0,i,"星芒兑换")
			self.物品[i]:置物品(self.数据[i])
		end
		self.选中=1
		self.数量=0
		self:加载资源()
		self.输入框:置可视(true,true)
		self.输入框:置文本(1)
		insert(tp.窗口_,self)
	    tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 星芒兑换:加载资源()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	self.主背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000025)
	self.兑换=按钮(自适应.创建(12,4,46,23,1,3),0,0,3,true,true,"兑换")
	self.关闭=按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true)

	self.兑换:置偏移(2,2)
end

function 星芒兑换:显示(dt,x,y)
	self.焦点 = false
	self.兑换:更新(x,y)
	self.关闭:更新(x,y)
	self.主背景:显示(self.x,self.y)
	self.兑换:显示(self.x+163,self.y+254,nil,6)
	self.关闭:显示(self.x+332,self.y+1)
	local o=0
	for h=1,2 do
		for l=1,6 do
			o=o+1
			if self.物品[o]~=nil then
			    self.物品[o]:置坐标(self.x+21+(l-1)*51,self.y+56+(h-1)*51)
				self.物品[o]:显示(dt,x,y,self.鼠标)
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
					if 引擎.鼠标弹起(0) then
					    if self.物品[o].物品~=nil then
					    	self.选中=o
							self.物品[self.选中].确定=true
							self.输入框:置文本(1)
					    end
					end
					self.焦点 = true
				end
				if self.选中~=o then
					self.物品[o].确定=false
				end
			end
		end
	end
	local 数量=0
	if self.输入框:取文本()~=nil and self.输入框:取文本()~="" then
	    数量=self.输入框:取文本()+0
	end
	if type(数量)~="number" then
		self.输入框:置文本(1)
	end
	local 临时道具=格子.创建(0,0,1,"临时道具")
	if self.选中~=0 and self.物品[self.选中]~=nil then
	    临时道具:置物品(self.物品[self.选中].物品.名称)
	    if 临时道具.物品~=nil then
			临时道具:置坐标(self.x+57,self.y+192)
			临时道具:显示(dt,x,y,self.鼠标)
			if 临时道具.焦点 and not tp.消息栏焦点 then
				tp.提示:道具行囊(x,y,临时道具.物品)
			end
			self.输入框:置坐标(self.x+186,self.y+201)
			self.控件类:更新(dt,x,y)
			if self.输入框._已碰撞 then
				self.焦点 = true
			end
			self.控件类:显示(x,y)
			local 总价=兑换消耗[临时道具.物品.名称]*数量
			if 总价<=tp.队伍[1].积分组.星芒 then
				星芒兑换字体2:置颜色(黄色):显示(self.x+180,self.y+225,"："..总价.."/"..tp.队伍[1].积分组.星芒)
			else
				星芒兑换字体2:置颜色(红色):显示(self.x+180,self.y+225,"："..总价.."/"..tp.队伍[1].积分组.星芒)
			end
	    end
	end

	if self.关闭:事件判断() then
	    self:打开()
	    return
	elseif self.兑换:事件判断() then
		if self.选中~=0 and self.物品[self.选中]~=nil then
		    发送数据(70,{名称=self.物品[self.选中].物品.名称,数量=数量})
		else
			tp.提示:写入("#Y/请先选择要兑换的物品。")
		end
	end
end

function 星芒兑换:检查点(x,y)
	if self.可视 and self.主背景:是否选中(x,y) then
		return true
	else
		return false
	end
end

function 星芒兑换:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.可视 and self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 星芒兑换:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 星芒兑换
