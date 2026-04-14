--======================================================================--
local 抗性栏 = class()
local ceil = math.ceil
local tp,zts
local insert = table.insert
local function 安全数值(v)
	v = tonumber(v)
	return v or 0
end

function 抗性栏:初始化(根)
	self.ID = 5
	self.x = 89
	self.y = 222
	self.xx = 0
	self.yy = 0
	self.注释 = "抗性栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.移动窗口 = false
	self.可移动窗口 = false
	tp = 根
	zts = tp.字体表.普通字体_
	--zts:置行间距(2)

	self.窗口时间 = 0
end

function 抗性栏:打开()
	if self.可视 then
		self.资源组 = nil
		self.可视 = false
		窗口音效(self.可视)
		return
	else
		insert(tp.窗口_,self)
		self:加载资源()
	    tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)

	end
end

function 抗性栏:加载资源()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	 self.资源组 = {
	 	[1] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000125),0,0,3,true,true,"法术抗性"),
	 	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000125),0,0,3,true,true,"物理属性"),
	 	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000125),0,0,3,true,true,"五行属性"),
	 	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000125),0,0,3,true,true,"法术增强"),
	 	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000125),0,0,3,true,true,"其他"),
	 	[6] = 自适应.创建(1,1,1,1,3,9),
	 	[7] = 自适应.创建(1,1,1,1,3,9),
	 	[8] = 自适应.创建(1,1,1,1,3,9),
	 	[9] = 自适应.创建(1,1,1,1,3,9),
	 	[10] = 自适应.创建(1,1,1,1,3,9),

		}
	for i=1,5 do
	self.资源组[i]:绑定窗口_(5)
	end
	self.资源组[1]:置字体(tp.字体表.大话字体3)
	self.资源组[2]:置字体(tp.字体表.大话字体3)
	self.资源组[3]:置字体(tp.字体表.大话字体3)
	self.资源组[4]:置字体(tp.字体表.大话字体3)
	self.资源组[5]:置字体(tp.字体表.大话字体3)
	self.资源组[1]:置偏移(100,0)
	self.资源组[2]:置偏移(100,0)
	self.资源组[3]:置偏移(100,0)
	self.资源组[4]:置偏移(100,0)
	self.资源组[5]:置偏移(114,0)
	self.状态1开关=false
	self.状态2开关=false
	self.状态3开关=false
	self.状态4开关=false
	self.状态5开关=false
	self.状态1高度=0
	self.状态2高度=0
	self.状态3高度=0
	self.状态4高度=0
	self.状态5高度=0
	self:加载法抗()
	self:加载物理属性()
	self:加载五行属性()
	self:加载法术增强()
	self:加载其他属性()
	self.sbsb = 0

