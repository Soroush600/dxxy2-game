--======================================================================--

--======================================================================--
local 系统类_底图框 = class()
local 矩阵 = require("gge_bounding_box")(381+40+全局游戏x差,571+20+全局游戏y差,420,31)
local tp;
local keyaz = 引擎.按键按住
local keyax = 引擎.按键按下
local keytq = 引擎.按键弹起
local KEY = KEY
local 底图字体
local zt

local function 写入单机提示文本(文本)
	if type(tp) ~= "table" then
		return
	end
	local 消息 = tostring(文本 or "")
	if 消息 == "" then
		return
	end
	if type(tp.提示) == "table" and type(tp.提示.写入) == "function" then
		pcall(tp.提示.写入, tp.提示, 消息)
	end
	if type(tp.窗口) == "table" then
		if type(tp.窗口.消息框) == "table" and type(tp.窗口.消息框.添加文本) == "function" then
			pcall(tp.窗口.消息框.添加文本, tp.窗口.消息框, 消息, "xt")
		end
		if type(tp.窗口.系统消息窗口) == "table" and type(tp.窗口.系统消息窗口.接收消息) == "function" then
			pcall(tp.窗口.系统消息窗口.接收消息, tp.窗口.系统消息窗口, 消息, "xt")
		end
	end
end

local function 是否单机模式启用()
	if rawget(_G, "单机模式") == true then
		return true
	end
	if type(tp) == "table" and type(tp.单机模式) == "boolean" then
		return tp.单机模式
	end
	local 客户端实例 = rawget(_G, "客户端")
	if type(客户端实例) == "table" and 客户端实例.使用本地服务 == true then
		return true
	end
	return false
end

local function 单机提示社交功能(文本)
	if 是否单机模式启用() then
		写入单机提示文本(文本)
		return true
	end
	return false
end

local function 写入孩子按钮探针(文本)
	local 文件 = io.open("./child_button_probe.txt", "a")
	if 文件 ~= nil then
		文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
		文件:close()
	end
end

local function 写入道具按钮探针(文本)
	local 文件 = io.open("./item_bag_button_probe.txt", "a")
	if 文件 ~= nil then
		文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
		文件:close()
	end
end

local function 确保道具行囊窗口可用()
	if type(tp) ~= "table" or type(tp.窗口) ~= "table" then
		return nil
	end
	local win = tp.窗口.道具行囊
	local 已加载真实窗口 = type(win) == "table" and type(win.注释) == "string" and win.注释 == "道具行囊"
	local 来源稳定 = type(win) == "table" and win.__bottomframe_itembag_direct == true
	local 运行时已禁用 = type(win) == "table" and win.__love_runtime_disabled == true
	if 已加载真实窗口 and 来源稳定 and not 运行时已禁用 then
		return win
	end
	local okReq, mod = pcall(require, "script/HMUI/item_bag")
	if not okReq or type(mod) ~= "table" or type(mod.创建) ~= "function" then
		写入道具按钮探针("重建失败 require item_bag err=" .. tostring(mod))
		return win
	end
	local okCreate, instance = pcall(mod.创建, tp)
	if not okCreate or type(instance) ~= "table" then
		写入道具按钮探针("重建失败 item_bag.创建 err=" .. tostring(instance))
		return win
	end
	instance.__bottomframe_itembag_direct = true
	tp.窗口.道具行囊 = instance
	写入道具按钮探针("重建道具行囊成功 stable=true old_disabled=" .. tostring(运行时已禁用))
	return instance
end

