
local 烧香界面 = class()
local insert = table.insert
local tp
local zt,zts
local min = math.min
local floor = math.floor
function 烧香界面:初始化(根)
	self.ID = 501
	self.x = 110
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "烧香界面"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
end

function 烧香界面:打开(内容)
	if self.可视 then
		--self.窗口时间 = 0
		self.可视 = false

		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.x = 全局游戏宽度/2-200
		self.y = 全局游戏高度/2-250
		insert(tp.窗口_,self)
		self:加载数据()
		self.数据=内容

		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    窗口音效(true)
	    self.可视 = true
	    --窗口音效(self.可视)
	end
end



function 烧香界面:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1] = 资源:载入("image/000/41.png","图片"),
	[2] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
    [3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"取消供奉"),
    [4] = 资源:载入('cestup.wdf',"网易WDF动画",0x00000051),--经验条
	}
	for n=2,3 do
	 	self.资源组[n]:绑定窗口_(501)
	end
 	self.资源组[3]:置偏移(6,-4)
	zt=tp.字体表.汉仪楷体14号
	zts=tp.字体表.汉仪楷体16号
end
function 烧香界面:刷新任务(内容)
   self.数据=内容
end
function 烧香界面:显示(dt,x,y)
	self.焦点 = false
    tp.场景.人物:停止移动()
    self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+298,self.y+46)
	self.资源组[3]:显示(self.x+125,self.y+420,nil,3)
	self.资源组[2]:更新(x,y)
    self.资源组[3]:更新(x,y)
	if self.数据.烧香开关 == true then
		self.资源组[4]:显示(self.x+69,self.y+403)
		self.资源组[4]:置区域(0,0,min(floor((os.time()-self.数据.任务数据.起始) / 900 * 180),180),12)
		local 计数=0
		if os.time()-self.数据.任务数据.起始>=90 and os.time()-self.数据.任务数据.起始<=179 then
			计数=计数+1
		elseif os.time()-self.数据.任务数据.起始>=180 and os.time()-self.数据.任务数据.起始<=269 then
			计数=计数+2
		elseif os.time()-self.数据.任务数据.起始>=270 and os.time()-self.数据.任务数据.起始<=359 then
			计数=计数+3
		elseif os.time()-self.数据.任务数据.起始>=360 and os.time()-self.数据.任务数据.起始<=449 then
			计数=计数+4
		elseif os.time()-self.数据.任务数据.起始>=450 and os.time()-self.数据.任务数据.起始<=539 then
			计数=计数+5
		elseif os.time()-self.数据.任务数据.起始>=540 and os.time()-self.数据.任务数据.起始<=629 then
			计数=计数+6
		elseif os.time()-self.数据.任务数据.起始>=630 and os.time()-self.数据.任务数据.起始<=719 then
			计数=计数+7
		elseif os.time()-self.数据.任务数据.起始>=720 and os.time()-self.数据.任务数据.起始<=809 then
			计数=计数+8
		elseif os.time()-self.数据.任务数据.起始>=810 and os.time()-self.数据.任务数据.起始<=899 then
			计数=计数+9
		elseif os.time()-self.数据.任务数据.起始>=900  then
			计数=10
	    end
	    zts:置颜色(白色)
        zts:显示(self.x+150,self.y+403,计数.."/10")
	end
	zts:置颜色(0xffcbb55b)
	zts:显示(self.x+95,self.y+335,"供奉次数:")
	zts:显示(self.x+95,self.y+362,"拥有香火:")
	zts:显示(self.x+184,self.y+337,self.数据.烧香次数.."/3")
	zts:显示(self.x+184,self.y+364,self.数据.道具)
	zt:置颜色(白色)
	zt:显示(self.x+145,self.y+102,"随机物品奖励(10/次)")
	if self.资源组[2]:事件判断() then
		if self.数据.烧香开关 == true then
	    	tp.提示:写入("你正在供奉香火，请务关闭此界面#17")
	    else
	      self:打开()
	    end
	elseif self.资源组[3]:事件判断() then
	    if self.数据.烧香开关 == true then
	    发送数据(73.1)
	    self.数据.烧香开关=false
	    self:打开()
	    end
	end
	if (os.time()-self.数据.任务数据.起始)>= 901 then
    	self.数据.烧香开关=false
    	self:打开()
    end
	--print(x-self.x,y-self.y)
end

function 烧香界面:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 烧香界面:初始移动(x,y)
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

function 烧香界面:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 烧香界面
