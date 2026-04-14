--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_退出 = class()
local tp,zts,zts1

function 场景类_退出:初始化(根)
	self.x = 335
	self.y = 全局游戏高度-500
	self.xx = 0
	self.yy = 0
	self.注释 = "退出"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	tp = 根
	self.资源组 = {
		[1] = 资源:载入('dhxui.wdf',"网易WDF动画",0x00000441),
		[2] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000082),0,0,3,true,true,"到主画面"),
		[3] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000082),0,0,3,true,true,"退出游戏"),
		[4] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000082),0,0,3,true,true,"继续游戏"),
	}
	-- zts = tp.字体表.普通字体
	-- zts1 = tp.字体表.普通字体
	-- self.窗口时间 = 0
	self.资源组[2]:置偏移(5,-3)
	self.资源组[3]:置偏移(5,-3)
	self.资源组[4]:置偏移(5,-3)
end

function 场景类_退出:打开()
	if self.可视 then
		self.可视 = false
	else

	    tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 场景类_退出:显示(dt,x,y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	 if self.资源组[3]:事件判断() then--退出
	 	引擎关闭开始()
	 elseif self.资源组[2]:事件判断() then--到主画面
	 	客户端:断开()
		tp.缓冲:取随机背景()
		引擎.置宽高(800,600)
		tp.缓冲.i=1
		tp.缓冲.n=1
	 	tp.进程=0
	 	tp.进程2 = 0
	 	self.可视 = false
	 elseif self.资源组[4]:事件判断() then--继续游戏
	 	tp.进程2 = 0
	 	self.可视 = false
	 end
	self.焦点 = false
	local 临时宽度 = 1024/2-200
	local 临时高度 = 720/2-130
	self.资源组[1]:显示(临时宽度-80,临时宽度-130)
	self.资源组[2]:显示(临时宽度+130,临时宽度+120,nil,3)
	self.资源组[3]:显示(临时宽度+300,临时宽度+120,nil,3)
	self.资源组[4]:显示(临时宽度-40,临时宽度+120,nil,3)


end

return 场景类_退出
