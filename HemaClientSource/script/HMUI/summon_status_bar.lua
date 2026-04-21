
--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_召唤兽属性栏 = class()
local tx = 引擎.取大话头像
local qmx = 引擎.取大话模型
local ani = 引擎.取大话战斗模型
local format = string.format
local floor = math.floor
local min = math.min
local max = math.max
local tp,zts,zts1,zts2,zts3,zts4,zts5
local ceil = math.ceil
local tostring = tostring
local mousea = 引擎.鼠标按住
local mouseb = 引擎.鼠标弹起
local insert = table.insert
local remove = table.remove
local keyaz = 引擎.按键按住
local bw = require("gge_bounding_box")(0,0,142,19)
local bw2 = require("gge_bounding_box")(0,0,10,19)
local box = 引擎.画矩形

local function 写入召唤兽探针(文本)
	local 文件 = io.open("./summon_window_probe.txt", "a")
	if 文件 ~= nil then
		文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
		文件:close()
	end
end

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

local function getModelResourceKey(modelData)
	if type(modelData) ~= "table" then
		return nil, nil
	end
	-- 取大话战斗模型: [8]=wdf, [5]=待机
	if type(modelData[8]) == "string" and type(modelData[5]) == "number" then
		return modelData[8], modelData[5]
	end
	-- 取大话模型: [5]=wdf, [1]=站立/默认动画
	if type(modelData[5]) == "string" and type(modelData[1]) == "number" then
		return modelData[5], modelData[1]
	end
	return nil, nil
end

local function 安全置染色(资源对象, 染色方案, 染色组, 来源)
	if 资源对象 == nil or 染色方案 == nil then
		return false
	end
	if rawget(_G, "__gge") == nil then
		写入召唤兽探针("置染色跳过 __gge为空 来源=" .. tostring(来源 or ""))
		return false
	end
	local ok, err = pcall(function()
		资源对象:置染色(染色方案, 染色组[1] or 0, 染色组[2] or 0, 染色组[3] or 0)
	end)
	if not ok then
		写入召唤兽探针("置染色失败 来源=" .. tostring(来源 or "") .. " 错误=" .. tostring(err))
		return false
	end
	return true
end

local 召唤兽弹窗布局 = {
	-- 手动微调：用于统一平移“控件与文字”，不改变底图框体位置。
	-- 向左: 正数表示整体左移；向下: 正数表示整体下移。
	手动微调 = {向左 = 0, 向下 = 0},
	关闭按钮 = {x = 345, y = 0},
	排列按钮 = {x = 162, y = 35},
	上翻按钮 = {x = 169, y = 53},
	下翻按钮 = {x = 169, y = 170},
	滑条 = {x = 171, y = 73, height = 98},
	还原按钮 = {x = 220, y = 254},
	待机按钮 = {x = 286, y = 254},
	改名按钮 = {x = 172, y = 208},
	放生按钮 = {x = 155, y = 233},
	驯养按钮 = {x = 155, y = 259},
	物品按钮 = {x = 37, y = 461},
	炼妖按钮 = {x = 115, y = 461},
	抗性按钮 = {x = 194, y = 461},
	技能按钮 = {x = 271, y = 461},
	列表起点 = {x = 25, y = 35},
	列表可视数量 = 7,
	名称输入 = {x = 60, y = 206},
	形象位置 = {x = 300, y = 230},
	经验条 = {x = 58, y = 413},
	内丹按钮 = {x = 219, y = 50, stepY = 20},
	属性 = {
		等级 = {x = 60, y = 231},
		忠诚度 = {x = 60, y = 257},
		亲密度 = {x = 60, y = 283},
		气血 = {x = 60, y = 308},
		魔法 = {x = 60, y = 333},
		伤害 = {x = 60, y = 357},
		速度 = {x = 60, y = 383},
		当前经验 = {x = 60, y = 408},
		剩余潜力 = {x = 304, y = 282},
		根骨 = {x = 252, y = 308},
		灵性 = {x = 252, y = 333},
		力量 = {x = 252, y = 357},
		敏捷 = {x = 252, y = 383},
	},
	潜力按钮 = {
		减x = 323, 加x = 335,
		根骨y = 312, 灵性y = 337, 力量y = 361, 敏捷y = 387,
		确认 = {x = 290, y = 415},
		推荐 = {x = 220, y = 415},
	}
}

function 场景类_召唤兽属性栏:初始化(根)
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
	self.结束=召唤兽弹窗布局.列表可视数量
	self.染色组=0
	self.染色方案=0
	self.宝宝总数=0
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('召唤兽总控件')
	总控件:置可视(true,true)
	self.名称输入框 = 总控件:创建输入("名称输入",0,0,100,14)
	self.名称输入框:置可视(false,false)
	self.名称输入框:置限制字数(16)
	self.名称输入框:置光标颜色(-16777216)
	self.名称输入框:置文字颜色(4294967295)
	self.临时潜力= {根骨=0,灵性=0,力量=0,敏捷=0}
	self.潜力=0
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.大话字体
	zts3 = tp.字体表.大话字体2
	--zts1 = tp.字体表.普通字体__
	zts2 = tp.字体表.描边字体
	zts4 = tp.字体表.大话字体8
	zts5 = tp.字体表.普通字体_
	self.名称输入框:置文字2()
	self.选中 = 0
end

