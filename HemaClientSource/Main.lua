--======================================================================--
--======================================================================--
-- LOVE2D 模式: 由 love_main.lua 接管全部生命周期
if love and love.graphics then
    local ok, err = pcall(require, "love_main")
    if not ok then error(err) end
    return
end
--======================================================================--
jcsjj = false
引擎 = 引擎 or require("engine")
require("script/global/global_config")---全局函数变量
全局游戏标题="大话西游Ⅱ经典版"--"慕羽西游独家商业端"

local function writeCodexProbe(text)
	local probeFile = io.open("./codex_runtime_probe.txt", "a")
	if probeFile ~= nil then
		probeFile:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(text), "\r\n")
		probeFile:close()
	end
end

writeCodexProbe("Main.lua 已启动")

窗口标题={id=0,分区="",名称=""}
全局界面元素 = 读配置("./config.ini","mhxy","风格")
引擎(全局游戏标题,800,600,60,true)
if f函数 and f函数.修改窗口图标 then
	f函数.修改窗口图标((程序目录 or "") .. "image\\logo\\logo.ico")
elseif 引擎 and 引擎.置图标 then
	引擎.置图标((程序目录 or "") .. "image\\logo\\logo.ico")
end
客户端参数={}
客户端参数.分钟=os.date("%M", os.time())
客户端参数.小时=os.date("%H", os.time())
启动时间=os.time()
----------------开关组------------------------
版本 = 7.5
引擎.置标题(全局游戏标题.."($Revision:"..版本 .."$)")
全局偏移x=0
全局偏移y=0
记录表={}
pt=false
坐标显示=false
--------------------------------------------

内存优化开关 = false


-- 加载头文件
-----------------------数据库--------------------------------
-- print(文件是否存在(程序目录.."jjjj"))
-- 删除目录(程序目录.."/script1/DHCJ")
--os.rmdir(程序目录.."/script1")
-- print(66)



Q_物品数据库={}
require("script/core_base/mask_layer")
require("script/game_data_center/transform_card_attributes")
require("script/game_data_center/mall_products")
require("script/game_data_center/shop_database")
require("script/game_data_center/exchange_database")
require("script/game_data_center/experience_library")
require("script/game_data_center/suit_database")
require("script/game_data_center/neidan_database")
require("script/game_data_center/emoji_database")
require("script/data_center/item_library")
require("script/data_center/portrait_library")
require("script/data_center/skill_library")
require("script/data_center/effect_library")
require("script/HMCJ/element_switch")
require("script/data_center/model_library")
require("script/game_data_center/fashion_effect_database")
require("script/data_center/battle_model_library")
require("script/data_center/teleport_table")
require("script/data_center/scene_library")
require("script/data_center/dyeing_library")

-- 加载类
yq = 引擎
全局游戏音量=0
玩家显示开关=true
玩家加载开关=true
玩家摊位显示开关=true
加密动画资源=require("script/resources/animation_resource")
yq.场景 = require("script/global/main_controller")()
yq.垂直同步(true)
tp = yq.场景
游戏公告=require("script/display/game_notice")(tp)
if jcsjj then
	错误关闭数=100
	引擎.关闭()
	更新函数,渲染函数 = nil,nil
	return 0
end


require("script/game_data_center/sound_library")
战斗指令类=require("script/battle/battle_command")
战斗类=require("script/battle/battle_scene")(tp)
战斗指令类1=require("script/battle/battle_command_legacy")
战斗类1=require("script/battle/battle_scene_legacy")(tp)
战斗单位类=require("script/game_battle/battle_unit")
战斗单位类1=require("script/game_battle_legacy/battle_unit")
战斗动画类=require("script/battle/battle_animation")
孩子动画类=require("script/battle/child_animation")
自动寻路处理=require("script/data_center/auto_path_table")(tp)
--宝宝类=require("script/attribute_control/pet")
collectgarbage("setpause", 100)
local xrks = yq.渲染开始
local xrqc = yq.渲染清除
local xrjs = yq.渲染结束
local jc = false
当前状态 = true
停止连接 = true
检测开启=0
动态加密文本 = ""
if 内存优化开关 then
	动态加密文本 = 动态加密("@#%18918919")
end

