-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:29
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-24 23:16:43
local 坐骑 = class()
local insert = table.insert
local tp,zts,zts2
local bw = require("gge_bounding_box")(0,0,135,20)
local bw2 = require("gge_bounding_box")(0,0,175,20)
local mouseb = 引擎.鼠标弹起
local fj = 0
local fj2 = 0
local fj3 = 0
local fy = 0
local fy2 = 0
local fy3 = 0
local tx = 引擎.取大话头像
function 坐骑:初始化(根)
	self.ID = 20
	self.x = 22
	self.y = 53
	self.xx = 0
	self.yy = 0
	self.注释 = "坐骑"
	self.可视 = false
	self.选中坐骑=0
	self.选中召唤兽=0
	-- self.坐骑按钮组={}
	-- self.召唤兽按钮组={}
	self.鼠标 = true
	self.临时数据={}
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体16
	zts2 = tp.字体表.普通字体_
end

function 坐骑:打开()
	if self.可视 then
		self.窗口时间 = 0
		窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		return
	else
		窗口音效(true)
		insert(tp.窗口_,self)

		self:加载数据()
		self.坐骑开始=1
		self.宝宝开始=1
		self.选中坐骑=0
		self.选中召唤兽=0
		-- for q=self.开始,self.结束 do
		-- 	self.物品[q]:置物品(tp.道具列表[q])
		-- end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 坐骑:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1

	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000285),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"乘骑"),
	[4]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"技能"),
	[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"喂养"),
	[6]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"管制"),
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[9] = 自适应.创建(4,1,135,19,1,3,nil,20),
	[10] = 自适应.创建(5,1,135,19,1,3,nil,20),
	[11] = 自适应.创建(4,1,178,19,1,3,nil,20),
	[12] = 自适应.创建(5,1,178,19,1,3,nil,20),
	[13] = 自适应.创建(13,4,17,16,1,3),






	}
	self.资源组[3]:置偏移(3,-3)
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)
	self.资源组[6]:置偏移(3,-3)
		 for n=2,8 do
		 	self.资源组[n]:绑定窗口_(20)
		 end
end

local function 取坐骑信息(造型,种族)
  local 初值系数 = {
    一坐骑={1,3,1},
    二坐骑={1,2,2},
    三坐骑={3,1,1},
    四坐骑={2,1,2},
    五坐骑={1,1,3},
    六坐骑={人={1,0,4},魔={0,4,1},仙={4,0,1},龙={0,2,3},鬼={0,2,3}}}
  local 信息 = {}
  if 造型~="六坐骑" then
    信息.灵性=初值系数[造型][1]*6
    信息.力量=初值系数[造型][2]*6
    信息.根骨=初值系数[造型][3]*6
  else
    if 种族~="鬼" then
    信息.灵性=初值系数[造型][种族][1]*6
    信息.力量=初值系数[造型][种族][2]*6
    信息.根骨=初值系数[造型][种族][3]*6
    else
    信息.灵性=初值系数[造型][种族][1]*6
    信息.力量=初值系数[造型][种族][2]*6+3
    信息.根骨=初值系数[造型][种族][3]*6+4
    end
  end
  return 信息
end
function 坐骑:重置初值(编号)



end
function 坐骑:创建动画()
	self.动画=nil
	fj = 0
	fj2 = 0
	fj3 = 0
	fy = 0
	fy2 = 0
	fy3 = 0
	if self.选中坐骑~=0 then
		local ll = 取坐骑信息(tp.队伍[1].坐骑列表[self.选中坐骑].模型,tp.队伍[1].坐骑列表[self.选中坐骑].种族)
		local n = 引擎.取大话模型(tp.队伍[1].模型,tp.队伍[1].武器数据.类型,tp.队伍[1].武器数据.光效,tp.队伍[1].坐骑列表[self.选中坐骑].模型)
		self.动画=tp.资源:载入(n[5],"网易WDF动画",n[1])
		tp.队伍[1].坐骑列表[self.选中坐骑].最大灵性=ll.灵性
		tp.队伍[1].坐骑列表[self.选中坐骑].最大力量=ll.力量
		tp.队伍[1].坐骑列表[self.选中坐骑].最大根骨=ll.根骨
		fj = #tostring(tp.队伍[1].坐骑列表[self.选中坐骑].灵性)+#tostring(tp.队伍[1].坐骑列表[self.选中坐骑].初灵性)
		fj2 = #tostring(tp.队伍[1].坐骑列表[self.选中坐骑].力量)+#tostring(tp.队伍[1].坐骑列表[self.选中坐骑].初力量)
		fj3 = #tostring(tp.队伍[1].坐骑列表[self.选中坐骑].根骨)+#tostring(tp.队伍[1].坐骑列表[self.选中坐骑].初根骨)
		fy = #tostring(ll.灵性)
		fy2 = #tostring(ll.力量)
		fy3 = #tostring(ll.根骨)
	end

		if tp.窗口.坐骑技能.可视 then
			tp.窗口.坐骑技能:刷新技能(self.选中坐骑)
		end






