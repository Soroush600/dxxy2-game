
local 孩子动画类 = class()
local qmsx = 引擎.取大话战斗模型
local 动作={"待战","跑去","防御","攻击","挨打","返回","死亡","施法"}
local 偏移x,偏移y = 0,0
function 孩子动画类:初始化()



end

function 孩子动画类:创建动画(性别,武器,名称)
	local 动画资源 = tp.资源
	self.模型 = 性别.."宝宝"
	self.动作="待战"
	self.名称=名称
	self.动画={}
	local n = qmsx(self.模型,武器)
	local zy = n[8]
	self.动画.待战 = 动画资源:载入(zy,"网易WDF动画",n[5])
	self.动画.跑去 = 动画资源:载入(zy,"网易WDF动画",n[2])
	self.动画.防御 = 动画资源:载入(zy,"网易WDF动画",n[3])
	self.动画.攻击 = 动画资源:载入(zy,"网易WDF动画",n[1])
	self.动画.挨打 = 动画资源:载入(zy,"网易WDF动画",n[6])
	self.动画.返回 = 动画资源:载入(zy,"网易WDF动画",n[2])
	self.动画.死亡 = 动画资源:载入(zy,"网易WDF动画",n[4])
	self.动画.施法 = 动画资源:载入(zy,"网易WDF动画",n[7])
  	self.喊话=require("script/display/shout").创建(tp)
end
function 孩子动画类:施法(技能)
	self.动作="施法"
	self.动画[self.动作].当前帧=self.动画[self.动作].开始帧--+3
	-- if self.敌我==1 then
	-- 	self.动画[self.动作]:置方向(1)
	-- else
	-- 	self.动画[self.动作]:置方向(0)
	-- end


end
function 孩子动画类:喊话显示(x,y)
	self.喊话:显示(x,y)
end
function 孩子动画类:置敌我(敌我)
	self.敌我=敌我
end
function 孩子动画类:置方向(方向)
	if self.敌我==1 then
		方向=2
	else
		方向=0
	end
	for i=1,#动作 do
		if self.动画[动作[i]]~=nil then
			self.动画[动作[i]]:置方向(方向)
		end
	end
	if self.敌我==1 then
		self.动画["施法"]:置方向(1)
	else
		self.动画["施法"]:置方向(0)
	end


end

function 孩子动画类:置帧率(动作,帧率)
	self.动画[动作].帧率=帧率
	-- if self.饰品~=nil and self.饰品[动作]~=nil then
	-- 	self.饰品[动作].帧率=帧率
	-- end
end

function 孩子动画类:置颜色(颜色,动作)
	self.动画[动作]:置颜色(颜色)
	if self.饰品~=nil and self.饰品[动作]~=nil then
		self.饰品[动作]:置颜色(颜色)
	end
end

function 孩子动画类:取当前帧(动作)
	return self.动画[动作]:取当前帧()
end

function 孩子动画类:取结束帧(动作)
	return self.动画[动作]:取结束帧()
end

function 孩子动画类:取开始帧(动作)
	return self.动画[动作]:取开始帧()
end

function 孩子动画类:更新(dt,动作)
	if self.动画[self.动作]~=nil then
	   self.动画[self.动作]:更新(dt)
	end
end

function 孩子动画类:显示(x,y,动作)
	if self.动画[self.动作]~=nil then
	   self.动画[self.动作]:显示(x,y)
	end
	if self.动作~="待战" then
	    if self:取当前帧(self.动作)>=self:取结束帧(self.动作) then

	        self.动作="待战"
	    end
	end


	名称显示(self.名称,{x=x,y=y})
end

return 孩子动画类