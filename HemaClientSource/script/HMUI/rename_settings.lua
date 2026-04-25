-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-19 12:27:25
local 修改名称 = class()
local insert = table.insert
local tp,s,ss,sss
local qmx = 引擎.取大话战斗模型
function 修改名称:初始化(根)
	self.ID = 78
	self.x = (全局游戏宽度-451)/2
	self.y = (全局游戏高度-336)/2
	self.xx = 0
	self.yy = 0
	self.注释 = "修改名称"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.功能夹=2
	tp = 根
	s=tp.字体表.普通字体__
	ss=tp.字体表.人物字体
end

function 修改名称:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		self.修改名称:置焦点(false)
		self.修改名称:置可视(false,false)
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		 self.可修改=false
		insert(tp.窗口_,self)
		self:许可序号()
		self:加载数据()
		self.修改名称:置可视(true,true)
	    self.修改名称:置文本("")
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end


function 修改名称:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local zy = qmx(tp.队伍[1].模型)

	self.资源组={
	[1]=资源:载入('xjzy.wdf',"网易WDF动画",0x66CC4A29),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] =按钮.创建(资源:载入('dhdhss.wdf',"网易WDF动画",0x3AC3D5DF),0,0,3,true,true,"徽  章"),--关闭
	[4] = 按钮.创建(资源:载入('dhdhss.wdf',"网易WDF动画",0x3AC3D5DF),0,0,3,true,true,"修改名称"),--关闭
	[5] = 按钮(自适应.创建(13,4,53,16,1,3),0,0,3,true,true,"购买徽章"),
	[6]=资源:载入('xjzy.wdf',"网易WDF动画",0x66CC5A29),--会章
	[7]=资源:载入('xjzy.wdf',"网易WDF动画",0x66CC3A29),--修改名字
	[8]=图像类("wdf/sui/01.png"),
	[9]=图像类("wdf/sui/01.png"),
	[10] = 按钮(自适应.创建(13,4,76,16,1,3),0,0,3,true,true,"检查修改名称"),
	[11] = 按钮(自适应.创建(13,4,53,16,1,3),0,0,3,true,true,"快捷购买"),
	[12] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true,"修 改"),
	[13] =资源:载入(zy[8],"网易WDF动画",zy[5]),



	}
	for k=2,2 do
	self.资源组[k]:绑定窗口_(self.ID)
	end


	self.资源组[3]:置偏移(10,0)
	self.资源组[5]:置偏移(-8,-1)
	self.资源组[10]:置偏移(-8,-1)
	self.资源组[11]:置偏移(-8,1)
	self.资源组[12]:置偏移(8,-2)
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('修改名称')
	总控件:置可视(true,true)
	self.修改名称 = 总控件:创建输入("改名",0,0,136,17)
	self.修改名称:置可视(false,false)
	self.修改名称:置限制字数(12)
	self.修改名称:屏蔽快捷键(true)
	self.修改名称:置光标颜色(0xffffffff)
	self.修改名称:置文字颜色(0xffffffff)

end


function 修改名称:许可序号( 内容 )
	local 许可 =内容
	if self.许可~=""then
	  self.可修改=true
	end

end

function 修改名称:显示(dt,x,y)
	self.焦点 = false
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y,self.功能夹~=1)
	self.资源组[4]:更新(x,y,self.功能夹~=2)
	self.资源组[5]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[11]:更新(x,y)
	self.资源组[12]:更新(x,y)
	self.资源组[13]:更新(dt)


	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+426,self.y+4)
	self.资源组[3]:显示(self.x+236,self.y+43,nil,3)
	self.资源组[4]:显示(self.x+329,self.y+43,nil,3)
	self.资源组[5]:显示(self.x+350,self.y+293,nil,4)
	self.资源组[13]:显示(self.x+120,self.y+210)
	----------------------------------------------------------
	if tp.队伍[1].转生==0 then
	ss:置颜色(ARGB(180,0,255,0))
	elseif tp.队伍[1].转生==1 then
	ss:置颜色(ARGB(170,250,120,20))
	elseif tp.队伍[1].转生==2 then
	ss:置颜色(ARGB(200,0,255,255))
	elseif tp.队伍[1].转生==3 then
	ss:置颜色(ARGB(200,178,34,34))
	end
	if tp.队伍[1].飞升~=nil then
	ss:置颜色(ARGB(200,75,0,108))
    end
	ss:显示(self.x+90,self.y+230,tp.队伍[1].名称)
	---------------------------------------------------------------------
    if self.资源组[2]:事件判断()then
         self:打开()
	    return
	end
	if self.资源组[3]:事件判断()then
	    self.功能夹=1
    elseif self.资源组[4]:事件判断()then
        self.功能夹=2
    elseif self.资源组[5]:事件判断()then

		if tp.窗口.商店.可视 then
		   if tp.窗口.商店.关闭 then
			   tp.窗口.商店:关闭("rename_settings")
		   else
			   tp.窗口.商店:打开()
		   end
		else
			发送数据(14)
		end


	end

	if self.功能夹==1 then
		self.资源组[6]:显示(self.x+219,self.y+68)

	elseif self.功能夹==2 then
		self.资源组[7]:显示(self.x+219,self.y+68)
		self.资源组[8]:显示(self.x+280,self.y+95)
		self.资源组[9]:显示(self.x+280,self.y+115)
		self.资源组[10]:显示(self.x+280,self.y+133,nil,4)
		self.资源组[11]:显示(self.x+280,self.y+152,nil,4)
		self.资源组[12]:显示(self.x+280,self.y+168,nil,3)
		s:置颜色(黄色)
		s:显示(self.x+231,self.y+96,"当前名称".."  "..tp.队伍[1].名称)
		s:显示(self.x+231,self.y+117,"更改名称")
		s:置颜色(白色)
		s:显示(self.x+226,self.y+210,"更一个名字，换一个身份，海空\n天空。")
		s:置颜色(红色)
		s:显示(self.x+226,self.y+235,"改名需要改名卡请在商店或快捷购买\n！")
	    self.控件类:更新(dt,x,y)
		self.修改名称:置坐标(self.x+286,self.y+120)
			if self.修改名称._已碰撞 then
				self.焦点 = true
			end
			self.控件类:显示(x,y)
			if self.资源组[12]:事件判断() then--修改
				if self.修改名称:取文本()==""  then
					 tp.提示:写入("#Y/请输入正常的新昵称")
				    return
				end
				if not self.可修改 then
				    tp.提示:写入("#Y/当前昵称不可用或未检测")
				    return
				end
				发送数据(122,{名称=self.修改名称:取文本()})

			elseif self.资源组[10]:事件判断()then--检查修改名称
				  if self.修改名称:取文本()=="" then
				       tp.提示:写入("请输入正常的新昵称")
				         return
					end
					发送数据(254,{名称=self.修改名称:取文本()})

		 	elseif self.资源组[11]:事件判断() then--快捷购

			end
	end
end

function 修改名称:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 修改名称:初始移动(x,y)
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

function 修改名称:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 修改名称