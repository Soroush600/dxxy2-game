-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 内丹 = class()
local insert = table.insert
local floor = math.floor
local ceil = math.ceil
local min = math.min
local format = string.format
local zts
local tp
function 内丹:初始化(根)
	self.ID = 25
	self.x = 403
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "内丹"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.选中=0
	self.选中召唤兽=0
	self.内丹={}
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体_
	self.丰富文本=根._丰富文本(175,85)
end

function 内丹:打开(选中,召唤兽,内丹)
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.丰富文本:清空()
		return
	else
		self.选中召唤兽=召唤兽
		self.选中=选中
		self.内丹={}
		for i=1,#内丹 do
			self.内丹[i]=内丹[i]
			self.内丹[i].介绍=self:取内丹介绍(内丹[i].技能,i)
		end
		--table.print(self.内丹)
		self.丰富文本:添加文本(self.内丹[self.选中].介绍)
		insert(tp.窗口_,self)
		self:加载数据()
		if self.内丹[self.选中].点化==nil then
			self.资源组[2]:置区域(0,0,min(floor(self.内丹[self.选中].经验/ (内丹经验库[self.内丹[self.选中].等级+1] or 1) * 152),152),13)
		else
			self.资源组[2]:置区域(0,0,min(floor(self.内丹[self.选中].经验/ (飞升内丹经验库[self.内丹[self.选中].等级+1] or 1) * 152),152),13)
		end

		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end


function 内丹:刷新内丹数据(召唤兽)
	self.选中召唤兽=召唤兽
	self.内丹={}
	if tp.队伍[1].宝宝列表[self.选中召唤兽]~=nil then
		for i=1,#tp.队伍[1].宝宝列表[self.选中召唤兽].内丹 do
			self.内丹[i]=tp.队伍[1].宝宝列表[self.选中召唤兽].内丹[i]
			self.内丹[i].介绍=self:取内丹介绍(tp.队伍[1].宝宝列表[self.选中召唤兽].内丹[i].技能,i)
		end
	end
	if self.内丹[self.选中]~=nil then
	self:切换内丹说明()
	if self.内丹[self.选中].点化==nil then
		self.资源组[2]:置区域(0,0,min(floor(self.内丹[self.选中].经验/ (内丹经验库[self.内丹[self.选中].等级+1] or 1) * 152),152),13)
	else
		self.资源组[2]:置区域(0,0,min(floor(self.内丹[self.选中].经验/ (飞升内丹经验库[self.内丹[self.选中].等级+1] or 1)  * 152),152),13)
	end
	else
		self.选中=0
	end
