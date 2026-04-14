-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-18 20:12:16
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 作坊总管 = class()
local insert = table.insert
local qjq = 引擎.取金钱颜色
local zts1
local zts
local zts3
local zts2
local tp
function 作坊总管:初始化(根)
	self.ID = 14
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "作坊总管"
	self.可视 = false
	self.鼠标 = true
	self.开关组={}
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.下拉=false
	self.状态=1
	self.次数=1
	self.名称组={"步摇坊（帽子）","湛卢坊（武器）","七巧坊（衣服）","生莲坊（鞋子）","同心坊（项链）","炼器坊"}
	self.名称组2={"步摇坊","湛卢坊","七巧坊","生莲坊","同心坊","炼器坊"}
	self.名称组3={"帽子","武器","衣服","鞋子","项链","武器、神兵、仙器"}
	self.介绍={
[1]="#W/      (可炼化帽子）\n\n步摇坊对应#Y/帽子#W/生产。(每次生产会消耗10点体力)作用:打造i1~16级、炼化1~16级、追加1~10级的帽子。还可以找到洛阳（19.113）处乐坊内的胜天籁制作可交易的步摇坊秘籍。",
[2]="#W/      (可炼化武器）\n\n湛卢坊对应#Y/武器#W/生产。(每次生产会消耗10点体力)作用:打造i1~16级、炼化1~16级、追加1~10级的武器。还可以找到洛阳（19.113）处乐坊内的胜天籁制作可交易的湛卢坊秘籍。",
[3]="#W/      (可炼化衣服）\n\n七巧坊对应#Y/衣服#W/生产。(每次生产会消耗10点体力)作用:打造i1~16级、炼化1~16级、追加1~10级的衣服。还可以找到洛阳（19.113）处乐坊内的胜天籁制作可交易的七巧坊秘籍。",
[4]="#W/      (可炼化鞋子）\n\n生莲坊对应#Y/鞋子#W/生产。(每次生产会消耗10点体力)作用:打造i1~16级、炼化1~16级、追加1~10级的鞋子。还可以找到洛阳（19.113）处乐坊内的胜天籁制作可交易的生莲坊秘籍。",
[5]="#W/      (可炼化项链）\n\n同心坊对应#Y/项链#W/生产。(每次生产会消耗10点体力)作用:打造i1~16级、炼化1~16级、追加1~10级的项链。还可以找到洛阳（19.113）处乐坊内的胜天籁制作可交易的同心坊秘籍。",
[6]="#W/ (可炼化武器、神兵、仙器)\n\n作用:武器开光、炼器需要通过“炼器坊”进行操作。(每次生产会消耗10点体力)\n加入条件:任意一个作坊达到7段后,可以加入炼器坊(费用:100W )\n注:炼器坊不设置段位、等级。",

}
	tp = 根
	zts1 = tp.字体表.大话字体2
	zts2 = tp.字体表.普通字体
	zts3 = tp.字体表.普通字体__
	zts=require("gge_text_class").创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 20,true,false,true)
	self.丰富文本 = 根._丰富文本(180,400)

end

function 作坊总管:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 作坊总管:加载数据()

	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000220),--大背景
	[2] =资源:载入('dhdh.wdf',"网易WDF动画",0x00000221),--下拉背景
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[4] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000222),0,0,3,true,true),--头
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000223),0,0,3,true,true),--武器
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000224),0,0,3,true,true),--衣服
	[7] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000225),0,0,3,true,true),--鞋子
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000226),0,0,3,true,true),--项链
	[9] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000223),0,0,3,true,true),--炼器
	[10] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下啦
	[11] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--商贩
	[12] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下凡
	[13] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"加入"),
	[14] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"加入"),
	[15] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"加入"),
	[16] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"加入"),
	[17] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"加入"),
	[18] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"加入"),
	[19] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"脱离"),
	[20] = 按钮(自适应.创建(13,4,51+18,16,1,3),0,0,3,true,true,"提升熟练"),
	[21] = 按钮(自适应.创建(13,4,51+18,16,1,3),0,0,3,true,true,"提升等级"),
	[22] = 按钮(自适应.创建(13,4,51+18,16,1,3),0,0,3,true,true,"提升段位"),
	[23]=按钮类.创建("image/001/0015.png",3,"1次",3,nil,"白色2",17,nil,75),
	[24]=按钮类.创建("image/001/0015.png",3,"5次",3,nil,"白色2",17,nil,75),
	[25]=按钮类.创建("image/001/0015.png",3,"10次",3,nil,"白色2",17,nil,75),
	[26] =资源:载入('dhdh.wdf',"网易WDF动画",0x00000227),
	[27] =自适应.创建(4,1,78,19,1,3,nil,18),
}
	for i=13,19 do
		self.资源组[i]:置偏移(-4,-1)
	end
	self.资源组[20]:置偏移(0,-1)
	self.资源组[21]:置偏移(0,-1)
	self.资源组[22]:置偏移(0,-1)
	for i=3,22 do
		self.资源组[i]:绑定窗口_(14)
	end
	self:切换状态()
