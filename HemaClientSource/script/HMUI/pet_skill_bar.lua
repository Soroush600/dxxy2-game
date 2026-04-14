-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-04 21:46:55
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-03-04 17:31:18
local 宝宝技能栏 = class()
local insert = table.insert
local tp
local zts
local function 取首个召唤兽编号(宝宝列表)
	if type(宝宝列表) ~= "table" then
		return 0
	end
	for i = 1, #宝宝列表 do
		if type(宝宝列表[i]) == "table" then
			return i
		end
	end
	for k, v in pairs(宝宝列表) do
		if type(k) == "number" and k > 0 and type(v) == "table" then
			return k
		end
	end
	return 0
end

local function 取有效召唤兽编号(宝宝列表, 编号)
	local 目标编号 = tonumber(编号 or 0) or 0
	if 目标编号 > 0 and type(宝宝列表) == "table" and type(宝宝列表[目标编号]) == "table" then
		return 目标编号
	end
	return 取首个召唤兽编号(宝宝列表)
end
function 宝宝技能栏:初始化(根)
	self.ID = 9
	self.x = 240
	self.y = 55
	self.xx = 0
	self.yy = 0
	self.注释 = "宝宝技能栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.选中技能=0
	self.选中天生技能=0
	self.可移动 = true
	self.选中 = 0
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体
	self.说明本文=根._丰富文本(190,270)
	self.说明本文:置行距(2)
	self.说明本文:置行度(2)
end

function 宝宝技能栏:打开(编号)
	local 宝宝列表 = tp and tp.队伍 and tp.队伍[1] and tp.队伍[1].宝宝列表 or nil
	local 指定编号 = tonumber(编号 or 0) or 0
	local 目标编号 = 取有效召唤兽编号(宝宝列表, 编号)
	if self.可视 then
		if 目标编号 > 0 and 宝宝列表 ~= nil and (指定编号 > 0 or self.选中 ~= 目标编号) then
			self.选中 = 目标编号
			self:刷新技能(self.选中)
			tp.运行时间 = tp.运行时间 + 1
			self.窗口时间 = tp.运行时间
			return
		end
		self.选中 = 0
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.选中 = 目标编号
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 宝宝技能栏:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=  资源:载入("image/000/8.png","图片"),
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000154),0,0,1,true,true),--格子背景
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0xEE52DE10),0,0,3,true,true),--骰子
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[9] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"支援列表"),
	[10] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"删除技能"),
	[11]=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000146),
	[12] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[13] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[14] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[15] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[16] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[17] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[18] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[19] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[20] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[21] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[22] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[23] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[24] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[25] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[26] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[27] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[28] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[29] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[30] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[31] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	}
	self.资源组[9]:置偏移(0,-1)
	self.资源组[10]:置偏移(0,-1)
	self.资源组[9]:绑定窗口_(self.ID)
	self.资源组[10]:绑定窗口_(self.ID)
	for i=2,6 do
		self.资源组[i]:绑定窗口_(self.ID)
	end
	self.坐标组={[1]={x=134,y=157},[2]={x=64,y=195},[3]={x=38,y=264},[4]={x=64,y=334},[5]={x=134,y=374},[6]={x=204,y=335},[7]={x=229,y=264},[8]={x=203,y=195},[9]={x=134,y=264}}
	self.格子总数=tp.队伍[1].宝宝列表[self.选中].技能格子
	self.已开格子=tp.队伍[1].宝宝列表[self.选中].已开格子
	self.格子=8
	if tp.队伍[1].宝宝列表[self.选中].类型>=5 then
	   self.格子=9
	end
	local 宝宝 = tp.队伍[1] and tp.队伍[1].宝宝列表 and tp.队伍[1].宝宝列表[self.选中]
	local 天生技能 = type(宝宝 and 宝宝.天生技能) == "table" and 宝宝.天生技能 or {}
	self.技能数=type(宝宝 and 宝宝.技能) == "table" and #宝宝.技能 or 0
	self.临时技能={}
	self.天生技能={}
	self.选中技能=0
	self.选中天生技能=0
	for n=1,self.技能数 do
		local 技能 = 宝宝 and 宝宝.技能 and 宝宝.技能[n] or nil
		local jn = 引擎.取大话技能(技能 and 技能.名称 or "")
		self.临时技能[n]={}
		self.临时技能[n].信息=技能 or {}
		self.临时技能[n].信息.介绍=jn[1]
		self.临时技能[n].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
	end
	if 宝宝 ~= nil and 宝宝.神兽技能~=nil then
		local jn = 引擎.取大话技能(宝宝.神兽技能)
		self.临时技能[9]={}
		self.临时技能[9].信息={}
		self.临时技能[9].信息.名称=宝宝.神兽技能
		self.临时技能[9].信息.介绍=jn[1]
		self.临时技能[9].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
	end
	for i=1,#天生技能 do
		local jn = 引擎.取大话技能(天生技能[i])
		self.天生技能[i]={}
		self.天生技能[i].信息={}
		self.天生技能[i].信息.名称=天生技能[i]
		self.天生技能[i].信息.介绍=jn[1]
		self.天生技能[i].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
	end
