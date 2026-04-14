-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 孩子技能 = class()
local insert = table.insert
local tp
local zt
local format = string.format
local qz=math.floor
function 孩子技能:初始化(根)
	self.ID = 67
	self.x = 295
	self.y = 245
	self.xx = 0
	self.yy = 0
	self.注释 = "孩子技能"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.技能=""
	self.评价=0
	self.亲密=0
	self.孝心=0
	tp = 根
	zt=tp.文字类.创建(nil,14,false,false,false)
	zt:置颜色(0xFFBBA54B)
	self.介绍文本 = 根._丰富文本(190,130)
end

function 孩子技能:打开(技能,评价,亲密,孝心,x,y)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.技能=技能
		self.评价=评价
		self.亲密=亲密
		self.孝心=孝心
		self:刷新介绍()
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end
function 孩子技能:刷新介绍()
	-- self.技能=技能
	-- self.评价=评价
	-- self.亲密=亲密
	-- self.孝心=孝心
	local sm = self:取技能说明(self.技能)
	self.介绍文本:清空()
	self.介绍文本:添加文本("#Y/"..self.技能)
	self.介绍文本:添加文本("")
	self.介绍文本:添加文本(sm)
end

function 孩子技能:取技能说明()
	local 参数 = 0
	local 说明 = ""


    if self.技能=="淘气" then
	    参数=qz(self.评价*(160+0.32*(self.亲密+self.孝心))*0.005)
	    说明 =format("增加AP#G/%s" ,参数)
    	return 说明
    elseif self.技能=="天真" then
	    参数=qz(self.评价*(160+0.32*(self.亲密+self.孝心))*0.005)
	    说明 =format("增加HP#G/%s" ,参数)
    	return 说明
    elseif self.技能=="好奇" then
	    参数=qz(self.评价*(160+0.32*(self.亲密+self.孝心))*0.005)
	    说明 =format("增加MP#G/%s" ,参数)
    	return 说明
    elseif self.技能=="先发制人" then
    	参数=format("%.2f",self.评价*(0.1+0.0002*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("每回合在所有战斗单位先出手前有#G/%s#W/的几率对你释放单体的加速法术，该法术效果为增加一定的SP，持续时间为1回合" ,参数)
    	return 说明
    elseif self.技能=="龙腾" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("每回合在所有战斗单位先出手前有#G/%s#W/的几率对你释放单体的加速法术，该法术效果为增加一定的SP，持续时间为1回合" ,参数)
    	return 说明
    elseif self.技能=="清风徐来" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体风系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="风卷残云" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体风系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="激流暗涌" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体水系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="排江倒海" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体水系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="江枫渔火" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体火系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="芳华绝代" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体火系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="紫电一闪" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体雷系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="雷霆万钧" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体雷系法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="震慑强化" then
    	参数=format("%.2f",self.评价*(0.07+0.00014*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体震慑法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="摄气诀" then
    	参数=format("%.2f",self.评价*(0.1+0.0002*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体震慑法术时有#G/%s#W/的几率增加一个攻击单位。" ,参数)
    	return 说明
    elseif self.技能=="水系吸收" then
    	参数=format("%.2f",self.评价*(180+0.36*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到水系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="玄冰甲" then
    	参数=format("%.2f",self.评价*(240+0.48*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到水系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="火系吸收" then
    	参数=format("%.2f",self.评价*(180+0.36*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到水系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="烈火甲" then
    	参数=format("%.2f",self.评价*(240+0.48*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到水系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="雷系吸收" then
    	参数=format("%.2f",self.评价*(180+0.36*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到雷系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="天雷甲" then
    	参数=format("%.2f",self.评价*(240+0.48*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到雷系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="风系吸收" then
    	参数=format("%.2f",self.评价*(180+0.36*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到风系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="狂风甲" then
    	参数=format("%.2f",self.评价*(240+0.48*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到风系法术攻击时有#G/%s#W/的几率减少伤害。" ,参数)
    	return 说明
    elseif self.技能=="破甲" then
    	参数=format("%.2f",self.评价*(0.3+0.0006*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("物理攻击时有#G/%s#W/的几率达到100%%命中效果。" ,参数)
    	return 说明
    elseif self.技能=="嗜血狂攻" then
    	参数=format("%.2f",self.评价*(0.4+0.0008*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("物理攻击时有#G/%s#W/的几率达到100%%命中效果。" ,参数)
    	return 说明
    elseif self.技能=="混乱术" then
    	参数=format("%.2f",self.评价*(0.07+0.00014*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体混乱法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="孙子兵法" then
    	参数=format("%.2f",self.评价*(0.1+0.0002*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体混乱法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="封印术" then
    	参数=format("%.2f",self.评价*(0.07+0.00014*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体封印法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="千里冰封" then
    	参数=format("%.2f",self.评价*(0.1+0.0002*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体封印法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="猛毒术" then
    	参数=format("%.2f",self.评价*(0.12+0.00024*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体毒法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="肝肠寸断" then
    	参数=format("%.2f",self.评价*(0.16+0.00032*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体毒法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="昏睡术" then
    	参数=format("%.2f",self.评价*(0.07+0.00014*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体封昏睡术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="摇篮曲" then
    	参数=format("%.2f",self.评价*(0.16+0.00032*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体昏睡法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="清心咒" then
    	参数=format("%.2f",self.评价*(0.07+0.00014*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("被混乱时每回合有#G/%s#W/的几率自行摆脱" ,参数)
    	return 说明
    elseif self.技能=="莲台心法" then
    	参数=format("%.2f",self.评价*(0.1+0.0002*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("被混乱时每回合有#G/%s#W/的几率自行摆脱" ,参数)
    	return 说明
    elseif self.技能=="破冰术" then
    	参数=format("%.2f",self.评价*(0.08+0.00016*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("被封印时每回合有#G/%s#W/的几率自行摆脱" ,参数)
    	return 说明
    elseif self.技能=="飞龙在天" then
    	参数=format("%.2f",self.评价*(0.12+0.00024*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("被封印时每回合有#G/%s#W/的几率自行摆脱" ,参数)
    	return 说明
    elseif self.技能=="解毒术" then
    	参数=format("%.2f",self.评价*(0.08+0.00016*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("每回合有#G/%s#W/的几率从中毒状态中解脱" ,参数)
    	return 说明
    elseif self.技能=="丹青妙手" then
    	参数=format("%.2f",self.评价*(0.3+0.0006*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("每回合有#G/%s#W/的几率从中毒状态中解脱" ,参数)
    	return 说明
    elseif self.技能=="定心咒" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("被震慑法术攻击时有#G/%s#W/的几率不减MP" ,参数)
    	return 说明
    elseif self.技能=="龙神心法" then
    	参数=format("%.2f",self.评价*(0.3+0.0006*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("被震慑法术攻击时有#G/%s#W/的几率不减MP" ,参数)
    	return 说明
    elseif self.技能=="铁布衫" then
    	参数=format("%.2f",self.评价*(0.3+0.0006*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("有#G/%s#W/的几率抵消每回合第一次物理攻击" ,参数)
    	return 说明
    elseif self.技能=="金刚护体" then
    	参数=format("%.2f",self.评价*(0.4+0.0008*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("有#G/%s#W/的几率抵消每回合前两次物理攻击" ,参数)
    	return 说明
    elseif self.技能=="幽冥冷火" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体鬼火法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="鬼火追人" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体鬼火法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="玉枕尸虫" then
    	参数=format("%.2f",self.评价*(0.15+0.0003*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体三尸虫法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="尾闾尸虫" then
    	参数=format("%.2f",self.评价*(0.2+0.0004*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体三尸虫法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="忘川水煮" then
    	参数=format("%.2f",self.评价*(0.12+0.00024*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体遗忘法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="三生无石" then
    	参数=format("%.2f",self.评价*(0.16+0.00032*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("使用多体遗忘法术时有#G/%s#W/的几率增加一个攻击单位" ,参数)
    	return 说明
    elseif self.技能=="鬼火吸收" then
    	参数=format("%.2f",self.评价*(160+0.32*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到鬼火法术攻击时有#G/%s#W/的几率减少伤害" ,参数)
    	return 说明
    elseif self.技能=="冥火甲" then
    	参数=format("%.2f",self.评价*(220+0.44*(self.亲密+self.孝心))*0.01).."%"--速度
	    说明 =format("受到鬼火法术攻击时有#G/%s#W/的几率减少伤害" ,参数)
    	return 说明
    end
end




function 孩子技能:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhsz.wdf',"网易WDF动画",0x00000187),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	}
	for k=2,2 do
	self.资源组[k]:绑定窗口_(self.ID)
	end

end
function 孩子技能:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+195,self.y-1)--x=地图宽度-25
	zt:显示(self.x+145,self.y+35,"天资")
	self.介绍文本:显示(self.x+10,self.y+54)
end

function 孩子技能:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 孩子技能:初始移动(x,y)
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

function 孩子技能:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 孩子技能