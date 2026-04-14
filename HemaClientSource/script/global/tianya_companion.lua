--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-29 19:17:40
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 场景类_假人 = class()

local floor = math.floor
local random = 引擎.取随机整数
local xys = 生成XY
local qmxs = 引擎.取大话模型
local qmxs2 = 引擎.取大话战斗模型
local remove = table.remove
local rwzt,tp
local bfx = 取八方向
local jds = 取两点角度
local jls = 取两点距离
local yds = 取移动坐标
local szb = 取四至八方向
local ARGB = ARGB
local mouse = 引擎.鼠标弹起
local pairs = pairs
--local qyx =引擎.临时取音效
local _假人差 = {

鬼王=60



}
--local  tp
function 场景类_假人:初始化(假人)
	if tp == nil then
		tp = 引擎.场景
		rwzt = tp.字体表.人物字体
	end
	local 资源 = qmxs(假人.模型)
	local 方向上限 = 1
	self.假人 = {
		["静立"] = tp.资源:载入(资源[5],"网易假人动画",资源[1]),
		["行走"] = tp.资源:载入(资源[5],"网易假人动画",资源[2]),
		["奔跑"] = tp.资源:载入(资源[5],"网易假人动画",资源[3]),
		}
	self.行为 = "静立"
	方向上限=self.假人.静立.方向数
	if 假人.模型=="白虎" then
	    self.假人.攻击 = tp.资源:载入("zhsmx.wdf","网易假人动画",0x10061001)
	    self.行为 = "攻击"
	end
	local ff = {0,2}
	if 方向上限~=8 then
	    假人.方向=ff[取随机数(1,2)]
	end

	self.名称 = 假人.名称
	self.标识=假人.id
	self.序列=假人.编号
	self.坐标 = xys(floor(假人.X*20),floor(假人.Y*20)+0.1)
	self.显示坐标 = xys(floor(假人.X*20),floor(假人.Y*20)+0.1)
	self.编号 = 假人.编号

	self.类型 = "天涯"
	self.方向 = 假人.方向
	self.真实编号 = 假人.真实编号
	self.执行事件 = 假人.执行事件
	self.初始坐标 = self.坐标
	self.事件ID = 假人.事件ID
	self.模型 = 假人.模型
	self.领取人id = 假人.领取人id
	self.名称偏移 = xys(tp.字体表.人物字体:取宽度(self.名称) / 2,-15)
	if 假人.称谓 ~= "" and 假人.称谓 ~= 0 and 假人.称谓 ~= nil then
		self.称谓 = 假人.称谓
		self.称谓偏移 = xys(tp.字体表.人物字体:取宽度(self.称谓) / 2,-15)
		self.名称偏移.y = - 35
	end






	self.路径表={




		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},
		{id=1410,x=320,y=33,tid=1410,tx=0,ty=0},









	}















	self.可移动=假人.可移动








	self.喊话 = require("script/display/shout").创建(tp)
	self.开始行走时间=0

	self.目标格子 = {}
	self.任务开关 = {}
	self.方向开关 = self.假人.静立.方向数 == 8
	self.移动 = false

	-------------------

	self.气血=假人.气血
	self.最大气血=假人.最大气血

	self.血条背景 = tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000014)
	self.血条栏 = tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000019)
	self.法术特效={}


	self.掉血开关=false
	self.伤害序列={}
	self.伤害图片 = tp.战斗文字[1]
	self.回复图片 = tp.战斗文字[2]
	self.站点=假人.站点
	-- self.触发事件 = 假人.
	-- self.触发计次 = 0
	if self.模型=="强盗" then
	    self.喊话:写入(self.假人,self.假人,"打...打....打....打劫#4",400)
	elseif self.模型=="舞女" then
	    self.喊话:写入(self.假人,self.假人,"此曲只应天上有,人间能得几回闻",400)
	end
	self:置方向(self.方向)
end



