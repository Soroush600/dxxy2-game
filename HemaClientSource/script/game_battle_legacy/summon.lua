
--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_战斗召唤兽属性栏 = class()
local tx = 引擎.取大话头像
local ani = 引擎.取大话战斗模型
local format = string.format
local floor = math.floor
local min = math.min
local max = math.max
local tp,zts,zts1,zts2,zts3,zts4,zts5
local ceil = math.ceil
local tostring = tostring
--local bd0 = {"气血","魔法","攻击","防御","速度","灵力"}
--local bd = {"体质","魔力","力量","耐力","敏捷"}
local mousea = 引擎.鼠标按住
local mouseb = 引擎.鼠标弹起
local insert = table.insert
local keyaz = 引擎.按键按住
local bw = require("gge_bounding_box")(0,0,142,19)


function 场景类_战斗召唤兽属性栏:初始化(根)
	self.ID = 7
	self.x = 1
	self.y = 35
	self.xx = 0
	self.yy = 0
	self.注释 = "召唤兽属性栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.计时器=0
	self.开始=1
	self.结束=6
	self.染色组=0
	self.染色方案=0
	self.宝宝总数=0
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.大话字体
	zts3 = tp.字体表.大话字体2
	zts2 = tp.字体表.描边字体
	zts4 = tp.字体表.大话字体4
	zts5 = tp.字体表.普通字体_
	self.选中 = 0
end

function 场景类_战斗召唤兽属性栏:打开(内容)
	if self.可视 then
		self.选中 = 0
		self.窗口时间 = 0
		窗口音效(false)
		self.可视 = false
		self.开始=1
		self.资源组 = nil
		self.头像组 = nil
		return
	else
		窗口音效(true)
		self:加载数据()
		self.认证码=内容.认证码
		self.宝宝总数=#tp.队伍[1].宝宝列表
		if self.宝宝总数>6 then
			local 滑条长度 = 98-ceil(98/self.宝宝总数*6)
			if 滑条长度<39 then
			    滑条长度=39
			end
		    self.资源组[35]:置宽高(18,滑条长度)
		end
		for i=1,#tp.队伍[1].宝宝列表 do
			if tp.队伍[1].宝宝列表[i] ~= nil and tp.队伍[1].宝宝列表[i].认证码 == self.认证码 then
				self.选中 = i
				local 记录类型 = tp.队伍[1].宝宝列表[i].类型
				tp.队伍[1].宝宝列表[i]=内容
				tp.队伍[1].宝宝列表[i].类型=记录类型
				--table.print(tp.队伍[1].宝宝列表[i])
				self:置形象()
				break
			end
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 场景类_战斗召唤兽属性栏:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组 = {
		--[0] = 自适应.创建(1,1,332,18,1,3,nil,18),
		[1] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000119),
		[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"比斗"),
		[4]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"待机"),
		[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"物品"),
		[6]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"炼妖"),
		[7]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"抗性"),
		[8]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"技能"),
		[9] = 按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true,"排"),
		[10] = 按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true,"设"),
		[11] = 按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true,"改"),
		[12] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"放生"),
		[13] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"驯养"),
		[14] = 按钮(自适应.创建(13,4,51,16,1,3),0,0,3,true,true,"确认加点"),
		[15] = 按钮(自适应.创建(13,4,51,16,1,3),0,0,3,true,true,"推荐加点"),
	 	[16] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[17] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[18] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[19] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[20] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
	 	[21] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,4,true,true),-- ->
		[22] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
		[23] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
		[24]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000096),0,0,3,true,true),--枷锁
		[25]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000118),0,0,3,true,true),--解锁
		[26]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000108),0,0,3,true,true),--时间锁
		[27]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000108),0,0,3,true,true),--时间锁
		[30] = 自适应.创建(4,1,142,19,1,3,nil,18),
		[31] = 自适应.创建(5,1,142,19,1,3,nil,18),
		[32] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000307),
		[33]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
		[34]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
		[35] = 自适应.创建(8,1,18,98,2,1),
		[36]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹1
		[37]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹2
		[38]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹3
		[39]=自适应.创建(13,4,18,17,1,3),

	}
	for i=2,26 do
		self.资源组[i]:绑定窗口_(self.ID)
	end
	for i=3,8 do
		self.资源组[i]:置偏移(3,-3)
	end

	self.资源组[9]:置偏移(-6,-1)
	self.资源组[10]:置偏移(-6,-1)
	self.资源组[11]:置偏移(-6,-1)
	self.资源组[12]:置偏移(-4,-1)
	self.资源组[13]:置偏移(-4,-1)
	self.资源组[14]:置偏移(-8,-1)
	self.资源组[15]:置偏移(-8,-1)