function 场景类_召唤兽属性栏:打开(编号)
	local 宝宝列表 = tp and tp.队伍 and tp.队伍[1] and tp.队伍[1].宝宝列表 or nil
	local 指定编号 = tonumber(编号 or 0) or 0
	local 目标编号 = 取有效召唤兽编号(宝宝列表, 编号)
	写入召唤兽探针("打开 start 可视=" .. tostring(self.可视) .. " 指定编号=" .. tostring(指定编号) .. " 目标编号=" .. tostring(目标编号) .. " 宝宝数=" .. tostring(type(宝宝列表) == "table" and #宝宝列表 or -1))
	if self.可视 and type(self.资源组) ~= "table" then
		self.可视 = false
	end
	if self.可视 and type(self.资源组) == "table" then
		if type(tp.窗口_) == "table" then
			for i = #tp.窗口_, 1, -1 do
				if tp.窗口_[i] == self then
					remove(tp.窗口_, i)
					break
				end
			end
			insert(tp.窗口_, self)
		end
		if 指定编号 > 0 and 目标编号 > 0 and 宝宝列表 ~= nil then
			self.选中 = 目标编号
			self.名称输入框:置文本(宝宝列表[self.选中].名称)
			self.名称输入框:置可视(true,true)
			self:安全置形象("打开-reuse-指定编号")
			tp.运行时间 = tp.运行时间 + 1
			self.窗口时间 = tp.运行时间
			写入召唤兽探针("打开 reuse 指定编号路径完成 选中=" .. tostring(self.选中))
			return
		end
		if self.选中 > 0 and 宝宝列表 ~= nil and 宝宝列表[self.选中] ~= nil then
			self.名称输入框:置文本(宝宝列表[self.选中].名称)
			self.名称输入框:置可视(true,true)
			self:安全置形象("打开-reuse-当前选中")
		end
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
		写入召唤兽探针("打开 reuse 完成 选中=" .. tostring(self.选中))
		return
	else
		窗口音效(true)
		insert(tp.窗口_,self)
		写入召唤兽探针("打开 load 前")
		self:加载数据()
		写入召唤兽探针("打开 load 后")
		写入召唤兽探针("打开 宝宝总数前")
		self.宝宝总数 = #(宝宝列表 or {})
		写入召唤兽探针("打开 宝宝总数后=" .. tostring(self.宝宝总数))
		if self.宝宝总数 > 召唤兽弹窗布局.列表可视数量 then
			local 可视数量 = 召唤兽弹窗布局.列表可视数量
			local 滑条长度 = 98-ceil(98/self.宝宝总数*可视数量)
			if 滑条长度<39 then
			    滑条长度=39
			end
		    写入召唤兽探针("打开 滑条前 资源35=" .. tostring(self.资源组 and self.资源组[35]) .. " 置宽高=" .. tostring(self.资源组 and self.资源组[35] and self.资源组[35].置宽高) .. " 长度=" .. tostring(滑条长度))
		    -- 临时绕过滚动条拉伸，验证崩溃是否发生在原生置宽高调用。
		    写入召唤兽探针("打开 滑条已跳过")
		end
		写入召唤兽探针("打开 认证码前")
		self.认证码 = type(编号) == "table" and 编号.认证码 or nil
		写入召唤兽探针("打开 认证码后=" .. tostring(self.认证码))
		self.选中 = 目标编号
		写入召唤兽探针("打开 初始选中后=" .. tostring(self.选中))
		if self.认证码 ~= nil then
			for i=1,#(宝宝列表 or {}) do
				if 宝宝列表[i] ~= nil and 宝宝列表[i].认证码 == self.认证码 then
					self.选中 = i
					break
				end
			end
		end
		if self.选中 > 0 and 宝宝列表 ~= nil and 宝宝列表[self.选中] ~= nil then
			写入召唤兽探针("打开 名称输入前 选中=" .. tostring(self.选中))
			self.名称输入框:置文本(宝宝列表[self.选中].名称)
			写入召唤兽探针("打开 置文本后")
			self.名称输入框:置可视(true,true)
			写入召唤兽探针("打开 置可视后")
			写入召唤兽探针("打开 置形象前 选中=" .. tostring(self.选中))
			self:安全置形象("打开-首次")
			写入召唤兽探针("打开 置形象后 选中=" .. tostring(self.选中))
		else
			self.名称输入框:置文本("")
			self.名称输入框:置可视(false,false)
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
		写入召唤兽探针("打开 end 可视=" .. tostring(self.可视) .. " 选中=" .. tostring(self.选中))
	end
end

function 场景类_召唤兽属性栏:关闭()
	self.选中 = 0
	self.窗口时间 = 0
	self.名称输入框:置可视(false,false)
	self.名称输入框:置焦点(false)
	窗口音效(false)
	self.可视 = false
	self.开始=1
	self.资源组 = nil
	self.头像组 = nil
	self.临时潜力= {根骨=0,灵性=0,力量=0,敏捷=0}
end

function 场景类_召唤兽属性栏:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组 = {
		--[0] = 自适应.创建(1,1,332,18,1,3,nil,18),
		[1] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000119),
		[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[3]= 按钮(自适应.创建(12,4,60,25,1,3),0,0,3,true,true,"还原"),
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
		[40]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹4
		[41]=按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000320),0,0,3,true,true),--内丹5
		[39]=自适应.创建(13,4,18,17,1,3),
		[43] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000156),

	}
	for i=2,27 do
		self.资源组[i]:绑定窗口_(self.ID)
	end
	self.资源组[33]:绑定窗口_(self.ID)
	self.资源组[34]:绑定窗口_(self.ID)
	self.资源组[36]:绑定窗口_(self.ID)
	self.资源组[37]:绑定窗口_(self.ID)
	self.资源组[38]:绑定窗口_(self.ID)
	self.资源组[40]:绑定窗口_(self.ID)
	self.资源组[41]:绑定窗口_(self.ID)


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
function 场景类_召唤兽属性栏:刷新按钮()

