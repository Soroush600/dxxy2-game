-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-21 02:04:57
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-05-31 09:02:25
local 队伍栏 = class()
local insert = table.insert
local tp
local zts,zts1
local 颜色表 = 人物名称颜色表
local qmx = 引擎.取大话模型

local function 单机提示队伍功能()
	return false
end

function 队伍栏:初始化(根)
	self.ID = 11
	self.x = 160
	self.y = 160
	self.xx = 0
	self.yy = 0
	self.注释 = "队伍栏"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体
	--zts1 = tp.字体表.描边字体
end
function 队伍栏:打开()
	if self.可视 then
		if self.队伍格子 ~= nil then
			for i=1,5 do
				if self.队伍格子[i] ~= nil then
					self.队伍格子[i].禁止 = false
				end
			end
		end
		self.选中人物 = 0
		self.可视 = false
		self.资源组 = nil
		self.队伍格子 = nil
		窗口音效(self.可视)
		return
	else
		窗口音效(true)
		insert(tp.窗口_,self)
		self:加载资源()
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end
function 队伍栏:加载资源()
		local 按钮 = tp._按钮
		local 自适应 = tp._dh自适应1
		local 资源 = tp.资源
		self.资源组 = {
			[1] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000023),
			[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
			[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"一键招募"),
			[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"移交队长"),
			[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"申请列表"),
			[6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"解散队伍"),
			[7] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"请离队伍"),
			[8] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"加为好友"),
			[9] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000010)
		}
		for n=2,8 do
			self.资源组[n]:绑定窗口_(11)
			if n>2 then
			self.资源组[n]:置偏移(3,-3)
			end
		end
	-- 		self.动画组 ={}
	-- for i=1,#tp.队伍数据 do
	-- 	local zy = qmx(tp.队伍数据[i].模型)
	-- 	self.动画组[i]=资源:载入(zy[5],"网易WDF动画",zy[1])
	-- 	self.动画组[i]:置方向(4)

	-- end
		self.队伍格子 = {}
		local 格子 = require("script/system_class/team_slot_1")
		for i=1,5 do
			self.队伍格子[i] = 格子.创建(0,0,i,tp)
		end
		for i=1,5 do
			self.队伍格子[i]:置人物(tp.队伍数据[i])
		end

end
function 队伍栏:重置()
	if not self.可视 then
		return false
	end
	for i=1,5 do
		self.队伍格子[i]:置人物(tp.队伍数据[i])
	end
end

