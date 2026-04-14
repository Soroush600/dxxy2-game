--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-04 20:51:36
--======================================================================--
local 场景类_战斗召唤栏 = class()
local tp
local ani = 引擎.取大话战斗模型
local bw = require("gge_bounding_box")(0,0,125,19)
local zt,zts
function 场景类_战斗召唤栏:初始化(根)
	self.ID = 107
	self.x = 全局游戏宽度/2-213
	self.y = 30
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗召唤栏"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.开始=1
	self.可移动 = true
	local 按钮 = require("script/system_class/button")
	tp = 根
	zt=tp.字体表.普通字体
	zts=tp.字体表.普通字体_
	self.资源组 = {
		[1] = 根.资源:载入('dhdh.wdf',"网易WDF动画",0x00000338),
		[2] = 按钮(根.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3),--关闭
		[3]=按钮(根.资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3),--上返
		[4]=按钮(根.资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3),--下翻
		[5]= 按钮(根._dh自适应1.创建(12,4,60,26,1,3),0,0,3,true,true,"抗性"),
		[6]= 按钮(根._dh自适应1.创建(12,4,80,26,1,3),0,0,3,nil,nil," 召 唤"),
		[7] = 根._dh自适应1.创建(4,1,142,19,1,3,nil,18),
		[8] = 根._dh自适应1.创建(5,1,142,19,1,3,nil,18),
		[9] = 根._dh自适应1.创建(13,4,18,17,1,3)
	}
	self.资源组[5]:置偏移(3,-3)
	self.资源组[6]:置偏移(3,-3)
	self.窗口时间 = 0
	self.选中召唤兽 = 0
	self.人物 = ""

end

function 场景类_战斗召唤栏:打开(人物,数量)
	self.召唤数量=数量
	if self.可视 then
		self.开始=1
		self.选中召唤兽 = 0
		self.可视 = false
		战斗类.战斗指令.召唤开关=false
	else
		self.开始=1
		self.选中召唤兽 = 0
		self.人物 = 人物
		--self:创建按钮组()
		self.可视 = true
		tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	  	战斗类.战斗指令.召唤开关=true
	  	-- if #self.人物.宝宝列表>0 then
	  	-- self.选中召唤兽 = 1
	  	-- self:置形象()
	  	-- end

	end
end
function 场景类_战斗召唤栏:创建按钮组()
	-- local 资源 = tp.资源
	-- local 按钮 = tp._按钮
	-- local 自适应 = tp._dh自适应
	-- self.按钮组={}
	-- for i=1,#self.人物.宝宝列表 do
	-- self.按钮组[i]={}
	-- self.按钮组[i].排序按钮=按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true,i)
	-- self.按钮组[i].排序按钮:置偏移(-6,-1)
	-- self.按钮组[i].名称按钮=按钮类.创建("image/001/0015.png",3,self.人物.宝宝列表[i].名称,3,nil,"大话1",17,nil,80)
	-- self.按钮组[i].名称按钮:置文字字体(tp.字体表.大话字体4)
	-- end
end
function 场景类_战斗召唤栏:取饰品是否分体(模型)
	if 模型=="年" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" then--写整体的
	   return false
	end

	return true
end

function 场景类_战斗召唤栏:取是否有饰品模型(模型)
	if 模型=="年" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" or 模型=="北冥龙君" or 模型=="哥俩好" or 模型=="吉祥果" or 模型=="泥石怪" or 模型=="天龙女" or 模型=="冰雪魔" or 模型=="画皮娘子" or 模型=="剑精灵" or 模型=="拨浪鼓" or 模型=="海螺姑娘" or 模型=="冲冲虫" or 模型=="猴精" or 模型=="孔雀明王" or 模型=="俏魁娘" or 模型=="符咒女娲" or 模型=="蝴蝶仙子" or 模型=="龙马" or 模型=="赭炎" or 模型=="猪怪" or 模型=="金不换" or 模型=="孟极" or 模型=="狮虎兽"  or 模型=="冥灵妃子" or 模型=="黄金兽" or 模型=="水晶蚌" or 模型=="冥雷" or 模型=="凤凰" or 模型=="西域响马" then--写有饰品模型的
	   return true
	end

	return false