end
function 场景类_召唤兽属性栏:取饰品是否分体(模型)
	if 模型=="年" or 模型=="莲生" or 模型=="去疾" or 模型=="去疾大" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" then--写整体的
	   return false
	end

	return true
end

function 场景类_召唤兽属性栏:取是否有饰品模型(模型)
	if 模型=="年" or 模型=="莲生" or 模型=="去疾" or 模型=="去疾大" or 模型=="浪淘沙" or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" or 模型=="北冥龙君" or 模型=="哥俩好" or 模型=="吉祥果" or 模型=="泥石怪" or 模型=="天龙女" or 模型=="冰雪魔" or 模型=="画皮娘子" or 模型=="剑精灵" or 模型=="拨浪鼓" or 模型=="海螺姑娘" or 模型=="冲冲虫" or 模型=="猴精" or 模型=="孔雀明王" or 模型=="俏魁娘" or 模型=="符咒女娲" or 模型=="蝴蝶仙子" or 模型=="龙马" or 模型=="赭炎" or 模型=="猪怪" or 模型=="金不换" or 模型=="孟极" or 模型=="狮虎兽"  or 模型=="冥灵妃子" or 模型=="黄金兽" or 模型=="水晶蚌" or 模型=="冥雷" or 模型=="凤凰" or 模型=="西域响马" then--写有饰品模型的
	   return true
	end

	return false
end


function 场景类_召唤兽属性栏:置形象()
	self.资源组[28] = nil
	self.资源组[29] = nil
	local 当前宝宝 = tp.队伍[1].宝宝列表[self.选中]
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
		-- 召唤兽面板优先沿用战斗模型映射，避免落到静态动作键
		local modelLookupChain = {ani, qmx}
		for i = 1, #modelLookupChain do
			local getter = modelLookupChain[i]
			if type(getter) == "function" then
				local ok, 结果 = pcall(getter, 名称)
				if ok and type(结果) == "table" then
					local wdfFile, actionKey = getModelResourceKey(结果)
					if wdfFile ~= nil and actionKey ~= nil then
						写入召唤兽探针("置形象 命中模型 名称=" .. tostring(名称) .. " 来源=" .. (getter == ani and "战斗模型" or "普通模型") .. " wdf=" .. tostring(wdfFile) .. " key=" .. tostring(actionKey))
						return {wdf = wdfFile, key = actionKey}
					end
				end
			end
		end
		return nil
	end
	if 模型 ~= "" or 化形 ~= nil then
		local n = 安全取模型动画(模型 ~= "" and 模型 or 化形)
		local m = 安全取模型动画(模型 ~= "" and 模型 or 化形)
		if n ~= nil then
			if 化形 ~= nil then
				n = 安全取模型动画(化形) or n
			end
			if 当前宝宝.饰品 ~= nil and self:取是否有饰品模型(模型) then
				if self:取饰品是否分体(模型) then
					m = 安全取模型动画("配饰" .. 模型) or m
			if type(m) == "table" then
				self.资源组[29] = tp.资源:载入(m.wdf,"网易WDF动画",m.key)
				if self.资源组[29] ~= nil then
					self.资源组[29]:置方向(0)
				end
			end
				else
					n = 安全取模型动画("配饰" .. 模型) or n
				end
			end
		if type(n) == "table" then
			self.资源组[28] = tp.资源:载入(n.wdf,"网易WDF动画",n.key)
				if self.资源组[28] ~= nil then
					self.资源组[28]:置方向(0)
				end
			end
			if self.资源组[28] ~= nil and 当前宝宝.染色方案 ~= nil then
				if not (化形 ~= nil and 当前宝宝.饰品 == nil) then
					if 当前宝宝.饰品 == nil or 模型 ~= "孟极" then
						安全置染色(self.资源组[28], 当前宝宝.染色方案, 染色组, "主模型")
						if self.资源组[29] ~= nil then
							安全置染色(self.资源组[29], 当前宝宝.染色方案, 染色组, "饰品模型")
						end
					end
				end
			end
		end
	end
	self.名称输入框:置文本(当前宝宝.名称 or "")
	self.名称输入框:置可视(true,true)
	self.潜力 = tonumber(当前宝宝.潜力 or 0) or 0
	if tp.窗口.宝宝技能栏 and tp.窗口.宝宝技能栏.可视 then
		tp.窗口.宝宝技能栏:刷新技能(self.选中)
	end
	if tp.窗口.宝宝抗性栏 and tp.窗口.宝宝抗性栏.可视 then
		tp.窗口.宝宝抗性栏:刷新选中(self.选中)
	end
	if tp.窗口.召唤兽物品栏 and tp.窗口.召唤兽物品栏.可视 then
		tp.窗口.召唤兽物品栏:刷新选中(self.选中)
	end
	if tp.窗口.内丹 and tp.窗口.内丹.可视 then
		tp.窗口.内丹:刷新内丹数据(self.选中)
	end
end

function 场景类_召唤兽属性栏:安全置形象(来源)
	local ok, err = pcall(function()
		self:置形象()
	end)
	if not ok then
		self.资源组[28] = nil
		self.资源组[29] = nil
		if self.名称输入框 ~= nil then
			self.名称输入框:置可视(true,true)
		end
		写入召唤兽探针("置形象异常 来源=" .. tostring(来源 or "") .. " 错误=" .. tostring(err))
	end
	return ok
end

