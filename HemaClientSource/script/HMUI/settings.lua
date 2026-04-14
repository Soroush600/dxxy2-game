-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-03-19 18:42:12
local 设置 = class()
local insert = table.insert
local ceil = math.ceil
local zts,zts2
local tp
function 设置:初始化(根)
	self.ID = 24
	self.x = 217
	self.y = 113
	self.xx = 0
	self.yy = 0
	self.注释 = "设置"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.状态=1
	self.下拉1=false
	self.下拉2=false
	self.下拉3=false
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体_
	zts2=tp.字体表.大话字体2
end

function 设置:打开()
	if self.可视 then
		self.窗口时间 = 0
		窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		return
	else
		窗口音效(true)
		self:加载数据()
		self.资源组[23]:置起始点(self.资源组[23]:取百分比转换(游戏音量,0,160))
		self.资源组[24]:置起始点(self.资源组[24]:取百分比转换(游戏音效,0,160))
		self.资源组[25]:置起始点(self.资源组[25]:取百分比转换(0,0,160))
		insert(tp.窗口_,self)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 设置:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000309),--底图1
	[2]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000310),--底图2
	[3]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000311),--底图3
	[4]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000312),--底图4
	[5]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000313),--下拉底图
	[6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[7] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"界面"),
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"音频"),
	[9] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"个人"),
	[10] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000291),0,0,3,true,true,"其他"),
	[11] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下拉1
	[12] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下拉2
	[13] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下拉3
	[14]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[15]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[16]=按钮类.创建("image/001/0015.png",3,"800*600",3,nil,"白色2",13,nil,50),
	[18]=按钮类.创建("image/001/0015.png",3,"经典红木",3,nil,"白色2",13,nil,50),

	[20]=按钮类.创建("image/001/0015.png",3,"丹心墨意",3,nil,"白色2",13,nil,50),
	[21] = 自适应.创建(4,1,70,19,1,3,nil,18),
	[22]=资源:载入('dhdh.wdf',"网易WDF动画",0x0BF82292),--下拉底图
	[23] = tp._滑块.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x0B564B85),1,110,16,1),--音量
	[24] = tp._滑块.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x0B564B85),1,110,16,1),--音效
	[25] = tp._滑块.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x0B564B85),1,110,16,1),--语音
	[26] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--音量开关
	[27] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--音效开关
	[28] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--语音开关
	[29] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[30] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[31] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[32] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[33] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[34] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[35] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[36] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1
	[37] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩1

	}

for i=7,10 do
	self.资源组[i]:置偏移(7,10)
end
for i=6,16 do
	self.资源组[i]:绑定窗口_(self.ID)
end
for i=18,18 do
	self.资源组[i]:绑定窗口_(self.ID)
end
for i=26,37 do
	self.资源组[i]:绑定窗口_(self.ID)
end