end
function 抗性栏:加载法抗(开关)
	local 法术抗性 = {"抗风","抗火","抗水","抗雷","抗混乱","抗封印","抗昏睡","抗中毒","抗遗忘","抗鬼火","抗震慑","抗三尸虫","抗中毒伤害","抗灵宝伤害","抗中毒上限",}
	self.法抗={}
	for i=1,#法术抗性 do
		if tp.队伍[1][法术抗性[i]]~=0 then
		self.法抗[#self.法抗+1]={}
		self.法抗[#self.法抗].类型=法术抗性[i]
		self.法抗[#self.法抗].数值=tp.队伍[1][法术抗性[i]]
		end
	end
	if #self.法抗>0 then
	self.状态1开关=true
	self.状态1高度=ceil(#self.法抗/2)*16+10
	self.资源组[6]:置宽高(288,self.状态1高度)
	end
	if 开关~=nil then
		self.状态1开关=开关
		if not self.状态1开关 then
		self.状态1高度=0
		self.资源组[6]:置宽高(0,0)
		end
	end
end
function 抗性栏:加载物理属性(开关)
	local 物理属性 = {
	"附加攻击","基础攻击","物理吸收","防御值","加成攻击",
	"反击次数","反击率","连击次数","连击率","致命几率","狂暴几率","命中率",
	"忽视防御几率","忽视防御程度",
	"附水攻击","附风攻击","附雷攻击","附火攻击","无属性伤害","附混乱攻击","附震慑攻击","附加毒攻击几率",
	"水法反击","雷法反击","风法反击","火法反击",
	"被攻击时释放含情脉脉","被攻击时释放乾坤借速","被攻击时释放魔神附身"}
	self.物理={}
	for i=1,#物理属性 do
		if tp.队伍[1][物理属性[i]]~=0 then
		self.物理[#self.物理+1]={}
		self.物理[#self.物理].类型=物理属性[i]
		self.物理[#self.物理].数值=tp.队伍[1][物理属性[i]]
		end
	end
	if #self.物理>0 then
	self.状态2开关=true
	local 找到 = 0
	for i=1,#self.物理 do
		if self.物理[i].类型=="被攻击时释放魔神附身" or self.物理[i].类型=="被攻击时释放乾坤借速"or self.物理[i].类型=="被攻击时释放含情脉脉" then
		    找到=找到+1
		end
	end
	self.状态2高度=ceil((#self.物理-找到)/2)*16+10+找到*16
	self.资源组[7]:置宽高(288,self.状态2高度)
	end
	if 开关~=nil then
		self.状态2开关=开关
		if not self.状态2开关 then
		self.状态2高度=0
		self.资源组[7]:置宽高(0,0)
		end
	end
end
function 抗性栏:加载五行属性(开关)
	local 五行属性 = {"金","木","水","火","土","强力克金","强力克木","强力克水","强力克火","强力克土","增加强克效果","抵御强克效果"}
	self.五行={}
	for i=1,#五行属性 do
		if tp.队伍[1][五行属性[i]]~=nil  and tp.队伍[1][五行属性[i]]~=0 then
		self.五行[#self.五行+1]={}
		self.五行[#self.五行].类型=五行属性[i]
		self.五行[#self.五行].数值=tp.队伍[1][五行属性[i]]
		end
	end
	if #self.五行>0 then
	self.状态3开关=true
	self.状态3高度=ceil(#self.五行/2)*16+10
	self.资源组[8]:置宽高(288,self.状态3高度)
	end
	if 开关~=nil then
		self.状态3开关=开关
		if not self.状态3开关 then
		self.状态3高度=0
		self.资源组[8]:置宽高(0,0)
		end
	end
end
function 抗性栏:加载法术增强(开关)
	local 法术增强 = {"加强雷","加强风","加强火","加强水","加强封印","加强混乱","加强昏睡","加强遗忘","加强魅惑","加强鬼火","加强毒伤害","加强毒",
	"加强加速法术","加强加攻法术","加强加防法术","加强震慑","加强三尸虫","加强三尸虫回血程度","忽视抗水","忽视抗火","忽视抗雷","忽视抗风","忽视遗忘","忽视抗鬼火","忽视抗封","忽视抗睡","忽视抗混","忽视抗毒",
	"忽视抗震慑","水系狂暴几率","火系狂暴几率","雷系狂暴几率","风系狂暴几率","鬼火狂暴几率","三尸虫狂暴几率","三尸虫狂暴程度","水系狂暴程度","火系狂暴程度","风系狂暴程度","雷系狂暴程度","鬼火狂暴程度"}

	self.增强={}
	for i=1,#法术增强 do
		if tp.队伍[1][法术增强[i]]~=0 then
			local 重命名 = {加强三尸虫="强三尸虫",加强三尸虫回血程度="强三尸回血度",三尸虫狂暴几率="三尸狂暴几率",三尸虫狂暴程度="三尸狂暴程度"}
			self.增强[#self.增强+1]={}
			if 重命名[法术增强[i]]~=nil then
			    self.增强[#self.增强].类型=重命名[法术增强[i]]
			else
				self.增强[#self.增强].类型=法术增强[i]
			end
			self.增强[#self.增强].数值=tp.队伍[1][法术增强[i]]
		end
	end

	-- local 找到 = 0
	-- for i=1,#self.增强 do
	-- 	if self.增强[i].类型=="加强三尸虫回血程度" or self.增强[i].类型=="三尸虫狂暴几率" then
	-- 	    找到=找到+1
	-- 	end
	-- end
	if #self.增强>0 then
		self.状态4开关=true
		-- self.状态4高度=ceil((#self.增强-找到)/2)*16+10+找到*16
		self.状态4高度=ceil(#self.增强/2)*16+10
		self.资源组[9]:置宽高(288,self.状态4高度)
	end
	if 开关~=nil then
		self.状态4开关=开关
		if not self.状态4开关 then
		self.状态4高度=0
		self.资源组[9]:置宽高(0,0)
		end
	end
end
function 抗性栏:加载其他属性(开关)

	local 其他属性 = {"躲闪率","反震率","反震程度","尘埃落定","化血成碧","上善若水","灵犀一点","明珠有泪","美人迟暮","抗反震","每回合HP","每回合MP",}
	self.其他={}
	for i=1,#其他属性 do
		if tp.队伍[1][其他属性[i]]~=0 then
		self.其他[#self.其他+1]={}
		self.其他[#self.其他].类型=其他属性[i]
		self.其他[#self.其他].数值=tp.队伍[1][其他属性[i]]
		end
	end
	if #self.其他>0 then
	self.状态5开关=true
	self.状态5高度=ceil(#self.其他/2)*16+10
	self.资源组[10]:置宽高(288,self.状态5高度)
	end
	if 开关~=nil then
		self.状态5开关=开关
		if not self.状态5开关 then
		self.状态5高度=0
		self.资源组[10]:置宽高(0,0)
		end
	end
end
function 抗性栏:刷新()
	self:加载法抗()
	self:加载物理属性()
	self:加载五行属性()
	self:加载法术增强()
	self:加载其他属性()
end

function 抗性栏:显示(dt,x,y)
	self.焦点 = false

--#############逻辑部分####################

	if self.资源组[1]:事件判断() then
		if self.状态1开关 then
			self.状态1开关=false
			self.状态1高度=0
		else
			self.状态1开关=true
		end
		self:加载法抗(self.状态1开关)

	elseif self.资源组[2]:事件判断() then
		if self.状态2开关 then
			self.状态2开关=false
			self.状态2高度=0
		else
			self.状态2开关=true
		end
		self:加载物理属性(self.状态2开关)
	elseif self.资源组[3]:事件判断() then
		if self.状态3开关 then
			self.状态3开关=false
			self.状态3高度=0
		else
			self.状态3开关=true
		end
		self:加载五行属性(self.状态3开关)
	elseif self.资源组[4]:事件判断() then
		if self.状态4开关 then
			self.状态4开关=false
			self.状态4高度=0
		else
			self.状态4开关=true
		end
		self:加载法术增强(self.状态4开关)
	elseif self.资源组[5]:事件判断() then
		if self.状态5开关 then
			self.状态5开关=false
			self.状态5高度=0
		else
			self.状态5开关=true
		end
		self:加载其他属性(self.状态5开关)

	end




--	local 右键点击=false
	self.资源组[1]:更新(x,y)
	self.资源组[2]:更新(x,y,nil,nil,1)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	-- self.资源组[2]:显示(self.x,self.y+24)
	-- self.资源组[3]:显示(self.x,self.y+48)
	-- self.资源组[4]:显示(self.x,self.y+72)
	-- self.资源组[5]:显示(self.x,self.y+96)
	zts:置颜色(白色)
	if self.状态1开关 then
		if #self.法抗>0 then
		    self.资源组[6]:显示(self.x,self.y+24)
		end
		local zth=0
		local ztll=0
		for i=1,#self.法抗 do
			zth=zth+1
			if zth>2 then
			    ztll=ztll+1
			    zth=1
			end
			zts:显示(self.x+zth*140-135,self.y+30+ztll*16,self.法抗[i].类型..":")
			if self.法抗[i].类型~="抗三尸虫" and self.法抗[i].类型~="抗中毒伤害" then
				zts:显示(self.x+zth*140-135,self.y+30+ztll*16,"              "..string.format("%.1f",安全数值(self.法抗[i].数值)))
			else
				zts:显示(self.x+zth*140-135,self.y+30+ztll*16,"              "..tostring(self.法抗[i].数值))
			end
		end
	end

	--
	self.资源组[2]:显示(self.x,self.y+24+self.状态1高度)

	if self.状态2开关 then
		if #self.物理>0 then
		    self.资源组[7]:显示(self.x,self.y+48+self.状态1高度)
		end
		local zth=0
		local ztll=0
		for i=1,#self.物理 do
			if self.物理[i].类型~="被攻击时释放魔神附身" and self.物理[i].类型~="被攻击时释放乾坤借速"and self.物理[i].类型~="被攻击时释放含情脉脉" then
				zth=zth+1
				if zth>2 then
				    ztll=ztll+1
				    zth=1
				end
			else
				ztll=ztll+1
				zth=1
			end

			if self.物理[i].类型=="附加毒攻击几率" then
			zts:显示(self.x+zth*140-135,self.y+54+ztll*16+self.状态1高度,"附毒攻击几率"..":")
			else
			zts:显示(self.x+zth*140-135,self.y+54+ztll*16+self.状态1高度,self.物理[i].类型..":")
			end
			local 数值 = 安全数值(self.物理[i].数值)
			if self.物理[i].类型~="被攻击时释放魔神附身" and self.物理[i].类型~="被攻击时释放乾坤借速"and self.物理[i].类型~="被攻击时释放含情脉脉" then
				if self.物理[i].类型=="命中率" and 数值<0 then
				zts:显示(self.x+zth*140-135,self.y+54+ztll*16+self.状态1高度,"             "..string.format("%.1f",数值))
				else
					if self.物理[i].类型~="基础攻击" and self.物理[i].类型~="附加攻击" and self.物理[i].类型~="防御值" and self.物理[i].类型~="连击次数" and self.物理[i].类型~="反击次数" then
						zts:显示(self.x+zth*140-135,self.y+54+ztll*16+self.状态1高度,"              "..string.format("%.1f",数值))
					else
						zts:显示(self.x+zth*140-135,self.y+54+ztll*16+self.状态1高度,"              "..tostring(数值))
					end
				end
			else
				zts:显示(self.x+zth*140-135,self.y+54+ztll*16+self.状态1高度,"                       "..string.format("%.1f",数值))
			end
		end
	end
	self.资源组[3]:显示(self.x,self.y+48+self.状态1高度+self.状态2高度)
	if self.状态3开关 then
		if #self.五行>0 then
		    self.资源组[8]:显示(self.x,self.y+72+self.状态1高度+self.状态2高度)
		end
		local zth=0
		local ztll=0
		for i=1,#self.五行 do
			zth=zth+1
			if zth>2 then
			    ztll=ztll+1
			    zth=1
			end
		zts:显示(self.x+zth*140-135,self.y+78+ztll*16+self.状态1高度+self.状态2高度,self.五行[i].类型..":")
		zts:显示(self.x+zth*140-135,self.y+78+ztll*16+self.状态1高度+self.状态2高度,"              "..string.format("%.1f",安全数值(self.五行[i].数值)))
		end
	end
	self.资源组[4]:显示(self.x,self.y+72+self.状态1高度+self.状态2高度+self.状态3高度)
	if self.状态4开关 then
		if #self.增强>0 then
		    self.资源组[9]:显示(self.x,self.y+96+self.状态1高度+self.状态2高度+self.状态3高度)
		end
		local zth=0
		local ztll=0
		for i=1,#self.增强 do
			-- if self.增强[i].类型~="加强三尸虫回血程度" and self.增强[i].类型~="三尸虫狂暴几率" and self.增强[i].类型~="三尸虫狂暴程度" then
				zth=zth+1
				if zth>2 then
				    ztll=ztll+1
				    zth=1
				end
			-- else
				-- ztll=ztll+1
				-- zth=1
			-- end
			zts:显示(self.x+zth*140-135,self.y+102+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度,self.增强[i].类型..":")
			--if self.增强[i].类型~="加强三尸虫回血程度" and self.增强[i].类型~="三尸虫狂暴几率" and self.增强[i].类型~="三尸虫狂暴程度" then
				if self.增强[i].类型~="强三尸虫" then
					zts:显示(self.x+zth*140-135,self.y+102+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度,"              "..string.format("%.1f",安全数值(self.增强[i].数值)))
				else
					zts:显示(self.x+zth*140-135,self.y+102+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度,"              "..tostring(self.增强[i].数值))
				end
			--else
				--zts:显示(self.x+zth*140-135,self.y-64+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度,"                     "..string.format("%.1f",安全数值(self.增强[i].数值)))
			--end
		end
	end
	self.资源组[5]:显示(self.x,self.y+96+self.状态1高度+self.状态2高度+self.状态3高度+self.状态4高度)
	if self.状态5开关 then
		if #self.其他>0 then
		    self.资源组[10]:显示(self.x,self.y+120+self.状态1高度+self.状态2高度+self.状态3高度+self.状态4高度)
		end
		local zth=0
		local ztll=0
		for i=1,#self.其他 do
			zth=zth+1
			if zth>2 then
			    ztll=ztll+1
			    zth=1
			end
			zts:显示(self.x+zth*140-135,self.y+126+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度+self.状态4高度,self.其他[i].类型..":")
			if self.其他.类型=="躲闪率" or self.其他.类型=="反震率" or self.其他.类型=="反震程度" then
				zts:显示(self.x+zth*140-135,self.y+126+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度+self.状态4高度,"              "..string.format("%.1f",安全数值(self.其他[i].数值)))
			else
				zts:显示(self.x+zth*140-135,self.y+126+ztll*16+self.状态1高度+self.状态2高度+self.状态3高度+self.状态4高度,"              "..tostring(self.其他[i].数值))
			end
		end
	end


	--print(x-self.x.."**"..y-self.y)
	-- 变量集合
	--pt=true
	--local rw = tp.队伍[1]
	--####################显示部分##########################




	if self.资源组[1]:是否选中(x,y) or self.资源组[2]:是否选中(x,y)or self.资源组[3]:是否选中(x,y)or self.资源组[4]:是否选中(x,y)or self.资源组[5]:是否选中(x,y) then
	    if 引擎.鼠标按住(左键) then
	    	self.sbsb=self.sbsb+1
	    	if self.sbsb==10 then
	    	    self:初始移动(x,y)
	    	    elseif self.sbsb>10 then
	    	     self:开始移动(x,y)
	    	end
	    end
	 	if 引擎.鼠标弹起(右键) then
		    self:打开()
		    return
		end
	end
	if 引擎.鼠标弹起(左键) then
	    self.sbsb=0
	end

end

function 抗性栏:检查点(x,y)
	if self.资源组 ~= nil and (self.资源组[1]:是否选中(x,y) or self.资源组[6]:是否选中(x,y)) then
		--or self.资源组[2]:是否选中(x,y)or self.资源组[7]:是否选中(x,y)or self.资源组[3]:是否选中(x,y)or self.资源组[8]:是否选中(x,y) ) then
		return true
	elseif self.资源组 ~= nil and (self.资源组[2]:是否选中(x,y) or self.资源组[7]:是否选中(x,y))then
	    return true
	elseif self.资源组 ~= nil and (self.资源组[3]:是否选中(x,y) or self.资源组[8]:是否选中(x,y))then
	    return true
	elseif self.资源组 ~= nil and (self.资源组[4]:是否选中(x,y) or self.资源组[9]:是否选中(x,y))then
	    return true
	elseif self.资源组 ~= nil and (self.资源组[5]:是否选中(x,y) or self.资源组[10]:是否选中(x,y))then
	    return true
	end
end

function 抗性栏:初始移动(x,y)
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

function 抗性栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 抗性栏
