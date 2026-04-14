--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-24 17:29:11
--======================================================================--
local 系统类_时辰 = class()

local floor = math.floor
local ARGB = ARGB
local require = require
local 矩阵 = require("gge_bounding_box")(0,0,175,54)
local tp
local zt
local keytq = 引擎.按键弹起
local keyaz = 引擎.按键按住

local function 写入小地图按钮探针(文本)
	local 文件 = io.open("./codex_minimap_probe.txt", "a")
	if 文件 then
		文件:write(os.date("%H:%M:%S") .. " " .. tostring(文本) .. "\n")
		文件:close()
	end
end

function 系统类_时辰:初始化(根)
	self.序列=1
	local 按钮 = 根._按钮
	local 资源 = 根.资源
	self.背景 = 资源:载入("image/000/9.png","图片")
	self.多宝闪烁 = 资源:载入('dhdh.wdf',"网易WDF动画",0x4237EDE0)
	self.多宝 = 按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x5DA3E754),0,0,3)--5DA3E754
	self.一键召唤 = 按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0xC09584B4),0,0,3)--5DA3E754
	self.世界地图 = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000221),0,0,3)
	self.小地图 = 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000223),0,0,3)
    self.天梯闪烁 = 资源:载入('dhdh.wdf',"网易WDF动画",0x4237EDE0)
	self.展开=按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0xF17C2328),0,0,1)
	self.隐藏=按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x35C93C51),0,0,1)
    --self.点歌=按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000539),0,0,3)
	self.礼包显示=false
	self.签到关 = 按钮.创建(资源:载入('mj.wdf',"网易WDF动画",0x00000182),0,0,1)
	self.签到开 = 按钮.创建(资源:载入('mj.wdf',"网易WDF动画",0x00000183),0,0,1)
    self.天梯比武=按钮.创建(资源:载入('cestup.wdf',"网易WDF动画",0x00000003),0,0,1)
    self.月卡界面=按钮.创建(资源:载入('cestup.wdf',"网易WDF动画",0x00000047),0,0,1)
	self.榜=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000226),0,0,1)
	self.榜:置偏移(-6,-1)
	self.历=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000222),0,0,1)
	self.历:置偏移(-6,-1)
	self.藏=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000225),0,0,1)
	self.藏:置偏移(-6,-1)
	self.分=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000224),0,0,1)
	self.分:置偏移(-6,-1)
	self.地图 = nil
	self.偏移 = nil
	self.计时 = 0
	self.计次 = 150
	self.偏移坐标 = 0
	self.偏移时间 = 0
	tp = 根
	zt = tp.字体表.普通字体
	sj = tp.字体表.时间字体18
	zjy=tp.字体表.普通字体14号描边
	self.时辰={"子","丑","寅","卯","辰","巳","午","未","申","酉","戌","亥"}
	self:收起礼包面板()


end

function 系统类_时辰:收起礼包面板()
	self.礼包显示 = false
	local buttons = {
		self.展开,
		self.隐藏,
		self.签到关,
		self.签到开,
		self.天梯比武,
	self.月卡界面,
	}
	for i = 1, #buttons do
		local btn = buttons[i]
		if type(btn) == "table" then
			btn.显示进程 = 1
			btn.获取焦点 = false
			btn.按键事件 = false
			btn.按键时间 = 0
			if type(btn.动画) == "table" and type(btn.动画.置区域) == "function" and type(btn.显示宽度) == "number" and type(btn.高度) == "number" then
				btn.动画:置区域(0, 0, btn.显示宽度, btn.高度)
			end
		end
	end
end

function 系统类_时辰:刷新()
	self.地图 = 取地图名称(tp.当前地图)
	self.偏移 = 60 - #self.地图*3.72
	self:收起礼包面板()
end

function 系统类_时辰:更新当前时辰()
	local 小时 = tonumber(os.date("%H")) or 0
	self.序列 = math.floor(((小时 + 1) % 24) / 2) + 1
end