end
function 内丹:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000315),--底图
	[2]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000316),--经验条
	[3]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000317),--内丹选中
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[5]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹1
	[6]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹2
	[7]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹3
	[8] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"经验转换"),
	[9] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"吐出内丹"),
	}
		self.资源组[8]:置偏移(3,-3)
		self.资源组[9]:置偏移(3,-3)
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 内丹:切换内丹说明(选中)
self.丰富文本:清空()
self.丰富文本:添加文本(self.内丹[self.选中].介绍)
end
function 内丹:取内丹介绍(名称,选中)
	local 介绍 = ""
	local 宝宝等级 = 0
	local 转生 = 0
	local 等级 = 0
	local 亲密度 = 0
	if tp.队伍[1].宝宝列表[self.选中召唤兽]~=nil then
		宝宝等级 = tp.队伍[1].宝宝列表[self.选中召唤兽].等级
		转生 = tp.队伍[1].宝宝列表[self.选中召唤兽].内丹[选中].转生
		等级 = tp.队伍[1].宝宝列表[self.选中召唤兽].内丹[选中].等级
		亲密度 = tp.队伍[1].宝宝列表[self.选中召唤兽].亲密度
	end
	local 几率 = 0
	local 参数 = 0


	if 名称=="浩然正气" then
		几率=(0.06*等级+0.04*宝宝等级)*(转生*0.25)+(0.06*等级+0.04*宝宝等级)*(亲密度^0.06369)
		几率=floor(几率*100)/100
		介绍 =format("召唤兽物理攻击，有%s几率附加造成按对方自身法力百分比的伤害",几率.."%")
	elseif 名称=="暗渡陈仓" then
		几率=(等级+宝宝等级)*0.05*(转生*0.25)+(等级+宝宝等级)*0.05*(亲密度^0.05604)--2.4676--41.95
		几率=floor(几率*100)/100
 		介绍 =format("此技能在物理攻击的时候能够忽视对手%s的躲闪和反击进行攻击。",几率.."%")
	elseif 名称=="借力打力" then
	    几率=(等级+宝宝等级)*0.1*(转生*0.25)+(等级+宝宝等级)*0.1*(亲密度^0.056048)--2.4679--83.91
	    几率=floor(几率*100)/100
	 	介绍 =format("此技能在受到物理攻击的一回合内有%s的几率产生反击效果。",几率.."%")
	elseif 名称=="凌波微步" then
	    几率=(等级+宝宝等级)*0.1*(转生*0.25)+(等级+宝宝等级)*0.1*(亲密度^0.0589)--2.4679--83.91
	    几率=floor(几率*100)/100
	 	介绍 =format("此技能提高召唤兽%s的躲闪率。",几率.."%")
	elseif 名称=="隔山打牛" then
		几率=(等级+宝宝等级)*0.05*(转生*0.25)+(等级+宝宝等级)*0.05*(亲密度^0.05604)--2.4676--41.95
		几率=floor(几率*100)/100
		介绍 =format("物理攻击的时候有%s几率对攻击对象周围的某个目标造成伤害。",几率.."%")
	elseif 名称=="分光化影" then
 		介绍 ="此技能通过牺牲自己的HP给对手造成MP伤害。"
	elseif 名称=="天魔解体" then
 		介绍 ="此技能通过牺牲自己的HP给对手造成HP伤害。"
	elseif 名称=="小楼夜哭" then
 		介绍 ="此技能通过牺牲自己的MP给对手造成MP伤害。"
	elseif 名称=="青面獠牙" then
	 	介绍 ="此技能通过牺牲自己的MP给对手造成HP伤害。"



	elseif 名称=="乘风破浪" then
	    几率=(转生*3.4)+(等级+宝宝等级)*0.05*(1+亲密度^0.00999)
	    几率=floor(几率*100)/100
		介绍 =format("此技能在物理攻击的时候有%s的几率产生风系法术伤害。",几率.."%")

	elseif 名称=="霹雳流星" then
	    几率=(转生*3.4)+(等级+宝宝等级)*0.05*(1+亲密度^0.00999)
	    几率=floor(几率*100)/100
		介绍 =format("此技能在物理攻击的时候有%s的几率产生雷系法术伤害。",几率.."%")
	elseif 名称=="大海无量" then
	    几率=(转生*3.4)+(等级+宝宝等级)*0.05*(1+亲密度^0.00999)
	    几率=floor(几率*100)/100
		介绍 =format("此技能在物理攻击的时候有%s的几率产生水系法术伤害。",几率.."%")
	elseif 名称=="祝融取火" then
	    几率=(转生*3.4)+(等级+宝宝等级)*0.05*(1+亲密度^0.00999)
	    几率=floor(几率*100)/100
		介绍 =format("此技能在物理攻击的时候有%s的几率产生火系法术伤害。",几率.."%")
	elseif 名称=="红颜白发" then
		几率=(等级+宝宝等级)*0.05*(转生*0.25)+(等级+宝宝等级)*0.05*(亲密度^0.05604)--2.4676--41.95
	    几率=floor(几率*100)/100
		介绍 =format("此技能在使用仙法攻击的时候额外有%s几率出现狂暴，使伤害增加。",几率.."%")
	elseif 名称=="梅花三弄" then
		几率=(等级+宝宝等级)*0.05*(转生*0.25)+(等级+宝宝等级)*0.05*(亲密度^0.05604)--2.4676--41.95
		几率=floor(几率*100)/100
		参数=1+floor((几率-15)/6.7375)
		介绍 =format("此技能在使用仙法攻击的时候有%s几率出现法术连击。",几率.."%")
	elseif 名称=="开天辟地" then
		几率=(等级+宝宝等级)*0.05*(转生*0.25)+(等级+宝宝等级)*0.05*(亲密度^0.05604)--2.4676--41.95
		几率=floor(几率*100)/100
      	介绍 =format("此技能在使用仙法攻击的时候有%s几率忽视对方的法术抗性。",几率.."%")
	elseif 名称=="万佛朝宗" then
		几率=(等级+宝宝等级)*0.05*(转生*0.25)+(等级+宝宝等级)*0.05*(亲密度^0.05604)
		几率=floor(几率*100)/100
      	介绍 =format("此技能有一定%s将伤害反震。",几率.."%")
	end
	return 介绍