local function 取退出窗口默认数据()
	local 角色 = tp ~= nil and tp.队伍 ~= nil and tp.队伍[1] or {}
	return {
		小鬼 = tonumber(角色.每日小鬼 or 角色.小鬼 or 0) or 0,
		天庭 = tonumber(角色.每日天庭 or 角色.天庭 or 0) or 0,
		鬼王 = tonumber(角色.每日鬼王 or 角色.鬼王 or 0) or 0,
		修罗 = tonumber(角色.每日修罗 or 角色.修罗 or 0) or 0,
		降魔 = tonumber(角色.降魔次数 or 角色.降魔 or 0) or 0,
		移山 = tonumber(角色.移山 or 0) or 0,
		前殿 = tonumber(角色.前殿 or 0) or 0,
		大雁塔 = tonumber(角色.大雁塔 or 0) or 0,
		地宫 = tonumber(角色.地宫 or 0) or 0,
		孤竹 = tonumber(角色.孤竹 or 0) or 0,
		寻芳 = tonumber(角色.寻芳 or 0) or 0,
		明堂 = tonumber(角色.明堂 or 角色.神都疑云 or 0) or 0,
		秦陵 = tonumber(角色.秦陵 or 0) or 0
	}
end

local function 提取退出坐标(对象)
	if 对象 == nil then
		return nil
	end
	local 成功, x, y = pcall(function()
		return 对象.x or 对象.X, 对象.y or 对象.Y
	end)
	if not 成功 then
		return nil
	end
	x = tonumber(x)
	y = tonumber(y)
	if x == nil or y == nil then
		return nil
	end
	return {x = x, y = y}
end

local function 取当前退出位置()
	local 地图 = nil
	local 坐标 = nil
	if tp ~= nil then
		地图 = tonumber(tp.当前地图 or 0) or nil
		坐标 = 提取退出坐标(tp.角色坐标)
		if 坐标 == nil and type(tp.场景) == "table" and type(tp.场景.人物) == "table" then
			坐标 = 提取退出坐标(tp.场景.人物.坐标)
				or 提取退出坐标(tp.场景.人物.真实坐标)
				or 提取退出坐标(tp.场景.人物)
		end
		if 坐标 == nil and type(tp.队伍) == "table" and type(tp.队伍[1]) == "table" then
			坐标 = 提取退出坐标(tp.队伍[1].角色坐标)
				or 提取退出坐标(tp.队伍[1].坐标)
				or 提取退出坐标(tp.队伍[1].真实坐标)
				or 提取退出坐标(tp.队伍[1].地图数据)
		end
	end
	return 地图, 坐标
end

function 单机保存退出位置()
	if not 单机模式 then
		return false
	end
	local 当前角色 = tp ~= nil and type(tp.队伍) == "table" and tp.队伍[1] or nil
	local 账号 = type(系统参数) == "table" and tostring(系统参数.账号 or "") or ""
	if 账号 == "" and type(当前角色) == "table" then
		账号 = tostring(当前角色.账号 or 当前角色.登录账号 or 当前角色.当前账号 or "")
	end
	local 角色ID = type(系统参数) == "table" and tonumber(系统参数.选中玩家id or 0) or 0
	if (角色ID == nil or 角色ID <= 0) and type(当前角色) == "table" then
		角色ID = tonumber(当前角色.数字id or 当前角色.id or 当前角色.角色ID or 当前角色.ID or 0) or 0
	end
	local 地图, 坐标 = 取当前退出位置()
	if 地图 == nil and type(当前角色) == "table" and type(当前角色.地图数据) == "table" then
		地图 = tonumber(当前角色.地图数据.编号 or 0) or nil
	end
	if 坐标 == nil and type(当前角色) == "table" then
		坐标 = 提取退出坐标(当前角色.角色坐标)
			or 提取退出坐标(当前角色.坐标)
			or 提取退出坐标(当前角色.真实坐标)
			or 提取退出坐标(当前角色.地图数据)
			or 提取退出坐标(当前角色)
	end
	writeCodexProbe("退出保存尝试 账号=" .. tostring(账号) .. " 角色=" .. tostring(角色ID) .. " 地图=" .. tostring(地图) .. " 坐标=" .. tostring(坐标 and (tostring(math.floor(坐标.x)) .. "," .. tostring(math.floor(坐标.y))) or "nil"))
	if 账号 == "" or 角色ID <= 0 or 地图 == nil or 坐标 == nil then
		writeCodexProbe("退出保存跳过 账号/角色/坐标无效 账号=" .. tostring(账号) .. " 角色=" .. tostring(角色ID) .. " 地图=" .. tostring(地图))
		return false
	end
	local function 同步角色位置(角色)
		角色.地图数据 = type(角色.地图数据) == "table" and 角色.地图数据 or {}
		角色.地图数据.编号 = 地图
		角色.地图数据.x = math.floor(坐标.x)
		角色.地图数据.y = math.floor(坐标.y)
		角色.角色坐标 = type(角色.角色坐标) == "table" and 角色.角色坐标 or {}
		角色.角色坐标.x = 角色.地图数据.x
		角色.角色坐标.y = 角色.地图数据.y
		return 角色
	end
	local 已保存 = false
	local function 尝试保存到仓库(模块名, 标签)
		local 加载成功, 仓库 = pcall(function()
			return require(模块名)()
		end)
		if not 加载成功 or 仓库 == nil then
			writeCodexProbe("退出保存加载仓库失败 " .. tostring(标签) .. " " .. tostring(仓库))
			return
		end
		local 读取成功, 角色 = pcall(function()
			return 仓库:读取角色(账号, 角色ID)
		end)
		if not 读取成功 or type(角色) ~= "table" then
			writeCodexProbe("退出保存读取角色失败 " .. tostring(标签) .. " " .. tostring(角色))
			if type(仓库.关闭) == "function" then
				pcall(function() 仓库:关闭() end)
			end
			return
		end
		同步角色位置(角色)
		local 保存成功, 保存结果 = pcall(function()
			return 仓库:保存角色(账号, 角色)
		end)
		if type(仓库.关闭) == "function" then
			pcall(function() 仓库:关闭() end)
		end
		if 保存成功 then
			已保存 = true
			writeCodexProbe("退出保存成功 " .. tostring(标签) .. " 地图=" .. tostring(角色.地图数据.编号) .. " x=" .. tostring(角色.地图数据.x) .. " y=" .. tostring(角色.地图数据.y) .. " ret=" .. tostring(保存结果))
		else
			writeCodexProbe("退出保存写入失败 " .. tostring(标签) .. " " .. tostring(保存结果))
		end
	end
	尝试保存到仓库("script/singleplayer/storage/text_repository", "text")
	尝试保存到仓库("script/singleplayer/storage/sqlite_repository", "sqlite")
	return 已保存