end
function 场景类_战斗召唤栏:置形象()
	self.动画=nil
	self.饰品=nil
	local n = ani(self.人物.宝宝列表[self.选中召唤兽].模型)
	if self.人物.宝宝列表[self.选中召唤兽].化形~=nil then
	    n = ani(self.人物.宝宝列表[self.选中召唤兽].化形)
	end
	if self.人物.宝宝列表[self.选中召唤兽].饰品~=nil then
		if self:取是否有饰品模型(self.人物.宝宝列表[self.选中召唤兽].模型) then
			if self:取饰品是否分体(self.人物.宝宝列表[self.选中召唤兽].模型) then
				local m = ani("配饰"..self.人物.宝宝列表[self.选中召唤兽].模型)
				self.饰品 = tp.资源:载入(m[8],"网易WDF动画",m[1])
				self.饰品:置方向(0)
			else
				n = ani("配饰"..self.人物.宝宝列表[self.选中召唤兽].模型)
			end
		end
	end
	self.动画 = tp.资源:载入(n[8],"网易WDF动画",n[1])
	self.动画:置方向(0)
 		if self.人物.宝宝列表[self.选中召唤兽].染色方案~=nil then
 			if self.人物.宝宝列表[self.选中召唤兽].化形~=nil and self.人物.宝宝列表[self.选中召唤兽].饰品==nil then
 			elseif self.人物.宝宝列表[self.选中召唤兽].饰品~=nil then
 				if self.人物.宝宝列表[self.选中召唤兽].模型=="孟极" then
 				else
		 			self.动画:置染色(self.人物.宝宝列表[self.选中召唤兽].染色方案,self.人物.宝宝列表[self.选中召唤兽].染色组[1],self.人物.宝宝列表[self.选中召唤兽].染色组[2],self.人物.宝宝列表[self.选中召唤兽].染色组[3])
		 			if self.饰品~=nil then
		 		    	self.饰品:置染色(self.人物.宝宝列表[self.选中召唤兽].染色方案,self.人物.宝宝列表[self.选中召唤兽].染色组[1],self.人物.宝宝列表[self.选中召唤兽].染色组[2],self.人物.宝宝列表[self.选中召唤兽].染色组[3])
		 			end
 				end
 			else
	 		    self.动画:置染色(self.人物.宝宝列表[self.选中召唤兽].染色方案,self.人物.宝宝列表[self.选中召唤兽].染色组[1],self.人物.宝宝列表[self.选中召唤兽].染色组[2],self.人物.宝宝列表[self.选中召唤兽].染色组[3])
	 			if self.饰品~=nil then
	 		    	self.饰品:置染色(self.人物.宝宝列表[self.选中召唤兽].染色方案,self.人物.宝宝列表[self.选中召唤兽].染色组[1],self.人物.宝宝列表[self.选中召唤兽].染色组[2],self.人物.宝宝列表[self.选中召唤兽].染色组[3])
	 			end
 			end
 		end






	self.技能={}
	self.内丹={}
	for i=1,#self.人物.宝宝列表[self.选中召唤兽].技能 do
		local jn = 引擎.取大话技能(self.人物.宝宝列表[self.选中召唤兽].技能[i])
		self.技能[i]=tp.资源:载入(jn[6],"网易WDF动画",jn[3])
	end
	for i=1,#self.人物.宝宝列表[self.选中召唤兽].内丹 do
		self.内丹[i]=tp.资源:载入("dhdh.wdf","网易WDF动画",0x00000320)
	end
end
function 场景类_战斗召唤栏:更新(dt,mx,my)
	self:检查点(mx,my)
	if self.可视 then
		self.焦点 = false
		if self.鼠标 then
			if self.资源组[2]:事件判断()  then
				self:打开()
			end
			if self.资源组[6]:事件判断() then
				if self:取是否召唤(self.选中召唤兽) then
                 	tp.提示:写入("#Y/该召唤兽已经参加过战斗了")
                 	return
                elseif self.选中召唤兽 == 0 then

                 	return
                else
                 	战斗类.战斗指令:设置召唤(self.选中召唤兽)
                 	self:打开()
                 	return
				 end
			elseif self.资源组[3]:事件判断() then
				if self.开始>1 then
				    self.开始=self.开始-1
				end
			elseif self.资源组[4]:事件判断() then
				if self.开始+8<#self.人物.宝宝列表 then
				    self.开始=self.开始+1
				end

			end
			if 引擎.鼠标弹起(1) and not tp.禁止关闭 then
				self:打开()
			end
			if tp.按钮焦点 then
				self.焦点 = true
			end
		end
	end
end

