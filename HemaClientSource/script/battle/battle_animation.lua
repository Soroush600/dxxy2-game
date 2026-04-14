
local 战斗动画类 = class()
local qmsx = 引擎.取大话战斗模型
local ptmx = 引擎.取模型
local 动作={"待战","跑去","防御","攻击","挨打","返回","死亡","施法"}
local 偏移x,偏移y = 0,0
local unpack_fn = table.unpack or unpack

local function 规范染色组(染色组)
	if type(染色组) == "table" then
		local a = tonumber(染色组[1]) or 1
		local b = tonumber(染色组[2]) or a
		local c = tonumber(染色组[3]) or a
		return {a, b, c}
	end
	local 单值 = tonumber(染色组) or 1
	return {单值, 单值, 单值}
end

local function 创建空动画资源()
	local 动画 = {
		信息组 = {[0] = {[3] = 80}},
		当前帧 = 0,
		结束帧 = 1,
		开始帧 = 0,
		帧率 = 0.06
	}

	function 动画:置方向() end
	function 动画:换帧更新() end
	function 动画:更新() end
	function 动画:显示() end
	function 动画:置染色() end
	function 动画:置颜色() end
	function 动画:取当前帧()
		return self.当前帧 or 0
	end
	function 动画:取结束帧()
		return self.结束帧 or 1
	end
	function 动画:取开始帧()
		return self.开始帧 or 0
	end

	return 动画
end

local function 安全执行动画步骤(阶段, 执行函数)
	local 结果 = {pcall(执行函数)}
	local 成功 = table.remove(结果, 1)
	if 成功 then
		return unpack_fn(结果)
	end
	error("创建动画-" .. 阶段 .. ":" .. tostring(结果[1]))
end

local function 安全载入动画(动画资源, 地址, 序号)
	if 动画资源 ~= nil and 动画资源.载入 ~= nil and 地址 ~= nil and 序号 ~= nil then
		local 成功, 结果 = pcall(function()
			return 动画资源:载入(地址, "网易WDF动画", 序号)
		end)
		if 成功 and 结果 ~= nil then
			return 结果
		end
	end
	return 创建空动画资源()
end

local function 安全置染色(动画资源, 染色方案, 染色组)
	if 动画资源 == nil or 动画资源.置染色 == nil then
		return
	end
	pcall(function()
		动画资源:置染色(染色方案, 染色组[1], 染色组[2], 染色组[3])
	end)
end

local function 取模型数据(模型, 武器种类)
	if qmsx == nil or 模型 == nil then
		return nil
	end
	if 武器种类 ~= nil then
		local 成功, 数据 = pcall(function()
			return qmsx(模型, 武器种类)
		end)
		if 成功 and type(数据) == "table" and 数据[8] ~= nil then
			return 数据
		end
	end
	local 成功, 数据 = pcall(function()
		return qmsx(模型)
	end)
	if 成功 and type(数据) == "table" and 数据[8] ~= nil then
		return 数据
	end
	return nil
end

local function 取安全模型数据(模型, 类型, 武器种类)
	local 数据 = 取模型数据(模型, 武器种类)
	if 数据 ~= nil then
		return 模型, 数据
	end
	local 备用模型
	if 类型 == "角色" or 类型 == "系统角色" then
		备用模型 = "剑侠客"
	else
		备用模型 = "蝴蝶仙子"
	end
	数据 = 取模型数据(备用模型)
	if 数据 ~= nil then
		return 备用模型, 数据
	end
	return 备用模型, {[1]=0,[2]=0,[3]=0,[4]=0,[5]=0,[6]=0,[7]=0,[8]="rwfsdh.wdf",[9]=0,[10]=0}
end

function 战斗动画类:初始化()

end

