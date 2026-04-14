--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-09-13 14:03:40
--======================================================================--
local 场景类_点卡交易 = class()
local tp,点卡交易字体1,点卡交易字体2,点卡交易字体3,点卡交易字体5
local insert=table.insert
local qjq = 引擎.取金钱颜色
local 坐标={x={75,186},y={60,60}}
local 消耗丹石={400,1000}
local 消耗金钱={200000,500000}
local qz=math.floor
function 场景类_点卡交易:初始化(根)
	self.ID = 10015
	self.主背景宽度=500
    self.主背景高度=455
	self.x = qz((全局游戏宽度-500)/2)
    self.y = qz((全局游戏高度-455)/2)
	self.xx = 0
	self.yy = 0
	self.注释 = "点卡交易"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应
	self.主背景 = 资源:载入('Mapping.wdf',"网易WDF动画",0x00000029)
	self.我要买=按钮.创建(资源:载入('Mapping.wdf',"网易WDF动画",0x00000044),0,0,3,true,true,"我要买")
	self.我要卖=按钮.创建(资源:载入('Mapping.wdf',"网易WDF动画",0x00000044),0,0,3,true,true,"我要卖")
	self.积分抽奖=按钮.创建(资源:载入('Mapping.wdf',"网易WDF动画",0x00000044),0,0,3,true,true,"积分抽奖")
	self.我要买:置偏移(15,17)
	self.我要卖:置偏移(15,17)
	self.积分抽奖:置偏移(8,17)
	self.上方横条=自适应.创建(13,4,56,16,1,3)
	self.标题页 = 自适应.创建(13,4,56,16,1,3)
	self.标题背景=自适应.创建(13,4,56,16,1,3)
	self.上一页=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"上一页")
	self.下一页=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"下一页")
	self.页数背景=自适应.创建(13,4,56,16,1,3)
	self.购买售价=自适应.创建(13,4,96,16,1,3)
	self.总价现金=自适应.创建(13,4,126,16,1,3)
	self.道具底图=资源:载入('Interface.wda',"网易WDF动画",0x6686185D)
	self.点卡图标=资源:载入('item2.wdf',"网易WDF动画",0x00010000)
	self.点卡图标小=资源:载入('item2.wdf',"网易WDF动画",0x00001000)
	self.确定购买=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"确定购买")
	self.确定购买:置偏移(8,5)
	self.确定寄售=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"确定寄售")
	self.确定寄售:置偏移(8,5)
	self.介绍文本 = 根._丰富文本(388,29)
	self.介绍文本:添加元素("ms",根.包子表情动画[85])
	self.介绍文本:置文字(tp.字体表.普通字体12号)

	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('商城购买')
	总控件:置可视(true,true)
	self.购买输入框 = 总控件:创建输入("购买输入",0,0,88,17)
	self.购买输入框:置可视(false,false)
	self.购买输入框:置限制字数(8)
	self.购买输入框:置数字模式()
	self.购买输入框:屏蔽快捷键(true)
	self.购买输入框:置光标颜色(0xffffffff)
	self.购买输入框:置文字颜色(0xffffffff)

	self.寄售输入框 = 总控件:创建输入("寄售数量",0,0,88,17)
	self.寄售输入框:置可视(false,false)
	self.寄售输入框:置限制字数(8)
	self.寄售输入框:置数字模式()
	self.寄售输入框:屏蔽快捷键(true)
	self.寄售输入框:置光标颜色(0xffffffff)
	self.寄售输入框:置文字颜色(0xffffffff)

	self.售价输入框 = 总控件:创建输入("寄售价格",0,0,88,17)
	self.售价输入框:置可视(false,false)
	self.售价输入框:置限制字数(8)
	self.售价输入框:置数字模式()
	self.售价输入框:屏蔽快捷键(true)
	self.售价输入框:置光标颜色(0xffffffff)
	self.售价输入框:置文字颜色(0xffffffff)

	self.寄售数据={}
	self.点卡数据={}
	self.分页=0
	点卡交易字体1=tp.字体表.普通字体15号
	点卡交易字体2=tp.字体表.普通字体15号
	点卡交易字体3=tp.字体表.普通字体15号
end