local function 打开道具行囊()
	if type(tp) ~= "table" or type(tp.窗口) ~= "table" then
		写入道具按钮探针("打开失败 tp或tp.窗口无效")
		return false
	end
	local 道具窗口 = 确保道具行囊窗口可用()
	if type(道具窗口) ~= "table" or type(道具窗口.打开) ~= "function" then
		写入道具按钮探针("打开失败 道具窗口不可用")
		return false
	end
	if type(tp.队伍) ~= "table" then
		tp.队伍 = {}
	end
	if type(tp.队伍[1]) ~= "table" then
		tp.队伍[1] = {}
	end
	if type(tp.队伍[1].装备) ~= "table" then
		tp.队伍[1].装备 = {}
	end
	if type(tp.队伍[1].武器数据) ~= "table" then
		tp.队伍[1].武器数据 = {}
	end
	if type(tp.道具列表) ~= "table" then
		tp.道具列表 = {}
	end
	local okOpen, errOpen = pcall(function()
		if 道具窗口.可视 ~= true then
			道具窗口:打开()
		end
	end)
	if okOpen then
		写入道具按钮探针("打开调用成功 可视=" .. tostring(道具窗口.可视))
		return 道具窗口.可视 == true
	end
	写入道具按钮探针("打开调用异常 err=" .. tostring(errOpen))
	return false
end

local function 确保孩子窗口可用()
	if type(tp) ~= "table" or type(tp.窗口) ~= "table" then
		return nil
	end
	local win = tp.窗口.孩子界面
	local 已加载真实窗口 = type(win) == "table" and type(win.注释) == "string" and win.注释 == "孩子界面"
	local 运行时已禁用 = type(win) == "table" and win.__love_runtime_disabled == true
	local 来源稳定 = type(win) == "table" and win.__bottomframe_child_direct == true
	if 已加载真实窗口 and 来源稳定 and not 运行时已禁用 then
		return win
	end
	local okReq, mod = pcall(require, "script/HMUI/child_ui")
	if not okReq or type(mod) ~= "table" or type(mod.创建) ~= "function" then
		写入孩子按钮探针("重建失败 require child_ui err=" .. tostring(mod))
		return win
	end
	local okCreate, instance = pcall(mod.创建, tp)
	if not okCreate or type(instance) ~= "table" then
		写入孩子按钮探针("重建失败 child_ui.创建 err=" .. tostring(instance))
		return win
	end
	instance.__bottomframe_child_direct = true
	tp.窗口.孩子界面 = instance
	写入孩子按钮探针("重建孩子窗口成功 stable=true old_disabled=" .. tostring(运行时已禁用))
	return instance
end

local function 打开孩子界面()
	if type(tp) ~= "table" or type(tp.窗口) ~= "table" then
		写入孩子按钮探针("打开失败 tp或tp.窗口无效")
		return false
	end
	local 孩子窗口 = 确保孩子窗口可用()
	if type(孩子窗口) ~= "table" or type(孩子窗口.打开) ~= "function" then
		写入孩子按钮探针("打开失败 孩子窗口不可用")
		return false
	end
	if type(tp.队伍) ~= "table" then
		tp.队伍 = {}
	end
	if type(tp.队伍[1]) ~= "table" then
		tp.队伍[1] = {}
	end
	if type(tp.队伍[1].转生) ~= "number" then
		tp.队伍[1].转生 = tonumber(tp.队伍[1].转生 or 0) or 0
	end
	if type(tp.队伍[1].孩子列表) ~= "table" then
		tp.队伍[1].孩子列表 = {}
	end
	if type(tp.道具列表) ~= "table" then
		tp.道具列表 = {}
	end
	if 孩子窗口.可视 ~= true then
		local okOpen, errOpen = pcall(function()
			孩子窗口:打开()
		end)
		if okOpen then
			写入孩子按钮探针("打开调用成功 可视=" .. tostring(孩子窗口.可视))
			return 孩子窗口.可视 == true
		else
			写入孩子按钮探针("打开调用异常 err=" .. tostring(errOpen))
			return false
		end
	else
		写入孩子按钮探针("已可视 忽略重复打开")
		return true
	end
	return false
end