function 场景类_假人:设置路径(x,y)
 local 路径={x=floor(x),y=floor(y)}
 local 格子={x=floor(self.显示坐标.x/20),y=floor(self.显示坐标.y/20)}-- {x=self.格子x,y=self.格子y}
 self.目标格子 = tp.场景.地图.寻路:寻路(格子,路径)
 self.移动 = true
 self:取目标()
 end



function 场景类_假人:取目标()
	if self.目标格子[1] == nil then
		return
	end
	self.终点 =  xys(floor(self.目标格子[1].x*20),floor(self.目标格子[1].y*20))
end

function 场景类_假人:开始移动()
	if self.目标格子[1] == nil then
		self:停止移动()
		return
	end
	self.行为 = "行走"
	local 方向 = 取八方向(jds(self.显示坐标,self.终点),not self.方向开关)
	if jls(self.显示坐标,self.终点) < 2 then -- 小于可移动点直接到达位置
		self.显示坐标 = self.终点
		remove(self.目标格子, 1)
		if #self.目标格子 <= 0 then
			self.喊话:写入(self.假人,self.假人,"你可不要丢下我不管啊 #52",400)
			客户端:发送数据(1002.1,{标识=self.标识,到达=true,编号=self.编号,x=math.floor(self.显示坐标.x/20),行为="行走",y=math.floor(self.显示坐标.y/20)},1)--强制到达
			self:停止移动()
		end
		self:取目标()
		return false
	end
	self.显示坐标 = yds(self.显示坐标,self.终点,1)
	-- print(math.floor(self.显示坐标.x/20),math.floor(self.显示坐标.y/20) )
	 if 系统参数.时间2-self.开始行走时间>=1 then
	 	self.开始行走时间=os.clock ()
	 	客户端:发送数据(1002.1,{标识=self.标识,编号=self.编号,x=math.floor(self.显示坐标.x/20),行为="行走",y=math.floor(self.显示坐标.y/20)},1)--同步坐标
	 end

	self:置方向(方向)
end

function 场景类_假人:停止移动()
	self.目标格子 = {}
	self.行为 = "静立"
	self.移动 = false

end


--补充同步状态  可移动



---设置路径的时候同步同地图玩家
--移动中每秒同步坐标




function 场景类_假人:事件开始()
	--print(tp.鼠标:取当前())
	if tp.鼠标:取当前()=="给予" then
		-- 发送数据(3716,{地图=tp.当前地图,编号=self.编号,名称=self.名称})
		-- tp.鼠标.还原鼠标()
		--客户端:发送数据(1501,{地图=tp.当前地图,编号=self.编号,序列=self.序列,标识=self.标识},1)
	else

		if tp.可对话==true then
		   客户端:发送数据(1501,{地图=tp.当前地图,编号=self.编号,序列=self.序列,标识=self.标识,名称=self.名称,模型=self.模型},1)
		end
	end
end
function 场景类_假人:解除事件(name)

	if name=="寒流陡至" then

		self.特效=nil
	    self.可移动=true
	    self:设置掉血(1,2)
	elseif name=="昏睡" then

		self.特效=nil
	    self.可移动=true
	    self:设置掉血(1,2)
	elseif name=="鬼王" then
	    self.可移动=true
	    self:设置掉血(1,2)
	elseif name=="白虎" then
	    self.可移动=true
	    self:设置掉血(1,2)
	elseif name=="烟花" then
	    self.可移动=true
	    self:设置掉血(1,2)

	elseif name=="强盗" then
	    self.可移动=true
	    self:设置掉血(1,2)
	elseif name=="舞女" then
	    self.可移动=true
	    self:设置掉血(1,2)

	end



--self:事件方向(tp.角色坐标,self.坐标)





