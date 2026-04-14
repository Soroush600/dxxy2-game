--======================================================================--

--======================================================================--
local 系统类_会卡会员 = class()
local floor = math.floor
local tp,zts1231
local format = string.format
local insert = table.insert
local tx = 引擎.取头像

function 系统类_会卡会员:初始化(根)
	self.x = 68
	self.y = 95
	self.xx = 0
	self.yy = 0
	self.注释 = "会卡会员"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	tp = 根
	self.窗口时间 = 0
	zts1231 = tp.字体表.普通字体
end

function 系统类_会卡会员:打开(数据)
	if self.可视 then
		self.可视 = false
		self.资源组=nil
		return
	else

		insert(tp.窗口_,self)
		local 资源 = tp.资源
		local 按钮 = tp._按钮
		local 自适应 = tp._dh自适应1
		self.资源组 = {
		[1] = 资源:载入("image/000/39.png","图片"),
        [2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭按钮
        [3] = 按钮.创建(自适应.创建(12,4,100,26,1,3),0,0,4,true,true,"月 卡 奖 励"),
        [4] = 按钮.创建(自适应.创建(12,4,100,26,1,3),0,0,4,true,true,"修 罗 奖 励"),
        [5] = 按钮.创建(自适应.创建(12,4,100,26,1,3),0,0,4,true,true,"寻 芳 奖 励"),
        [6] = 按钮.创建(自适应.创建(12,4,100,26,1,3),0,0,4,true,true,"地 宫 奖 励"),
        [7] = 按钮.创建(自适应.创建(12,4,100,26,1,3),0,0,4,true,true,"雁 塔 奖 励"),
		[8] = 按钮.创建(自适应.创建(12,4,100,26,1,3),0,0,4,true,true,"孤 竹 奖 励"),
		[9] =  图像类("image/007/14.png"),--月卡
        [10] = 图像类("image/007/4.png"),--经验
        [11] = 图像类("image/007/12.png"),--银票
        [12] = 图像类("image/007/11.png"),--帮派贡献
        [13] = 图像类("image/007/13.png"),--黄色亲密

        [14] = 图像类("image/007/51.png"),--随便
        [15] = 图像类("image/007/10.png"),--落魂啥

        [16] = 图像类("image/007/20.png"),--165韭菜
        [17] = 图像类("image/007/15.png"),--九段毡

        [18] = 图像类("image/007/18.png"),--紫色亲密
        [19] = 图像类("image/007/19.png"),--150韭菜

        [20] = 图像类("image/007/20.png"),--165韭菜
        [21] = 图像类("image/007/16.png"),--红色亲密

        [22] = 图像类("image/007/10.png"),--落魂啥
        [23] = 图像类("image/007/15.png"),--九段毡
        --[12] = 资源:载入('登陆资源.wdf',"网易WDF动画",0xD06DDC41),
		}
        self.资源组[3]:置偏移(0,3)
		self.资源组[4]:置偏移(0,3)
		self.资源组[5]:置偏移(0,3)
		self.资源组[6]:置偏移(0,3)
		self.资源组[7]:置偏移(0,3)
		self.资源组[8]:置偏移(0,3)
		self.数据=数据


		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self.进程=1
	    self.信息=1
	end
end

function 系统类_会卡会员:刷新(数据)
		self.进程 = 数据.进程
		self.时间 = 数据.时间
end

function 系统类_会卡会员:刷新1(内容)
		self.月卡激活=内容
        self.每日月卡奖励=内容.每日月卡奖励
        self.修罗=内容.修罗
        self.寻芳=内容.寻芳
        self.地宫=内容.地宫
        self.大雁塔=内容.大雁塔
        self.孤竹=内容.孤竹
        self.日期提示=内容.日期提示
        self.时间提示=内容.时间提示
        self.月卡时间限制=内容.月卡时间限制
        self.当前时间=内容.当前时间
end

function 系统类_会卡会员:显示(dt,x,y)
    self.焦点 = false
    self.资源组[2]:更新(x,y)
    self.资源组[3]:更新(x,y)
    self.资源组[4]:更新(x,y)
    self.资源组[5]:更新(x,y)
    self.资源组[6]:更新(x,y)
    self.资源组[7]:更新(x,y)
    self.资源组[8]:更新(x,y)
    --self.资源组[9]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y-10)
	self.资源组[2]:显示(self.x+531,self.y-9)
	self.资源组[3]:显示(self.x+68,self.y+70,nil,6)
	self.资源组[4]:显示(self.x+68,self.y+120,nil,6)
	self.资源组[5]:显示(self.x+68,self.y+170,nil,6)
	self.资源组[6]:显示(self.x+68,self.y+220,nil,6)
	self.资源组[7]:显示(self.x+68,self.y+270,nil,6)
	self.资源组[8]:显示(self.x+68,self.y+320,nil,6)
    for i=1,6 do
    	self.资源组[9]:显示(self.x+200,self.y+13+i*50)
	    self.资源组[10]:显示(self.x+260,self.y+13+i*50)
	    self.资源组[11]:显示(self.x+320,self.y+13+i*50)
    end


    self.资源组[12]:显示(self.x+380,self.y+63)
	self.资源组[13]:显示(self.x+440,self.y+63)
	self.资源组[14]:显示(self.x+380,self.y+113)
	self.资源组[15]:显示(self.x+440,self.y+113)
	self.资源组[16]:显示(self.x+380,self.y+163)
	self.资源组[17]:显示(self.x+440,self.y+163)
	self.资源组[18]:显示(self.x+380,self.y+213)
	self.资源组[19]:显示(self.x+440,self.y+213)
	self.资源组[20]:显示(self.x+380,self.y+263)
	self.资源组[21]:显示(self.x+440,self.y+263)
	self.资源组[22]:显示(self.x+380,self.y+313)
	self.资源组[23]:显示(self.x+440,self.y+313)
	zts1231:置颜色(0xFFBBA54B)
	zts1231:显示(self.x+166,self.y+22,"你的月卡于:")
	zts1231:置颜色(红色)
    if self.月卡时间限制~=nil then
	zts1231:显示(self.x+247,self.y+22,self.日期提示)
	zts1231:显示(self.x+348,self.y+22,self.时间提示)
    end
	zts1231:置颜色(0xFFBBA54B)
	zts1231:显示(self.x+410,self.y+22,"前有效！")
	if self.资源组[2]:事件判断() then
	   self:打开()
	  return false
	elseif self.资源组[3]:事件判断() then
	    发送数据(104.3)
	elseif self.资源组[4]:事件判断() then--修罗
		if self.修罗>= 100 then
	        发送数据(105.1)
	    else
	        tp.提示:写入("#Y/你的修罗次数不够100次，请做够次数再来吧!#35")
	    end
	elseif self.资源组[5]:事件判断() then--寻芳
		if self.寻芳>= 1 then
	        发送数据(105.2)
	    else
	        tp.提示:写入("#Y/你的寻芳次数不够，请做够次数再来吧!#35")
	    end
	elseif self.资源组[6]:事件判断() then--地宫
	    if self.地宫>= 1 then
	        发送数据(105.3)
	    else
	        tp.提示:写入("#Y/你的地宫次数不够，请做够次数再来吧!#35")
	    end
	elseif self.资源组[7]:事件判断() then--雁塔
	    if self.大雁塔>= 1 then
	        发送数据(105.4)
	    else
	        tp.提示:写入("#Y/你的大雁塔次数不够，请做够次数再来吧!#35")
	    end
	elseif self.资源组[8]:事件判断() then--孤竹
	    if self.孤竹>= 1 then
	        发送数据(105.5)
	    else
	        tp.提示:写入("#Y/你的孤竹城次数不够，请做够次数再来吧!#35")
	    end

	end
	--print(x-self.x,y-self.y)
    if self.资源组[3]:是否选中(x,y)  then
		tp.提示:自定义(x-42,y-27,"#Y/当前每日月卡领取次数".. self.每日月卡奖励.."#Y//1")
	elseif self.资源组[4]:是否选中(x,y)  then
		tp.提示:自定义(x-42,y-27,"#Y/已完成修罗次数".. self.修罗.."#Y//1200")
	elseif self.资源组[5]:是否选中(x,y)  then
		tp.提示:自定义(x-42,y-27,"#Y/已完成寻芳次数".. self.寻芳.."#Y//1")
	elseif self.资源组[6]:是否选中(x,y)  then
		tp.提示:自定义(x-42,y-27,"#Y/已完成地宫次数".. self.地宫.."#Y//1")
	elseif self.资源组[7]:是否选中(x,y)  then
		tp.提示:自定义(x-42,y-27,"#Y/已完成大雁塔次数".. self.大雁塔.."#Y//1")
	elseif self.资源组[8]:是否选中(x,y)  then
		tp.提示:自定义(x-42,y-27,"#Y/已完成孤竹城次数".. self.孤竹.."#Y//2")

    end
end

function 系统类_会卡会员:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y) then
		return true
	end
end

function 系统类_会卡会员:初始移动(x,y)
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

function 系统类_会卡会员:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 系统类_会卡会员