function 场景类_战斗召唤栏:显示(dt,mx,my)
	if self.可视 then
		self.资源组[1]:显示(self.x,self.y)
		self.资源组[2]:更新1(mx,my)
		self.资源组[2]:显示(self.x+401,self.y-1)
		self.资源组[3]:更新1(mx,my)
		self.资源组[3]:显示(self.x+170,self.y+93)
		self.资源组[4]:更新1(mx,my)
		self.资源组[4]:显示(self.x+170,self.y+263)
		self.资源组[5]:更新1(mx,my)
		self.资源组[5]:显示(self.x+73,self.y+286,nil,3)
		self.资源组[6]:更新1(mx,my)
		self.资源组[6]:显示(self.x+168,self.y+441,nil,3)
		local o = self.开始-1
		for i=1,9 do
			o=o+1
			if self.人物.宝宝列表[o]~=nil then
				if self:取是否召唤(o)==false then
				    zt:置颜色(白色)
				else
					if o==self.召唤数量[#self.召唤数量] then
						zt:置颜色(0xFFBBA54B)
					else
						zt:置颜色(红色)
					end

				end
			bw:置坐标(self.x+52-27,self.y+77+i*20)
			if self.选中召唤兽 == o then
			    self.资源组[8]:显示(self.x+52-27,self.y+75+i*20)
			end
			if bw:检查点(mx,my) then
				self.资源组[7]:显示(self.x+52-27,self.y+75+i*20)
			    if 引擎.鼠标弹起(左键) then
					self.选中召唤兽 = o
					self:置形象()
			    end
			end
			self.资源组[9]:显示(self.x+32,self.y+76+i*20)
			zts:置颜色(0xFFBBA54B)
			if o<10 then
				zts:显示(self.x+37,self.y+78+i*20,o)
			else
			    zts:显示(self.x+34,self.y+78+i*20,o)
			end
			zts:置颜色(白色)
			zt:显示(self.x+52,self.y+77+i*20,self.人物.宝宝列表[o].名称)
			end
		end
		if self.动画~=nil then
		   self.动画:更新(dt)
		   self.动画:显示(self.x+288,self.y+254)
			if self.饰品~=nil then
			self.饰品:更新(dt)
			self.饰品:显示(self.x+288,self.y+254)
			end
		end
		if self.选中召唤兽 ~= 0 then
			tp.字体表.普通字体:置颜色(白色)--264
			tp.字体表.普通字体:显示(self.x+70,self.y+324,self.人物.宝宝列表[self.选中召唤兽].名称)--70-324 348
			if self.人物.宝宝列表[self.选中召唤兽].点化~=nil then
			tp.字体表.普通字体:显示(self.x+70,self.y+348,"点化"..self.人物.宝宝列表[self.选中召唤兽].等级.."级")
			else
			tp.字体表.普通字体:显示(self.x+70,self.y+348,self.人物.宝宝列表[self.选中召唤兽].转生.."转"..self.人物.宝宝列表[self.选中召唤兽].等级.."级")
			end
			tp.字体表.普通字体:显示(self.x+70,self.y+372,self.人物.宝宝列表[self.选中召唤兽].忠诚度)
			tp.字体表.普通字体:显示(self.x+70,self.y+396,self.人物.宝宝列表[self.选中召唤兽].亲密度)
			tp.字体表.普通字体:显示(self.x+264,self.y+324,self.人物.宝宝列表[self.选中召唤兽].气血.."/"..self.人物.宝宝列表[self.选中召唤兽].最大气血)
			tp.字体表.普通字体:显示(self.x+264,self.y+348,self.人物.宝宝列表[self.选中召唤兽].魔法.."/"..self.人物.宝宝列表[self.选中召唤兽].最大魔法)
			tp.字体表.普通字体:显示(self.x+264,self.y+372,self.人物.宝宝列表[self.选中召唤兽].伤害)
			tp.字体表.普通字体:显示(self.x+264,self.y+396,self.人物.宝宝列表[self.选中召唤兽].速度)
			for i=1,#self.技能 do
				self.技能[i]:显示(self.x+380,self.y+50+i*28)
			end
			for i=1,#self.内丹 do
				self.内丹[i]:显示(self.x+195,self.y+115+i*20)
			end
		end
	end
end
function 场景类_战斗召唤栏:取是否召唤(id)
 	for n=1,#self.召唤数量 do
     	if self.召唤数量[n]==id then
           return true
     	end
 	end
 	return false
end

function 场景类_战斗召唤栏:检查点(x,y)
	local n = false
	self.鼠标=false
	if self.可视 and self.资源组[1]:是否选中(x,y)  then
		n  = true
		self.鼠标=true
	end
	return n
end

function 场景类_战斗召唤栏:初始移动(x,y)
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

function 场景类_战斗召唤栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_战斗召唤栏