end
function 设置:显示(dt,x,y)
	self.焦点 = false
	self.资源组[self.状态]:显示(self.x,self.y)
	self.资源组[6]:更新(x,y)
	self.资源组[6]:显示(self.x+371,self.y-1)

	for i=7,10 do
		self.资源组[i]:更新(x,y,self.状态 ~=(i-6))
		self.资源组[i]:显示(self.x+46+(i-7)*80,self.y+34,nil,3,nil,self.状态 ==(i-6),2)
		if self.资源组[i]:事件判断() then
		    self.状态 =(i-6)
		end
	end
	if self.资源组[6]:事件判断() then
	    self:打开()
	    return
	end
	if self.状态==1 then
		zts:显示(self.x+115,self.y+89,"窗口模式")--115-89-123-158
		zts:显示(self.x+115,self.y+123,全局游戏宽度.."*"..全局游戏高度)
		zts:显示(self.x+115,self.y+158,全局界面元素)
		zts2:置颜色(0xffcbb55b):显示(self.x+247,self.y+269,"老版龙王")
		zts2:置颜色(0xffcbb55b):显示(self.x+247,self.y+269+40,"低配模式")
		self.资源组[11]:更新(x,y)--187-86-120-155
		self.资源组[12]:更新(x,y)
		self.资源组[13]:更新(x,y)
		self.资源组[29]:更新(x,y)
		self.资源组[30]:更新(x,y)
		self.资源组[31]:更新(x,y)
		self.资源组[32]:更新(x,y)
		self.资源组[33]:更新(x,y)
		self.资源组[34]:更新(x,y)
        self.资源组[35]:更新(x,y)
		self.资源组[11]:显示(self.x+187,self.y+86)--187-86-120-155
		self.资源组[12]:显示(self.x+187,self.y+120)
		self.资源组[13]:显示(self.x+187,self.y+155)
		self.资源组[29]:显示(self.x+225,self.y+89,true,nil,nil,屏蔽周围玩家 ==1,2)--225-89+22
		self.资源组[30]:显示(self.x+225,self.y+89+37,true,nil,nil,个性装扮 ==1,2)--225-89+22
		self.资源组[31]:显示(self.x+225,self.y+89+73,true,nil,nil,右键快捷关闭窗口 ==1,2)--225-89+22
		self.资源组[32]:显示(self.x+225,self.y+89+108,true,nil,nil,全屏法术 ==1,2)--225-89+22
		self.资源组[33]:显示(self.x+225,self.y+89+144,true,nil,nil,装备对比 ==1,2)--225-89+22
		self.资源组[34]:显示(self.x+225,self.y+271,true,nil,nil,老版龙王 ==1,2)--225-89+22
        self.资源组[35]:显示(self.x+225,self.y+89+220,true,nil,nil,低配模式 ==1,2)--225-89+22
		if self.资源组[11]:事件判断() then
			if not self.下拉1 then
			self.下拉2=false
			self.下拉3=false
			self.下拉1=true
			else
			self.下拉1=false
			end
		elseif self.资源组[12]:事件判断() then
			if not self.下拉1 then
				if not self.下拉2  then
				self.下拉3=false
				self.下拉1=false
				self.下拉2=true
				else
			    self.下拉2=false
				end

			end


		elseif self.资源组[13]:事件判断() then
			if  not self.下拉1 and  not self.下拉2 then
				if  not self.下拉3 then
				self.下拉1=false
				self.下拉2=false
				self.下拉3=true
				else
				self.下拉3=false
				end

			end
		elseif self.资源组[29]:事件判断() then
			if 屏蔽周围玩家==1 then
			    屏蔽周围玩家=0
			else
				屏蔽周围玩家=1
			end
			写配置("./config.ini","mhxy","屏蔽周围玩家",屏蔽周围玩家)
		elseif self.资源组[30]:事件判断() then
			if 个性装扮==1 then
			    个性装扮=0
			else
				个性装扮=1
			end
			写配置("./config.ini","mhxy","个性装扮",个性装扮)
		elseif self.资源组[31]:事件判断() then
			if 右键快捷关闭窗口==1 then
			    右键快捷关闭窗口=0
			else
				右键快捷关闭窗口=1
			end
			写配置("./config.ini","mhxy","右键快捷",右键快捷关闭窗口)
		elseif self.资源组[32]:事件判断() then
			if 全屏法术==1 then
			    全屏法术=0
			else
				全屏法术=1
			end
			写配置("./config.ini","mhxy","全屏法术",全屏法术)
		elseif self.资源组[33]:事件判断() then
			if 装备对比==1 then
			    装备对比=0
			else
				装备对比=1
			end
			写配置("./config.ini","mhxy","装备对比",装备对比)
		elseif self.资源组[34]:事件判断() then
			if 老版龙王==1 then
			    老版龙王=0
			else
				老版龙王=1
			end
			写配置("./config.ini","mhxy","老版龙王",老版龙王)
			tp.提示:写入("#Y/设置成功，重启客户端生效！")
		elseif self.资源组[35]:事件判断() then
			if 低配模式==1 then
			    低配模式=0
			    tp.提示:写入("#Y/设置成功，遮罩已开启！")
			else
				低配模式=1
				tp.提示:写入("#Y/设置成功，遮罩已关闭！重新切换地图生效！")
			end
			写配置("./config.ini","mhxy","低配模式",低配模式)
		end
		if self.下拉1==true then
			self.资源组[5]:显示(self.x+112,self.y+106)--112-106-140-175
		elseif self.下拉2==true then
			self.资源组[5]:显示(self.x+112,self.y+140)
			for i=16,16 do
				if self.资源组[i]:是否选中(x,y) then
				self.资源组[21]:显示(self.x+116,self.y+145+(i-16)*20)
				end
				self.资源组[i]:更新(dt)
				self.资源组[i]:显示(self.x+118,self.y+148+(i-16)*20)
				if self.资源组[i]:取是否单击() then
					if i==16 then
						写配置("./config.ini","mhxy","宽度",800)
						写配置("./config.ini","mhxy","高度",600)
						全局游戏宽度=800
						全局游戏高度=600
						全局游戏x差=全局游戏宽度-840
						全局游戏y差=全局游戏高度-620
						if 外部聊天框==true then--+256
							引擎.置宽高(全局游戏宽度+256,全局游戏高度)
						else
							引擎.置宽高(全局游戏宽度,全局游戏高度)
						end
						withs = 全局游戏宽度
						hegts = 全局游戏高度
						with = 全局游戏宽度/2
						hegt = 全局游戏高度/2
						tp.窗口.底图框:切换分辨率()
						tp.窗口.人物框:切换分辨率()
					end
					self.下拉2=false
				end
			end
		elseif self.下拉3==true then
			self.资源组[5]:显示(self.x+112,self.y+175)
			for i=18,18 do
				if self.资源组[i]:是否选中(x,y) then
				self.资源组[21]:显示(self.x+116,self.y+182+(i-18)*20)
				end
				self.资源组[i]:更新(dt)
				self.资源组[i]:显示(self.x+118,self.y+185+(i-18)*20)
				if self.资源组[i]:取是否单击() then
					if i==18 then
						if 全局界面元素~="经典红木" then
							全局界面元素="经典红木"
							写配置("./config.ini","mhxy","风格","经典红木")
							切换元素()
							self:打开()
	                        return
						end
					end
					self.下拉3=false
				end
			end
		end
	elseif self.状态==2 then
		self.资源组[22]:显示(self.x+199,self.y+94)--200-95   127
		self.资源组[22]:显示(self.x+199,self.y+125)
		self.资源组[22]:显示(self.x+199,self.y+157)
		self.资源组[23]:显示(self.x+200,self.y+154,x,y,self.鼠标)--音量
		self.资源组[24]:显示(self.x+200,self.y+122,x,y,self.鼠标)--音效
		self.资源组[25]:显示(self.x+200,self.y+91,x,y,self.鼠标)--语音
		self.资源组[26]:更新(x,y)--音量
		self.资源组[27]:更新(x,y)--音效
		self.资源组[36]:更新(x,y)
		--self.资源组[37]:更新(x,y)
		--self.资源组[28]:更新(x,y)--语音