end

function 作坊总管:刷新数据(数据)
	self.临时数据=数据
	for i=1,6 do
	self.开关组[i]=数据[i].开关
	end
end
function 作坊总管:切换状态()
	self.丰富文本:清空()
	if self.开关组[self.状态]==false then
	self.丰富文本:添加文本(self.介绍[self.状态])
	else
		if self.状态==6 then
		self.丰富文本:添加文本(self.介绍[self.状态])
		end
	end

	self.下拉=false
end
function 作坊总管:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[3]:显示(self.x+436,self.y-1)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y,self.状态 ~=1)
	self.资源组[5]:更新(x,y,self.状态 ~=2)
	self.资源组[6]:更新(x,y,self.状态 ~=3)
	self.资源组[7]:更新(x,y,self.状态 ~=4)
	self.资源组[8]:更新(x,y,self.状态 ~=5)
	self.资源组[9]:更新(x,y,self.状态 ~=6)
	self.资源组[4]:显示(self.x+26,self.y+57,true,nil,nil,self.状态 ==1,2)
	self.资源组[5]:显示(self.x+26,self.y+123,true,nil,nil,self.状态 ==2,2)
	self.资源组[6]:显示(self.x+26,self.y+189,true,nil,nil,self.状态 ==3,2)
	self.资源组[7]:显示(self.x+26,self.y+255,true,nil,nil,self.状态 ==4,2)
	self.资源组[8]:显示(self.x+26,self.y+321,true,nil,nil,self.状态 ==5,2)
	self.资源组[9]:显示(self.x+26,self.y+407,true,nil,nil,self.状态 ==6,2)
	if self.资源组[4]:事件判断() then
		self.状态=1
		self:切换状态()
	elseif self.资源组[5]:事件判断() then
		self.状态=2
		self:切换状态()
	elseif self.资源组[6]:事件判断() then
		self.状态=3
		self:切换状态()
	elseif self.资源组[7]:事件判断() then
		self.状态=4
		self:切换状态()
	elseif self.资源组[8]:事件判断() then
		self.状态=5
		self:切换状态()
	elseif self.资源组[9]:事件判断() then
		self.状态=6
		self:切换状态()
	elseif self.资源组[3]:事件判断() then
		self:打开()
		return
	end

	for i=1,5 do
		if self.开关组[i] then--
			zts1:置颜色(0xFFBBA54B):显示(self.x+98,self.y+65+66*i-66,self.名称组[i])
			zts3:置颜色(0xFFBBA54B):显示(self.x+98,self.y+65+18+66*i-66,"段位: "..self.临时数据[i].段位)
			zts3:置颜色(0xFFBBA54B):显示(self.x+98,self.y+65+36+66*i-66,"等级: "..self.临时数据[i].等级)

		else
			self.资源组[i+12]:更新(x,y)
			self.资源组[i+12]:显示(self.x+98,self.y+87+66*i-66,nil,4)
			zts1:置颜色(0xFF666666):显示(self.x+98,self.y+65+66*i-66,self.名称组[i])
			if self.资源组[i+12]:事件判断() then
			   发送数据(101,{编号=i})
			end
		end
	end
	zts3:置颜色(白色)
	if self.开关组[6] then
		zts1:置颜色(0xFFBBA54B):显示(self.x+98,self.y+415,self.名称组[6])
	else
		zts1:置颜色(0xFF666666):显示(self.x+98,self.y+415,self.名称组[6])
		self.资源组[18]:显示(self.x+98,self.y+437,nil,4)
		self.资源组[18]:更新(x,y)
		if self.资源组[18]:事件判断() then
		    发送数据(106,{编号=6})
		end
	end

	if self.开关组[self.状态]==false then
	    self.资源组[26]:显示(self.x+223,self.y+39)
	    zts:置颜色(0xFFffcc00):显示(self.x+287,self.y+54,self.名称组2[self.状态])
	    self.丰富文本:显示(self.x+234,self.y+82)
	else
		if self.状态~=6 then
			zts:置颜色(0xFFffcc00):显示(self.x+287,self.y+44,self.名称组2[self.状态])
			zts3:显示(self.x+294,self.y+69,"(可炼化"..self.名称组3[self.状态]..")")
			self.资源组[19]:更新(x,y)
			if not self.下拉 then
			self.资源组[20]:更新(x,y)
			self.资源组[20]:显示(self.x+299,self.y+257,nil,4)
			end
			self.资源组[21]:更新(x,y)
			self.资源组[22]:更新(x,y)
			self.资源组[10]:更新(x,y)
			self.资源组[19]:显示(self.x+358,self.y+46,nil,4)
			self.资源组[21]:显示(self.x+299,self.y+354,nil,4)
			self.资源组[22]:显示(self.x+299,self.y+450,nil,4)
			self.资源组[10]:显示(self.x+367,self.y+188)
			zts2:显示(self.x+287,self.y+190,self.次数.."次")
			zts2:显示(self.x+287,self.y+93,self.临时数据[self.状态].段位)--288-93      288-115 -137
			zts2:显示(self.x+287,self.y+115,self.临时数据[self.状态].等级)
			zts2:显示(self.x+287,self.y+137,self.临时数据[self.状态].熟练)
			zts2:显示(self.x+287,self.y+214,self.次数*10 .."/"..tp.队伍[1].体力)
			zts2:置颜色(qjq(self.次数*100000))
			zts2:显示(self.x+287,self.y+236,self.次数*100000)
			zts2:置颜色(白色)
			local 消耗 = 0
			for i=1,self.临时数据[self.状态].等级+1 do
				消耗=消耗+i
			end
			if 消耗>self.临时数据[self.状态].熟练 then
			zts2:置颜色(红色):显示(self.x+287,self.y+310,消耗-1 .."/".. self.临时数据[self.状态].熟练)
			zts2:置颜色(白色)
			else
			zts2:显示(self.x+287,self.y+310,消耗-1 .."/".. self.临时数据[self.状态].熟练)
			end
			zts2:置颜色(qjq((消耗-1)*250))
			zts2:显示(self.x+287,self.y+332,(消耗-1)*250)
			zts2:置颜色(白色)
			if self.临时数据[self.状态].等级< self:取升段需求(self.临时数据[self.状态].段位)then
			zts2:置颜色(红色):显示(self.x+287,self.y+407,self:取升段需求(self.临时数据[self.状态].段位).."/"..self.临时数据[self.状态].等级)
			zts2:置颜色(白色)
			else
			zts2:显示(self.x+287,self.y+407,self:取升段需求(self.临时数据[self.状态].段位).."/"..self.临时数据[self.状态].等级)
			end
			zts2:置颜色(白色)
			zts2:置颜色(qjq((self.临时数据[self.状态].段位+1)*250000))
			zts2:显示(self.x+287,self.y+429,(self.临时数据[self.状态].段位+1)*250000)
			zts2:置颜色(白色)
			if self.资源组[19]:事件判断() then
			    发送数据(102,{编号=self.状态})
			   	self:切换状态()
			elseif self.资源组[20]:事件判断() then--提升熟练
					发送数据(103,{状态=self.状态,次数=self.次数})
			elseif self.资源组[21]:事件判断() then--提升等级
					发送数据(104,{状态=self.状态})
			elseif self.资源组[22]:事件判断() then--提升段位
					发送数据(105,{状态=self.状态})
			end
			if self.资源组[10]:事件判断() then
			    if self.下拉 then
			        self.下拉=false
			    else
			    	self.下拉=true
			    end
			end
			if self.下拉 then
				self.资源组[2]:显示(self.x+283,self.y+208)
				for i=23,25 do
					self.资源组[i]:更新(dt)
					if self.资源组[i]:是否选中(x,y)then
						self.资源组[27]:显示(self.x+285,self.y+217-24+(i-22)*20)
					end
				end
				self.资源组[23]:显示(self.x+288,self.y+217)
				self.资源组[24]:显示(self.x+288,self.y+237)
				self.资源组[25]:显示(self.x+288,self.y+257)
				if self.资源组[23]:取是否单击() then
				self.次数=1
				self.下拉=false
				elseif self.资源组[24]:取是否单击() then
				self.次数=5
				self.下拉=false
				elseif self.资源组[25]:取是否单击() then
				self.次数=10
				self.下拉=false
				end
			end
		else
		self.资源组[26]:显示(self.x+223,self.y+39)
		self.丰富文本:显示(self.x+234,self.y+82)
		end
	end
end

function 作坊总管:取升段需求(段)
	local 值= 8
	if 段==0 then
	    值= 8
	elseif 段==1 then
	值= 24
	elseif 段==2 then
	值= 40
	elseif 段==3 then
	值= 56
	elseif 段==4 then
	值= 72
	elseif 段==5 then
	值= 88
	elseif 段==6 then
	值= 104
	elseif 段==7 then
	值= 999999
	end
	return 值
end

function 作坊总管:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 作坊总管:初始移动(x,y)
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

function 作坊总管:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 作坊总管