function 场景类_召唤兽属性栏:显示(dt,x,y)
	local 布局 = 召唤兽弹窗布局
	local 手动左移 = tonumber(布局.手动微调 and 布局.手动微调.向左 or 0) or 0
	local 手动下移 = tonumber(布局.手动微调 and 布局.手动微调.向下 or 0) or 0
	local 原始x, 原始y = self.x, self.y
	self.调试显示计数 = (self.调试显示计数 or 0) + 1
	if self.调试显示计数 <= 6 then
		写入召唤兽探针("显示 start 次数=" .. tostring(self.调试显示计数) .. " 选中=" .. tostring(self.选中) .. " 宝宝总数=" .. tostring(self.宝宝总数))
	end
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[11]:更新(x,y)
	self.资源组[12]:更新(x,y)
	self.资源组[13]:更新(x,y)
	self.资源组[24]:更新(x,y)
	self.资源组[25]:更新(x,y)
	self.资源组[26]:更新(x,y)
	self.资源组[33]:更新(x,y)
	self.资源组[34]:更新(x,y)
	-- -- 显示
	self.资源组[1]:显示(self.x,self.y)
	-- 底图保持原位，后续控件/文字应用手动偏移。
	self.x = self.x - 手动左移
	self.y = self.y + 手动下移
	self.资源组[32]:显示(self.x+21,self.y+33)
	self.资源组[33]:显示(self.x + 布局.上翻按钮.x, self.y + 布局.上翻按钮.y)
	self.资源组[34]:显示(self.x + 布局.下翻按钮.x, self.y + 布局.下翻按钮.y)
	local fujia = 0
	local htcd = 0
	if self.宝宝总数 > 布局.列表可视数量 then
		htcd = ceil(98 - 98 / self.宝宝总数 * 布局.列表可视数量)
		if htcd<39 then
		    htcd=39
		end
	   fujia = (self.开始-1)*(98-htcd)/(self.宝宝总数 - 布局.列表可视数量)
	end
	local 召唤兽携带上限 = 0
	if type(tp.队伍[1].上限限制) == "table" then
		召唤兽携带上限 = tonumber(tp.队伍[1].上限限制.召唤兽携带 or 0) or 0
	end
	zts3:显示(self.x+53,self.y+32,"召唤兽("..self.宝宝总数.."/"..召唤兽携带上限..")")
	self.资源组[35]:显示(self.x + 布局.滑条.x, self.y + 布局.滑条.y + fujia)
	self.资源组[2]:显示(self.x + 布局.关闭按钮.x, self.y + 布局.关闭按钮.y)
	self.资源组[3]:显示(self.x + 布局.还原按钮.x, self.y + 布局.还原按钮.y, nil, 3)
	self.资源组[4]:显示(self.x + 布局.待机按钮.x, self.y + 布局.待机按钮.y, nil, 3)
	self.资源组[5]:显示(self.x + 布局.物品按钮.x, self.y + 布局.物品按钮.y, nil, 3)
	self.资源组[6]:显示(self.x + 布局.炼妖按钮.x, self.y + 布局.炼妖按钮.y, nil, 3)
	self.资源组[7]:显示(self.x + 布局.抗性按钮.x, self.y + 布局.抗性按钮.y, nil, 3)
	self.资源组[8]:显示(self.x + 布局.技能按钮.x, self.y + 布局.技能按钮.y, nil, 3)
	self.资源组[9]:显示(self.x + 布局.排列按钮.x, self.y + 布局.排列按钮.y, nil, 4)
	self.资源组[10]:显示(self.x+299,self.y+34,nil,4)
	self.资源组[11]:显示(self.x + 布局.改名按钮.x, self.y + 布局.改名按钮.y, nil, 4)
	self.资源组[12]:显示(self.x + 布局.放生按钮.x, self.y + 布局.放生按钮.y, nil, 4)
	self.资源组[13]:显示(self.x + 布局.驯养按钮.x, self.y + 布局.驯养按钮.y, nil, 4)
	self.资源组[24]:显示(self.x+233,self.y+34,nil,4)
	self.资源组[25]:显示(self.x+256,self.y+34,nil,4)
	self.资源组[26]:显示(self.x+277,self.y+34,nil,4)
	if self.调试显示计数 <= 6 then
		写入召唤兽探针("显示 基础资源完成 次数=" .. tostring(self.调试显示计数))
	end

	local o = self.开始-1
		local bb预览 = 0
	for i = 1, 布局.列表可视数量 do
		o=o+1
		if tp.队伍[1].宝宝列表[o]~=nil then
			bw:置坐标(self.x + 布局.列表起点.x, self.y + 布局.列表起点.y + i * 20)
			if self.选中==o then
			   self.资源组[31]:显示(self.x + 布局.列表起点.x, self.y + 布局.列表起点.y + i * 20)
			   zts4:置颜色(0xFFBBA54B)
			end
			if bw:检查点(x,y) then
			    self.资源组[30]:显示(self.x + 布局.列表起点.x, self.y + 布局.列表起点.y + i * 20)
				if keyaz(16) and mouseb(0)then


				self.展示 = 1
				tp.窗口.消息框.超链接=tp.队伍[1].宝宝列表[o]
				tp.窗口.消息框.输入:添加文本("［"..tp.队伍[1].宝宝列表[o].名称.."］")


					if tp.窗口.召唤兽提示栏 and tp.窗口.召唤兽提示栏.可视 then
						tp.窗口.召唤兽提示栏:刷新召唤兽信息(tp.队伍[1].宝宝列表[o])
					elseif tp.窗口.召唤兽提示栏 then
						tp.窗口.召唤兽提示栏:打开(tp.队伍[1].宝宝列表[o])
					end
				end
				if mouseb(0) then
				    self.选中=o
				    self.临时潜力= {根骨=0,灵性=0,力量=0,敏捷=0}
				    self:安全置形象("显示-列表点击")
				end
			end