-- self.音乐开启 = true
-- self.音效开启 = true
		self.资源组[26]:显示(self.x+92,self.y+154,true,nil,nil,tp.音乐开启 ==true,2)
		self.资源组[27]:显示(self.x+92,self.y+122,true,nil,nil,tp.音效开启 ==true,2)
		self.资源组[28]:显示(self.x+92,self.y+91)
		--self.资源组[36]:显示(self.x+92,self.y+233,true,nil,nil,开启点歌 ==0,2)--225-89+22








				  --   self.资源组[62]:更新(x,y)
		    -- self.资源组[62]:显示(self.x+425,self.y+170,true,nil,nil,self.保留属性 ==1,2)
		if self.资源组[23].接触 then--音量"
			游戏音量 = ceil(160*self.资源组[23]:取百分比())
			tp.音乐:置音量(游戏音量)
			写配置("./config.ini","mhxy","音量",游戏音量)
			self.焦点 = true
		elseif self.资源组[24].接触 then--音效"
			游戏音效 = ceil(160*self.资源组[24]:取百分比())
			写配置("./config.ini","mhxy","音效",游戏音效)
			self.焦点 = true
		elseif self.资源组[26]:事件判断()then--音量开关"
			if tp.音乐开启==true then
			    tp.音乐开启=false
			else
				tp.音乐开启=true
			end
			if not tp.音乐开启 then
				tp.音乐:停止()
				游戏音量=0
				写配置("./config.ini","mhxy","音乐播放",tp.音乐开启)
			else
				游戏音量=读配置("./config.ini","mhxy","音量")+0
				tp.音乐:播放()
				tp.音乐:置音量(游戏音量)
				写配置("./config.ini","mhxy","音乐播放",tp.音乐开启)
			end
			self.资源组[23]:置起始点(self.资源组[23]:取百分比转换(游戏音量,0,160))
		elseif self.资源组[27]:事件判断()then--音效开关"
			if tp.音效开启==true then
			    tp.音效开启=false
			    游戏音效=0
			else
				游戏音效=读配置("./config.ini","mhxy","音效")+0
				tp.音效开启=true
			end
			写配置("./config.ini","mhxy","音效开启",tp.音效开启)
			self.资源组[24]:置起始点(self.资源组[24]:取百分比转换(游戏音效,0,160))
		end











	end

	if self.资源组[5]:是否选中(x,y) then
	   self.焦点 =true
	   if 引擎.鼠标弹起(右键) then
			self.下拉1=false
			self.下拉2=false
			self.下拉3=false
	   end
	end

	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 设置:检查点(x,y)
	if self.状态==1 then
		if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
			return true
		end
	elseif self.状态==2 then
		if self.资源组 ~= nil and self.资源组[2]:是否选中(x,y)  then
			return true
		end
	elseif self.状态==3 then
		if self.资源组 ~= nil and self.资源组[3]:是否选中(x,y)  then
			return true
		end
	elseif self.状态==4 then
		if self.资源组 ~= nil and self.资源组[4]:是否选中(x,y)  then
			return true
		end
	end

end

function 设置:初始移动(x,y)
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

function 设置:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 设置