local function 取按钮尺寸(按钮对象, 默认宽, 默认高)
	local 宽 = tonumber(默认宽 or 0) or 0
	local 高 = tonumber(默认高 or 0) or 0
	if type(按钮对象) == "table" then
		宽 = tonumber(按钮对象.显示宽度 or 按钮对象.宽度 or 宽) or 宽
		高 = tonumber(按钮对象.高度 or 高) or 高
		if (宽 <= 0 or 高 <= 0) and 按钮对象.动画 ~= nil then
			if 宽 <= 0 and type(按钮对象.动画.取宽度) == "function" then
				宽 = tonumber(按钮对象.动画:取宽度()) or 宽
			end
			if 高 <= 0 and type(按钮对象.动画.取高度) == "function" then
				高 = tonumber(按钮对象.动画:取高度()) or 高
			end
		end
	end
	if 宽 <= 0 then
		宽 = 36
	end
	if 高 <= 0 then
		高 = 36
	end
	return 宽, 高
end

local function 快捷按钮点击(按钮对象, 显示x, 显示y, 鼠标x, 鼠标y, 左键单击)
	if not 左键单击 then
		return false
	end
	local 宽, 高 = 取按钮尺寸(按钮对象, 36, 36)
	return 鼠标x >= 显示x and 鼠标x <= 显示x + 宽 and 鼠标y >= 显示y and 鼠标y <= 显示y + 高
end

local function 可触发快捷协议(self, 协议号, 冷却秒)
	if type(self._快捷协议冷却) ~= "table" then
		self._快捷协议冷却 = {}
	end
	local 当前 = os.clock()
	local 截止 = tonumber(self._快捷协议冷却[协议号] or 0) or 0
	if 当前 < 截止 then
		return false
	end
	self._快捷协议冷却[协议号] = 当前 + (冷却秒 or 0.25)
	return true
end

function 系统类_底图框:初始化(根)
	local 按钮 = 根._按钮
	local 资源 = 根.资源
	local 自适应 = 根._dh自适应1
	self.给予交易开关=false
	self.UI_底图 = 图像类("image/000/1.png")
	self.UI_技能 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000012),0,0,3,true)
	self.UI_攻击 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000011),0,0,3,true)
	self.UI_给予交易 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000002),0,0,3,true)
	self.UI_帮派 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000005),0,0,3,true)
	self.UI_技能 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000012),0,0,3,true)
	self.UI_千秋册 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000013),0,0,3,true)
	self.UI_组队 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000014),0,0,3,true)
	self.UI_任务 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000017),0,0,3,true)
	self.UI_道具 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000018),0,0,3,true)
	self.UI_宝宝 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000021),0,0,3,true)
	self.UI_好友 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000004),0,0,3,true)
	self.UI_坐骑 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000010),0,0,3,true)
	self.UI_设置 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000019),0,0,3,true)
	self.UI_给予 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x3DAF5F9F),0,0,3,true)
	self.UI_交易 = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000002),0,0,3,true)
	self.飞行按钮=按钮.创建(资源:载入('nidvd.wdf',"网易WDF动画",0x00000010),0,0,3,true)
	self.飞行御器=按钮.创建(资源:载入('nidvd.wdf',"网易WDF动画",0x00000010),0,0,3,true)
	self.坐骑按钮=按钮.创建(资源:载入('nidvd.wdf',"网易WDF动画",0x00000010),0,0,3,true)
	self.展开=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000235),0,0,1)
	self.隐藏=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000236),0,0,1)
    self.当铺=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000234),0,0,1)
    self.积分=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000237),0,0,1)
    self.日常=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000244),0,0,1)
    self.药店=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000242),0,0,1)
    self.杂货=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000243),0,0,1)
    self.累充=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000238),0,0,1)
    self.领双=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000249),0,0,1)
	self.快捷按键=true
	self.孩子界面待打开帧数 = 0
	self.道具行囊待打开帧数 = 0
	self.飞行按钮:置偏移(30,3)
	self.飞行御器:置偏移(25,3)
	self.坐骑按钮:置偏移(30,3)
	self.飞行按钮:置文字("飞  行")
	self.飞行御器:置文字("飞行御器")
	self.坐骑按钮:置文字("坐  骑")
	self.坐骑按钮判断=false
	self.申请闪烁 = 资源:载入('mj.wdf',"网易WDF动画",0x00000065)
	self.好友闪烁 = 资源:载入('hmui.wdf',"网易WDF动画",0x00000018)
	tp = 根
	底图字体=tp.字体表.大话字体
	zt=tp.字体表.普通字体16号粗体

