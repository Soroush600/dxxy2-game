-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 召唤兽物品栏 = class()
local insert = table.insert
local ani = 引擎.取大话战斗模型
local mousea = 引擎.鼠标弹起
local tp
function 召唤兽物品栏:初始化(根)
	self.ID = 23
	self.x = 375
	self.y = 42
	self.xx = 0
	self.yy = 0
	self.注释 = "召唤兽物品栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.开始=1
	self.道具栏状态=1
	self.选中=0

	tp = 根
end

function 召唤兽物品栏:打开(选中)
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.开始=1
		self.道具栏状态=1
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self.选中=选中
		self:加载数据()
		self.开始=1
		self.道具栏状态=1


		-- for q=1,96 do
		-- 	self.物品[q]:置物品(tp.道具列表[q])
		-- end
		self:刷新道具资源()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 召唤兽物品栏:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000306),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"观看"),
	[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"洗练"),
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩
	[6] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[7] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[8] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[9] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
	[12] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),



	}
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,120 do
	self.物品[i] = 格子.创建(0,0,i,"召唤兽行囊_物品")
	end
	self.格子 = {}
	for n=1,2 do
	self.格子[n] = 格子.创建(0,0,n,"道具行囊_物品")
	end
	self.资源组[3]:置偏移(3,-3)
	self.资源组[4]:置偏移(3,-3)
	for k=2,9 do
		if self.资源组[k] ~= nil then
			self.资源组[k]:绑定窗口_(self.ID)
		end
	end
	self.资源组[12]:绑定窗口_(self.ID)
	self:刷新选中(self.选中)
end
function 召唤兽物品栏:取饰品是否分体(模型)
	if 模型=="年" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="去疾" or 模型=="去疾大" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" then--写整体的
	   return false
	end

	return true
end

function 召唤兽物品栏:取是否有饰品模型(模型)
	if 模型=="年" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="去疾" or 模型=="去疾大" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" or 模型=="北冥龙君" or 模型=="哥俩好" or 模型=="吉祥果" or 模型=="泥石怪" or 模型=="天龙女" or 模型=="冰雪魔" or 模型=="画皮娘子" or 模型=="剑精灵" or 模型=="拨浪鼓" or 模型=="海螺姑娘" or 模型=="冲冲虫" or 模型=="猴精" or 模型=="孔雀明王" or 模型=="俏魁娘" or 模型=="符咒女娲" or 模型=="蝴蝶仙子" or 模型=="龙马" or 模型=="赭炎" or 模型=="猪怪" or 模型=="金不换" or 模型=="孟极" or 模型=="狮虎兽"  or 模型=="冥灵妃子" or 模型=="黄金兽" or 模型=="水晶蚌" or 模型=="冥雷" or 模型=="凤凰" or 模型=="西域响马" then--写有饰品模型的
	   return true
	end

	return false
end
function 召唤兽物品栏:刷新选中(选中)
	self.选中=选中
	self.资源组[10]=nil
	self.资源组[11]=nil
	if self.选中~=0 then
		local 当前宝宝 = tp.队伍[1] and tp.队伍[1].宝宝列表 and tp.队伍[1].宝宝列表[self.选中]
		if type(当前宝宝) ~= "table" then
			return
		end
	 local 模型 = type(当前宝宝.模型) == "string" and 当前宝宝.模型 or ""
	 local 化形 = type(当前宝宝.化形) == "string" and 当前宝宝.化形 or nil
	 local 染色组 = type(当前宝宝.染色组) == "table" and 当前宝宝.染色组 or {0,0,0}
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
		local n = 安全取模型动画(模型 ~= "" and 模型 or 化形)
		local m = 安全取模型动画(模型 ~= "" and 模型 or 化形)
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
		 				self.资源组[11] = tp.资源:载入(m[8],"网易WDF动画",m[5])
		 				self.资源组[11]:置方向(0)
		 			end
	 		    else
	 		    	n = 安全取模型动画("配饰"..模型) or n
	 		   	end
	 		end
 		end
		if type(n) == "table" then
			self.资源组[10] = tp.资源:载入(n[8],"网易WDF动画",n[5])
			if self.资源组[10] ~= nil then
				self.资源组[10]:置方向(0)
			end
		else
			return
		end



 		if 当前宝宝.染色方案~=nil then
 			if 化形~=nil and 当前宝宝.饰品==nil then
 			elseif 当前宝宝.饰品~=nil then
 				if 模型=="孟极" then
 				else
		 			self.资源组[10]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
		 			if self.资源组[11]~=nil then
		 		    	self.资源组[11]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
		 			end
 				end
 			else
	 		    self.资源组[10]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
	 			if self.资源组[11]~=nil then
	 		    	self.资源组[11]:置染色(当前宝宝.染色方案,染色组[1] or 0,染色组[2] or 0,染色组[3] or 0)
	 			end
 			end
 		end
	end