function 战斗动画类:创建动画(模型,类型,武器,变身,内丹,染色方案,染色组,化形,饰品)
	local 动画资源 = tp ~= nil and tp.资源 or nil
	染色组 = 规范染色组(染色组)
	local 模型 = 模型
	if 变身~=nil then
		类型=1
		模型=变身
	end
	if 化形~=nil and 饰品==nil then
		类型=1
		模型=化形
	end
	local zl=""
	if 内丹~=nil and 内丹[1]~=nil then
		安全执行动画步骤("载入内丹特效", function()
			self.内丹动画={}
			for i=1,#内丹 do
				local zz = 取内丹种族(内丹[i].技能)
				local 特效组 = 内丹特效库 ~= nil and 内丹特效库[zz] or nil
				self.内丹播放=i
				if type(特效组) == "table" then
					if 内丹[i].点化~=nil and type(特效组[4]) == "table" then
						self.内丹动画[#self.内丹动画+1]=安全载入动画(动画资源, 特效组[4].地址, 特效组[4].序号)
					elseif type(特效组[内丹[i].转生]) == "table" then
						self.内丹动画[#self.内丹动画+1]=安全载入动画(动画资源, 特效组[内丹[i].转生].地址, 特效组[内丹[i].转生].序号)
					end
				end
			end
		end)
	end
	local 武器种类 = nil
	if 武器 ~= nil then
		武器种类 = 武器.种类
	end
	local 主模型数据
	模型, 主模型数据 = 安全执行动画步骤("取主模型数据", function()
		return 取安全模型数据(模型, 类型, 武器种类)
	end)
	self.模型=模型
	self.饰=饰品
	if 类型=="角色" or 类型=="系统角色" then
		安全执行动画步骤("载入角色动作", function()
			local n = 主模型数据
			self.动画 = {}
			local zy = n[8]
			self.动画.待战 = 安全载入动画(动画资源, zy, n[5])
			self.动画.跑去 = 安全载入动画(动画资源, zy, n[2])
			self.动画.防御 = 安全载入动画(动画资源, zy, n[3])
			self.动画.攻击 = 安全载入动画(动画资源, zy, n[1])
			self.动画.挨打 = 安全载入动画(动画资源, zy, n[6])
			self.动画.返回 = 安全载入动画(动画资源, zy, n[2])
			self.动画.死亡 = 安全载入动画(动画资源, zy, n[4])
			self.动画.施法 = 安全载入动画(动画资源, zy, n[7])
		end)
	else

		安全执行动画步骤("载入怪物动作", function()
			local n = 主模型数据
			self.动画 = {}
			local zy = n[8]
			if 饰品~=nil and self:取是否有饰品模型(模型) then
				if self:取饰品是否分体(模型) then
					local m = 取模型数据("配饰"..模型)
					if m ~= nil then
						self.饰品={}
						local zyy = m[8]
						self.饰品.待战 = 安全载入动画(动画资源, zyy, m[5])
						self.饰品.跑去 = 安全载入动画(动画资源, zyy, m[2])
						self.饰品.防御 = 安全载入动画(动画资源, zyy, m[3])
						self.饰品.攻击 = 安全载入动画(动画资源, zyy, m[1])
						self.饰品.挨打 = 安全载入动画(动画资源, zyy, m[6])
						self.饰品.返回 = 安全载入动画(动画资源, zyy, m[2])
						self.饰品.施法 = 安全载入动画(动画资源, zyy, m[7])
					end
				else
					local 饰品模型数据 = 取模型数据("配饰"..模型)
					if 饰品模型数据 ~= nil then
						n = 饰品模型数据
						zy = n[8]
					end
				end
			end
			self.动画.待战 = 安全载入动画(动画资源, zy, n[5])
			self.动画.跑去 = 安全载入动画(动画资源, zy, n[2])
			self.动画.防御 = 安全载入动画(动画资源, zy, n[3])
			self.动画.攻击 = 安全载入动画(动画资源, zy, n[1])
			self.动画.挨打 = 安全载入动画(动画资源, zy, n[6])
			self.动画.返回 = 安全载入动画(动画资源, zy, n[2])
			self.动画.死亡 = 安全载入动画(动画资源, zy, n[4])
			self.动画.施法 = 安全载入动画(动画资源, zy, n[7])
			if self.模型=="莲生" or self.模型=="土豪金莲生"  then
				self.动画.单射 = 安全载入动画(动画资源, zy, n[9])
				self.动画.连射 = 安全载入动画(动画资源, zy, n[10])
			end
		end)
	end
	self.施法加速=安全执行动画步骤("设置施法帧率", function()
		return self:取施法加速(模型)
	end)
	if 模型=="燕山雪" then
		安全执行动画步骤("设置挨打帧率", function()
			self:置帧率("挨打",0.06)
		end)
	end
	if 染色方案~=nil  then
		安全执行动画步骤("设置染色1", function()
			if 化形~=nil and 饰品==nil then
			elseif 饰品~=nil then
				if self.模型=="孟极" then
				else
					for n=1,#动作 do
						if self.动画[动作[n]] ~= nil then
							安全置染色(self.动画[动作[n]], 染色方案, 染色组)
						end
					end
					for n=1,#动作 do
						if self.饰品~=nil and self.饰品[动作[n]] ~=nil then
							安全置染色(self.饰品[动作[n]], 染色方案, 染色组)
						end
					end
				end
			else
				for n=1,#动作 do
					if self.动画[动作[n]] ~= nil then
						安全置染色(self.动画[动作[n]], 染色方案, 染色组)
					end
				end
			end
		end)
	end
	if 染色方案~=nil  then
		安全执行动画步骤("设置染色2", function()
			if 化形~=nil and 饰品==nil then
			elseif 饰品~=nil then
				if self.模型=="心猿" then
				else
					for n=1,#动作 do
						if self.动画[动作[n]] ~= nil then
							安全置染色(self.动画[动作[n]], 染色方案, 染色组)
						end
					end
					for n=1,#动作 do
						if self.饰品~=nil and self.饰品[动作[n]] ~=nil then
							安全置染色(self.饰品[动作[n]], 染色方案, 染色组)
						end
					end
				end
			else
				for n=1,#动作 do
					if self.动画[动作[n]] ~= nil then
						安全置染色(self.动画[动作[n]], 染色方案, 染色组)
					end
				end
			end
		end)
	end

end

function 战斗动画类:取饰品是否分体(模型)
	if 模型=="年" or 模型=="莲生" or 模型=="去疾"  or 模型=="去疾大" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" then--写整体的
	   return false
	end

	return true
end

function 战斗动画类:取是否有饰品模型(模型)
	if 模型=="年" or 模型=="莲生" or 模型=="去疾"  or 模型=="去疾大"  or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" or 模型=="北冥龙君" or 模型=="哥俩好" or 模型=="吉祥果" or 模型=="泥石怪" or 模型=="天龙女" or 模型=="冰雪魔" or 模型=="画皮娘子" or 模型=="剑精灵" or 模型=="拨浪鼓" or 模型=="海螺姑娘" or 模型=="冲冲虫" or 模型=="猴精" or 模型=="孔雀明王" or 模型=="俏魁娘" or 模型=="符咒女娲" or 模型=="蝴蝶仙子" or 模型=="龙马" or 模型=="赭炎" or 模型=="猪怪" or 模型=="金不换" or 模型=="孟极" or 模型=="狮虎兽"  or 模型=="冥灵妃子" or 模型=="黄金兽" or 模型=="水晶蚌" or 模型=="冥雷" or 模型=="凤凰" or 模型=="西域响马" then--写有饰品模型的
	   return true
	end

	return false
end

function 战斗动画类:取施法加速(模型)
	local 加速 = 0
	if 模型=="逍遥生" then
	    self:置帧率("施法",0.04)
	elseif 模型=="兵马俑弓箭" then
	    self:置帧率("施法",0.05)
	elseif 模型=="幻方" then
	    self:置帧率("施法",0.05)
	elseif 模型=="新怪物11" then
	    self:置帧率("施法",0.05)
	elseif 模型=="心猿" then
	    self:置帧率("施法",0.03)
	elseif 模型=="心猿黄" then
	    self:置帧率("施法",0.03)
	elseif 模型=="心猿绿" then
	    self:置帧率("施法",0.03)
	elseif 模型=="新齐天大圣" then
	    self:置帧率("施法",0.04)
	elseif 模型=="巨魔王" then
	    self:置帧率("施法",0.04)
	elseif 模型=="玄剑娥" then
	    self:置帧率("施法",0.04)
	elseif 模型=="霓裳仙" then
	    self:置帧率("施法",0.04)
	elseif 模型=="舞天姬" then
	    self:置帧率("施法",0.04)
	elseif 模型=="精灵仙" then
	    self:置帧率("施法",0.04)
	elseif 模型=="骨精灵" then
	    self:置帧率("施法",0.04)
	elseif 模型=="逆天魔" then
	    self:置帧率("施法",0.04)
	elseif 模型=="混天魔" then
	    self:置帧率("施法",0.04)
	elseif 模型=="武尊神" then
	    self:置帧率("施法",0.04)
	elseif 模型=="猛壮士" then
	    self:置帧率("施法",0.07)
	elseif 模型=="剑侠客" then
	    self:置帧率("施法",0.04)
	elseif 模型=="飞剑侠" then
	    self:置帧率("施法",0.04)
	elseif 模型=="纯阳子" then
	    self:置帧率("施法",0.04)
	elseif 模型=="俏千金" then
	    self:置帧率("施法",0.04)
	elseif 模型=="英女侠" then
	    self:置帧率("施法",0.02)
	elseif 模型=="飞燕女" then
	    self:置帧率("施法",0.02)
	elseif 模型=="燕山雪" then
	    self:置帧率("施法",0.02)
	elseif 模型=="红拂女" then
	    self:置帧率("施法",0.04)
	elseif 模型=="夺命妖" then
	    self:置帧率("施法",0.04)
	elseif 模型=="狐美人" then
	    self:置帧率("施法",0.04)
	elseif 模型=="媚灵狐" then
	    self:置帧率("施法",0.03)
	elseif 模型=="神天兵" then
	    self:置帧率("施法",0.04)
	elseif 模型=="智圣仙" then
	    self:置帧率("施法",0.04)
	elseif 模型=="妙音鸾女" then
	    self:置帧率("施法",0.02)
	elseif 模型=="颜如玉" then
	    self:置帧率("施法",0.02)
	elseif 模型=="天神·吉祥果" then
	    self:置帧率("施法",0.05)
	elseif 模型=="天神·念" then
	    self:置帧率("施法",0.05)
	elseif 模型=="神·念" then
	    self:置帧率("施法",0.05)
	elseif 模型=="莲生" then
	    self:置帧率("攻击",0.05)
	    self:置帧率("单射",0.08)
	    self:置帧率("连射",0.08)
	elseif 模型=="土豪金莲生" then
	    self:置帧率("攻击",0.05)
	    self:置帧率("单射",0.08)
	    self:置帧率("连射",0.08)
------------怪物施法加速------------------
    elseif 模型=="画师" or 模型=="舍生女娲"or 模型=="复活女娲"or 模型=="罗刹鬼姬"or 模型=="孙月娘"or 模型=="婢女"or 模型=="新黑无常"or 模型=="新白无常"
     or 模型=="阎罗深蓝"or 模型=="孟婆"or 模型=="王方平"or 模型=="乐师"or 模型=="铁扇公主"or 模型=="新马面"or 模型=="新牛头"or 模型=="土豪金浪淘沙"
     or 模型=="土豪金五叶"or 模型=="土豪金垂云叟"or 模型=="土豪金范式之魂"or 模型=="孤竹丹青生"or 模型=="土豪金颜如玉"or 模型=="新蜘蛛精"or 模型=="念"
     or 模型=="孤竹城乞丐" or 模型=="贵妇"or 模型=="稚童"or 模型=="白眉神"or 模型=="佳人"or 模型=="黄财神" or 模型=="送子观音" or 模型=="白衣和尚"
     or 模型=="女贼" or 模型=="孤竹城拿刀" or 模型=="无身鬼" or 模型=="野狗"  or 模型=="喷火牛" or 模型=="道士" or 模型=="大野蛮王" or 模型=="黑道士"
     or 模型=="猴小兵" or 模型=="惠岸使者" or 模型=="机甲人" or 模型=="老虎" or 模型=="黑道士" or 模型=="蝴蝶仙子" or 模型=="黄金兽" or 模型=="花窈娘"
     or 模型=="桃花仙"or 模型=="佳人"or 模型=="芙蓉"or 模型=="水灵仙"or 模型=="小和尚"or 模型=="金刚仙"or 模型=="倭寇" or 模型=="牺牲"  or 模型=="打手"
     or 模型=="女孩" or 模型=="男孩" then
	    self:置帧率("施法",0.05)
	else
		self:置帧率("施法",0.06)
	end
	return 加速
end
function 战斗动画类:置敌我(敌我)
	self.敌我=敌我
end
function 战斗动画类:置方向(方向,动作)
	if self.动画 == nil or self.动画[动作] == nil then
		return
	end
	if self.敌我==1 then
		方向=2
	else
		方向=0
	end
	local 饰品方向 = 方向
	if 动作=="施法"  then
	    if 方向==2 then
	    	方向=1
	    end
	end
	if 动作=="返回"  then
		if 方向==2 then
		方向=5
	    end
	end
	if self.模型=="水月镜花" or self.模型=="孟极"or self.模型=="土豪金白泽" then
		if 动作=="挨打" or 动作=="攻击" or 动作=="死亡" then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="龙兔" or self.模型=="妙音鸾女"or self.模型=="孔雀明王"or self.模型=="小黄金兽"or self.模型=="画皮娘子" or self.模型=="画皮娘子"
		or self.模型=="土豪金浪淘沙"or self.模型=="土豪金范式之魂" or self.模型=="土豪金年"or self.模型=="土豪金颜如玉"or self.模型=="土豪金垂云叟"
		or self.模型=="土豪金五叶"or self.模型=="土豪金画中仙" or self.模型=="惜红衣"or self.模型=="金不换" then
		if  动作~="攻击"then
		   if 方向==2 then
		      方向=1
		   end
		end
----------------怪物模型---------------------
	elseif self.模型=="新怪物" or self.模型=="新怪物1" or self.模型=="新怪物4" or self.模型=="新怪物6" or self.模型== "素衣仙子" then
		if  动作=="挨打"or 动作=="死亡"then
		   if 方向==2 then
		      方向=1
		   end
		end

	elseif self.模型=="新怪物2" or self.模型=="新怪物3"or self.模型=="新怪物5"or self.模型=="新怪物7" or self.模型=="新怪物8"or self.模型=="新怪物9"or self.模型=="新怪物10"
		or self.模型=="新怪物13"or self.模型=="兵马俑武将"or self.模型=="幽冥法师" or self.模型=="佳音小使" or self.模型=="极·运海招潮" or self.模型=="极·炽火灼心"
		or self.模型=="极·金波玉液"or self.模型=="极·凌风出尘"or self.模型=="极·玉鳞青锋"then
		if  动作=="挨打"or 动作=="死亡"or 动作=="施法"then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="新怪物11"  then
        if  动作=="死亡"then
		   if 方向==2 then
		      方向=1
		   end
		end

----------------宝宝模型-------------------------
	elseif self.模型=="小狮子" or self.模型=="心猿" or self.模型=="超级年兽" or self.模型=="素以仙子"or self.模型=="幻方" or self.模型=="去疾"then
		if  动作=="挨打"or 动作=="死亡"then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="神·冥灵妃子"  then
		if  动作=="施法"then
		   if 方向==1 then
		      方向=2
		   end
		end
	elseif self.模型=="天神·龙马"  then
		if  动作=="施法"then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="天神·吉祥果" or self.模型=="天神·北冥龙君"  or self.模型=="GM专属"  then
		if  动作=="施法" or 动作=="挨打" then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="神·剑精灵" or self.模型=="神·北冥龙君"   then
		if  动作=="挨打"then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="灵听" or self.模型=="武圣之魂" then
		if  动作=="待战" or 动作=="挨打"or 动作=="死亡" then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="去疾大" then
        if 动作=="挨打" or 动作=="待战" or 动作=="死亡"then
            if 方向==2 then
       	       方向=1
            end
        end
        if 动作=="施法" then
        	if 方向==1 then
        	   方向=2
            end
        end
	elseif self.模型=="兰亭"  then
		if  动作=="挨打"or 动作=="死亡"then
			if 方向==2 then
		      方向=1
			end
		end
	elseif self.模型=="赭炎"  then
		if  动作=="攻击"or 动作=="死亡"then
		   if 方向==2 then
		      方向=1
		   end
		end
	elseif self.模型=="莲生" or self.模型=="土豪金莲生" then
		if  动作=="待战" or 动作=="挨打" or 动作=="单射" or 动作=="连射" or 动作=="死亡" then
		   if 方向==2 then
		      方向=1
		   end
		end
		if self.饰~=nil  and  动作=="待战" then
		    if 方向==1 then
		       方向=2
		    end
		end

	end
--------------------------------饰品模型-----------------------
	if self.饰~=nil then
	   if self.模型=="五叶"   then
			if  动作~="攻击"then
				if 方向==2 then
				方向=1
				end
			end
	   elseif self.模型=="龙兔" then
	       if 动作~="挨打" then
	       	if 方向==1 then
	       	    方向=2
	       	end
	       end

	   elseif self.模型=="年" or self.模型=="浪淘沙"or self.模型=="范式之魂"or self.模型=="崔云叟"or self.模型=="北冥龙军"or self.模型=="龙兔" or self.模型=="水月镜花"  then
			if  动作=="挨打"then
				if 方向==2 then
					方向=1
				end
			end
		elseif self.模型=="去疾" then
	        if 动作=="挨打" or 动作=="防御" then
	         	if 方向==2 then
	       	       方向=1
	       	   end
	        end
	    elseif self.模型=="去疾大" then
	        if 动作=="挨打" then
	            if 方向==2 then
	       	       方向=1
	            end
	        end
	        if 动作=="施法" then
	        	if 方向==1 then
	        	   方向=2
	            end
	        end
	   elseif self.模型=="孔雀明王" then
		   if 饰品方向==2 then
		      饰品方向=1
		   end
	   end

	end
	self.动画[动作]:置方向(方向)
	self.动画[动作]:换帧更新()
	if self.饰品~=nil and self.饰品[动作]~=nil then
		self.饰品[动作]:置方向(饰品方向)
		self.饰品[动作]:换帧更新()
	end
end

function 战斗动画类:置帧率(动作,帧率)
	if self.动画 == nil or self.动画[动作] == nil then
		return
	end

	if 动作=="攻击" then
		if self.模型=="惜红衣" then
			帧率=帧率+0.04
		end
	end

	self.动画[动作].帧率=帧率
	if self.饰品~=nil and self.饰品[动作]~=nil then
		self.饰品[动作].帧率=帧率
	end
end

function 战斗动画类:置颜色(颜色,动作)
	if self.动画 == nil or self.动画[动作] == nil then
		return
	end
	self.动画[动作]:置颜色(颜色)
	if self.饰品~=nil and self.饰品[动作]~=nil then
		self.饰品[动作]:置颜色(颜色)
	end
end

function 战斗动画类:取当前帧(动作)
	if self.动画 == nil or self.动画[动作] == nil then
		return 0
	end
	return self.动画[动作]:取当前帧()
end

function 战斗动画类:取结束帧(动作)
	if self.动画 == nil or self.动画[动作] == nil then
		return 0
	end
	return self.动画[动作]:取结束帧()
end

function 战斗动画类:取开始帧(动作)
	if self.动画 == nil or self.动画[动作] == nil then
		return 0
	end
	return self.动画[动作]:取开始帧()
end

function 战斗动画类:更新(dt,动作)
	if self.内丹动画~=nil then
		self.内丹动画[self.内丹播放]:更新(dt)
		if self.内丹动画[self.内丹播放].当前帧>=self.内丹动画[self.内丹播放].结束帧 then
			self.内丹动画[self.内丹播放].当前帧=0
		    self.内丹播放=self.内丹播放+1
		    if self.内丹播放>#self.内丹动画 then
		        self.内丹播放=1
		    end
		end
	end
	if self.动画[动作]~=nil then
	self.动画[动作]:更新(dt)
    end
	if self.饰品~=nil and self.饰品[动作]~=nil then
	self.饰品[动作]:更新(dt)
	end
end

function 战斗动画类:显示(x,y,动作)
	if self.内丹动画~=nil then
	self.内丹动画[self.内丹播放]:显示(x,y)
	end
	if self.动画 == nil or self.动画[动作] == nil then
		return
	end
	self.动画[动作]:显示(x,y)
	if self.饰品~=nil and self.饰品[动作]~=nil then
	self.饰品[动作]:显示(x,y)
	end
end

return 战斗动画类