end
function 宝宝技能栏:刷新技能(编号)
	local 宝宝 = tp.队伍[1] and tp.队伍[1].宝宝列表 and tp.队伍[1].宝宝列表[self.选中]
	local 天生技能 = type(宝宝 and 宝宝.天生技能) == "table" and 宝宝.天生技能 or {}
	self.选中=编号
	self.选中技能=0
	self.选中天生技能=0
	self.说明本文:清空()
	if self.选中~=0 then
		宝宝 = tp.队伍[1] and tp.队伍[1].宝宝列表 and tp.队伍[1].宝宝列表[self.选中]
		天生技能 = type(宝宝 and 宝宝.天生技能) == "table" and 宝宝.天生技能 or {}
		self.格子总数=宝宝 and 宝宝.技能格子 or 0
		self.已开格子=宝宝 and 宝宝.已开格子 or 0
		self.格子=8
		if 宝宝 ~= nil and 宝宝.类型>=5 then
		   self.格子=9
		end
		self.技能数=type(宝宝 and 宝宝.技能) == "table" and #宝宝.技能 or 0
		self.临时技能={}
		self.天生技能={}
		for n=1,self.技能数 do
			local 技能 = 宝宝 and 宝宝.技能 and 宝宝.技能[n] or nil
			local jn = 引擎.取大话技能(技能 and 技能.名称 or "")
			self.临时技能[n]={}
			self.临时技能[n].信息=技能 or {}
			self.临时技能[n].信息.介绍=jn[1]
			self.临时技能[n].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
		end
		if 宝宝 ~= nil and 宝宝.神兽技能~=nil then
			local jn = 引擎.取大话技能(宝宝.神兽技能)
			self.临时技能[9]={}
			self.临时技能[9].信息={}
			self.临时技能[9].信息.名称=宝宝.神兽技能
			self.临时技能[9].信息.介绍=jn[1]
			self.临时技能[9].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
		end
		--table.print(tp.队伍[1].宝宝列表[self.选中].天生技能)
		for i=1,#天生技能 do
			local jn = 引擎.取大话技能(天生技能[i])
			self.天生技能[i]={}
			self.天生技能[i].信息={}
			self.天生技能[i].信息.名称=天生技能[i]
			self.天生技能[i].信息.介绍=jn[1]
			self.天生技能[i].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
		end
	else
		self:打开()
	end
