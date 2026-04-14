local 场景类_缓冲 = class()
local tp
local 精灵类 = require("script/resources/gge_sprite_class")
local 启动界面适配 = require("script/bootstrap/start_ui_adapter")
local 取启动界面适配参数 = 启动界面适配.取启动界面适配参数
local 适配矩形 = 启动界面适配.适配矩形

function 场景类_缓冲:初始化(root)
	tp=root
	self:取随机背景()
	self.progressbar = 精灵类("wdf/sui/02.png")
    self.sdw = 精灵类("wdf/sui/03.png")
    self.logo = 精灵类("wdf/sui/12.png")
	self.i=1
	self.n=1

end
function 场景类_缓冲:取随机背景()
	local xl=取随机数(1,5)
	if xl==1 then
	self.background = 精灵类("wdf/sui/4.png")
	elseif xl==2 then
	self.background = 精灵类("wdf/sui/5.png")
	elseif xl==3 then
	self.background = 精灵类("wdf/sui/6.png")
	elseif xl==4 then
	self.background = 精灵类("wdf/sui/7.png")
	elseif xl==5 then
	self.background = 精灵类("wdf/sui/8.png")
	elseif xl==6 then
	self.background = 精灵类("wdf/sui/9.png")
	elseif xl==7 then
	self.background = 精灵类("wdf/sui/10.png")
	end
end

function 场景类_缓冲:显示(dt,x, y)
    local 适配参数 = 取启动界面适配参数()
    local 背景左, 背景上, 背景右, 背景下 = 适配矩形(适配参数,0,0,1024,720)
    self.background:置拉伸(背景左,背景上,背景右,背景下)
    self.background:显示(背景左,背景上)
    local 底条左, 底条上, 底条右, 底条下 = 适配矩形(适配参数,145,640,self.sdw:取宽度(),self.sdw:取高度())
    self.sdw:置拉伸(底条左,底条上,底条右,底条下)
    self.sdw:显示(底条左,底条上)
    local 标识左, 标识上, 标识右, 标识下 = 适配矩形(适配参数,0,0,self.logo:取宽度(),self.logo:取高度())
    self.logo:置拉伸(标识左,标识上,标识右,标识下)
    self.logo:显示(标识左,标识上)
    self.progressbar:置区域(0,0,self.i,10)
    local 进度左, 进度上, 进度右, 进度下 = 适配矩形(适配参数,230,660,self.i,10)
    self.progressbar:置拉伸(进度左,进度上,进度右,进度下)
    self.progressbar:显示(进度左,进度上)

    if self.i~=nil then
		for i=1,3 do
			self.i=self.i+2
			if self.i>=597 then
				self.i=597
				self.n=self.n+1
				if self.n>300 then
				      self.i=1
				      self.n=1
				     --引擎.置宽高(640,480)
				     tp.进程=1

				      -- if tp.音乐开启 then
				      --   tp.音乐:播放(true)
				      --   tp.音乐:置音量(游戏音量)
				      -- end

					if 动态加密文本 ~="" and  动态加密文本 ~=nil then
						检测开启=1
					end
					break
				end
			end
		end
    end
end

return 场景类_缓冲