--显示详测试
			self.资源组[39]:显示(self.x + 布局.列表起点.x + 5, self.y + 布局.列表起点.y + 1 + i * 20)
			zts5:置颜色(0xFFBBA54B)
			if o<10 then
			zts5:显示(self.x + 布局.列表起点.x + 10, self.y + 布局.列表起点.y + 3 + i * 20,o)--35-40
			else
		    zts5:显示(self.x + 布局.列表起点.x + 6, self.y + 布局.列表起点.y + 3 + i * 20,o)
			end
			zts5:置颜色(白色)
			if tp.队伍[1].宝宝列表[o].枯荣丹~=nil then
				zts4:显示(self.x + 布局.列表起点.x + 25, self.y + 布局.列表起点.y + i * 20,"(获)"..tp.队伍[1].宝宝列表[o].名称)
			else
				zts4:显示(self.x + 布局.列表起点.x + 25, self.y + 布局.列表起点.y + i * 20,tp.队伍[1].宝宝列表[o].名称)
			end
		    zts4:置颜色(0xFFBBA54B)
		end
	end
	if self.调试显示计数 <= 6 then
		写入召唤兽探针("显示 列表渲染完成 次数=" .. tostring(self.调试显示计数))
	end
	if self.资源组[33]:事件判断() then
		if self.开始>1 then
		   self.开始=self.开始-1
		end
	elseif self.资源组[34]:事件判断() then
		if self.开始 + 布局.列表可视数量 - 1 < self.宝宝总数 then
		   self.开始=self.开始+1
		end
	end
	if self.资源组[32]:是否选中(x,y) then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.开始>1 then
			   self.开始=self.开始-1
			end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.开始 + 布局.列表可视数量 - 1 < self.宝宝总数 then
			   self.开始=self.开始+1
			end
		end
	end




	local 当前宝宝 = tp.队伍[1].宝宝列表[self.选中]
	if self.选中 ~= 0 and type(当前宝宝) ~= "table" then
		self.选中 = 0
		当前宝宝 = nil
	end
	if self.调试显示计数 <= 6 then
		写入召唤兽探针("显示 当前宝宝检查后 选中=" .. tostring(self.选中) .. " 当前宝宝类型=" .. tostring(type(当前宝宝)))
	end
	if self.选中~=0  then
		if self.调试显示计数 <= 6 then
			写入召唤兽探针("显示 当前宝宝区域开始 次数=" .. tostring(self.调试显示计数))
		end
		self.名称输入框:置坐标(self.x + 布局.名称输入.x, self.y + 布局.名称输入.y)
		if self.调试显示计数 <= 6 then
			写入召唤兽探针("显示 控件更新前 次数=" .. tostring(self.调试显示计数))
		end
		self.控件类:更新(dt,x,y)
		self.控件类:显示(dt,x,y)
		if self.调试显示计数 <= 6 then
			写入召唤兽探针("显示 控件更新后 次数=" .. tostring(self.调试显示计数))
		end
		if self.名称输入框._已碰撞 then
			self.焦点 = true
		end
		if self.资源组[7]:事件判断() then
		    tp.窗口.宝宝抗性栏:打开(self.选中)
		elseif self.资源组[3]:事件判断() then
		       if tp.队伍[1].宝宝列表[self.选中]~=nil then
				if self:取是否有饰品模型(tp.队伍[1].宝宝列表[self.选中].模型) then
					发送数据(5014,{序列=tp.队伍[1].宝宝列表[self.选中].认证码})
				else
					tp.提示:写入("#Y/当前召唤兽暂时没有饰品。")
				end
			end
		elseif self.资源组[4]:事件判断() then
		   发送数据(5002,{序列=tp.队伍[1].宝宝列表[self.选中].认证码})
		elseif self.资源组[8]:事件判断() then
		   local 选中 = 取有效召唤兽编号(tp.队伍[1].宝宝列表, self.选中)
		   if self.选中 ~= 选中 then
		   	self.选中 = 选中
		   	if 选中 > 0 and tp.队伍[1].宝宝列表[选中] ~= nil then
		   		self.名称输入框:置文本(tp.队伍[1].宝宝列表[选中].名称)
		   		self.名称输入框:置可视(true,true)
		   		self:安全置形象("显示-技能按钮修正选中")
		   	end
		   end
		   tp.窗口.宝宝技能栏:打开(选中)
		elseif self.资源组[13]:事件判断() then
			if tp.队伍[1].宝宝列表[self.选中].忠诚度<100 then
			   发送数据(3777)
			else
			tp.提示:写入("#Y/当前召唤兽状态良好。")
			end
		elseif self.资源组[12]:事件判断() then
			local 事件 = function()
				发送数据(5005,{序列=tp.队伍[1].宝宝列表[self.选中].认证码})
				self:打开()
				return
			end
			tp.窗口.文本栏:载入("真的要放生#Y/"..tp.队伍[1].宝宝列表[self.选中].等级.."级的#R/"..tp.队伍[1].宝宝列表[self.选中].名称.."#W/吗?",nil,true,事件)
		elseif self.资源组[11]:事件判断() then
		if self.名称输入框:取文本() == "" then
			tp.提示:写入("#Y/召唤兽名称不能为空。")
		else
			tp.提示:写入("#Y/改名成功。")
			tp.队伍[1].宝宝列表[self.选中].名称 = self.名称输入框:取文本()
			发送数据(5003,{序列=tp.队伍[1].宝宝列表[self.选中].认证码,名称=self.名称输入框:取文本()})
		end

		end
		if tp.队伍[1].宝宝列表[self.选中]~= nil and tp.队伍[1].宝宝列表[self.选中].参战信息 ~= nil then
			self.资源组[4]:置文字("待机")
		else
			self.资源组[4]:置文字("参战")
		end
        if tp.队伍[1].宝宝列表[self.选中].饰品~=nil then
			self.资源组[3]:置文字("还原")
		else
			self.资源组[3]:置文字("幻肤")
		end


		if self.资源组[20]:事件判断() then
				if self.潜力>0 then
			    self.临时潜力.根骨=self.临时潜力.根骨+1
			    self.潜力=self.潜力-1
			end


		elseif self.资源组[16]:事件判断() then
			if  self.临时潜力.根骨>0 then
			    self.临时潜力.根骨=self.临时潜力.根骨-1
			    self.潜力=self.潜力+1
			end
		elseif self.资源组[21]:事件判断() then
			if self.潜力>0 then
			    self.临时潜力.灵性=self.临时潜力.灵性+1
			    self.潜力=self.潜力-1
			end
		elseif self.资源组[17]:事件判断() then
			if  self.临时潜力.灵性>0 then
			    self.临时潜力.灵性=self.临时潜力.灵性-1
			    self.潜力=self.潜力+1
			end
		elseif self.资源组[22]:事件判断() then
			if self.潜力>0 then
			    self.临时潜力.力量=self.临时潜力.力量+1
			    self.潜力=self.潜力-1
			end
		elseif self.资源组[18]:事件判断() then
			if  self.临时潜力.力量>0 then
			    self.临时潜力.力量=self.临时潜力.力量-1
			    self.潜力=self.潜力+1
			end
		elseif self.资源组[23]:事件判断() then
			if self.潜力>0 then
			    self.临时潜力.敏捷=self.临时潜力.敏捷+1
			    self.潜力=self.潜力-1
			end
		elseif self.资源组[19]:事件判断() then
			if  self.临时潜力.敏捷>0 then
			    self.临时潜力.敏捷=self.临时潜力.敏捷-1
			    self.潜力=self.潜力+1
			end
		elseif self.资源组[14]:事件判断() then
			if self.临时潜力.根骨==0 and self.临时潜力.灵性==0 and self.临时潜力.力量==0 and self.临时潜力.敏捷==0 then
				tp.提示:写入("#Y/请先分配潜力点再确认加点。")
			else
				发送数据(5004,{编号=self.选中,认证码=tp.队伍[1].宝宝列表[self.选中].认证码,点数=self.临时潜力})
				self.临时潜力= {根骨=0,灵性=0,力量=0,敏捷=0}
			end
		elseif self.资源组[5]:事件判断() then
			tp.窗口.召唤兽物品栏:打开(self.选中)
		if self.调试显示计数 <= 6 then
			写入召唤兽探针("显示 当前宝宝按钮处理后 次数=" .. tostring(self.调试显示计数))
		end
	else
		local 选中 = 取有效召唤兽编号(tp.队伍[1].宝宝列表, self.选中)
		if self.资源组[8]:事件判断() then
			if 选中 > 0 and tp.队伍[1].宝宝列表[选中] ~= nil then
				self.选中 = 选中
				self.名称输入框:置文本(tp.队伍[1].宝宝列表[选中].名称)
				self.名称输入框:置可视(true,true)
				self:安全置形象("显示-无选中分支点击技能")
				tp.窗口.宝宝技能栏:打开(选中)
			else
				tp.提示:写入("#Y/请先选择一只召唤兽。")
			end
		elseif self.资源组[7]:事件判断()
			or self.资源组[3]:事件判断()
			or self.资源组[4]:事件判断()
			or self.资源组[13]:事件判断()
			or self.资源组[12]:事件判断()
			or self.资源组[11]:事件判断()
			or self.资源组[14]:事件判断()
			or self.资源组[5]:事件判断() then
			tp.提示:写入("#Y/请先选择一只召唤兽。")
		end
	end
	if self.调试显示计数 <= 6 then
		写入召唤兽探针("显示 end 次数=" .. tostring(self.调试显示计数))
	end
	if 引擎.鼠标按住(左键) then
			self.计时器=self.计时器+1
			if self.计时器>=10 then
				if self.资源组[20]:是否选中(x,y) then
					if self.潜力>0 then
					    self.临时潜力.根骨=self.临时潜力.根骨+1
					    self.潜力=self.潜力-1
					end
				elseif self.资源组[16]:是否选中(x,y)  then
					if  self.临时潜力.根骨>0 then
					    self.临时潜力.根骨=self.临时潜力.根骨-1
					    self.潜力=self.潜力+1
					end
				elseif self.资源组[21]:是否选中(x,y)  then
					if self.潜力>0 then
					    self.临时潜力.灵性=self.临时潜力.灵性+1
					    self.潜力=self.潜力-1
					end
				elseif self.资源组[17]:是否选中(x,y) then
					if  self.临时潜力.灵性>0 then
					    self.临时潜力.灵性=self.临时潜力.灵性-1
					    self.潜力=self.潜力+1
					end
				elseif self.资源组[22]:是否选中(x,y) then
					if self.潜力>0 then
					    self.临时潜力.力量=self.临时潜力.力量+1
					    self.潜力=self.潜力-1
					end
				elseif self.资源组[18]:是否选中(x,y) then
					if  self.临时潜力.力量>0 then
					    self.临时潜力.力量=self.临时潜力.力量-1
					    self.潜力=self.潜力+1
					end
				elseif self.资源组[23]:是否选中(x,y) then
					if self.潜力>0  then
					    self.临时潜力.敏捷=self.临时潜力.敏捷+1
					    self.潜力=self.潜力-1
					end
				elseif self.资源组[19]:是否选中(x,y) then
					if  self.临时潜力.敏捷>0 then
					    self.临时潜力.敏捷=self.临时潜力.敏捷-1
					    self.潜力=self.潜力+1
					end
				end
			end
		end


		if 引擎.鼠标弹起(左键) then
		   self.计时器=0
		end





	if type(当前宝宝) == "table" then
		local 当前内丹 = type(当前宝宝.内丹) == "table" and 当前宝宝.内丹 or {}
		for i=1,#当前内丹 do
		local 内丹按钮索引 = i <= 3 and (i + 35) or (i + 36)
		local 内丹按钮 = self.资源组[内丹按钮索引]
		if 内丹按钮 ~= nil then
		内丹按钮:更新(x,y)
		内丹按钮:显示(self.x + 布局.内丹按钮.x, self.y + 布局.内丹按钮.y + 布局.内丹按钮.stepY * i)
			if 内丹按钮:是否选中(x,y) then
				if 当前内丹[i].点化==nil then
					tp.提示:自定义(x+5,y+35,"#Y内丹:"..当前内丹[i].技能.."\n#Y"..当前内丹[i].转生.."转"..当前内丹[i].等级.."级")
				else
					tp.提示:自定义(x+5,y+35,"#Y内丹:"..当前内丹[i].技能.."\n#Y".."点化"..当前内丹[i].等级.."级")
				end
			end
			if 内丹按钮:事件判断() then
			    tp.窗口.内丹:打开(i,self.选中,当前内丹)
			end
			end
		end
	end
	if self.资源组[28]~=nil then
	   self.资源组[28]:更新(dt)
	    self.资源组[28]:显示(self.x + 布局.形象位置.x, self.y + 布局.形象位置.y)
	    if self.资源组[29]~=nil then
		   	self.资源组[29]:更新(dt)
		    self.资源组[29]:显示(self.x + 布局.形象位置.x, self.y + 布局.形象位置.y)
	    end
	    if 当前宝宝.枯荣丹~=nil then
	   		zts5:置颜色(绿色)
	        zts5:显示(self.x+230,self.y+231,"战斗经验值获得中")
	        zts5:置颜色(白色)
	    end
	end
		self.资源组[16]:更新(x,y,self.临时潜力.根骨>0)
		self.资源组[17]:更新(x,y,self.临时潜力.灵性>0)
		self.资源组[18]:更新(x,y,self.临时潜力.力量>0)
		self.资源组[19]:更新(x,y,self.临时潜力.敏捷>0)
		self.资源组[20]:更新(x,y)
		self.资源组[21]:更新(x,y)
		self.资源组[22]:更新(x,y)
		self.资源组[23]:更新(x,y)
		self.资源组[14]:更新(x,y)
		self.资源组[15]:更新(x,y)


		self.资源组[16]:显示(self.x + 布局.潜力按钮.减x, self.y + 布局.潜力按钮.根骨y, "张")
		self.资源组[17]:显示(self.x + 布局.潜力按钮.减x, self.y + 布局.潜力按钮.灵性y, "张")
		self.资源组[18]:显示(self.x + 布局.潜力按钮.减x, self.y + 布局.潜力按钮.力量y, "张")
		self.资源组[19]:显示(self.x + 布局.潜力按钮.减x, self.y + 布局.潜力按钮.敏捷y, "张")
		self.资源组[20]:显示(self.x + 布局.潜力按钮.加x, self.y + 布局.潜力按钮.根骨y)
		self.资源组[21]:显示(self.x + 布局.潜力按钮.加x, self.y + 布局.潜力按钮.灵性y)
		self.资源组[22]:显示(self.x + 布局.潜力按钮.加x, self.y + 布局.潜力按钮.力量y)
		self.资源组[23]:显示(self.x + 布局.潜力按钮.加x, self.y + 布局.潜力按钮.敏捷y)
		self.资源组[14]:显示(self.x + 布局.潜力按钮.确认.x, self.y + 布局.潜力按钮.确认.y,nil,4)
		self.资源组[15]:显示(self.x + 布局.潜力按钮.推荐.x, self.y + 布局.潜力按钮.推荐.y,nil,4)


		local 最大经验 = tonumber(当前宝宝.最大经验 or 0) or 0
		local 当前经验 = tonumber(当前宝宝.当前经验 or 0) or 0
		if 最大经验 > 0 then
			self.资源组[43]:置区域(0,0,min(floor(当前经验 / 最大经验 * 127),127),12)
		else
			self.资源组[43]:置区域(0,0,0,12)
		end
		if 当前宝宝.点化~=nil then
			zts:显示(self.x + 布局.属性.等级.x,self.y + 布局.属性.等级.y,"点化"..当前宝宝.等级.."级")
		else
		zts:显示(self.x + 布局.属性.等级.x,self.y + 布局.属性.等级.y,当前宝宝.转生.."转"..当前宝宝.等级)
		end

		zts:显示(self.x + 布局.属性.忠诚度.x,self.y + 布局.属性.忠诚度.y,当前宝宝.忠诚度)
		zts:显示(self.x + 布局.属性.亲密度.x,self.y + 布局.属性.亲密度.y,当前宝宝.亲密度)
		zts:显示(self.x + 布局.属性.气血.x,self.y + 布局.属性.气血.y,当前宝宝.气血.."/"..当前宝宝.最大气血)
		zts:显示(self.x + 布局.属性.魔法.x,self.y + 布局.属性.魔法.y,当前宝宝.魔法.."/"..当前宝宝.最大魔法)
		zts:显示(self.x + 布局.属性.伤害.x,self.y + 布局.属性.伤害.y,当前宝宝.伤害)
		zts:显示(self.x + 布局.属性.速度.x,self.y + 布局.属性.速度.y,当前宝宝.速度)
		self.资源组[43]:显示(self.x + 布局.经验条.x,self.y + 布局.经验条.y)
		zts:显示(self.x + 布局.属性.当前经验.x,self.y + 布局.属性.当前经验.y,当前经验)
		zts:显示(self.x + 布局.属性.剩余潜力.x,self.y + 布局.属性.剩余潜力.y,self.潜力)
		zts:置颜色(白色)
		if self.临时潜力.根骨>0 then
		zts:置颜色(绿色)
		end
		zts:显示(self.x + 布局.属性.根骨.x,self.y + 布局.属性.根骨.y,当前宝宝.根骨+self.临时潜力.根骨)
		zts:置颜色(白色)

		if self.临时潜力.灵性>0 then
		zts:置颜色(绿色)
		end
		zts:显示(self.x + 布局.属性.灵性.x,self.y + 布局.属性.灵性.y,当前宝宝.灵性+self.临时潜力.灵性)
		zts:置颜色(白色)
		if self.临时潜力.力量>0 then
		zts:置颜色(绿色)
		end
		zts:显示(self.x + 布局.属性.力量.x,self.y + 布局.属性.力量.y,当前宝宝.力量+self.临时潜力.力量)
		zts:置颜色(白色)
		if self.临时潜力.敏捷>0 then
		zts:置颜色(绿色)
		end
		zts:置颜色(白色)
		zts:显示(self.x + 布局.属性.敏捷.x,self.y + 布局.属性.敏捷.y,当前宝宝.敏捷+self.临时潜力.敏捷)


	end

	if self.资源组[2]:事件判断() then
	    self:关闭()
		self.x, self.y = 原始x, 原始y
	    return
	elseif self.资源组[6]:事件判断() then
	    if self.选中==0 then
	    	tp.提示:写入("#Y/请先选择一只召唤兽。")
	    else
	    	tp.窗口.炼妖:打开()
	    end
	elseif self.资源组[9]:事件判断() then
		if self.选中==0 then
			tp.提示:写入("#Y/请先选择一只召唤兽。")
		else
			tp.窗口.支援列表:打开()
		end
	end
	self.x, self.y = 原始x, 原始y