function 场景类_点卡交易:打开(内容)
	if self.可视 then
		self.可视 = false
		self.分页=0
		self.购买输入框:置可视(false,false)
		self.寄售输入框:置可视(false,false)
		self.售价输入框:置可视(false,false)
		self.寄售数据={}
		self.点卡数据={}
	else
		self.x = qz((全局游戏宽度-456)/2)
		self.y = qz((全局游戏高度-527)/2)
		insert(tp.窗口_,self)
	    tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self.介绍文本:清空()
	    self.购买输入框:置可视(true,true)
	    self.购买输入框:置文本("")
	    self.寄售输入框:置可视(true,true)
	    self.寄售输入框:置文本("")
	    self.售价输入框:置可视(true,true)
	    self.售价输入框:置文本("")
	    self.寄售数据=内容.寄售数据
	    table.sort(self.寄售数据,function(a,b) return a.寄售价格<b.寄售价格 end )
		self.点卡数据=内容.点卡数据
	end
end

function 场景类_点卡交易:刷新(内容)
	self.寄售数据=内容.寄售数据
	table.sort(self.寄售数据,function(a,b) return a.寄售价格<b.寄售价格 end )
	self.点卡数据=内容.点卡数据
	self.购买输入框:置文本("")
	self.寄售输入框:置文本("")
	self.售价输入框:置文本("")
end

