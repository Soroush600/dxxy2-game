--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_注册 = class()
local tp
local zts
local bw = require("gge_bounding_box")(0,0,100,19)
local function 准备单机本地入口()
	当前状态 = true
	if 客户端 ~= nil then
		客户端.连接结果 = true
		客户端.使用本地服务 = true
	end
end
local 代理表 = {
"8888",--这里改注册码



}
function 场景类_注册:初始化(根)
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应
	self.background = 图像类("image/011/72.png")
	self.退出=按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000163),0,0,3,true,true)
	self.注册=按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000082),0,0,3,true,true,"立刻注册")
	self.下拉=按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x0000044),0,0,3,true,true)
	self.下拉背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000417)
	self.选中背景1=自适应.创建(4,1,100,19,1,3,nil,20)
	self.选中背景2=自适应.创建(5,1,100,19,1,3,nil,20)
	self.注册:置偏移(5,-3)
	tp = 根
	zts = tp.字体表.普通字体_
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('创建控件')
	总控件:置可视(true,true)
	self.账号输入框 = 总控件:创建输入("账号输入",0,0,240,14,根)
	self.账号输入框:置可视(true,true)
	self.账号输入框:置限制字数(12)
	self.账号输入框:置光标颜色(0xFFFF0000)
	self.账号输入框:置文字颜色(白色)
	self.密码输入框 = 总控件:创建输入("密码输入",0,0,200,14,根)
	self.密码输入框:置可视(true,true)
	self.密码输入框:置限制字数(12)
	self.密码输入框:置光标颜色(0xFFFF0000)
	self.密码输入框:置文字颜色(白色)
	self.确定密码输入框 = 总控件:创建输入("密码确定",0,0,200,14,根)
	self.确定密码输入框:置可视(true,true)
	self.确定密码输入框:置限制字数(12)
	self.确定密码输入框:置光标颜色(0xFFFF0000)
	self.确定密码输入框:置文字颜色(白色)
	self.安全码输入框 = 总控件:创建输入("安全码",0,0,200,14,根)
	self.安全码输入框:置可视(true,true)
	self.安全码输入框:置限制字数(9)
	self.安全码输入框:置数字模式()
	self.安全码输入框:置光标颜色(0xFFFF0000)
	self.安全码输入框:置文字颜色(白色)
	self.邀请输入框 = 总控件:创建输入("邀请码输入",0,0,240,14,根)
	self.邀请输入框:置可视(true,true)
	self.邀请输入框:置限制字数(12)
	self.邀请输入框:置光标颜色(0xFFFF0000)
	self.邀请输入框:置文字颜色(白色)



	self.默认区=tonumber(f函数.读配置(程序目录.."配置.ini","账号信息","注册选区"))
	self.账号输入焦点 = false
	self.密码输入焦点 = false
	self.确定密码输入焦点=false
	self.安全码输入框焦点=false
	self.邀请输入焦点=false
	self.账号输入框:置文本("请输入账号")
	self.密码输入框:置文本("请输入密码")
	self.确定密码输入框:置文本("请确认密码")
	self.安全码输入框:置文本("请输入安全码")
	self.邀请输入框:置文本("请输入注册码")
	self.限制=0
	self.服务器数据={
	{名称="隐星之墟",新区=false,状态=1,开区=false,ip="127.0.0.1",端口=8088},
	{名称="奔日之城",新区=false,状态=1,开区=false,ip="127.0.0.1",端口=8088},
	{名称="流云之巅",新区=true,状态=1,开区=true,ip="127.0.0.1",端口=8088},
	-- [2]={名称="生如夏花",新区=true,状态=1,开区=true,ip="127.0.0.1",端口=6000},
    -- [3]={名称="春暖花开",新区=false,状态=1,开区=false,ip="103.45.174.195",端口=4502},
    -- [4]={名称="生如夏花",新区=false,状态=1,开区=false,ip="103.45.174.195",端口=4503},
	}
    self.默认选区=3
    self.下拉开关=false

end
function 场景类_注册:切换选区(选区)
	self.下拉开关=false
	self.默认选区=选区
	客户端:断开()
	self.限制=self.限制+1
	if self.限制>10 then
	引擎关闭开始()
		return false
	end
	if 单机模式 then
		准备单机本地入口()
		tp.提示:写入("#G/已切换本地注册分区：" .. self.服务器数据[self.默认选区].名称)
	else
		客户端:连接处理(self.服务器数据[self.默认选区].ip,self.服务器数据[self.默认选区].端口)
	end
	--窗口音效(false)