end
function 宝宝技能栏:显示(dt,x,y)
	self.焦点 = false
	local 宝宝 = tp.队伍[1] and tp.队伍[1].宝宝列表 and tp.队伍[1].宝宝列表[self.选中]
	local 天生技能 = type(宝宝 and 宝宝.天生技能) == "table" and 宝宝.天生技能 or {}
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[2]:显示(self.x+523,self.y-1)
	self.资源组[31]:显示(self.x+134,self.y+264)
	for i=1,self.格子 do
		if i<=self.已开格子 then
		self.资源组[3]:显示(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)--背景

		elseif i<=self.格子总数 then--封
		self.资源组[i+11]:更新(x,y)
		self.资源组[i+11]:显示(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)
			if self.资源组[i+11]:是否选中(x,y) then
			   tp.提示:自定义(x+8,y+40,"#Y/技能格（封印)\n#Y/解封技能格方式:\n#Y/1.明雷战斗可随机开启;\n#Y/2.地宫积分开启;")
			end
		else--

			if tp.队伍[1].宝宝列表[self.选中].类型>=5 then
			    self.资源组[i+21]:更新(x,y)
			    self.资源组[i+21]:显示(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)
				if self.资源组[i+21]:是否选中(x,y) then
					tp.提示:自定义(x+8,y+40,"#R/技能格(未获得)\n#Y/获得技能格方式:\n#Y/1、召唤兽点化后,每次升级有几率获得(封印状态);\n#Y/2、召唤兽点化后,使用提炼过的聚魄丹时有几率获得;\n#Y/3、台唤兽启灵时,有儿举获得（封印状态);\n#Y/4、在木息（蓬莱·瀛洲,52,42)处使用积分和金钱兑换有几率获得（封印状态);")
				end

			end
		end
	end
	for n=1,9 do
		if self.临时技能[n]~=nil then
			self.临时技能[n].图标:显示(self.x+self.坐标组[n].x,self.y+self.坐标组[n].y)
			if self.临时技能[n].图标:是否选中(x,y) and self.鼠标 then
				if self.临时技能[n].信息.名称=="？？？" then
					if tp.队伍[1].宝宝列表[self.选中].问号修炼[n]~=nil then
					    tp.提示:自定义(x+8,y+40,"#Y/"..tp.队伍[1].宝宝列表[self.选中].问号修炼[n].经验.."#Y//999")
					end
				end
				self.焦点 = true
				if 引擎.鼠标弹起(左键) then
				self.选中技能=n
				self.选中天生技能=0
				self.说明本文:清空()
				if self.临时技能[n].信息.介绍~=nil then
					self.说明本文:添加文本("#Y/"..self.临时技能[n].信息.名称.."\n"..self.临时技能[n].信息.介绍)
				end

				end
			end
		end
	end

	for n=1,#天生技能 do
		--self.天生技能[n].图标:置拉伸(self.x+(270-(#天生技能*50/2)-(#天生技能-1)*5)+60*n-60,self.y+62,self.x+(270-(#天生技能*50/2)-(#天生技能-1)*5)+60*n-60+50,self.y+62+50)
		self.天生技能[n].图标:显示(self.x+(270-(#天生技能*50/2)-(#天生技能-1)*5)+60*n-60,self.y+62)
		if self.天生技能[n].图标:是否选中(x,y) and self.鼠标 then
			self.焦点 = true
			if 引擎.鼠标弹起(左键) then
			self.选中天生技能=n
			self.选中技能=0
			self.说明本文:清空()
			self.说明本文:添加文本("#Y/"..self.天生技能[n].信息.名称.."\n"..self.天生技能[n].信息.介绍)
			end
		end
	end
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[9]:显示(self.x+42,self.y+410,nil,4)
	self.资源组[10]:显示(self.x+203,self.y+409,nil,4)

	if self.选中技能~=0 then
	self.资源组[11]:显示(self.x+self.坐标组[self.选中技能].x,self.y+self.坐标组[self.选中技能].y)
	elseif self.选中天生技能~=0 then
	self.资源组[11]:显示(self.x+(270-(#天生技能*50/2)-(#天生技能-1)*5)+60*self.选中天生技能-60,self.y+62)
	end
	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[9]:事件判断() then
	    if self.选中==0 then
	    	tp.提示:写入("#Y/请先选择一只召唤兽。")
	    else
	    	tp.窗口.支援列表:打开()
	    end
	elseif self.资源组[10]:事件判断() then
	    if self.选中技能~=0 then
			local 事件 = function()
				发送数据(5006,{召唤兽=self.选中,技能=self.选中技能})
				return
			end
			local 消耗表 = {15,150,1500}
			local 技能等级 = self:取技能等级(self.临时技能[self.选中技能].信息.名称)
			local 银子消耗 = 消耗表[技能等级]
			tp.窗口.文本栏:载入("是否需要当即遗忘#G/"..tp.队伍[1].宝宝列表[self.选中].名称.."#W/所领悟的#R/"..self.临时技能[self.选中技能].信息.名称.."#W/吗？#R(需消耗"..银子消耗.."万银两)",nil,true,事件)
	    else
	    	tp.提示:写入("#Y/请先选择要遗忘的技能。")
	    end
	end
	self.说明本文:显示(self.x+301,self.y+163)
end
function 宝宝技能栏:取技能等级(技能)
	local 技能等级 = 1
	if 技能=="？？？" or 技能=="炊金镶玉"or 技能=="枯木逢春"or 技能=="高级"or 技能=="枯木逢春"or 技能=="高级源泉万斛"or 技能=="高级帐饮东都"or 技能=="高级神工鬼力"or 技能=="高级倍道兼行"or 技能=="西天净土"or 技能=="如人饮水"or 技能=="烽火燎原"or 技能=="万籁俱寂"or 技能=="高级慈乌反哺"or 技能=="高级反哺之私"or 技能=="视死如归"or 技能=="妙手回春"or 技能=="春意盎然"or 技能=="扶伤"or 技能=="天地同寿"or 技能=="朗月清风"or 技能=="金铭诀"or 技能=="厚土诀"or 技能=="木灵诀"or 技能=="沧海诀"or 技能=="烈火诀"or 技能=="遗患"or 技能=="悬刃"or 技能=="取之有道"or 技能=="高级清明术"or 技能=="高级脱困术"or 技能=="高级强心术"or 技能=="高级慈乌反哺"or 技能=="高级反哺之私"or 技能=="讨命"or 技能=="回源"or 技能=="报复"or 技能=="进退自如"or 技能=="审时度势"or 技能=="吉人天相"or 技能=="牵制"or 技能=="恨仙"or 技能=="怒仙"  then
		技能等级=2
	elseif 技能=="夺魂索命"or 技能=="绝境逢生"or 技能=="子虚乌有"or 技能=="春回大地"or 技能=="化无"or 技能=="将死"or 技能=="当头棒喝"or 技能=="明察秋毫"or 技能=="双管齐下"or 技能=="作鸟兽散"  then
	    技能等级=3
	end

	return 技能等级
end
function 宝宝技能栏:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 宝宝技能栏:初始移动(x,y)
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

function 宝宝技能栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 宝宝技能栏