end

function 系统类_底图框:显示(dt,x,y)
	if (self.道具行囊待打开帧数 or 0) > 0 then
		if 打开道具行囊() then
			self.道具行囊待打开帧数 = 0
		else
			self.道具行囊待打开帧数 = self.道具行囊待打开帧数 - 1
		end
	end
	if (self.孩子界面待打开帧数 or 0) > 0 then
		if 打开孩子界面() then
			self.孩子界面待打开帧数 = 0
		else
			self.孩子界面待打开帧数 = self.孩子界面待打开帧数 - 1
		end
	end
	self.UI_底图:显示(439+40+全局游戏x差,569+20+全局游戏y差)
	self.UI_技能:更新(x,y)
	self.UI_千秋册:更新(x,y)
	self.UI_宝宝:更新(x,y)
	self.UI_道具:更新(x,y,not tp.战斗中)
	self.UI_组队:更新(x,y,not tp.战斗中)
	self.UI_攻击:更新(x,y,not tp.战斗中)
	self.UI_交易:更新(x,y,not tp.战斗中)
	self.UI_给予:更新(x,y)
	self.UI_坐骑:更新(x,y)
	self.UI_任务:更新(x,y,not tp.战斗中)
	self.UI_好友:更新(x,y)
	self.UI_帮派:更新(x,y)
	self.UI_设置:更新(x,y)
	self.飞行按钮:更新(x,y,not tp.战斗中 and not tp.战斗状态)
	self.飞行御器:更新(x,y,not tp.战斗中 and not tp.战斗状态)
	self.坐骑按钮:更新(x,y,not tp.战斗中 and not tp.战斗状态)
	self.UI_千秋册:显示(410+40+全局游戏x差,590+全局游戏y差)
	self.UI_宝宝:显示(440+40+全局游戏x差,590+全局游戏y差)
	self.UI_道具:显示(470+40+全局游戏x差,590+全局游戏y差,"张")
	self.UI_组队:显示(500+40+全局游戏x差,590+全局游戏y差,"张")
	self.UI_攻击:显示(530+40+全局游戏x差,590+全局游戏y差,"张")
	self.UI_交易:显示(560+40+全局游戏x差,590+全局游戏y差,"张")
	self.UI_给予:显示(590+40+全局游戏x差,590+全局游戏y差)
	self.UI_技能:显示(620+40+全局游戏x差,590+全局游戏y差)
	self.UI_坐骑:显示(650+40+全局游戏x差,590+全局游戏y差)
	self.UI_任务:显示(680+40+全局游戏x差,590+全局游戏y差,"张")
	self.UI_好友:显示(710+40+全局游戏x差,590+全局游戏y差)
	self.UI_帮派:显示(740+40+全局游戏x差,590+全局游戏y差)
	self.UI_设置:显示(770+40+全局游戏x差,590+全局游戏y差)--:显示(x+全局偏移x,y+全局偏移y)
	local 组队按钮显示x, 组队按钮显示y = 500+40+全局游戏x差, 590+全局游戏y差
	local 组队按钮宽, 组队按钮高 = 30, 30
	if self.UI_组队 and self.UI_组队.动画 and self.UI_组队.动画.取宽度 and self.UI_组队.动画.取高度 then
		local w = tonumber(self.UI_组队.动画:取宽度()) or 0
		local h = tonumber(self.UI_组队.动画:取高度()) or 0
		if w > 0 then
			组队按钮宽 = w
		end
		if h > 0 then
			组队按钮高 = h
		end
	end
	local 组队按钮命中 = 引擎.鼠标弹起(左键)
		and 鼠标.x >= 组队按钮显示x and 鼠标.x <= 组队按钮显示x + 组队按钮宽
		and 鼠标.y >= 组队按钮显示y and 鼠标.y <= 组队按钮显示y + 组队按钮高
	local 宝宝按钮显示x, 宝宝按钮显示y = 440+40+全局游戏x差, 590+全局游戏y差
	local 宝宝按钮宽, 宝宝按钮高 = 30, 30
	if self.UI_宝宝 and self.UI_宝宝.动画 and self.UI_宝宝.动画.取宽度 and self.UI_宝宝.动画.取高度 then
		local w = tonumber(self.UI_宝宝.动画:取宽度()) or 0
		local h = tonumber(self.UI_宝宝.动画:取高度()) or 0
		if w > 0 then
			宝宝按钮宽 = w
		end
		if h > 0 then
			宝宝按钮高 = h
		end
	end
	local 宝宝按钮命中 = 引擎.鼠标弹起(左键)
		and 鼠标.x >= 宝宝按钮显示x and 鼠标.x <= 宝宝按钮显示x + 宝宝按钮宽
		and 鼠标.y >= 宝宝按钮显示y and 鼠标.y <= 宝宝按钮显示y + 宝宝按钮高
    self.展开:更新(x,y,not tp.战斗中)
    self.隐藏:更新(x,y,not tp.战斗中)
     if self:检查点(x,y) then
		tp.按钮焦点 = true
	end
	if self.UI_攻击:是否选中(x,y) then
		tp.提示:自定义(x-10,y+27,"#Y攻击(Alt+a)")
	elseif self.UI_道具:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y道具(Alt+e)")
	elseif self.UI_交易:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y交易(Alt+x)")
	elseif self.UI_给予:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y给予(Alt+g)")
	elseif self.UI_技能:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y技能(Alt+j)")
	elseif self.UI_组队:是否选中(x,y) then
		tp.提示:自定义(x-10,y+27,"#Y组队(Alt+t)")
	elseif self.UI_坐骑:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y飞行(Alt+c)\n#Y飞行御器(Alt+u)\n#Y坐骑(Alt+r)")
	elseif self.UI_任务:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y任务(Alt+q)")
	elseif self.UI_帮派:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y帮派(Alt+b)")
	elseif self.UI_好友:是否选中(x,y) then
		tp.提示:自定义(x-10,y+27,"#Y好友(Alt+f)")
	elseif self.UI_千秋册:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y千秋册(Alt+n)")
	elseif self.UI_宝宝:是否选中(x,y)  then
		tp.提示:自定义(x-10,y+27,"#Y宝宝(Alt+y)")
	elseif self.UI_设置:是否选中(x,y) then
		tp.提示:自定义(x-10,y+27,"#Y系统(Alt+s)")


	end
	if  申请队伍 then
	self.申请闪烁:更新(dt)
    self.申请闪烁:显示(500+40+全局游戏x差,590+全局游戏y差)
	end
	if 消息闪烁 then
	self.好友闪烁:更新(dt)
    self.好友闪烁:显示(750+全局游戏x差,590+全局游戏y差)
	end
	if  self.UI_好友:事件判断() or( keyaz(KEY.ALT) and keyax(KEY.F)) and not tp.消息栏焦点  then
		if 单机提示社交功能("单机模式下暂不支持好友功能") then
			return
		end
        if tp.窗口.好友列表 and tp.窗口.好友列表.可视 then
            tp.窗口.好友列表:打开()
        else
		    发送数据(16)
	    end
	end

	if not tp.战斗中 then
        if self.快捷按键 then
			local 左键按住中 = false
			if 引擎.鼠标按下(左键) then
				左键按住中 = true
			elseif 引擎.鼠标按住(左键) then
				左键按住中 = true
			end
			self._底栏左键已按下 = self._底栏左键已按下 == true
			local 左键单击 = (not 左键按住中) and self._底栏左键已按下
			self._底栏左键已按下 = 左键按住中

			local 当铺x, 当铺y = 800-40*6+全局游戏x差,540+全局游戏y差
			local 药店x, 药店y = 800-40*5+全局游戏x差,540+全局游戏y差
			local 杂货x, 杂货y = 800-40*4+全局游戏x差,540+全局游戏y差
			local 积分x, 积分y = 800-40*3+全局游戏x差,540+全局游戏y差
			local 日常x, 日常y = 800-40*2+全局游戏x差,540+全局游戏y差
			local 领双x, 领双y = 800-40+全局游戏x差,540+全局游戏y差
			local 累充x, 累充y = 800+全局游戏x差,540+全局游戏y差
		    self.当铺:更新(x,y,not tp.战斗中)
			self.积分:更新(x,y,not tp.战斗中)
			self.日常:更新(x,y,not tp.战斗中)
			self.药店:更新(x,y,not tp.战斗中)
			self.杂货:更新(x,y,not tp.战斗中)
			self.累充:更新(x,y,not tp.战斗中)
			self.领双:更新(x,y,not tp.战斗中)
		    self.展开:显示(825-40*7+全局游戏x差,540+全局游戏y差)
		    self.当铺:显示(当铺x,当铺y)
		    self.药店:显示(药店x,药店y)
		    self.杂货:显示(杂货x,杂货y)
		    self.积分:显示(积分x,积分y)
		    self.日常:显示(日常x,日常y)
		    self.领双:显示(领双x,领双y)
		    self.累充:显示(累充x,累充y)
		    zt:置颜色(白色)
		    zt:显示(800-40*6+全局游戏x差,540+全局游戏y差,"F1")
		    zt:显示(800-40*5+全局游戏x差,540+全局游戏y差,"F2")
		    zt:显示(800-40*4+全局游戏x差,540+全局游戏y差,"F3")
		    zt:显示(800-40*3+全局游戏x差,540+全局游戏y差,"F4")
	        zt:显示(800-40*2+全局游戏x差,540+全局游戏y差,"F5")
		    zt:显示(800-40+全局游戏x差,540+全局游戏y差,"F6")
		    zt:显示(800+全局游戏x差,540+全局游戏y差,"F7")
		    if self.当铺:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷当铺(F1)")
			elseif self.积分:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷积分商店(F4)")
			elseif self.日常:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷自动日常(F5)")
			elseif self.药店:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷药店(F2)")
			elseif self.杂货:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷杂货店(F3)")
			elseif self.累充:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷打开累充界面(F7)")
			elseif self.领双:是否选中(x,y) then
				tp.提示:自定义(x-10,y+27,"#Y快捷领取双倍时间(F6)")
			end
		    local 可用快捷键 = (not tp.战斗中) and (not tp.消息栏焦点)
		    if (快捷按钮点击(self.当铺, 当铺x, 当铺y, x, y, 左键单击) or (引擎.按键按下(KEY.F1) and 可用快捷键)) and 可触发快捷协议(self, 3756, 0.35) then
                   发送数据(3756)
			elseif (快捷按钮点击(self.药店, 药店x, 药店y, x, y, 左键单击) or (引擎.按键按下(KEY.F2) and 可用快捷键)) and 可触发快捷协议(self, 3775, 0.35) then
                   发送数据(3775)
			elseif (快捷按钮点击(self.杂货, 杂货x, 杂货y, x, y, 左键单击) or (引擎.按键按下(KEY.F3) and 可用快捷键)) and 可触发快捷协议(self, 3776, 0.35) then
                   发送数据(3776)
			elseif (快捷按钮点击(self.积分, 积分x, 积分y, x, y, 左键单击) or (引擎.按键按下(KEY.F4) and 可用快捷键)) and 可触发快捷协议(self, 3779, 0.2) then
                    tp.窗口.快捷积分商店:打开()
			elseif (快捷按钮点击(self.日常, 日常x, 日常y, x, y, 左键单击) or (引擎.按键按下(KEY.F5) and 可用快捷键)) and 可触发快捷协议(self, 3811, 0.35)  then
                   发送数据(3811)
			elseif (快捷按钮点击(self.领双, 领双x, 领双y, x, y, 左键单击) or (引擎.按键按下(KEY.F6) and 可用快捷键)) and 可触发快捷协议(self, 3812, 0.35) then
	               发送数据(3812)
			elseif (快捷按钮点击(self.累充, 累充x, 累充y, x, y, 左键单击) or (引擎.按键按下(KEY.F7) and 可用快捷键)) and 可触发快捷协议(self, 3795, 0.35) then
                   发送数据(3795)
		    end

		else
			self.隐藏:显示(825+全局游戏x差,540+全局游戏y差)
	    end
        if self.隐藏:事件判断() or self.展开:事件判断() then
		    self.快捷按键= not self.快捷按键
		end

		if self.坐骑按钮判断 then
	        self.飞行按钮:显示(全局游戏宽度-196,全局游戏高度-100+44,true,"小号")
	        self.坐骑按钮:显示(全局游戏宽度-196,全局游戏高度-123+44,true,"小号")
			self.飞行御器:显示(全局游戏宽度-196,全局游戏高度-146+44,true,"小号")
		end
		if (keyaz(KEY.ALT) and keyax(KEY.Z))  then
		elseif self.UI_道具:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.E))or (keyaz(KEY.ALT) and keyax(KEY.I)) and not tp.消息栏焦点  then
			if not 打开道具行囊() then
				self.道具行囊待打开帧数 = 8
				发送数据(3700)
			end
		elseif self.UI_设置:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.S)) and not tp.消息栏焦点  then
			tp.窗口.系统设置:打开()
		elseif self.UI_宝宝:事件判断() or 宝宝按钮命中 or (keyaz(KEY.ALT) and (keyax(KEY.Y) or keytq(KEY.Y))) and not tp.消息栏焦点  then
			if not 打开孩子界面() then
				self.孩子界面待打开帧数 = 8
			end
		elseif (keyaz(KEY.ALT) and keytq(KEY.W)) and not tp.消息栏焦点  then
			if tp.窗口.人物状态栏 and tp.窗口.人物状态栏.可视==false then
			发送数据(7)
			tp.窗口.人物状态栏:打开()
			else
			tp.窗口.人物状态栏:打开()
			end
		elseif (keyaz(KEY.ALT) and keyax(KEY.O)) and not tp.消息栏焦点  then
			发送数据(5001)

		elseif self.UI_任务:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.Q)) and not tp.消息栏焦点  then
			if tp.窗口.任务栏 and tp.窗口.任务栏.可视==false then
			发送数据(10)
			else
			tp.窗口.任务栏:打开()
			end

		elseif  self.UI_组队:事件判断() or 组队按钮命中 or (keyaz(KEY.ALT) and keyax(KEY.T)) and not tp.消息栏焦点  then
			if 单机提示社交功能("单机模式下暂不支持组队功能") then
				return
			end
			if tp.窗口.队伍栏 and tp.窗口.队伍栏.可视==false then
				if 申请队伍==true then
					发送数据(4003)
				else
					发送数据(4001)
				end
			else
			tp.窗口.队伍栏:打开()
			end
			申请队伍=false
		elseif (self.UI_技能:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.J))) and not tp.消息栏焦点  then
				if tp.窗口.人物技能栏 then
					tp.窗口.人物技能栏:打开()
				end
		elseif self.UI_攻击:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.A))  then
				if 单机提示社交功能("单机模式下暂不支持攻击交互功能") then
					return
				end
				tp.鼠标.置鼠标("平时攻击")
		elseif   self.UI_给予:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.G)) and not tp.消息栏焦点  then
				if 单机提示社交功能("单机模式下暂不支持给予交互功能") then
					return
				end
				tp.鼠标.置鼠标("给予")
	    elseif  self.UI_交易:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.X))  and not tp.消息栏焦点  then
				tp.鼠标.置鼠标("交易")
		elseif  self.UI_千秋册:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.N))  and not tp.消息栏焦点  then
		    if tp.窗口.今世来生 then
		        tp.窗口.今世来生:打开()
		    end
	    elseif  self.UI_帮派:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.B))  and not tp.消息栏焦点  then
	    		if 单机提示社交功能("单机模式下暂不支持帮派功能") then
	    			return
	    		end
	    		发送数据(6102)
	    elseif  self.UI_坐骑:事件判断() then
	    	if self.坐骑按钮判断  then
	    		self.坐骑按钮判断 = false
	    	else
               self.坐骑按钮判断 = true
	    	end

		elseif (keyaz(KEY.ALT) and keyax(KEY.C))
		 or self.飞行按钮:事件判断() and self.坐骑按钮判断 then
			if not tp.飞行 then
				if tp.队伍[1].飞行数据==nil or tp.队伍[1].飞行驭器==nil then
					tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
					return
				end

				-- if tp.队伍数据~=nil then
				-- 	if  tp.队伍数据.飞行驭器==nil then
				-- 		tp.提示:写入("你的队友还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
				-- 		return
				-- 	end
				-- end
				if tp.队伍[1].飞行数据.装备==nil then
					tp.提示:写入("你还没有装备飞行驭器,按下ALT+U可打开飞行驭器界面")
					return
				end
				if tp.队伍[1].飞行数据.燃灵值==nil or tp.队伍[1].飞行数据.燃灵值<=0 then
					tp.提示:写入("你的燃灵值不足,按下ALT+U可打开飞行驭器界面")
					return
				end
			end

            print(tp.队伍[2])
			if tp.飞行冷却==0 then
				tp.飞行冷却=os.time()-2
			end
			if os.time()-tp.飞行冷却<2 then
				tp.提示:写入("操作太快了")
				return
			end
			tp.飞行冷却=os.time()
			tp.飞行=not tp.飞行
			发送数据(1008,{飞行=tp.飞行})--发送数据飞行
			self.坐骑按钮判断=false
			elseif (keyaz(KEY.ALT) and keyax(KEY.U)) or self.飞行御器:事件判断() and self.坐骑按钮判断  then
			   tp.窗口.飞行驭器:打开()
			self.坐骑按钮判断=false
		elseif (keyaz(KEY.ALT) and keyax(KEY.R)) or self.坐骑按钮:事件判断() and self.坐骑按钮判断 then
		     if tp.窗口.坐骑 and tp.窗口.坐骑.可视 then
				tp.窗口.坐骑:打开()
			else
				发送数据(6301)
			end
			self.坐骑按钮判断=false
		elseif self.UI_坐骑:事件判断() and not tp.消息栏焦点 then
		    if tp.窗口.坐骑 and tp.窗口.坐骑.可视 then
				tp.窗口.坐骑:打开()
			else
			    发送数据(6301)
			end
		end
	end
end










function 系统类_底图框:切换分辨率()
	矩阵:置坐标(381+40+全局游戏x差,571+20+全局游戏y差)
end
function 系统类_底图框:检查点(x,y)
	local function 按钮选中(btn)
		return btn ~= nil and type(btn.是否选中) == "function" and btn:是否选中(x,y)
	end
	local 矩阵命中 = 矩阵 ~= nil and type(矩阵.检查点) == "function" and 矩阵:检查点(x,y)
	if 矩阵命中 or (self.坐骑按钮判断 and (按钮选中(self.飞行按钮) or
		按钮选中(self.飞行御器) or 按钮选中(self.坐骑按钮)))
	 then
		return true
	end
	if self.快捷按键 and (按钮选中(self.当铺) or 按钮选中(self.药店) or 按钮选中(self.杂货) or 按钮选中(self.积分)
	 or 按钮选中(self.日常) or 按钮选中(self.领双) or 按钮选中(self.累充) )then
	    return true
	end
end

return 系统类_底图框

