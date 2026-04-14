--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-20 11:18:55
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 交易类 = class()
local tp,zts,zts1,zts2
local insert = table.insert
local mouseb = 引擎.鼠标弹起
local bw = require("gge_bounding_box")(0,0,120,20)
local ceil = math.ceil

function 交易类:初始化(根)
   	self.ID = 38
	self.x = 132
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "交易类"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.我方物品坐标组={
[1]={x=120,y=307},
[2]={x=171,y=307},
[3]={x=18,y=358},
[4]={x=69,y=358},
[5]={x=120,y=358},
[6]={x=171,y=358},
[7]={x=18,y=409},
[8]={x=69,y=409},
[9]={x=120,y=409},
[10]={x=171,y=409},
}
self.对方物品坐标组={
[1]={x=290,y=307},
[2]={x=341,y=307},
[3]={x=290,y=358},
[4]={x=341,y=358},
[5]={x=392,y=358},
[6]={x=443,y=358},
[7]={x=290,y=409},
[8]={x=341,y=409},
[9]={x=392,y=409},
[10]={x=443,y=409},

}
	--self.右键关闭=1
	self.窗口时间 = 0
	self.对方bb={}
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("银两输入",0,0,100,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(10)
	self.输入框:置数字模式()
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(白色)
	self.输入框:置文字颜色(-16777216)
	tp = 根
	zts = tp.字体表.普通字体
	zts1 = tp.字体表.simsun
	zts2 = tp.字体表.普通字体_
end


function 交易类:打开(名称,等级,类型)
	if self.可视 then
		self.可视 = false
		窗口音效(self.可视)
		self.输入框:置可视(false,false)
		发送数据(3719)
		self.资源组 = nil
		self.物品 = nil
		self.对方物 = nil
		return
	else
		self.道具栏状态=1
		self.开始=1
		self.bb开始=1
		self.格子={}
	    self.bb={}
	    self.对方bb={}
	    self.对方道具={}
	    self.锁定状态=false
	    self.对方开关=false
	    self.对方银子=0

		self:加载数据()
		insert(tp.窗口_,self)
		if #tp.队伍[1].宝宝列表>7 then
		    local 滑条长度 = 120-ceil(120/#tp.队伍[1].宝宝列表*7)
		    if 滑条长度<39 then
			    滑条长度=39
			end
		    self.资源组[15]:置宽高(18,滑条长度)
		end
		for q=1,120 do
			self.物品[q]:置物品(tp.道具列表[q])
		end
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	    self.对象名称=名称
	    self.对象等级=等级 or 0
	    self.对象类型=类型
	    self.输入框:置可视(true,true)
	    self.输入框:置文本("")
	    self.显示类型="物品"

	end
end
function 交易类:加载数据()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	self.资源组 = {
	[1] = 资源:载入('dhdh.wdf',"网易WDF动画",0X00000349),
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"确定"),
	[4] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩
	[6]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下返
	[8] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
	[9] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
	[10] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
	[11] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
	[12] = 自适应.创建(13,4,17,16,1,3),--排序背景
	[13] = 自适应.创建(4,1,130,19,1,3,nil,18),--检查点背景
	[14] = 自适应.创建(5,1,130,19,1,3,nil,18),--选中背景
	[15] = 自适应.创建(8,1,18,120,2,1),--滑动条
	[16] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹5
	}
	self.资源组[3]:置偏移(3,-3)
	for k=2,11 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.物品={}
	for i=1,120 do
		self.物品[i] = tp._物品格子.创建(0,0,i,"交易_物品")
	end
	self.对方物品={}
	for n=1,10 do
		self.对方物品[n] = tp._物品格子.创建(0,0,n,"交易_物品")
	end
end
function 交易类:设置对方数据(数据)
	self.对方银子=数据.银子
	for n=1,10 do
		self.对方物品[n]:置物品(数据.道具[n])
	end
	self.对方bb=数据.bb
	self.对方开关=true
	--self.选择1:置打勾框(true)
end
function 交易类:更新(dt) end

function 交易类:设置物品(id)
	local 编号=0
	for n=1,10 do
		if not self.格子[n] and 编号==0 then 编号=n end
	end
	if 编号==0 then
		self.物品[self.格子[1]].格子=nil
		self.格子[1]=id
		self.物品[self.格子[1]].格子=1
	else
		self.格子[编号]=id
		self.物品[self.格子[编号]].格子=1
	end
end

function 交易类:物品显示(dt,x,y)
	local o = self.开始-1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			if self.物品[o].格子==nil then
				self.物品[o]:置坐标(l * 51+self.x+141,h * 51+self.y-6)
				self.物品[o]:显示(dt,x,y,self.鼠标)
				if self.物品[o].焦点 and not tp.消息栏焦点 then
					if self.物品[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.物品[o].物品)
						self.焦点 = true
						if mouseb(0) and self.锁定状态==false then
							if self.物品[o].物品.不可交易~=nil or self.物品[o].物品.新手装备==true then
								tp.提示:写入("#Y/该物品禁止交易")
							else
								self:设置物品(o)
							end

						end
					end
				end
			end
		end
	end

 	for n=1,10 do
		if self.格子[n]~=nil then
			self.物品[self.格子[n]]:置坐标(self.x +self.我方物品坐标组[n].x ,self.y + self.我方物品坐标组[n].y)
			self.物品[self.格子[n]]:显示(dt,x,y,self.鼠标)
			if self.物品[self.格子[n]].焦点 and not tp.消息栏焦点 then
				if self.物品[self.格子[n]].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[self.格子[n]].物品)
					if 引擎.鼠标弹起(左键) and self.锁定状态==false then
						self.物品[self.格子[n]].格子=nil
						self.格子[n]=nil
					end
				end
				self.焦点 = true
			end
		end
	end

	for i=1,10 do--#self.对方物品
		self.对方物品[i]:置坐标(self.x+self.对方物品坐标组[i].x,self.y+self.对方物品坐标组[i].y)
		self.对方物品[i]:显示(dt,x,y,self.鼠标)
		if self.对方物品[i].焦点 and not tp.消息栏焦点 then
			if self.对方物品[i].物品 ~= nil then
				tp.提示:道具行囊(x,y,self.对方物品[i].物品)
				self.焦点 = true
			end
		end
	end