end
function 场景类_注册:显示(dt,x,y)
    self.background:显示(260,50)
	self.退出:更新(x,y)
	self.注册:更新(x,y)
	self.下拉:更新(x,y)
	self.注册:显示(430,340,nil,3)
	self.退出:显示(590,135)
	self.下拉:显示(564,163)

	zts:置颜色(绿色)
	zts:显示(470,165,self.服务器数据[self.默认选区].名称)
	self.账号输入框:置坐标(433,194)
	self.密码输入框:置坐标(433,225)
	self.确定密码输入框:置坐标(433,255)
	self.安全码输入框:置坐标(433,285)
	self.邀请输入框:置坐标(433,315)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.下拉开关==true then
	   self.下拉背景:显示(450,178)
	   for i=1,#self.服务器数据 do
	   	bw:置坐标(455,165+i*20)
	   	if bw:检查点(x,y) then
	   	    self.选中背景1:显示(455,162+i*20)
	   	    if 引擎.鼠标弹起(左键) then
	   	        self:切换选区(i)
	   	    end
	   	end
	   	zts:显示(455,165+i*20,self.服务器数据[i].名称)
	   end
	end
	if self.退出:事件判断() then
		客户端:断开()
		self.限制=self.限制+1
	   tp.进程=1
	   窗口音效(false)
	   if self.限制>5 then
			引擎关闭开始()
			return false
	   end
	elseif self.下拉:事件判断() then
	    if self.下拉开关==false then
	        self.下拉开关=true
	    else
	    	self.下拉开关=false
	    end
	end
	if self.账号输入框._输入焦点 then
	    if self.账号输入框:取文本()== "请输入账号" then
	       self.账号输入框:置文本("")
	    end
	elseif self.密码输入框._输入焦点 then
	    if self.密码输入框:取文本()== "请输入密码" then
	       self.密码输入框:置文本("")
	    end
	elseif self.确定密码输入框._输入焦点 then
	    if self.确定密码输入框:取文本()== "请确认密码" then
	       self.确定密码输入框:置文本("")
	    end
	elseif self.安全码输入框._输入焦点 then
	    if self.安全码输入框:取文本()== "请输入安全码" then
	       self.安全码输入框:置文本("")
	    end

	elseif self.邀请输入框._输入焦点 then
	    if self.邀请输入框:取文本()== "请输入注册码" then
	       self.邀请输入框:置文本("")
	    end
	end
	if self.安全码输入框._输入焦点 then
	    tp.提示:自定义(x-62,y+10,"#R/做为游戏内物品锁，请认真填写。")
	end
	if 引擎.按键弹起(键盘符号.tab) then
		if self.账号输入焦点 then
			self.账号输入框:置焦点(false)
			self.密码输入框:置焦点(true)
			self.确定密码输入框:置焦点(false)
			self.账号输入焦点 = false
			self.密码输入焦点 = true
			self.确定密码输入焦点 = false
			self.邀请输入焦点 = false
		elseif self.密码输入焦点 then
			self.密码输入框:置焦点(false)
			self.确定密码输入框:置焦点(true)
			self.账号输入框:置焦点(false)
			self.账号输入焦点 = false
			self.密码输入焦点 = false
			self.确定密码输入焦点 = true
			self.邀请输入焦点 = false
		elseif self.确定密码输入焦点 then
			self.密码输入框:置焦点(false)
			self.确定密码输入框:置焦点(false)
			self.邀请输入框:置焦点(true)
			self.账号输入焦点 = false
			self.密码输入焦点 = false
			self.确定密码输入焦点 = false
			self.邀请输入焦点 = true

		else
		self.账号输入框:置焦点(true)
		self.账号输入焦点 = true
		end
	end
	if self.注册:事件判断()then




		if self.账号输入框:取文本()=="" or self.密码输入框:取文本()=="" or self.确定密码输入框:取文本()=="" then
			tp.提示:写入("#Y/请先输入账号或密码或确认密码")
			return 0
		elseif self.安全码输入框:取文本()=="" then
			tp.提示:写入("#Y/请先输入安全码")
			return 0
		elseif #self.账号输入框:取文本() <6 or #self.密码输入框:取文本() <6 or #self.确定密码输入框:取文本() <6  then
			tp.提示:写入("#Y/账号或密码或确认密码格式不正确")
			return 0
		elseif self.密码输入框:取文本() ~= self.确定密码输入框:取文本() then
			tp.提示:写入("#Y/请检查密码与确认密码是否一致")
			return 0
		elseif self.账号输入框:取文本()=="请输入账号" then
			return
		elseif self.密码输入框:取文本()=="请输入密码" then
			return
		elseif self.安全码输入框:取文本()=="请输入安全码" then
			return








		else
			local 邀请码 = self.邀请输入框:取文本()
			local 安全 = self.安全码输入框:取文本()
			local 通过 = false

			--for i=1,#代理表 do
			--	if 代理表[i]==邀请码 then
				   通过=true
			--	end
			--end
			if 通过==true then
				系统参数.账号=self.账号输入框:取文本()
				系统参数.密码=self.密码输入框:取文本()
				f函数.写配置(程序目录.."配置.ini","账号信息","账号",系统参数.账号)
				f函数.写配置(程序目录.."配置.ini","账号信息","密码",系统参数.密码)
				客户端:发送数据(34,版本..fgc..系统参数.账号..fgc..系统参数.密码..fgc..f函数.取硬盘序列号()..fgc..邀请码..fgc..fgc..安全)
			else
				tp.提示:写入("#Y/请输入正确的注册码！")
			end

		end
	end
end

return 场景类_注册

