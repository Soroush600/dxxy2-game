--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_公告 = class()
local floor = math.floor
local tp
local zt
local zt1
local 精灵类 = require("script/resources/gge_sprite_class")
local 启动界面适配 = require("script/bootstrap/start_ui_adapter")
local 取启动界面适配参数 = 启动界面适配.取启动界面适配参数
local 适配坐标 = 启动界面适配.适配坐标
local 适配矩形 = 启动界面适配.适配矩形
local function 准备单机本地入口()
	当前状态 = true
	if 客户端 ~= nil then
		客户端.连接结果 = true
		客户端.使用本地服务 = true
	end
end

local function 更新启动按钮(按钮, 左, 上, 右, 下)
	local 鼠标x, 鼠标y = 引擎.取鼠标坐标()
	local 在按钮内 = 鼠标x >= 左 and 鼠标x <= 右 and 鼠标y >= 上 and 鼠标y <= 下
	按钮.事件 = false
	if 在按钮内 then
		tp.按钮焦点 = true
		if 引擎.鼠标按住(左键) then
			按钮.焦点 = 2
			按钮._启动按下 = true
		elseif 引擎.鼠标弹起(左键) then
			按钮.焦点 = 1
			按钮.事件 = 按钮._启动按下 == true
			按钮._启动按下 = false
		else
			按钮.焦点 = 1
		end
	else
		按钮.焦点 = 0
		if 引擎.鼠标弹起(左键) then
			按钮._启动按下 = false
		end
	end
end

local function 显示启动按钮(按钮, 左, 上, 右, 下)
	local 帧 = 0
	if 按钮.焦点 == 1 then
		帧 = 2
	elseif 按钮.焦点 == 2 then
		帧 = 1
	end
	按钮.按钮.当前帧 = 帧
	按钮.按钮:更新纹理()
	按钮.按钮:置拉伸(左,上,右,下)
	按钮.按钮:显示(左,上)
end

require("script/bootstrap/game_update_notes")
function 场景类_公告:初始化(根)
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	self.x = 0
	self.y = 0
	self.背景=精灵类("image/011/69.png")
	self.进入游戏 = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000436),0,0,3,true,true)
	self.注册账号 = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000438),0,0,3,true,true)
	self.退出游戏 = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000437),0,0,3,true,true)
	tp = 根
	zt=tp.字体表.普通字体16号粗体
	zt1=tp.字体表.普通字体27号粗体
	self.说明=0
	self.丰富文本 = 根._丰富文本(680,590)
 	for n=0,211 do
 		if 根.包子表情动画[n]~=nil then
 		    self.丰富文本:添加元素(n,根.包子表情动画[n])
 		end
    end
	self.公告内容 = ""
	self:更新文本()
	self.丰富文本:置文字 (tp.字体表.普通字体16号粗体)
	self.介绍加入 = 0
end

function 场景类_公告:更新文本()
	self.丰富文本:清空()
	if self.说明==0 then
	self.公告内容 = 场景类_标题说明
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==1 then
	self.公告内容=self:取公告内容(1)
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==2 then
	self.公告内容=self:取公告内容(2)
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==3 then
	self.公告内容=self:取公告内容(3)
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==4 then
	self.公告内容=self:取公告内容(4)
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==5 then
	self.公告内容=self:取公告内容(5)
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==6 then
	self.公告内容=self:取公告内容(6)
	self.丰富文本:添加文本(self.公告内容)
	elseif self.说明==7 then
	self.公告内容=self:取公告内容(7)
	self.丰富文本:添加文本(self.公告内容)
	end
	if self.丰富文本.行数量>36 then
	   self.丰富文本:滚动(self.丰富文本.行数量-36)
	end
end

function 场景类_公告:显示(dt,x,y)
	local 适配参数 = 取启动界面适配参数()
	local 背景左, 背景上, 背景右, 背景下 = 适配矩形(适配参数,0,0,1024,720)
	self.背景:置拉伸(背景左,背景上,背景右,背景下)
	self.背景:显示(背景左,背景上)
	local 进入左,进入上,进入右,进入下 = 适配矩形(适配参数,850,80,self.进入游戏.按钮.宽度,self.进入游戏.按钮.高度)
	local 注册左,注册上,注册右,注册下 = 适配矩形(适配参数,850,180,self.注册账号.按钮.宽度,self.注册账号.按钮.高度)
	local 退出左,退出上,退出右,退出下 = 适配矩形(适配参数,850,280,self.退出游戏.按钮.宽度,self.退出游戏.按钮.高度)
	local 标题x,标题y = 适配坐标(适配参数,300,0)
	local 文本x,文本y = 适配坐标(适配参数,20,50)
	更新启动按钮(self.进入游戏,进入左,进入上,进入右,进入下)
	更新启动按钮(self.注册账号,注册左,注册上,注册右,注册下)
	更新启动按钮(self.退出游戏,退出左,退出上,退出右,退出下)
	显示启动按钮(self.进入游戏,进入左,进入上,进入右,进入下)
	显示启动按钮(self.注册账号,注册左,注册上,注册右,注册下)
	显示启动按钮(self.退出游戏,退出左,退出上,退出右,退出下)
	zt1:置颜色(红色)
	zt1:显示(self.x+标题x,self.y+标题y,"《慕羽独家大话西游》")
	self.丰富文本:显示(文本x,文本y)

	if self.进入游戏:事件判断() then
		self.说明=0
		self:更新文本()
		窗口音效(true)
		tp.进程=3
	elseif self.注册账号:事件判断() then
		    tp.进程= 5
			if 单机模式 then
				准备单机本地入口()
				tp.提示:写入("#G/已进入单机注册流程。")
			else
				客户端:连接处理("66.66.66.66",6001)
			end
			窗口音效(true)
	elseif self.退出游戏:事件判断() then
		引擎关闭开始()
	end
	if y>文本y and y<文本y+floor(590*适配参数.scale+0.5) and x>文本x and x<文本x+floor(680*适配参数.scale+0.5) then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.丰富文本.滚动值 < #self.丰富文本.显示表 -36 then
				self.丰富文本:滚动(1)
			end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.丰富文本.滚动值 > 0 then
				self.丰富文本:滚动(-1)
			end
		end
	end
end

return 场景类_公告