end
function 坐骑:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[2]:显示(self.x+361,self.y-1)
	self.资源组[3]:显示(self.x+21,self.y+443,nil,3)
	self.资源组[4]:显示(self.x+103,self.y+443,nil,3)
	self.资源组[5]:显示(self.x+200,self.y+443,nil,3)
	self.资源组[6]:显示(self.x+290,self.y+443,nil,3)
	self.资源组[7]:显示(self.x+350,self.y+277)
	self.资源组[8]:显示(self.x+350,self.y+417)
	if self.动画~=nil then
		self.动画:更新(dt)
	    self.动画:显示(self.x+95,self.y+200)
	end
	local o = self.坐骑开始-1
	for i=1,7 do--#tp.队伍[1].坐骑列表
		o=o+1
		if tp.队伍[1].坐骑列表[o]~=nil then
			bw:置坐标(self.x+28,self.y+262+i*21)
			if self.选中坐骑==o then
			   self.资源组[10]:显示(self.x+24,self.y+259+i*21)
			end
			if bw:检查点(x,y) then
				self.资源组[9]:显示(self.x+24,self.y+259+i*21)
				if mouseb(0) then
					if self.选中坐骑==o then
					self.选中坐骑=0
					else
					self.选中坐骑=o
					end
					self:创建动画()
				end
			end
			if tp.队伍[1].坐骑列表[o].乘骑~=nil then
			   zts:显示(self.x+28,self.y+262+i*21,tp.队伍[1].坐骑列表[o].名称.."(*)")
			else
				zts:显示(self.x+28,self.y+262+i*21,tp.队伍[1].坐骑列表[o].名称)
			end
		end
	end




			--zts4

	local oo = self.宝宝开始-1
	 for i=1,7 do
	 	oo=oo+1
	 	if tp.队伍[1].宝宝列表[oo]~=nil then
	 		bw2:置坐标(self.x+195,self.y+262+i*21)
			if self.选中召唤兽==oo then
			   self.资源组[12]:显示(self.x+170,self.y+259+i*21)
			end
			if bw2:检查点(x,y) then
				self.资源组[11]:显示(self.x+170,self.y+259+i*21)
				if mouseb(0) then
					if self.选中召唤兽==oo then
					self.选中召唤兽=0
					else
					self.选中召唤兽=oo
					end
				end
			end
			--local cz = tp.队伍[1].宝宝列表

	 		self.资源组[13]:显示(self.x+175,self.y+260+i*21)
	 		zts2:置颜色(0xFFBBA54B):显示(self.x+180,self.y+262+i*21,oo)
	 		if tp.队伍[1].宝宝列表[oo].管制~=nil then
	 		   zts:置颜色(绿色):显示(self.x+195,self.y+262+i*21,tp.队伍[1].宝宝列表[oo].名称)
	 		   zts:置颜色(绿色):显示(self.x+299,self.y+262+i*21,tp.队伍[1].宝宝列表[oo].管制.名称)
	 		else
	 			zts:显示(self.x+195,self.y+262+i*21,tp.队伍[1].宝宝列表[oo].名称)
	 		end
	 	    zts:置颜色(白色)
	 	end

	-- 	self.召唤兽按钮组[i]:更新(dt)
	-- 	self.召唤兽按钮组[i]:显示(self.x+175,self.y+262+i*20)
	 end
	if self.选中坐骑~=0 then
		if tp.队伍[1].坐骑列表[self.选中坐骑].点化~=nil then
			zts:显示(self.x+223,self.y+43,"点化"..tp.队伍[1].坐骑列表[self.选中坐骑].等级.."级")--223
		else
			zts:显示(self.x+223,self.y+43,tp.队伍[1].坐骑列表[self.选中坐骑].等级)--223
		end

	    zts:显示(self.x+223,self.y+76,tp.队伍[1].坐骑列表[self.选中坐骑].当前体力.."/"..tp.队伍[1].坐骑列表[self.选中坐骑].最大体力)--223
	    zts:显示(self.x+223,self.y+111,tp.队伍[1].坐骑列表[self.选中坐骑].灵性.."("..tp.队伍[1].坐骑列表[self.选中坐骑].初灵性.."/")--223
	    zts:显示(self.x+223+(fj+fy+2)*8,self.y+111,")")--223
	    zts:显示(self.x+223,self.y+146,tp.队伍[1].坐骑列表[self.选中坐骑].力量.."("..tp.队伍[1].坐骑列表[self.选中坐骑].初力量.."/")--223
		zts:显示(self.x+223+(fj2+fy2+2)*8,self.y+146,")")--223
	    zts:显示(self.x+223,self.y+181,tp.队伍[1].坐骑列表[self.选中坐骑].根骨.."("..tp.队伍[1].坐骑列表[self.选中坐骑].初根骨.."/")--223
		zts:显示(self.x+223+(fj3+fy3+2)*8,self.y+181,")")--223
	    zts:置颜色(绿色)
	    zts:显示(self.x+223+(fj+2)*8,self.y+111,tp.队伍[1].坐骑列表[self.选中坐骑].最大灵性)--223
	    zts:显示(self.x+223+(fj2+2)*8,self.y+146,tp.队伍[1].坐骑列表[self.选中坐骑].最大力量)--223
	    zts:显示(self.x+223+(fj3+2)*8,self.y+181,tp.队伍[1].坐骑列表[self.选中坐骑].最大根骨)--223
		zts:置颜色(白色)
	    zts:显示(self.x+223,self.y+216,tp.队伍[1].坐骑列表[self.选中坐骑].经验)--223

	end
	if self.选中坐骑~=0 and tp.坐骑~=nil and tp.队伍[1].坐骑列表 ~= nil and tp.坐骑.认证码==tp.坐骑列表[self.选中坐骑].认证码 then
		self.资源组[3]:置文字("下骑 ")
	else
		self.资源组[3]:置文字("骑乘 ")
	end

	if y>self.y+285 and y<self.y+425 and x>self.x+25 and x<self.x+155 then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.坐骑开始>1 then
			   self.坐骑开始=self.坐骑开始-1
			end
			-- if self.丰富文本.滚动值 < #self.丰富文本.显示表 -10 then
			-- 	self.丰富文本:滚动(1)
			-- end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.坐骑开始<#tp.队伍[1].坐骑列表-6 then
			    self.坐骑开始=self.坐骑开始+1
			end
			-- if self.丰富文本.滚动值 > 0 then
			-- 	self.丰富文本:滚动(-1)
			-- end
		end
	end










	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		if self.选中坐骑 == 0 then
			tp.提示:写入("#Y/请先选择一个坐骑。")
			return
		end
		if self.资源组[3]:取文字()=="骑乘 " then
			if tp.飞行 then
			    tp.提示:写入('#Y飞行状态下禁止修改坐骑,摔死,摔死,摔死')
			    return
			end
			发送数据(6302,{序列=self.选中坐骑})
		elseif self.资源组[3]:取文字()=="下骑 " then
			if tp.飞行 then
			    tp.提示:写入('#Y飞行状态下禁止修改坐骑,摔死,摔死,摔死')
			    return
			end
		    发送数据(6303,{序列=self.选中坐骑})
		end
	elseif self.资源组[6]:事件判断() then
		if self.选中坐骑~=0 and self.选中召唤兽~=0 then
		    发送数据(6304,{坐骑编号=self.选中坐骑,召唤兽编号=self.选中召唤兽,验证码=tp.队伍[1].宝宝列表[self.选中召唤兽].认证码})
		else
			tp.提示:写入("#Y/请先选择一个坐骑和一只召唤兽。")
		end
	elseif self.资源组[4]:事件判断() then
		if self.选中坐骑 == 0 then
			tp.提示:写入("#Y/请先选择一个坐骑后再查看技能。")
			return
		end
		if tp.窗口.坐骑技能.可视==false then
		    tp.窗口.坐骑技能:打开(self.选中坐骑)
		else
			tp.窗口.坐骑技能:刷新技能(self.选中坐骑)
		end
	elseif self.资源组[5]:事件判断() then
		if self.选中坐骑 == 0 then
			tp.提示:写入("#Y/请先选择一个坐骑。")
			return
		end
		发送数据(6305,{序列=self.选中坐骑})
	elseif self.资源组[7]:事件判断() then
		if self.宝宝开始>1 then
		    self.宝宝开始=self.宝宝开始-1
		end

	elseif self.资源组[8]:事件判断() then
		if self.宝宝开始<#tp.队伍[1].宝宝列表-6 then
		    self.宝宝开始=self.宝宝开始+1
		end



	end

	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 坐骑:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 坐骑:初始移动(x,y)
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

function 坐骑:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 坐骑