end
function 场景类_战斗召唤兽属性栏:取饰品是否分体(模型)
	if 模型=="年" or 模型=="莲生" or 模型=="去疾" or 模型=="心猿"  or 模型=="去疾大" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" then--写整体的
	   return false
	end

	return true
end

function 场景类_战斗召唤兽属性栏:取是否有饰品模型(模型)
	if 模型=="年" or 模型=="莲生" or 模型=="去疾" or 模型=="心猿"  or 模型=="去疾大" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" or 模型=="北冥龙君" or 模型=="哥俩好" or 模型=="吉祥果" or 模型=="泥石怪" or 模型=="天龙女" or 模型=="冰雪魔" or 模型=="画皮娘子" or 模型=="剑精灵" or 模型=="拨浪鼓" or 模型=="海螺姑娘" or 模型=="冲冲虫" or 模型=="猴精" or 模型=="孔雀明王" or 模型=="俏魁娘" or 模型=="符咒女娲" or 模型=="蝴蝶仙子" or 模型=="龙马" or 模型=="赭炎" or 模型=="猪怪" or 模型=="金不换" or 模型=="孟极" or 模型=="狮虎兽"  or 模型=="冥灵妃子" or 模型=="黄金兽" or 模型=="水晶蚌" or 模型=="冥雷" or 模型=="凤凰" or 模型=="西域响马" then--写有饰品模型的
	   return true
	end

	return false
end
function 场景类_战斗召唤兽属性栏:置形象()
	 self.资源组[28] = nil--宝宝动画
	 self.资源组[29] = nil--饰品动画
	 local 当前宝宝 = tp.队伍[1].宝宝列表[self.选中]
	 if type(当前宝宝) ~= "table" then
	 	return
	 end
	 local 模型 = type(当前宝宝.模型) == "string" and 当前宝宝.模型 or ""
	 local 化形 = type(当前宝宝.化形) == "string" and 当前宝宝.化形 or nil
	 if 模型 == "凤凰" then
	 	模型 = ""
	 end
	 if 化形 == "凤凰" then
	 	化形 = nil
	 end
	 if 模型 == "" and 化形 == nil then
	 	return
	 end
	 local function 安全取模型动画(名称)
	 	if type(名称) ~= "string" or 名称 == "" then
	 		return nil
	 	end
	 	local 结果 = ani(名称)
	 	if type(结果) ~= "table" then
	 		return nil
	 	end
	 	return 结果
	 end
	 if 当前宝宝  ~= nil then
 		local n = 安全取模型动画(模型 ~= "" and 模型 or 化形)
 		local m = 安全取模型动画(模型 ~= "" and 模型 or 化形)
		local 染色组 = type(当前宝宝.染色组) == "table" and 当前宝宝.染色组 or {0,0,0}
 		if n == nil then
 			return
 		end
 		if 化形~=nil then
 		    n = 安全取模型动画(化形) or n
 		end
 		if 当前宝宝.饰品~=nil then
	 		if self:取是否有饰品模型(模型) then
	 		   	if self:取饰品是否分体(模型) then--分体
					m = 安全取模型动画("配饰"..模型) or m
					if type(m) == "table" then
		 				self.资源组[29] = tp.资源:载入(m[8],"网易WDF动画",m[1])
		 				self.资源组[29]:置方向(0)
					end
	 		    else
	 		    	n = 安全取模型动画("配饰"..模型) or n
	 		   	end
	 		end
 		end
 		if type(n) == "table" then
 			self.资源组[28] = tp.资源:载入(n[8],"网易WDF动画",n[1])
			self.资源组[28]:置方向(0)
		else
			return
		end
 		if 当前宝宝.染色方案~=nil then
 			if 化形~=nil and 当前宝宝.饰品==nil then
 			elseif 当前宝宝.饰品~=nil then
 				if 模型=="孟极" then
 				else
		 			self.资源组[28]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
		 			if self.资源组[29]~=nil then
		 		    	self.资源组[29]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
		 			end
 				end
 			else
	 		    self.资源组[28]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
	 			if self.资源组[29]~=nil then
	 		    	self.资源组[29]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
	 			end
 			end
 		end
 		self.潜力=当前宝宝.潜力
 		if 当前宝宝.染色方案~=nil then
 			if 化形~=nil and 当前宝宝.饰品==nil then
 			elseif 当前宝宝.饰品~=nil then
 				if 模型=="心猿" then
 				else
		 			self.资源组[28]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
		 			if self.资源组[29]~=nil then
		 		    	self.资源组[29]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
		 			end
 				end
 			else
	 		    self.资源组[28]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
	 			if self.资源组[29]~=nil then
	 		    	self.资源组[29]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
	 			end
 			end
 		end
 		self.潜力=当前宝宝.潜力
	 end

end