end
function 场景类_假人:触发事件(name,关联id)--(name,关联id)
	if name=="寒流陡至" then
	    self:添加特效("状态_作茧自缚")
	    self.喊话:写入(self.假人,self.假人,"是不是冬天要来了#52",400)
	    self.喊话:写入(self.假人,self.假人,"快帮帮我啊#52",400)
	    self.喊话:写入(self.假人,self.假人,"我好冷啊#52",400)
	    self:停止移动()
	    self:设置掉血(1,1)
	    self.可移动=false
	elseif name=="昏睡" then
	    self:添加特效("状态_催眠咒")
	    self.喊话:写入(self.假人,self.假人,"好困啊",400)
	    self.喊话:写入(self.假人,self.假人,"我先休息一会",400)
	    self.可移动=false
	    self:设置掉血(1,1)
	    self:停止移动()
	elseif name=="鬼王" then
	    self.喊话:写入(self.假人,self.假人,"我草我草有妖怪#24",400)
	    self.喊话:写入(self.假人,self.假人,"你不要过来啊#24",400)
	    self.可移动=false
	    self:设置掉血(1,1)
	    self:停止移动()
	elseif name=="白虎" then
	    self.喊话:写入(self.假人,self.假人,"我草我草有妖怪#24",400)
	    self.喊话:写入(self.假人,self.假人,"你不要过来啊#24",400)
	    self.可移动=false
	    self:设置掉血(1,1)
	    self:停止移动()

	elseif name=="烟花" then
	    self.喊话:写入(self.假人,self.假人,"我要看烟花#24",400)
	  --  self.喊话:写入(self.假人,self.假人,"你不要过来啊#24",400)
	    self.可移动=false
	    self:设置掉血(1,1)
	    self:停止移动()
	elseif name=="强盗" then
	    self.喊话:写入(self.假人,self.假人,"我感觉到周围有些危险#52",400)
	  --  self.喊话:写入(self.假人,self.假人,"你不要过来啊#24",400)
	    self.可移动=false
	    self:设置掉血(1,1)
	    self:停止移动()
	elseif name=="舞女" then
	    self.可移动=false
	    self:设置掉血(1,1)
	    self:停止移动()
	   -- self.喊话:写入(self.假人,self.假人,"我感觉到周围有些危险#52",400)

	elseif name=="引雷符" then

		self:添加法术特效("电闪雷鸣")
		self:设置掉血(1,1)
		--qyx("施法","角色","逍遥生","电闪雷鸣")
	elseif name=="放烟花" then

		self:添加法术特效("烈火骄阳")
		self.喊话:写入(self.假人,self.假人,"好看好看#24",400)
		--qyx("施法","角色","逍遥生","烈火骄阳")
		--self:设置掉血(1,1)
	elseif name=="点击强盗" then
	    self.喊话:写入(self.假人,self.假人,"误....误会....误会",400)
	  --  self.喊话:写入(self.假人,self.假人,"你不要过来啊#24",400)
	    self.可移动=false
	end
end



function 场景类_假人:添加特效(name)
	self.特效=tp:载入特效(name)--文件,类型,文件号,音量,附加,fs,fs1)

end
function 场景类_假人:添加法术特效(name)
	local tcp = tp:载入特效(name)
	if tcp then
	    table.insert(self.法术特效, tcp)
	end
end