end

function 交易类:取是否选中(id)
	for n=1,3 do
		if self.bb[n]==id then return true  end
	end
	return false
end

function 交易类:设置交易召唤兽(id)
	local 编号=0
	for n=1,3 do
		if not self.bb[n] and 编号==0 then 编号=n end
		if self.bb[n]==id then self.bb[n]=nil return  end
	end
	if 编号==0 then
		self.bb[1]=id
	else
		self.bb[编号]=id
	end
end

function 交易类:召唤兽显示(dt,x,y)
	local 点击事件=false
	local oo = self.bb开始-1
	for n=1,7 do
		oo=oo+1
		if self:取是否选中(oo) then
			self.资源组[14]:显示(self.x+28,self.y+48+n*21)
			zts1:置颜色(0xFFBBA54B)
		else
			zts1:置颜色(白色)
		end
		if tp.队伍[1].宝宝列表[oo]~=nil then

			bw:置坐标(self.x+46,self.y+46+n*21)
			if bw:检查点(x,y) and 点击事件==false and self.锁定状态==false  then
				self.资源组[13]:显示(self.x+28,self.y+48+n*21)
				tp.召唤兽提示:显示(dt,x,y,tp.队伍[1].宝宝列表[oo])
				if 引擎.鼠标弹起(0) and self.鼠标 and not tp.消息栏焦点 then
					self:设置交易召唤兽(oo)
					点击事件=true
				end
			end
			self.资源组[12]:显示(self.x+28,self.y+49+n*21)
			zts2:置颜色(0xFFBBA54B)
			zts2:显示(self.x+31,self.y+51+n*21,oo)
			zts1:显示(self.x+46,self.y+46+n*21,tp.队伍[1].宝宝列表[oo].名称)
		end
	end
	for n=1,3 do
		if self.bb[n]~=nil then--25-273 -415
			if tp.队伍[1].宝宝列表[self.bb[n]]~=nil then
				zts1:置颜色(白色):显示(self.x+25,self.y+273+n*20,tp.队伍[1].宝宝列表[self.bb[n]].名称)
				bw:置坐标(self.x+25,self.y+273+n*20)
				if bw:检查点(x,y) then
					tp.召唤兽提示:显示(dt,x,y,tp.队伍[1].宝宝列表[self.bb[n]])
				 	if 引擎.鼠标弹起(左键) and self.鼠标 and not tp.消息栏焦点  and self.锁定状态==false then
				 		self.bb[n]=nil
					elseif 引擎.鼠标弹起(右键) and self.鼠标 and not tp.消息栏焦点 then
				 	end
				end
			end
		end
	end
	if self.对方开关 then
		银两显示(zts,self.对方银子+0,self.x+355,self.y+261)
		zts1:置颜色(白色)
		for n=1,3 do
			if self.对方bb[n]~=nil then
				zts1:置颜色(白色):显示(self.x+415,self.y+273+n*20,self.对方bb[n].名称)
				bw:置坐标(self.x+415,self.y+273+n*20)
				if bw:检查点(x,y) then
					tp.召唤兽提示:显示(dt,x,y,self.对方bb[n])
					if 引擎.鼠标弹起(右键) and self.鼠标 and not tp.消息栏焦点 then
					end
				end
			end
		end
	end
end