function 系统类_时辰:显示(dt,x,y)
	local 时辰偏移X = 10
	local 时辰偏移Y = -3
	self:更新当前时辰()
	矩阵:置坐标(0,0)
	if 矩阵:检查点(x,y) then
		tp.选中UI = true
	end
	self.背景:显示(0,0)
	sj:置颜色(0xFFebf4dc):显示(108 + 时辰偏移X,45 + 时辰偏移Y,self.时辰[self.序列].." 时")
	local xy = "["..floor(tp.角色坐标.x/20)..","..floor(tp.角色坐标.y/20).."]"
	if self.偏移~=nil then
	    zt:置颜色(0xFFebf4dc):显示(self.偏移+10,15,self.地图..xy)
	end
	self.展开:更新(x,y)
	self.隐藏:更新(x,y)
	--self.点歌:更新(x,y)
	self.天梯比武:更新(x,y)
	self.月卡界面:更新(x,y)
	self.多宝闪烁:更新()
	self.天梯闪烁:更新()
	self.小地图:更新(x,y)
	self.世界地图:更新(x,y)
	self.多宝:更新(x,y)
	self.榜:更新(x,y)
	self.历:更新(x,y)
	self.藏:更新(x,y)
	self.分:更新(x,y)
    self.签到关:更新(x,y)
	self.签到开:更新(x,y)
	if self.小地图:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
		写入小地图按钮探针("时辰按钮触发 小地图 选中窗口=" .. tostring(tp.选中窗口) .. " 所在窗口=" .. tostring(tp.所在窗口))
		tp.窗口.小地图:确保打开(tp.当前地图)
	elseif keyaz(18) and keytq(49) and not tp.战斗中 and not tp.消息栏焦点  then
		写入小地图按钮探针("快捷键触发 小地图 选中窗口=" .. tostring(tp.选中窗口) .. " 所在窗口=" .. tostring(tp.所在窗口))
	    tp.窗口.小地图:确保打开(tp.当前地图)
	elseif  self.世界地图:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
		tp.窗口.世界大地图:打开()
	elseif keyaz(18) and keytq(50) and not tp.战斗中 and not tp.消息栏焦点  then
		tp.窗口.世界大地图:打开()
	elseif self.多宝:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
		发送数据(14)

	elseif keyaz(18) and keytq(52)  and not tp.战斗中 and not tp.消息栏焦点  then
		屏蔽名称=屏蔽名称+1
		if 屏蔽名称>2 then
		    屏蔽名称=0
		end
	elseif keyaz(18) and keytq(53)  and not tp.战斗中 and not tp.消息栏焦点  then
		屏蔽玩家=屏蔽玩家+1
		if 屏蔽玩家>2 then
		    屏蔽玩家=0
		end
	elseif self.榜:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
		发送数据(134,{分类=tp.窗口.排行榜.状态,页数=tp.窗口.排行榜.页数})
	elseif self.历:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
		发送数据(137)
	elseif self.分:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
		tp.提示:写入("#Y分享游戏请直接拉好友进群！#18")


	end
	self.小地图:显示(182,22)
	self.世界地图:显示(182,3)
	self.多宝:显示(210,5)
	self.多宝闪烁:显示(210,5)
	self.分:显示(0,43)
	self.榜:显示(22,43)
	self.藏:显示(22+22,43)
	self.历:显示(22+44,43)
--------------------------------------------------------------
	if self.礼包显示 then
	    self.展开:显示(0,85)
	    if not tp.队伍[1].签到 then
		self.签到关:显示(92,80)
	    else
	    self.签到开:显示(92,75)
	    end
	    self.天梯比武:显示(155,77)
	    self.月卡界面:显示(218,77)
	    zjy:置颜色(黄色)
	    zjy:显示(22+63,111,"每日签到")
	    zjy:显示(22+63*2,111,"天梯比武")
        zjy:显示(22+63*3,111,"月卡功能")
	    if self.月卡界面:事件判断() and not tp.战斗中 then
			tp.窗口.月卡:打开()
			发送数据(104.2)
        elseif self.签到关:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
			if not tp.队伍[1].签到 then
                发送数据(136)
			else
			    tp.提示:写入("#Y/今日签到奖励已领取！")
			end
		elseif self.天梯比武:事件判断() and not tp.战斗中 then
			    if tp.窗口.天梯 and tp.窗口.天梯.可视 then
				tp.窗口.天梯:打开()
				else
				    发送数据(100.14)
			    end
		elseif self.签到开:事件判断()  and not tp.战斗中 and not tp.消息栏焦点  then
			if not tp.队伍[1].签到 then
                --发送数据(136)
			else
			    tp.提示:写入("#Y/今日签到奖励已领取！")
			end
		end
	    else
			self.隐藏:显示(0,85)
		end
		if self.隐藏:事件判断() or self.展开:事件判断() then
		    self.礼包显示= not self.礼包显示
		end
	end

function 系统类_时辰:检查点(x,y)
	矩阵:置坐标(0,0)
	if 矩阵:检查点(x,y) or self.背景:是否选中(x,y) or self.多宝:是否选中(x,y) or self.天梯比武:是否选中(x,y)  then
		return true
	end
	if self.礼包显示 and self.签到关:是否选中(x,y) or self.签到开:是否选中(x,y) then
	    return true
	end
end

return 系统类_时辰