end
function 召唤兽物品栏:刷新道具资源()
	for q=1,120 do
		self.物品[q]:置物品(tp.道具列表[q])
		if tp.道具列表[q]~=nil  and not self:取可用道具(tp.道具列表[q])then
		    self.物品[q]:置灰色()
		end
	end
end

function 召唤兽物品栏:取可用道具(item)
	if item~=nil then
		if item.总类==3 then
			return true
		elseif item.总类==1 and item.分类==4 then
		    return true
		end
	end
	return false
end

function 召唤兽物品栏:刷新指定道具资源(编号)
self.物品[编号]:置物品(tp.道具列表[编号])
end
function 召唤兽物品栏:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y,self.道具栏状态 ~=1)

	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+335,self.y-1)
	self.资源组[3]:显示(self.x+116,self.y+231,nil,3)--116-231 190
	self.资源组[4]:显示(self.x+190,self.y+231,nil,3)
	self.资源组[5]:显示(self.x+34,self.y+478)
	self.资源组[6]:显示(self.x+333,self.y+266,nil,nil,nil,self.道具栏状态 ==1,2)
	if tp.队伍[1].转生==1 then
	self.资源组[7]:更新(x,y,self.道具栏状态 ~=2)
	self.资源组[7]:显示(self.x+333,self.y+301,nil,nil,nil,self.道具栏状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
	self.资源组[7]:更新(x,y,self.道具栏状态 ~=2)
	self.资源组[8]:更新(x,y,self.道具栏状态 ~=3)
	self.资源组[7]:显示(self.x+333,self.y+301,nil,nil,nil,self.道具栏状态 ==2,2)
	self.资源组[8]:显示(self.x+333,self.y+336,nil,nil,nil,self.道具栏状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
	self.资源组[7]:更新(x,y,self.道具栏状态 ~=2)
	self.资源组[8]:更新(x,y,self.道具栏状态 ~=3)
	self.资源组[9]:更新(x,y,self.道具栏状态 ~=4)
	self.资源组[12]:更新(x,y,self.道具栏状态 ~=5)
	self.资源组[7]:显示(self.x+333,self.y+301,nil,nil,nil,self.道具栏状态 ==2,2)
	self.资源组[8]:显示(self.x+333,self.y+336,nil,nil,nil,self.道具栏状态 ==3,2)
	self.资源组[9]:显示(self.x+333,self.y+371,nil,nil,nil,self.道具栏状态 ==4,2)
	self.资源组[12]:显示(self.x+333,self.y+406,nil,nil,nil,self.道具栏状态 ==5,2)
	end



	if self.资源组[10]~=nil then
	    self.资源组[10]:更新(dt)
	    self.资源组[10]:显示(self.x+187,self.y+203)
		if self.资源组[11]~=nil then
		    self.资源组[11]:更新(dt)
		    self.资源组[11]:显示(self.x+187,self.y+203)
		end
	end





	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 30 + self.x+4,h * 51 + 215 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
				if mousea(1) then
					if self.选中==0 or tp.队伍[1].宝宝列表[self.选中]==nil then
						tp.提示:写入("#Y/请先选择一只召唤兽。")
					elseif self:取可用道具(self.物品[o].物品) then
					   发送数据(3713,{编号=o,选中召唤兽=self.选中,认证码=tp.队伍[1].宝宝列表[self.选中].认证码})
					else
						tp.提示:写入("#Y/该道具当前不能对召唤兽使用。")
					end
				end
			end
	 	end
	end

	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		if self.选中==0 or tp.队伍[1].宝宝列表[self.选中]==nil then
			tp.提示:写入("#Y/请先选择一只召唤兽。")
		elseif tp.窗口.召唤兽查看栏~=nil then
			tp.窗口.召唤兽查看栏:打开(tp.队伍[1].宝宝列表[self.选中])
		else
			tp.提示:写入("#Y/当前召唤兽查看窗口未完成加载。")
		end
	elseif self.资源组[4]:事件判断() then
		if tp.窗口.作坊 ~= nil then
			tp.窗口.作坊.待单机跳转 = {状态=2,状态2子状态=17}
		end
		发送数据(3777.4)
	elseif self.资源组[6]:事件判断() then
	    self.道具栏状态=1
	    self.开始=1
	elseif self.资源组[7]:事件判断() then
	    self.道具栏状态=2
	    self.开始=25
	elseif self.资源组[8]:事件判断() then
	    self.道具栏状态=3
	    self.开始=49
	elseif self.资源组[9]:事件判断() then
	    self.道具栏状态=4
	    self.开始=73
	elseif self.资源组[12]:事件判断() then
	    self.道具栏状态=5
	    self.开始=97

	end














	--self.资源组[2]:显示(self.x+361,self.y-1)
	--print(self.x,self.y)

end

function 召唤兽物品栏:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 召唤兽物品栏:初始移动(x,y)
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

function 召唤兽物品栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 召唤兽物品栏