function 交易类:显示(dt,x,y)
	local 字体 = tp.字体表.普通字体
	self.焦点=false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y,self.锁定状态~=true)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y,self.道具栏状态~=1)
	self.资源组[2]:显示(self.x+511,self.y-1)
	self.资源组[3]:显示(self.x+158,self.y+276,nil,3)
	self.资源组[4]:显示(self.x+126,self.y+283,nil,nil,nil,self.锁定状态==true,2)
	self.资源组[5]:显示(self.x+481,self.y+260,nil,nil,nil,self.对方开关==true,2)
	self.资源组[6]:显示(self.x+162,self.y+64)
	self.资源组[7]:显示(self.x+162,self.y+204)
	self.资源组[8]:显示(self.x+500,self.y+45,nil,nil,nil,self.道具栏状态==1,2)

	local fujia = 0
	local htcd = 0
	if #tp.队伍[1].宝宝列表>7 then
		htcd=120-ceil(120/#tp.队伍[1].宝宝列表*7)
		if htcd<39 then
		    htcd=39
		end
	   fujia = (self.bb开始-1)*(120-htcd)/(#tp.队伍[1].宝宝列表-7)
	end
	self.资源组[15]:显示(self.x+162,self.y+84+fujia)
	if tp.队伍[1].转生==1 then
		self.资源组[9]:更新(x,y,self.道具栏状态~=2)
		self.资源组[9]:显示(self.x+500,self.y+80,nil,nil,nil,self.道具栏状态==2,2)
	elseif tp.队伍[1].转生==2 then
		self.资源组[9]:更新(x,y,self.道具栏状态~=2)
		self.资源组[10]:更新(x,y,self.道具栏状态~=3)
		self.资源组[9]:显示(self.x+500,self.y+80,nil,nil,nil,self.道具栏状态==2,2)
		self.资源组[10]:显示(self.x+500,self.y+115,nil,nil,nil,self.道具栏状态==3,2)
	elseif tp.队伍[1].转生==3 then
		self.资源组[9]:更新(x,y,self.道具栏状态~=2)
		self.资源组[10]:更新(x,y,self.道具栏状态~=3)
		self.资源组[11]:更新(x,y,self.道具栏状态~=4)
		self.资源组[16]:更新(x,y,self.道具栏状态~=5)
		self.资源组[9]:显示(self.x+500,self.y+80,nil,nil,nil,self.道具栏状态==2,2)
		self.资源组[10]:显示(self.x+500,self.y+115,nil,nil,nil,self.道具栏状态==3,2)
		self.资源组[11]:显示(self.x+500,self.y+150,nil,nil,nil,self.道具栏状态==4,2)
		self.资源组[16]:显示(self.x+500,self.y+185,nil,nil,nil,self.道具栏状态==5,2)
	end

	if self.资源组[4]:事件判断() then
		if self.锁定状态==false then
			local 银子 = self.输入框:取文本()
			if 银子=="" then
			   银子=0
			end
		    发送数据(3717,{银子=银子,道具=self.格子,bb=self.bb})
		else
			tp.提示:写入("#Y/当前交易已锁定，请先取消锁定再修改。")
		end

	elseif self.资源组[3]:事件判断() then
		if self.锁定状态==true then
		    发送数据(3738)
		else
			tp.提示:写入("#Y/请先锁定交易内容后再提交。")
		end
	elseif self.资源组[8]:事件判断() then
		self.开始=1
		self.道具栏状态=1
	elseif self.资源组[9]:事件判断() then
		self.开始=25
		self.道具栏状态=2
	elseif self.资源组[10]:事件判断() then
		self.开始=49
		self.道具栏状态=3
	elseif self.资源组[11]:事件判断() then
		self.开始=73
		self.道具栏状态=4
	elseif self.资源组[16]:事件判断() then
		self.开始=97
		self.道具栏状态=5
	elseif self.资源组[6]:事件判断() then
		if self.bb开始>1 then
		   self.bb开始=self.bb开始-1
		end
	elseif self.资源组[7]:事件判断() then
		if self.bb开始<#tp.队伍[1].宝宝列表-6 then
		   self.bb开始=self.bb开始+1
		end
	elseif self.资源组[2]:事件判断() then
		self:打开()
		return
	end
	self.输入框:置坐标(self.x+66,self.y+258)
	self.控件类:更新(dt,x,y)
	if self.输入框._已碰撞 then
	self.焦点 = true
	end
	--self.控件类:显示(x,y)
	if self.输入框:取文本()~="0"and self.输入框:取文本()~="" then
		if self.输入框:取文本()+0>tp.金钱 then
		    self.输入框:置文本(tp.金钱)
		end
	银两显示(zts,self.输入框:取文本()+0,self.x+66,self.y+258)
	end
	银两显示(zts,tp.金钱,self.x+66,self.y+235)
	zts1:置颜色(0xFFBBA54B)
	zts1:显示(253+self.x,277+self.y,self.对象等级)
	zts1:显示(287+self.x,277+self.y,"级")
	zts1:置颜色(红色)
	zts1:显示(305+self.x,277+self.y,"陌生人")
	zts1:置颜色(0xFFBBA54B)
	zts1:显示(359+self.x,277+self.y,self.对象名称)
	self:物品显示(dt,x,y)
	self:召唤兽显示(dt,x,y)
end

function 交易类:检查点(x,y)
	if self.可视 and self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	else
		return false
	end
end

function 交易类:初始移动(x,y)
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

function 交易类:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 交易类