end


-- function 内丹:取内丹介绍(名称)
-- 	local 介绍 = "此内丹缺少介绍，请补充"
-- 	if 名称=="浩然正气" then
--  		介绍 ="召唤兽物理攻击，有几率附加造成按对方自身法力百分比的伤害"
-- 	end


-- 	return 介绍
-- end
function 内丹:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	--self.资源组[2]:显示(x,y)--69.244
	self.资源组[4]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[4]:显示(self.x+231,self.y-1)
	self.资源组[8]:显示(self.x+20,self.y+278,nil,3)--
	self.资源组[9]:显示(self.x+135,self.y+278,nil,3)--
	for i=1,#self.内丹 do
		self.资源组[i+4]:更新(x,y)
		self.资源组[i+4]:显示(self.x+70+i*25,self.y+33)
		if self.资源组[i+4]:事件判断() then
			if self.选中~=i then
		    self.选中=i
		    self:切换内丹说明(self.选中)
			end

		end
	end
	if self.选中~=0 then
		self.资源组[3]:显示(self.x+69+self.选中*25,self.y+32)
		self.资源组[2]:显示(self.x+69,self.y+244)
		zts:显示(self.x+112,self.y+66,self.内丹[self.选中].技能)--112-66-89--111          91-245
		if self.内丹[self.选中].点化==nil then
			zts:显示(self.x+112,self.y+89,self.内丹[self.选中].转生.."转"..self.内丹[self.选中].等级.."级")
		else
			zts:显示(self.x+112,self.y+89,"点化"..self.内丹[self.选中].等级.."级")
		end

		zts:显示(self.x+112,self.y+111,"6000/6000")
		if self.内丹[self.选中].点化==nil then
			zts:显示(self.x+91,self.y+245,self.内丹[self.选中].经验.."/"..(内丹经验库[self.内丹[self.选中].等级+1] or 1) )
		else
			zts:显示(self.x+91,self.y+245,self.内丹[self.选中].经验.."/"..(飞升内丹经验库[self.内丹[self.选中].等级+1] or 1) )
		end

		self.丰富文本:显示(self.x+41,self.y+146)

	end

	if self.资源组[4]:事件判断() then
		self:打开()
		return
	elseif self.资源组[9]:事件判断()  then
		if self.选中~=0 then
		   发送数据(5007,{召唤兽编号=self.选中召唤兽,内丹编号=self.选中})
		else
		   tp.提示:写入("#Y/请先选择要学习的内丹。")
		end
	elseif self.资源组[8]:事件判断()  then
		if self.选中~=0 then
		   发送数据(5008,{召唤兽编号=self.选中召唤兽,内丹编号=self.选中})
		else
		   tp.提示:写入("#Y/请先选择要遗忘的内丹。")
		end
	end
end

function 内丹:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 内丹:初始移动(x,y)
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

function 内丹:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 内丹
