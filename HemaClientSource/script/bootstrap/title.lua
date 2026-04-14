--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_标题 = class()
local tp
local zt
local bs = require("script/resources/backend_selector")
local 精灵类 = bs.getSpriteClass()
local 启动界面适配 = require("script/bootstrap/start_ui_adapter")
local 取启动界面适配参数 = 启动界面适配.取启动界面适配参数
local 适配坐标 = 启动界面适配.适配坐标
local 适配矩形 = 启动界面适配.适配矩形
--require("script/bootstrap/game_update_notes")
local 启动画面候选 = {
	"wdf/sui/5.png",
}
local 启动画面停留秒数 = 3
local 暂时跳过主题视频 = true

local function 取随机启动背景()
	local 索引 = math.random(1,#启动画面候选)
	return 精灵类(启动画面候选[索引])
end

local function 启动菜单已就绪(self)
	return self.启动阶段 == "menu_ready"
end

local function 切换到菜单阶段(self)
	if self.启动阶段 ~= "menu_ready" then
		self.启动阶段 = "menu_ready"
		self.视频已开始 = false
		if 引擎.停止视频 ~= nil then
			引擎.停止视频()
		end
	end
end

local function 更新启动阶段(self, dt)
	if self.启动阶段 == "splash_image" then
		self.阶段计时 = self.阶段计时 + (tonumber(dt) or 0)
		if self.阶段计时 >= 启动画面停留秒数 then
			if 暂时跳过主题视频 then
				切换到菜单阶段(self)
			else
				self.启动阶段 = "theme_video"
				self.阶段计时 = 0
				if self.视频可用 and 引擎.播放视频 ~= nil then
					引擎.播放视频()
					self.视频已开始 = true
				else
					切换到菜单阶段(self)
				end
			end
		end
	elseif self.启动阶段 == "theme_video" then
		if not self.视频可用 then
			切换到菜单阶段(self)
		elseif self.视频已开始 and 引擎.视频是否播放 ~= nil and not 引擎.视频是否播放() then
			切换到菜单阶段(self)
		end
	end
end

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

function 场景类_标题:初始化(根)
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 滑块 = 根._滑块
	self.视频可用 = 引擎.载入视频("wdf/sui/主题.avi") == true
    self.背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000025)
	self.随机背景 = 取随机启动背景()
	self.进入游戏 = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000436),0,0,3,true,true)
	self.进入游戏:置根(根)
	self.注册账号 = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000438),0,0,3,true,true)
	self.退出游戏 = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000437),0,0,3,true,true)
	self.提示背景 = 精灵类("image/010/42.png")
	self.y=480
	self.提示=false
	self.启动阶段 = "splash_image"
	self.阶段计时 = 0
	self.视频已开始 = false
	tp = 根
	zt=tp.字体表.普通字体
end

function 场景类_标题:显示(dt,x,y)
	更新启动阶段(self, dt)
    local 适配参数 = 取启动界面适配参数()
    local 背景左, 背景上, 背景右, 背景下 = 适配矩形(适配参数,0,0,1024,720)
	if self.启动阶段 == "splash_image" and self.随机背景 ~= nil then
		self.随机背景:置拉伸(背景左,背景上,背景右,背景下)
		self.随机背景:显示(背景左,背景上)
	else
		self.背景:置拉伸(背景左,背景上,背景右,背景下)
		self.背景:显示(背景左,背景上)
		if self.启动阶段 == "theme_video" then
			引擎.显示视频_高级(适配参数.x,适配参数.y,适配参数.w,适配参数.h)
		end
	end
	if (tp.进程==1 or tp.进程==5) and 启动菜单已就绪(self) then
	local 进入左,进入上,进入右,进入下 = 适配矩形(适配参数,850,80,self.进入游戏.按钮.宽度,self.进入游戏.按钮.高度)
	local 注册左,注册上,注册右,注册下 = 适配矩形(适配参数,850,180,self.注册账号.按钮.宽度,self.注册账号.按钮.高度)
	local 退出左,退出上,退出右,退出下 = 适配矩形(适配参数,850,280,self.退出游戏.按钮.宽度,self.退出游戏.按钮.高度)
	更新启动按钮(self.进入游戏,进入左,进入上,进入右,进入下)
	更新启动按钮(self.注册账号,注册左,注册上,注册右,注册下)
	更新启动按钮(self.退出游戏,退出左,退出上,退出右,退出下)
	显示启动按钮(self.进入游戏,进入左,进入上,进入右,进入下)
	显示启动按钮(self.注册账号,注册左,注册上,注册右,注册下)
	显示启动按钮(self.退出游戏,退出左,退出上,退出右,退出下)
	end
	if tp.进程==1 and 启动菜单已就绪(self) then
		if not self.提示 then
			if self.退出游戏:事件判断()  then
				引擎关闭开始()
				return false
			elseif self.注册账号:事件判断()  then
				tp.进程= 5
				if 单机模式 then
					准备单机本地入口()
					tp.提示:写入("#G/已进入单机注册流程。")
				else
					客户端:连接处理("127.0.0.1",8088) --连接服务器
				end
				窗口音效(true)
			-- elseif self.注册账号:事件判断()  then
			-- 	tp.进程= 5
			-- 	客户端:连接处理("127.1.0.1",6001)
			-- 	窗口音效(true)
			elseif self.进入游戏:事件判断()  then
			   tp.进程= 3
			   if 单机模式 then
			   	  tp.提示:写入("#G/单机模式已启用，请选择本地分区进入。")
			   end
			   窗口音效(true)
			end
		end
	if self.提示 then
			local 提示左, 提示上, 提示右, 提示下 = 适配矩形(适配参数,0,0,self.提示背景:取宽度(),self.提示背景:取高度())
			self.提示背景:置拉伸(提示左,提示上,提示右,提示下)
			self.提示背景:显示(提示左,提示上)
			self.y=self.y-0.5
			if self.y<=-221 then
			self.提示=false
			self.y=480
			end
			if 引擎.鼠标弹起(右键) then
			self.提示=false
			self.y=480
			end
		end
	end
end

return 场景类_标题