function 场景类_点卡交易:显示(dt,x,y)
	self.焦点 = false
	self.我要买:更新(x,y,self.分页~=1)
	self.我要卖:更新(x,y,self.分页~=2)
	self.积分抽奖:更新(x,y,self.分页~=3)
	self.上一页:更新(x,y)
	self.下一页:更新(x,y)
	self.确定购买:更新(x,y)
	self.确定寄售:更新(x,y)
	self.主背景:显示(self.x,self.y)
	点卡交易字体1:置颜色(0xffe8ddce)
	点卡交易字体1:显示(self.x+195,self.y+6,"点卡寄售")
	self.我要买:显示(self.x+30,self.y+35,true,"技能界面")
	self.我要卖:显示(self.x+126,self.y+35,true,"技能界面")
	self.积分抽奖:显示(self.x+224,self.y+35,true,"技能界面")
	self.上方横条:显示(self.x+30,self.y+75)
	if self.分页~=3 then
		self.标题背景:显示(self.x+35,self.y+105)
		self.标题页:显示(self.x+35,self.y+105)
	end
	if self.分页==1 then
		点卡交易字体2:置颜色(0xffd8ccb8)
		点卡交易字体2:显示(self.x+35,self.y+86,"正在售卖的散点")
		点卡交易字体2:置颜色(0xffe8ddce)
		点卡交易字体2:显示(self.x+72,self.y+108,"点数")
		点卡交易字体2:置颜色(0xffbba54b)
		点卡交易字体2:显示(self.x+182,self.y+108,"每点售价↑")
		点卡交易字体2:置颜色(0xffe8ddce)
		点卡交易字体2:显示(self.x+344,self.y+108,"总价")
		self.上一页:显示(self.x+152,self.y+334,true,"小号")
		self.下一页:显示(self.x+259,self.y+334,true,"小号")
		self.页数背景:显示(self.x+202,self.y+332)
		self.道具底图:显示(self.x+39,self.y+362)
		self.点卡图标:显示(self.x+40,self.y+363)
		self.购买售价:显示(self.x+172,self.y+363)
		self.购买售价:显示(self.x+172,self.y+394)
		self.总价现金:显示(self.x+310,self.y+363)
		self.总价现金:显示(self.x+310,self.y+394)
		点卡交易字体2:置颜色(0xffe8ddce)
		点卡交易字体2:显示(self.x+105,self.y+366,"购买点数")
		点卡交易字体2:显示(self.x+105,self.y+397,"每点售价")
		点卡交易字体2:显示(self.x+276,self.y+366,"总价")
		点卡交易字体2:显示(self.x+276,self.y+397,"现金")
		self.确定购买:显示(self.x+181,self.y+462,true,"技能界面")
		self.介绍文本:清空()
		self.介绍文本:添加文本("#灰色/温馨提示:#W/由金钱购买的点数#R/无法提现#W/,只可以兑换仙玉在#R/商城消费#W/,且兑换仙玉时不会获得#R/绑玉#W/奖励,也不会计入#R/累计充值#W/。#R/(可以购买特权)")
		self.介绍文本:显示(self.x+39,self.y+421)
		self.购买输入框:置坐标(self.x+176,self.y+366)
		self.控件类:更新(dt,x,y)
		self.控件类:显示(x,y)
		self.寄售输入框:置可视(false,false)
		self.售价输入框:置可视(false,false)
		self.购买输入框:置可视(true,true)
		local 排序组={}
		for i=1,6 do
			if self.寄售数据[i]~=nil then
				self.点卡图标小:显示(self.x+44,self.y+128+(i-1)*35)
				点卡交易字体3:置颜色(白色)
				点卡交易字体3:显示(self.x+74,self.y+137+(i-1)*35,self.寄售数据[i].寄售点数)
				点卡交易字体3:置颜色(引擎.取金钱颜色(self.寄售数据[i].寄售价格))
				点卡交易字体3:显示(self.x+187,self.y+137+(i-1)*35,formatnumberthousands(self.寄售数据[i].寄售价格))
				local 总价=self.寄售数据[i].寄售点数*self.寄售数据[i].寄售价格
				点卡交易字体3:置颜色(引擎.取金钱颜色(总价))
				点卡交易字体3:显示(self.x+325,self.y+137+(i-1)*35,formatnumberthousands(总价))
			end
		end
		local 每点售价=0
		if #self.寄售数据>=1 then
			每点售价=self.寄售数据[1].寄售价格
		end
		点卡交易字体3:置颜色(引擎.取金钱颜色(每点售价))
		点卡交易字体3:显示(self.x+178,self.y+399,formatnumberthousands(每点售价))
		点卡交易字体3:置颜色(引擎.取金钱颜色(tp.金钱))
		点卡交易字体3:显示(self.x+316,self.y+399,formatnumberthousands(tp.金钱))
		if self.购买输入框:取文本()~="" then
		    local 总价=tonumber(self.购买输入框:取文本())*每点售价
		    点卡交易字体3:置颜色(引擎.取金钱颜色(总价))
			点卡交易字体3:显示(self.x+316,self.y+368,formatnumberthousands(总价))
		end
		if self.确定购买:事件判断() then
			if self.购买输入框:取文本()~="" then
				if tonumber(self.购买输入框:取文本())>=0 then
					if 每点售价~=0 then
						发送数据(9.2,{点数=tonumber(self.购买输入框:取文本())})
					end
				end
			end
		end
	elseif self.分页==2 then
		点卡交易字体2:置颜色(0xffd8ccb8)
		点卡交易字体2:显示(self.x+35,self.y+86,"我正在寄售的点数")
		点卡交易字体2:置颜色(0xffe8ddce)
		点卡交易字体2:显示(self.x+72,self.y+108,"点数")
		点卡交易字体2:显示(self.x+122,self.y+108,"每点售价")
		点卡交易字体2:显示(self.x+224,self.y+108,"总价")
		点卡交易字体2:显示(self.x+321,self.y+108,"过期时间")
		if #self.点卡数据.寄售==0 then
			点卡交易字体3:置颜色(0xff999999)
			点卡交易字体3:显示(self.x+177,self.y+199,"没有寄售中的点数")
		else
			for i=1,#self.点卡数据.寄售 do
				self.点卡图标小:显示(self.x+44,self.y+128+(i-1)*35)
				点卡交易字体3:置颜色(白色)
				点卡交易字体3:显示(self.x+74,self.y+137+(i-1)*35,self.点卡数据.寄售[i].寄售点数)
				点卡交易字体3:置颜色(引擎.取金钱颜色(self.点卡数据.寄售[i].寄售价格))
				点卡交易字体3:显示(self.x+129,self.y+137+(i-1)*35,formatnumberthousands(self.点卡数据.寄售[i].寄售价格))
				local 总价=self.寄售数据[i].寄售点数*self.点卡数据.寄售[i].寄售价格
				点卡交易字体3:置颜色(引擎.取金钱颜色(总价))
				点卡交易字体3:显示(self.x+202,self.y+137+(i-1)*35,formatnumberthousands(总价))
				local 时间=self.点卡数据.寄售[i].寄售时间+21600
				点卡交易字体3:置颜色(白色)
				点卡交易字体3:显示(self.x+289,self.y+137+(i-1)*35,os.date("%Y-%m-%d %H:%M:%S",时间))
			end
		end
		self.道具底图:显示(self.x+39,self.y+362)
		self.点卡图标:显示(self.x+40,self.y+363)
		self.购买售价:显示(self.x+172,self.y+363)
		self.购买售价:显示(self.x+172,self.y+394)
		self.购买售价:显示(self.x+172,self.y+425)
		self.总价现金:显示(self.x+310,self.y+363)
		self.总价现金:显示(self.x+310,self.y+394)
		self.总价现金:显示(self.x+310,self.y+425)
		点卡交易字体2:置颜色(0xffe8ddce)
		点卡交易字体2:显示(self.x+105,self.y+366,"寄售点数")
		点卡交易字体2:显示(self.x+105,self.y+397,"每点售价")
		点卡交易字体2:显示(self.x+105,self.y+428,"我的点数")
		点卡交易字体2:显示(self.x+276,self.y+366,"总价")
		点卡交易字体2:显示(self.x+276,self.y+397,"押金")
		点卡交易字体2:显示(self.x+276,self.y+428,"现金")
		self.确定寄售:显示(self.x+181,self.y+462,true,"技能界面")
		self.寄售输入框:置坐标(self.x+176,self.y+367)
		self.售价输入框:置坐标(self.x+176,self.y+396)
		self.控件类:更新(dt,x,y)
		self.控件类:显示(x,y)
		self.购买输入框:置可视(false,false)
	    self.寄售输入框:置可视(true,true)
		self.售价输入框:置可视(true,true)
		点卡交易字体3:置颜色(0xffe8ddce)
		点卡交易字体3:显示(self.x+178,self.y+428,self.点卡数据.点数)
		if self.寄售输入框:取文本()~="" then
			if tonumber(self.寄售输入框:取文本())>self.点卡数据.点数 then
				self.寄售输入框:置文本(self.点卡数据.点数)
			end
		else
			self.寄售输入框:置文本(tonumber("0"))
		end
		if self.售价输入框:取文本()~="" and self.寄售输入框:取文本()~="" then
			local 总价=qz(tonumber(self.寄售输入框:取文本())*tonumber(self.售价输入框:取文本()))
			点卡交易字体3:置颜色(引擎.取金钱颜色(总价))
			点卡交易字体3:显示(self.x+315,self.y+368,formatnumberthousands(总价))
			local 押金=tonumber(self.寄售输入框:取文本())*50
			if 押金>=100000 then
				押金=100000
			end
			点卡交易字体3:置颜色(引擎.取金钱颜色(押金))
			点卡交易字体3:显示(self.x+315,self.y+399,formatnumberthousands(押金))
		end
		点卡交易字体3:置颜色(引擎.取金钱颜色(tp.金钱))
		点卡交易字体3:显示(self.x+315,self.y+430,formatnumberthousands(tp.金钱))
		if self.确定寄售:事件判断() then
			local 返回数据={}
			返回数据.点数=tonumber(self.寄售输入框:取文本())
			返回数据.单价=tonumber(self.售价输入框:取文本())
			返回数据.押金=qz(返回数据.点数*50)
			if 返回数据.点数~=0 and 返回数据.点数~="" and 返回数据.单价~=0 and 返回数据.单价~="" then
				发送数据(9.1,返回数据)
			end
		end
	end
	if self.购买输入框._已碰撞 or self.寄售输入框._已碰撞 or self.售价输入框._已碰撞 then
		self.焦点 = true
	end
	if self.分页==0 then
		self.分页=1
	end
	if self.我要买:事件判断() then
		self.分页=1
	    self.购买输入框:置文本("")
	elseif self.我要卖:事件判断() then
		self.分页=2
	    self.寄售输入框:置文本("")
	    self.售价输入框:置文本("")
	elseif self.积分抽奖:事件判断() then
		self.分页=3
		self.购买输入框:置可视(false,false)
		self.寄售输入框:置可视(false,false)
		self.售价输入框:置可视(false,false)
	end
end

function 场景类_点卡交易:检查点(x,y)
	if self.可视 and self.主背景:是否选中(x,y)  then
		return true
	end
end

function 场景类_点卡交易:初始移动(x,y)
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

function 场景类_点卡交易:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_点卡交易