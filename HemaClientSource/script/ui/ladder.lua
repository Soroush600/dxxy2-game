--======================================================================--

--======================================================================--
local 系统类_天梯 = class()
local floor = math.floor
local tp,zts,zt
local format = string.format
local insert = table.insert
local tx = 引擎.取大话头像
local qmx = 引擎.取大话模型
function 系统类_天梯:初始化(根)
	self.x = 68
	self.y = 95
	self.xx = 0
	self.yy = 0
	self.注释 = "天梯"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.人物模型 ={}
	tp = 根

	self.窗口时间 = 0
	zts = tp.字体表.道具字体
	zt = tp.字体表.描边字体
	self.进程=1
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('序号控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("卡号输入",0,0,180,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(30)
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(-16777216)
	self.输入框:置文字颜色(-16777216)

	self.数量框 = 总控件:创建输入("数量输入",0,0,180,14)
	self.数量框:置可视(false,false)
	self.数量框:置限制字数(10)
	self.数量框:置数字模式()
	self.数量框:屏蔽快捷键(true)
	self.数量框:置光标颜色(-16777216)
	self.数量框:置文字颜色(-16777216)

end

function 系统类_天梯:打开(数据)
	if self.可视 then
		self.可视 = false
		self.资源组=nil
		return
	else
		insert(tp.窗口_,self)
		local 资源 = tp.资源
		local 按钮 = tp._按钮
		local 自适应 = tp._dh自适应
		self.资源组 = {
			[1] = 资源:载入('cestup.wdf',"网易WDF动画",0x00000037),
			[3] = 按钮.创建(tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000038),0,0,4,true,true),--快速匹配
			[4] = 按钮.创建(tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000038),0,0,4,true,true),--单人
			[5] = 按钮.创建(tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000038),0,0,4,true,true),--三人
			[6] = 按钮.创建(tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000038),0,0,4,true,true),--五人
			[7] = 按钮.创建(tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000038),0,0,4,true,true),--五人
			[9] = 按钮.创建(tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000038),0,0,4,true,true),--取消匹配
		}
        self.人物模型 ={}
		self.人物头像背景 = {}
		self.数据=数据
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self.进程=1
	    self.信息=1
	    self.排行可视 = false
       self.计时 = 0
       self.时间间隔 = 0
       self.是否匹配 = "无匹配"
       self.是否模式 = 0
	end
end

function 系统类_天梯:刷新(数据)
  self.数据 = 数据

end

 function 系统类_天梯:刷新排行(内容)
  self.排行数据 = 内容
 end