function 队伍栏:显示(dt,x,y)
	self.焦点 = false
	if self.资源组 == nil or self.队伍格子 == nil then
		return
	end
	local 队伍格子 = self.队伍格子
	if tp.场景.人物.队长开关==nil then
	tp.场景.人物.队长开关=false
	end
	if tp.场景.人物.队长开关 then
	    self.资源组[6]:置文字("解散队伍")
	else
		self.资源组[6]:置文字("退出队伍")
	end
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(dt)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+491,self.y-1)
	self.资源组[3]:显示(self.x+257,self.y+31,nil,3)
	self.资源组[4]:显示(self.x+372,self.y+31,nil,3)
	self.资源组[5]:显示(self.x+28,self.y+248,nil,3)
	self.资源组[6]:显示(self.x+142,self.y+248,nil,3)
	self.资源组[7]:显示(self.x+257,self.y+248,nil,3)
	self.资源组[8]:显示(self.x+372,self.y+248,nil,3)
	if self.资源组[2]:事件判断() then--关闭
	    self:打开()
	    return
	elseif self.资源组[3]:事件判断() then--招募队友
		if 单机提示队伍功能() then
			return
		end
		发送数据(4002,{
			id=tp.队伍[1].数字id,
			名称=tp.队伍[1].名称,
			模型=tp.队伍[1].模型,
			等级=tp.队伍[1].等级,
			转生=tp.队伍[1].转生,
			飞升=tp.队伍[1].飞升,
			种族=tp.队伍[1].种族,
			性别=tp.队伍[1].性别
		})

	elseif self.资源组[4]:事件判断() then--移交队长
		if 单机提示队伍功能() then
			return
		end
		if self.选中人物~= 0 then
		  发送数据(4010,{序列=self.选中人物})
		  self:打开()
		  return
		else
		  tp.提示:写入("#Y/请先选择要移交队长的队员。")
		end
	elseif self.资源组[5]:事件判断() then  --申请列表
		if 单机提示队伍功能() then
			return
		end
		发送数据(4003)
	elseif self.资源组[6]:事件判断() then--解散/退出队伍
		if 单机提示队伍功能() then
			return
		end
		if tp.队伍[1].玩家~=nil then
			tp.提示:写入("#Y/当前角色无法脱离队伍，请使用主号操作。")
		else
		发送数据(4006)
		end

	elseif self.资源组[7]:事件判断() then--请出队伍
		if 单机提示队伍功能() then
			return
		end
		if self.选中人物~=0 then
			发送数据(4007,{序列=self.选中人物})
			self.选中人物=0
		else
			tp.提示:写入("#Y/请先选择要请离的队员。")
		end
	elseif self.资源组[8]:事件判断() then--加为好友
		if self.选中人物~=0 and tp.队伍数据[self.选中人物]~=nil and tp.队伍数据[self.选中人物].id~=nil then
			发送数据(21,{id=tp.队伍数据[self.选中人物].id,名称=tp.队伍数据[self.选中人物].名称,模型=tp.队伍数据[self.选中人物].模型,等级=tp.队伍数据[self.选中人物].等级,转生=tp.队伍数据[self.选中人物].转生,飞升=tp.队伍数据[self.选中人物].飞升,种族=tp.队伍数据[self.选中人物].种族,性别=tp.队伍数据[self.选中人物].性别})
		else
			tp.提示:写入("#Y/请先选择一名队员。")
		end
	end
	for i=0,4 do
	 	local jx = 30+i*95
	 	i = i + 1
		if 队伍格子[i] ~= nil then
			队伍格子[i]:置坐标(self.x + jx,self.y + 63)
			队伍格子[i]:显示(dt,x,y,self.鼠标,tp.队伍数据)
		if 队伍格子[i].事件 then
			if self.选中人物 ~= 0 and self.选中人物 ~= i then
				if 队伍格子[self.选中人物] ~= nil then
					队伍格子[self.选中人物].禁止 = false
				end
				self.选中人物 = i
				if 队伍格子[self.选中人物] ~= nil then
					队伍格子[self.选中人物].禁止 = true
				end
			else
				self.选中人物 = i
				if 队伍格子[self.选中人物] ~= nil then
					队伍格子[self.选中人物].禁止 = true
				end
			end
		elseif 队伍格子[i].互换 then
			if self.选中人物 ~= 0 and self.选中人物 ~= i then
				if 单机提示队伍功能() then
					return
				end
				发送数据(4013,{序列=self.选中人物,目标=i})
			end
		end
		end
	 end
	 self.资源组[9]:显示(self.x+67,self.y+62)
end

function 队伍栏:刷新人物()
   if self.队伍格子 == nil then
	 return
   end
   for i=1,5 do
	 if self.队伍格子[i] ~= nil then
	 	self.队伍格子[i]:置人物(nil)
	 	self.队伍格子[i]:置人物(tp.队伍数据[i])
	 end
   end
end

function 队伍栏:刷新(a,b,c)
	if self.队伍格子 == nil then
		return
	end
	if a ~= nil then
		if self.队伍格子[a] ~= nil then
			self.队伍格子[a]:置人物(tp.队伍数据[a])
		end
	end
	if b ~= nil then
		if self.队伍格子[b] ~= nil then
			self.队伍格子[b]:置人物(tp.队伍数据[b])
		end
	end
	if c ~= nil then
		for i=1,5 do
			if self.队伍格子[i] ~= nil then
				self.队伍格子[i]:置人物(tp.队伍数据[i])
			end
		end
	end
	self.选中人物=0
end

function 队伍栏:踢出队伍()
	if 单机提示队伍功能() then
		return
	end
	发送数据(4007,{序列=self.选中人物})
	self.选中人物=0
end

function 队伍栏:检查点(x,y)
	if self.可视 and self.资源组[1] ~= nil and  self.资源组[1]:是否选中(x,y)  then
		return true
	else
		return false
	end
end

function 队伍栏:初始移动(x,y)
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

function 队伍栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 队伍栏