function 场景类_假人:设置掉血(数额,类型)
	if 数额==0 then
		return
	end
	if 数额==nil then 数额=1 end
	self.伤害数额=数额
	self.伤害数额=math.floor(self.伤害数额)
	self.伤害总数=string.len(tostring(self.伤害数额))
	self.伤害序列[#self.伤害序列+1]={}
	self.伤害类型=类型
	self.掉血开关=true
	if 类型==2 then
	    self.气血=self.气血+数额
	else
		self.气血=self.气血-数额
	end
	if self.气血<0 then
	    self.气血=0
	elseif self.气血>self.最大气血 then
	   self.气血=self.最大气血
	end

	for n=1,self.伤害总数 do
	self.伤害序列[#self.伤害序列][n]={}
	self.伤害序列[#self.伤害序列][n].数字=string.sub(self.伤害数额,n,n)
	self.伤害序列[#self.伤害序列][n].高度=0
	self.伤害序列[#self.伤害序列].开关=true
	self.伤害序列[#self.伤害序列].类型=类型
	end
end


function 场景类_假人:掉血显示(dt,x,y,pys)
	for n=1,#self.伤害序列 do
	    if n==1 then
	  		for i=1,#self.伤害序列[n] do
	  			if self.伤害序列[n].开关 then
	          		local 类型 = self.伤害序列[n].类型
	  				self.伤害序列[n][i].高度=self.伤害序列[n][i].高度+1
					if i==1 then
						if 类型==2 then
							self.回复图片[11]:显示(self.坐标.x + pys.x-22,self.坐标.y + pys.y-46-self.伤害序列[n][i].高度)
						else
							self.伤害图片[11]:显示(self.坐标.x + pys.x-22,self.坐标.y + pys.y-46-self.伤害序列[n][i].高度)
						end
					end
			        if 类型==2 then
			            self.回复图片[self.伤害序列[n][i].数字+1]:显示(self.坐标.x + pys.x-20+i*9,self.坐标.y + pys.y-50-self.伤害序列[n][i].高度)
			        else
			            self.伤害图片[self.伤害序列[n][i].数字+1]:显示(self.坐标.x + pys.x-20+i*9,self.坐标.y + pys.y-50-self.伤害序列[n][i].高度)
			        end
	  				if self.伤害序列[n][i].高度==80 then
	  				self.伤害序列[n].开关=false
	  				end
	  			end
	  		end
	    else
	      if self.伤害序列[n-1][1].高度-self.伤害序列[n][1].高度>=10 then
	        for i=1,#self.伤害序列[n] do
	            if self.伤害序列[n].开关 then
	              	local 类型 = self.伤害序列[n].类型
	              	self.伤害序列[n][i].高度=self.伤害序列[n][i].高度+1
					if i==1 then
						if 类型==2 then
							self.回复图片[11]:显示(self.坐标.x + pys.x-22,self.坐标.y + pys.y-46-self.伤害序列[n][i].高度)
						else
							self.伤害图片[11]:显示(self.坐标.x + pys.x-22,self.坐标.y + pys.y-46-self.伤害序列[n][i].高度)
						end
					end


	              if 类型==2 then
	                self.回复图片[self.伤害序列[n][i].数字+1]:显示(self.坐标.x + pys.x-20+i*10,self.坐标.y + pys.y-50-self.伤害序列[n][i].高度)
	              else
	                self.伤害图片[self.伤害序列[n][i].数字+1]:显示(self.坐标.x + pys.x-20+i*10,self.坐标.y + pys.y-50-self.伤害序列[n][i].高度)
	              end
	              if self.伤害序列[n][i].高度==80 then
	              self.伤害序列[n].开关=false
	              end
	            end
	          end
	      end
	    end
	end
	for n=1,#self.伤害序列 do
		if  self.伤害序列[n]~=nil then
			if not self.伤害序列[n].开关 then
			table.remove(self.伤害序列,n)
			end
		end
	end
	if #self.伤害序列==0 then
		self.掉血开关=false
	end
end





function 场景类_假人:更新(dt,x,y)
  --   if  not self.移动 and   self.可移动 then
  --       self:设置路径(307,38)--路径表 self.站点
  --       --self.开始行走时间=os.time()+99999
  --       self.开始行走时间=0
  --      -- self.喊话:写入(self.假人,self.假人,"你追我，如果你追到我，我就让你嘿嘿嘿~~#17",400)--喊话表
  --      -- 客户端:发送数据(1001.1,{标识=self.标识,x=307,y=38,距离=0},1)
		-- --客户端:发送数据(1002.1,{x=math.floor(self.显示坐标.x),行为="行走",y=math.floor(self.显示坐标.y)},1)--同步坐标
  --   end
	self.假人[self.行为]:更新(dt)
	if self.假人[self.行为]:是否选中(x,y) then
		tp.选中假人 = true
	end
	if self.假人[self.行为]:是否选中(x,y) and tp:可操作() and not tp.第一窗口移动中 then
		tp.选中假人 = true
		if mouse(0) and jls(tp.角色坐标,self.坐标) < 250  then
			if self.执行事件 == "单位" then
				self:事件开始()
			end
		end
	end

	-- if 引擎.按键按下(KEY.F3) then
 -- 		self:触发事件("昏睡")

	-- if 引擎.按键按下(KEY.F12) then
	-- 	self.喊话:写入(self.假人,self.假人,"我再也不敢装逼了！  别劈了 别劈了  #52",400)--喊话表
 -- 		self:添加法术特效("电闪雷鸣")
 -- 		self:设置掉血(1,1)
	-- end

end
function 场景类_假人:气血显示(dt,x,y,pys)
	if not self.气血 then
	    return
	end
	local yy = 0
	if _假人差[self.模型] then
	    yy=_假人差[self.模型]
	end

	self.血条背景:显示(self.坐标.x + pys.x-25,self.坐标.y + pys.y-60-yy)
	self.血条栏:显示(self.坐标.x + pys.x-25,self.坐标.y + pys.y-59-yy)
	self.血条栏:置区域(0,0,(self.气血 / self.最大气血) * 58,4)
end
function 场景类_假人:显示(dt,x,y,pys)

		if self.移动 then
			self:开始移动(dt)
		end





	self:更新(dt,x,y,pys)
	local s = xys(floor(self.显示坐标.x),floor(self.显示坐标.y))
	self.假人[self.行为]:显示(s +  pys)
	local 名称颜色 = -171588352
	local 称谓颜色 = -174995979
	if self.假人[self.行为]:是否选中(x,y) and tp:可操作() and not tp.第一窗口移动中 then
		self.假人[self.行为]:置高亮()
		名称颜色 = -419495936
		称谓颜色 = -419495936
	else
		self.假人[self.行为]:取消高亮()
	end
	if self.称谓 == nil then
		rwzt:置颜色(名称颜色)
		rwzt:显示x(s + pys - self.名称偏移,self.名称)
		rwzt:置阴影颜色(-1275068416)
	else
		rwzt:置颜色(称谓颜色)
		rwzt:显示x(s + pys - self.称谓偏移,self.称谓)
		rwzt:置阴影颜色(-1275068416)
		rwzt:置颜色(名称颜色)
		rwzt:显示x(s + pys - self.名称偏移,self.名称)
		rwzt:置阴影颜色(-1275068416)
	end

	self:气血显示(dt,x,y,pys)
	if self.特效 ~= nil then
		self.特效:更新(dt)
		self.特效:显示(s + pys)
	end

	for i,v in ipairs(self.法术特效) do
		if v then
		    v:更新(dt)
		    v:显示(s + pys)
		    if v.当前帧==v.结束帧  then
		        table.remove(self.法术特效,i)
		    end
		end
	end


	self.喊话:显示(self.坐标.x + pys.x,self.坐标.y + pys.y,dt,x,y)
	self:掉血显示(dt,x,y,pys)
	self.坐标.x = s.x
	self.坐标.y = s.y


	--self.显示1 = true



end

function 场景类_假人:置方向(d)
	self.假人["静立"]:置方向(d)
	self.假人["行走"]:置方向(d)
	self.假人["奔跑"]:置方向(d)
	self.方向 = d
end





function 场景类_假人:事件方向(a,b)
	if 取两点角度(b,a) ~= nil and 取八方向(floor(取两点角度(b,a))) ~= nil then
		if self.方向开关 then
			self:置方向(取八方向(floor(取两点角度(b,a))))
			tp.场景.人物:置方向(取八方向(floor(取两点角度(a,b))))
		else
			self:置方向(取四方向(floor(取两点角度(b,a))))
			tp.场景.人物:置方向(取八方向(floor(取两点角度(a,b))))
		end
	end
end

return 场景类_假人