function 系统类_天梯:显示(dt,x,y)
	self.焦点 = false
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[3]:显示(self.x + 550,self.y + 60)
	self.资源组[9]:显示(self.x + 550,self.y + 120)
	self.资源组[4]:显示(self.x + 450,self.y + 60)
	self.资源组[5]:显示(self.x + 450,self.y + 90)
	self.资源组[6]:显示(self.x + 450,self.y + 120)
	self.资源组[7]:显示(self.x + 550,self.y + 90)
	tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+93,"兑换奖励")
    tp.字体表.普通字体:置颜色(白色):显示(self.x+470,self.y+63,"单人模式")
    tp.字体表.普通字体:置颜色(白色):显示(self.x+470,self.y+93,"三人模式")
    tp.字体表.普通字体:置颜色(白色):显示(self.x+470,self.y+123,"五人模式")
	tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+122,"取消匹配")

    tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+112,self.y+60,"名称:")
    tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+112,self.y+91,"等级:")
    tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+112,self.y+122,"积分:")

    tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+282,self.y+60,"当前段位:")
    tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+282,self.y+91,"当前帮派:")
    tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+282,self.y+122,"胜场次数:")

	tp.字体表.普通字体:置颜色(绿色):显示(self.x+405,self.y+400,"当前状态："..self.是否匹配)
	if self.是否模式 == 1 then
	tp.字体表.普通字体:置颜色(绿色):显示(self.x+200,self.y+400,"当前模式：单人模式")
    elseif self.是否模式 == 3 then
    tp.字体表.普通字体:置颜色(绿色):显示(self.x+200,self.y+400,"当前模式：三人模式")
    elseif self.是否模式 == 5  then
    tp.字体表.普通字体:置颜色(绿色):显示(self.x+200,self.y+400,"当前模式：五人模式")
     else
       tp.字体表.普通字体:置颜色(绿色):显示(self.x+200,self.y+400,"当前模式：无模式")
    end

	local  rw = tp.队伍[1]
    tp.字体表.普通字体:置颜色(红色):显示(self.x+170,self.y+63,rw.名称)
    tp.字体表.普通字体:置颜色(黄色):显示(self.x+345,self.y+95,rw.帮派)
    tp.字体表.普通字体:置颜色(黄色):显示(self.x+380,self.y+125,"0")
    tp.字体表.普通字体:置颜色(红色):显示(self.x+170,self.y+94,rw.转生.."转"..rw.等级)
    tp.字体表.普通字体:置颜色(黄色):显示(self.x+175,self.y+125,rw.积分组.天梯) ----暂留待取积分

    local 数据名称 = "天梯"
    if self.排行数据~= nil then
	    for n=1,#self.排行数据[数据名称] do
			if n<=5 then
		      tp.字体表.普通字体:置颜色(绿色):显示(self.x+90+n*120-125,self.y+312,self.排行数据[数据名称][n].名称)--+n*120-35
		      tp.字体表.普通字体:置颜色(红色):显示(self.x+90+n*120-125,self.y+332,self.排行数据[数据名称][n].等级)
		      tp.字体表.普通字体:置颜色(黄色):显示(self.x+100+n*120-130,self.y+350,self.排行数据[数据名称][n].积分)
		      tp.字体表.普通字体粗:置颜色(黑色):显示(self.x+90+n*120-130,self.y+365,"胜0/败0")
		      local s = qmx(self.排行数据[数据名称][n].模型)
			  self.人物模型 = tp.资源:载入(s[5],"网易WDF动画",s[1])
			  if self.人物模型==nil then
			  else
			  self.人物模型:更新(dt)
              self.人物模型:显示(self.x+105+n*121-130,self.y+275)
              end
            end
		end
    end





    if self.数据.积分 <= 100 then
    tp.字体表.普通字体:置颜色(白色):显示(self.x+350,self.y+63,"倔强青铜") ----暂留待取段位
    elseif  self.数据.积分 > 100 and self.数据.积分 <=300 then
   	tp.字体表.普通字体:置颜色(绿色):显示(self.x+350,self.y+63,"秩序白银") ----暂留待取段位
   	elseif  self.数据.积分 > 300 and self.数据.积分 <=500 then
    tp.字体表.普通字体:置颜色(黄色):显示(self.x+350,self.y+63,"荣耀黄金") ----暂留待取段位
    elseif  self.数据.积分 > 500 and self.数据.积分 <=1000 then
    tp.字体表.普通字体:置颜色(蓝色):显示(self.x+350,self.y+63,"尊贵铂金") ----暂留待取段位
    elseif  self.数据.积分 > 1000 and self.数据.积分 <=3000 then
    tp.字体表.普通字体:置颜色(紫色):显示(self.x+350,self.y+63,"永恒钻石") ----暂留待取段位
    elseif  self.数据.积分 > 3000 and self.数据.积分 <=5000 then
    tp.字体表.普通字体:置颜色(红色):显示(self.x+350,self.y+63,"至尊星耀") ----暂留待取段位
    elseif  self.数据.积分 > 5000 then
    tp.字体表.普通字体:置颜色(0xffcbb55b):显示(self.x+350,self.y+63,"最强王者") ----暂留待取段位
    end
    if tp.队伍[1].模型~=nil then
		local x = tx(tp.队伍[1].模型)
		self.人物头像背景[1] = tp.资源:载入(x[5],"网易WDF动画",x[2])
		x = nil
	end
	self.人物头像背景[1]:更新(x,y)
    self.人物头像背景[1]:显示(self.x+40,self.y+60) ---天梯角色头像位置

	if self.资源组[3]:事件判断() then
	  self.计时 = os.time()
	 发送数据(100.18,{匹配=1})
     --self.进程=3
    elseif self.资源组[9]:事件判断() then
     发送数据(100.18,{匹配=0})
      self.进程=1
    elseif self.资源组[7]:事件判断() then
     发送数据(3779)
	elseif self.资源组[4]:事件判断() then
		--print(11111)
		 发送数据(100.17,{模式=1})
	elseif self.资源组[5]:事件判断() then
         发送数据(100.17,{模式=3})
	elseif self.资源组[6]:事件判断() then
         发送数据(100.17,{模式=5})
  --   elseif self.资源组[10]:事件判断() then
  --      if self.排行可视 then
		-- 	self.排行可视 = false
		-- else

		-- 	 self.排行可视=true
		-- 	 发送数据(100.19)

		-- end


	end



if self.进程 == 1 then
	--  print("生效")
tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"快速匹配")
self.是否匹配 = "无匹配"
end


if self.进程 == 3 then
	 self.是否匹配 = "匹配中"

      self.时间间隔 = os.time()-self.计时
         tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中")
         tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中")
        if self.时间间隔 == 1 then
		tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中.")
	    elseif self.时间间隔 == 2 then
	    tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中..")
	    elseif self.时间间隔 == 3 then
	    tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中...")
	    elseif self.时间间隔 == 4 then
	    tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中....")
	    elseif self.时间间隔 == 5 then
	    tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中.....")
	    elseif self.时间间隔 >= 6 then
	    tp.字体表.普通字体:置颜色(白色):显示(self.x+570,self.y+62,"匹配中......")
	    self.计时 = os.time()
	  end
end

end

function 系统类_天梯:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 系统类_天梯:初始移动(x,y)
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

function 系统类_天梯:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 系统类_天梯