function 场景类_战斗召唤兽属性栏:显示(dt,x,y)
	--self.焦点 = false
	-- self.资源组[2]:更新(x,y)
	-- self.资源组[3]:更新(x,y)
	-- self.资源组[4]:更新(x,y)
	-- self.资源组[5]:更新(x,y)
	-- self.资源组[6]:更新(x,y)
	self.资源组[7]:更新1(x,y)
	self.资源组[8]:更新1(x,y)
	-- self.资源组[9]:更新(x,y)
	-- self.资源组[10]:更新(x,y)
	-- self.资源组[11]:更新(x,y)
	-- self.资源组[12]:更新(x,y)
	-- self.资源组[13]:更新(x,y)
	-- self.资源组[24]:更新(x,y)
	-- self.资源组[25]:更新(x,y)
	-- self.资源组[26]:更新(x,y)
	self.资源组[33]:更新1(x,y)
	self.资源组[34]:更新1(x,y)
	-- -- 显示
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[32]:显示(self.x+21,self.y+33)
	self.资源组[33]:显示(self.x+170,self.y+54)
	self.资源组[34]:显示(self.x+170,self.y+173)
	local fujia = 0
	local htcd = 0
	if self.宝宝总数>6 then
		htcd=ceil(98-98/self.宝宝总数*6)
		if htcd<39 then
		    htcd=39
		end
	   fujia = (self.开始-1)*(98-htcd)/(self.宝宝总数-6)
	end
	local 召唤兽携带上限 = 0
	if type(tp.队伍[1].上限限制) == "table" then
		召唤兽携带上限 = tonumber(tp.队伍[1].上限限制.召唤兽携带 or 0) or 0
	end
	zts3:显示(self.x+53,self.y+37,"召唤兽("..self.宝宝总数.."/"..召唤兽携带上限..")")
	self.资源组[35]:显示(self.x+170,self.y+74+fujia)
	self.资源组[2]:显示(self.x+346,self.y-1)
	self.资源组[3]:显示(self.x+219,self.y+254,nil,3)--219-254--285-254--36-461-114*461--193*461--272*461
	self.资源组[4]:显示(self.x+285,self.y+254,nil,3)
	self.资源组[5]:显示(self.x+36,self.y+461,nil,3)
	self.资源组[6]:显示(self.x+114,self.y+461,nil,3)
	self.资源组[7]:显示(self.x+193,self.y+461,nil,3)
	self.资源组[8]:显示(self.x+272,self.y+461,nil,3)
	self.资源组[9]:显示(self.x+163,self.y+35,nil,4)
	self.资源组[10]:显示(self.x+299,self.y+34,nil,4)
	self.资源组[11]:显示(self.x+171,self.y+208,nil,4)
	self.资源组[12]:显示(self.x+154,self.y+233,nil,4)
	self.资源组[13]:显示(self.x+154,self.y+259,nil,4)
	self.资源组[24]:显示(self.x+233,self.y+34,nil,4)
	self.资源组[25]:显示(self.x+256,self.y+34,nil,4)
	self.资源组[26]:显示(self.x+277,self.y+34,nil,4)
	local o = self.开始-1
	for i=1,6 do
		o=o+1
		if tp.队伍[1].宝宝列表[o]~=nil then
			bw:置坐标(self.x+25,self.y+37+i*20)
			zts4:置颜色(白色)
			if self.选中==o then
			   self.资源组[31]:显示(self.x+25,self.y+37+i*20)
			   zts4:置颜色(0xFFBBA54B)
			end
			if bw:检查点(x,y) then
			    self.资源组[30]:显示(self.x+25,self.y+37+i*20)
				if mouseb(0) then
				    self.选中=o
				    self:置形象()
				end
			end
			self.资源组[39]:显示(self.x+30,self.y+38+i*20)
			zts5:置颜色(0xFFBBA54B)
			if o<10 then
			zts5:显示(self.x+35,self.y+40+i*20,o)--35-40
			else
		    zts5:显示(self.x+31,self.y+40+i*20,o)
			end
			zts5:置颜色(白色)
			if tp.队伍[1].宝宝列表[o].枯荣丹~=nil then
				zts4:显示(self.x+50,self.y+35+i*20,"(获)"..tp.队伍[1].宝宝列表[o].名称)
			else
				zts4:显示(self.x+50,self.y+35+i*20,tp.队伍[1].宝宝列表[o].名称)
			end
		    zts4:置颜色(0xFFBBA54B)
		end
	end
	if self.资源组[33]:事件判断() then
		if self.开始>1 then
		   self.开始=self.开始-1
		end
	elseif self.资源组[34]:事件判断() then
		if self.开始+5<self.宝宝总数 then
		   self.开始=self.开始+1
		end
	end
	if self.资源组[32]:是否选中(x,y) then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.开始>1 then
			   self.开始=self.开始-1
			end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.开始+5<self.宝宝总数 then
			   self.开始=self.开始+1
			end
		end
	end




	local 当前宝宝 = tp.队伍[1].宝宝列表[self.选中]
	if self.选中 ~= 0 and type(当前宝宝) ~= "table" then
		self.选中 = 0
		当前宝宝 = nil
	end
	if self.选中~=0  then
		local 模型 = type(当前宝宝.模型) == "string" and 当前宝宝.模型 or ""
		local 化形 = type(当前宝宝.化形) == "string" and 当前宝宝.化形 or nil
		if 模型 == "" and 化形 == nil then
			self.选中 = 0
			return
		end
		if self.资源组[7]:事件判断() then
		    战斗类.宝宝抗性:打开(self.选中)
		elseif self.资源组[8]:事件判断() then
		   战斗类.宝宝技能:打开(self.选中)
		end
		if tp.队伍[1].宝宝列表[self.选中]~= nil and tp.队伍[1].宝宝列表[self.选中].认证码 == self.认证码 then
			self.资源组[4]:置文字("待机")
		else
			self.资源组[4]:置文字("参战")
		end
		local 当前内丹 = type(当前宝宝.内丹) == "table" and 当前宝宝.内丹 or {}
		for i=1,#当前内丹 do
			self.资源组[i+35]:更新(x,y)
			self.资源组[i+35]:显示(self.x+194,self.y+87+20*i)
			if self.资源组[i+35]:是否选中(x,y) then
				if 当前内丹[i].点化~=nil then
					tp.提示:自定义(x+5,y+35,"#Y内丹:"..当前内丹[i].技能.."\n#Y/点化"..当前内丹[i].等级.."级")
				else
					tp.提示:自定义(x+5,y+35,"#Y内丹:"..当前内丹[i].技能.."\n#Y"..当前内丹[i].转生.."转"..当前内丹[i].等级.."级")
				end
			end
		end
		if self.资源组[28]~=nil then
		   self.资源组[28]:更新(dt)
		    self.资源组[28]:显示(self.x+283,self.y+213)
		    if self.资源组[29]~=nil then
			   	self.资源组[29]:更新(dt)
			    self.资源组[29]:显示(self.x+283,self.y+213)
		    end


		    if 当前宝宝.枯荣丹~=nil then
		   		zts5:置颜色(绿色)
		        zts5:显示(self.x+230,self.y+231,"战斗经验值获得中")
		        zts5:置颜色(白色)
		    end
		end
		local 最大经验 = tonumber(当前宝宝.最大经验 or 0) or 0
		local 当前经验 = tonumber(当前宝宝.当前经验 or 0) or 0
		if 最大经验 > 0 then
			self.资源组[43]:置区域(0,0,min(floor(当前经验 / 最大经验 * 135),135),18)
		else
			self.资源组[43]:置区域(0,0,0,18)
		end
		zts:显示(self.x+57,self.y+208,当前宝宝.名称)
		if 当前宝宝.点化~=nil then
		zts:显示(self.x+57,self.y+234,"点化"..当前宝宝.等级)
		else
		zts:显示(self.x+57,self.y+234,当前宝宝.转生.."转"..当前宝宝.等级)
		end

		zts:显示(self.x+57,self.y+260,当前宝宝.忠诚度)
		zts:显示(self.x+57,self.y+285,当前宝宝.亲密度)
		zts:显示(self.x+57,self.y+311,当前宝宝.气血.."/"..当前宝宝.最大气血)
		zts:显示(self.x+57,self.y+336,当前宝宝.魔法.."/"..当前宝宝.最大魔法)
		zts:显示(self.x+57,self.y+360,当前宝宝.伤害)
		zts:显示(self.x+57,self.y+386,当前宝宝.速度)
		zts:显示(self.x+57,self.y+411,当前经验)
	 	zts:显示(self.x+302,self.y+284,当前宝宝.潜力)
	 	zts:显示(self.x+249,self.y+311,当前宝宝.根骨)
		zts:显示(self.x+249,self.y+336,当前宝宝.灵性)
	 	zts:显示(self.x+249,self.y+360,当前宝宝.力量)
	 	zts:显示(self.x+249,self.y+386,当前宝宝.敏捷)
	 end
	if self:检查点(x,y)  then
		if 引擎.鼠标弹起(右键) then
		    self:打开()
		end
	    if 引擎.鼠标按下(左键) then
	        self:初始移动(x,y)
	    end
	    if 引擎.鼠标按住(左键)  then
			self:开始移动(x,y)
	    end
	end
end






function 场景类_战斗召唤兽属性栏:检查点(x,y)
	local n = false
	self.鼠标=false
	if self.可视 and self.资源组[1]:是否选中(x,y)  then
		n  = true
		self.鼠标=true
	end
	return n
end

function 场景类_战斗召唤兽属性栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not 引擎.消息栏焦点 then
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

function 场景类_战斗召唤兽属性栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_战斗召唤兽属性栏