end



function 场景类_召唤兽属性栏:排列(a,b)
	local bbx = tp.队伍[1].宝宝列表
	local abs = bbx[a]
	local bbs = bbx[b]
	local aba = self.临时潜力[a]
	local bba = self.临时潜力[b]
	local abc = self.预览属性[a]
	local bbc = self.预览属性[b]
	bbx[a] = bbs
	self.临时潜力[a] = bba
	self.预览属性[a] = bbc
	bbx[b] = abs
	self.临时潜力[b] = aba
	self.预览属性[b] = abc
	if self.选中 ~= 0 then
		self.选中 = b
		self:安全置形象("排列")
		self.名称输入框:置文本(bbx[self.选中].名称)
		self.名称输入框:置可视(true,true)
		if tp.窗口.召唤兽资质栏 and tp.窗口.召唤兽资质栏.可视 then
			tp.窗口.召唤兽资质栏:打开(bbx[self.选中])
		end
	end
	self.头像组 = {}
end

function 场景类_召唤兽属性栏:放生()
	if self.选中==0 then
		tp.提示:写入("#Y/请先选择要放生的召唤兽。")
		return
	end
	self.选中=0
 		if tp.窗口.宝宝技能栏 and tp.窗口.宝宝技能栏.可视 then
 			tp.窗口.宝宝技能栏:刷新技能(self.选中)
 		end
 		if tp.窗口.宝宝抗性栏 and tp.窗口.宝宝抗性栏.可视 then
 			tp.窗口.宝宝抗性栏:刷新选中(self.选中)

 		end
 		if tp.窗口.召唤兽物品栏 and tp.窗口.召唤兽物品栏.可视 then
 			tp.窗口.召唤兽物品栏:刷新选中(self.选中)
 		end
 		if tp.窗口.内丹 and tp.窗口.内丹.可视 then
 		    tp.窗口.内丹:刷新内丹数据(self.选中)
 		end
	self.临时潜力= {根骨=0,灵性=0,力量=0,敏捷=0}
	发送数据(5001)
end

function 场景类_召唤兽属性栏:刷新(f)
	if tp.窗口.召唤兽资质栏 and tp.窗口.召唤兽资质栏.可视 then
		tp.窗口.召唤兽资质栏:打开()
	end
	self.加入 = 0
	self.选中 = 0
	self.拽拖计次 = 0
	self.拽拖对象 = 0
	self.拽拖事件 = 0
	self.插入选区 = 0
	self.头像组 = {}
	self.名称输入框:置可视(false,false)
	self.名称输入框:置焦点(false)
end

function 场景类_召唤兽属性栏:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 场景类_召唤兽属性栏:初始移动(x,y)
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

function 场景类_召唤兽属性栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_召唤兽属性栏