end



function 客户端连接断开()
	if  tp.场景 ~= nil then
	    当前状态 = false
	    停止连接 = false
	    --print(666)
	    重连计时 = os.time()
		tp.提示:写入("#Y/与服务器连接被断开！#17#17#17")
	end
end

function 时间转换(时间)
  return  "["..os.date("%Y", 时间).."年"..os.date("%m", 时间).."月"..os.date("%d", 时间).."日 "..os.date("%X", 时间).."]"
end

function 渲染函数(dt,x,y)--鼠标x,鼠标y
  if 当前状态==false and 停止连接==false then
    停止连接 = true
    if 顶号==false then
    	if 比武报名==false then
        	--客户端:重新连接()
    	else
    		--客户端:重新连接2()
    	end

    end
  end
	全局dt=dt
	鼠标.x,鼠标.y=x,y
	xrks()
	xrqc()
	if tp~=nil then
		tp:显示(dt,x,y)
	elseif tp==nil and yq~=nil and yq.场景~=nil then
		tp = yq.场景
	end
  	游戏公告:显示(dt,x,y)
	xrjs()
	if 物品链接展示 then
	  tp.提示:道具行囊(300,150,物品链接数据,nil,nil,nil,true)
	end
	if 物品链接展示 and not tp.窗口.消息框:检查点()  and 引擎.鼠标弹起(1)  then
	   物品链接展示 = false
	end
end

local function 退出函数()
	if tp==nil then
	  return false
	end
	if tp.进程 == 1 then
		return true
	elseif tp.进程 == 2 or tp.进程 == 3 or tp.进程 == 5 or tp.进程 == 6 or tp.进程 == 7 or tp.进程 == 8 or tp.进程 == 9 or tp.进程2 == 1 then --
		tp.进程2 = 1
		return false
	elseif tp.战斗中 then
		tp.提示:写入("#Y/请结束战斗后再退出游戏！#11")
		-- 引擎关闭开始()
		return false
		-- return true
	else
		if tp.窗口 ~= nil and tp.窗口.退出游戏 ~= nil then
			tp.窗口.退出游戏:打开(取退出窗口默认数据())
		end
		发送数据(139)
		return false
	end
	return false
end

引擎.置退出函数(退出函数)

function 引擎关闭开始()
	-- if tp.进程 ~= nil and tp.进程 == 4 and tp.剧情开关.副本 == false then
	-- 	tp.储存游戏数据(4)
	-- end
	pcall(function()
		单机保存退出位置()
	end)
	引擎.关闭()
end
