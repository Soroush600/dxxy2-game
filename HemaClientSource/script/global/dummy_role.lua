--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-09-24 10:39:12
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 场景类_假人 = class()

local floor = math.floor
local random = 引擎.取随机整数
local xys = 生成XY
local qmxs = 引擎.取大话模型
-- local qzdjy = 引擎.取锦衣模型
-- local qzdjys = 取锦衣身体模型
local remove = table.remove
local rwzt,tp
local bfx = 取八方向
local jds = 取两点角度
local jls = 取两点距离
local yds = 取移动坐标
local szb = 取四至八方向
local ARGB = ARGB
local mouse = 引擎.鼠标弹起
local pairs = ipairs
			local jsq = 1
			local jsq2 = 1
local function 安全置变换矩阵(...)
	if 引擎 ~= nil and type(引擎.置变换矩阵) == "function" then
		引擎.置变换矩阵(...)
	end
end
-- local qyg = 引擎.取野怪
-- local 取新召唤兽 = 引擎.取新召唤兽

function 场景类_假人:初始化(假人)

	if tp == nil then
		tp = 引擎.场景
		rwzt = tp.字体表.人物字体_
	end
	local 资源 = qmxs(假人.模型)




	-- if 假人.锦衣~=nil and 假人.锦衣~=0 then
	-- 	资源 = qmxs(假人.锦衣.."_"..假人.模型)
	-- 	self.假人 = {["静立"] = tp.资源:载入(资源[5],"网易假人动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易假人动画",资源[2])}
	-- else
		self.假人 = {
			["静立"] = tp.资源:载入(资源[5],"网易假人动画",资源[1]),
		}
		if 资源[2]~=nil then
		   	self.假人["行走"] = tp.资源:载入(资源[5],"网易假人动画",资源[2])
		else
			self.假人["行走"] = tp.资源:载入(资源[5],"网易假人动画",资源[1])
		end

	if 假人.方向~=nil then 假人.方向=假人.方向 end
	if 假人.武器~=nil then 假人.武器=假人.武器 end



	假人.Y = 假人.Y + (random(1,12) / 100)
	self.名称 = 假人.名称
	self.标识=假人.id
	self.序列=假人.编号
	self.坐标 = xys(floor(假人.X*20),floor(假人.Y*20)+0.1)
	self.真实坐标 = xys(floor(假人.X*20),floor(假人.Y*20)+0.1)
	self.编号 = 假人.编号
	self.行为 = "静立"
	self.类型 = "假人"
	self.需求 = {}
	if 假人.模型==宝箱 then 假人.方向=0 end
	self.方向 = 假人.方向
	self.记忆方向 = self.方向
	self.真实编号 = 假人.真实编号
	self.执行事件 = 假人.执行事件
	self.初始坐标 = self.坐标
	self.事件ID = 假人.事件ID
	self.武器 = 假人.武器
	self.模型 = 假人.模型
	self.染色组 = 假人.染色组
	self.锦衣 = 假人.锦衣
	self.特殊BOSS = 假人.特殊BOSS
	self.组合 = 假人.组合
	self.小地图名称颜色 = 假人.小地图名称颜色
	self.商业分类1 = 假人.商业分类1
	self.商业分类2 = 假人.商业分类2
	self.商业分类3 = 假人.商业分类3
	self.商业分类4 = 假人.商业分类4
	self.行走开关 = 假人.行走开关
	self.国境怪物移动 = 假人.国境怪物移动
	self.境外怪物移动 = 假人.境外怪物移动
	self.触碰延时=时间
	self.领取人id = 假人.领取人id
	self.名称偏移 = xys(tp.字体表.人物字体_:取宽度(self.名称) / 2,-15)
	self.国境移动={[1]={x=40,y=267},[2]={x=80,y=271},[3]={x=120,y=293},[4]={x=160,y=294},[5]={x=220,y=315},[6]={x=275,y=287},[6]={x=300,y=260},[7]={x=315,y=221},[8]={x=330,y=194}}
	self.境外移动={[1]={x=46,y=34},[2]={x=51,y=69},[3]={x=42,y=106},[4]={x=60,y=85},[5]={x=98,y=67},[6]={x=141,y=96},[6]={x=189,y=111},[7]={x=245,y=105},[8]={x=289,y=70},[9]={x=342,y=77},[10]={x=422,y=110},[11]={x=544,109},[12]={x=537,y=58},[13]={x=628,y=21}}
	self.国境移动位置=1
	self.境外移动位置=1
	---@@@@@@@@@@@@@@@@@@@@@@@



	if self.名称=="哭泣的女子" or self.名称=="无面罗喉" or self.名称=="人族英灵" or self.名称=="魔族英灵"  or self.名称=="鬼族英灵" or self.名称=="仙族英灵" or self.名称=="龙族英灵" or self.名称=="幻音魔女" then
		self.喊话 = require("script/display/shout").创建(tp)
	end



	---@@@@@@@@@@@@@@@@@@@@@@@
	if 假人.称谓 ~= "" and 假人.称谓 ~= 0 and 假人.称谓 ~= nil then
		-- if 假人.称谓 == "狂暴之力" then
		-- 	self.狂暴之力=tp.资源:载入('wzife.wd5',"网易假人动画",0x01000074)
		-- elseif 假人.称谓 == "至尊财神" then
		-- 	self.至尊财神=tp.资源:载入('wzife.wd5',"网易假人动画",0x01000051)
		-- elseif 假人.称谓 == "武林圣者" then
		-- 	self.武林圣者=tp.资源:载入('wzife.wd5',"网易假人动画",0x01000076)
		-- end
		self.称谓 = 假人.称谓
		self.称谓偏移 = xys(tp.字体表.人物字体_:取宽度(self.称谓) / 2,-15)
		self.名称偏移.y = -35
	end
	self.目标格子 = {}
	self.任务开关 = {}
	self.方向开关 = self.假人.静立.方向数 == 8
	self.移动 = false
	if self.执行事件 == "明雷怪" or self.行走开关 then
		self.行走时间 = 20+random(-10,10)
		-- if 资源[2] ~= nil then
		-- 	 self.假人["行走"] = tp.资源:载入(资源[3],"网易假人动画",资源[2])
		-- end
	end
	if 假人.武器 ~= nil then
		self:置武器(假人)
	-- elseif qmxs("武器_"..假人.模型)[1] ~= nil then
	-- 	self:置武器(假人,true)
	end
	if 假人.武器染色方案~=nil and 假人.武器染色组~=nil then
	    self.武器染色方案=假人.武器染色方案
	    self.武器染色组=假人.武器染色组
	end
	if 假人.染色方案 ~= nil and 假人.染色组 ~= nil then
		self.染色方案 = 假人.染色方案
		self.染色组 = 假人.染色组
		if 假人.锦衣~=nil and 假人.锦衣~=0 then
		else
			self:置染色(假人.染色方案,假人.染色组[1],假人.染色组[2],假人.染色组[3])
		end
	end
	self.静止转移 = self.执行事件 == "明雷怪" or self.行走开关
	-- if 假人.模型=="宝箱" then self.静止转移=nil end
	-- if 假人.模型=="神树" then self.静止转移=nil end
	-- if 假人.模型=="桃树" then self.静止转移=nil end
	-- if 假人.模型=="帮派机关人" then self.静止转移=nil end
	-- if 假人.模型=="道观" then self.静止转移=nil end
	-- if 假人.模型=="鼠先锋" then self.静止转移=nil end
	self.触发事件 = 假人.触发事件
	self.触发计次 = 0
	self:置方向(self.方向)
	self.显示1 = true
	self.显示2 = true
	if self.领取人id~=nil and self.领取人id~=0 and #self.领取人id~=nil then
		if #self.领取人id~=0 then
			self.显示2 = false
			for i=1,#self.领取人id do
				if self.领取人id[i]~=nil and self.领取人id[i]==tp.场景.人物.id then
					self.显示2=true
				end
			end
		end
	end
	self.飞行层级 = 0
end

function 场景类_假人:下一点(xy)
	if xy then
		if #self.目标格子 > 1 then
			local 位置 = #self.目标格子
			local 最后 = self.目标格子[位置]
			for n=1,#self.目标格子 do
				if tp.场景.地图.寻路:判断直线障碍(xy,self.目标格子[n]) then
					位置 = n
					break
				end
			end
			for i=1,位置 do
				remove(self.目标格子, 1)
			end
			if #self.目标格子 == 0 then
				self.目标格子 = 最后
			end
		end
	end
end

function 场景类_假人:设置路径(x,y)
 local 路径={x=floor(x/20),y=floor(y/20)}
 local 格子={x=floor(self.真实坐标.x/20),y=floor(self.真实坐标.y/20)}-- {x=self.格子x,y=self.格子y}
 self.目标格子 = tp.场景.地图.寻路:寻路(格子,路径)
 self.延时 = 10
 self.移动 = true
 self:取目标()
 end

function 场景类_假人:设置路径1(x,y)


 self.真实坐标.x=x*20
 self.真实坐标.y=y*20
 self.格子x=x
 self.格子y=y
 self.目标格子={}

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
	local 方向 = 取八方向(jds(self.真实坐标,self.终点),not self.方向开关)
	if jls(self.真实坐标,self.终点) < 2 then -- 小于可移动点直接到达位置
		self.真实坐标 = self.终点
		remove(self.目标格子, 1)
		self:下一点(self.目标格子[1])
		if #self.目标格子 <= 0 then
			self:停止移动()
		end
		self:取目标()
		return false
	end
	self.真实坐标 = yds(self.真实坐标,self.终点,2)
	self:置方向(方向)
end

function 场景类_假人:停止移动()
	self.目标格子 = {}
	self.行为 = "静立"
	self.移动 = false
	local 国境移动暂停 =  xys(floor(self.国境移动[self.国境移动位置].x*20),floor(self.国境移动[self.国境移动位置].y*20))
	local 境外移动暂停 =  xys(floor(self.境外移动[self.境外移动位置].x*20),floor(self.境外移动[self.境外移动位置].y*20))
	if jls(self.真实坐标,国境移动暂停) < 2 then -- 小于可移动点直接到达位置
		self.真实坐标 = 国境移动暂停
		self.国境移动位置=self.国境移动位置+1
		if self.国境移动位置>=8 then
		    self.国境移动位置=8
		end
	end
	if jls(self.真实坐标,境外移动暂停) < 2 then -- 小于可移动点直接到达位置
		self.真实坐标 = 境外移动暂停
		self.境外移动位置=self.境外移动位置+1
		if self.境外移动位置>=13 then
		    self.境外移动位置=13
		end
	end
end

function 场景类_假人:事件开始()
	--print(tp.鼠标:取当前())
	if tp.鼠标:取当前()=="给予" then
		发送数据(3716,{地图=tp.当前地图,编号=self.编号,名称=self.名称,模型=self.模型,类型=self.类型})
		tp.鼠标.还原鼠标()
		--客户端:发送数据(1501,{地图=tp.当前地图,编号=self.编号,序列=self.序列,标识=self.标识},1)
	else
		--print(tp.场景.人物.队长开关)
		if tp.可对话==true then
		    客户端:发送数据(1501,{地图=tp.当前地图,编号=self.编号,序列=self.序列,标识=self.标识,名称=self.名称,模型=self.模型},1)
		end


	end
end

function 场景类_假人:更新(dt,x,y)
	if self.显示1 then
		self.假人[self.行为]:更新(dt)

		if self.假人[self.行为]:是否选中(x,y) then
			tp.选中假人 = true
		end
		if self.假人[self.行为]:是否选中(x,y) and tp:可操作() and not tp.第一窗口移动中 then
			tp.选中假人 = true
			if mouse(0) and jls(tp.角色坐标,self.坐标) < 250 and self.执行事件 ~= "摆摊" and not self.开启跟随 and self.特效 == nil then
				if not self.静止转移 or self.执行事件 == "明雷活动" or self.执行事件 == "单位" or self.执行事件 == "物件_打铁炉" or self.执行事件 == "打铁炉" then
					if self.执行事件 == "明雷" then
						self:事件开始()
					elseif self.执行事件 == "明雷活动" then
						self:事件开始()
					else
						self:事件开始()
					end
				end
			end
			if tp.窗口.对话栏.可视 then
				self:事件方向(tp.角色坐标,self.坐标)
			end
		end
		if self.执行事件 == "明雷" then
			if jls(tp.角色坐标,self.坐标) < 25 and 时间-触碰延时>=1 then
				触碰延时=时间
				客户端:发送数据(1004,{地图=tp.当前地图,编号=self.编号,序列=self.序列,标识=self.标识},1)
			end
		elseif self.触发事件 then
			if jls(tp.角色坐标,self.坐标) < 35 then
				if self.触发计次 <= 0 then
					self:事件开始()
					self.触发计次 = 25
				else
					self.触发计次 = self.触发计次 - 1
				end
			end
		end
	end
end

function 场景类_假人:显示(dt,x,y,pys)
	if self.飞行~= nil then
	安全置变换矩阵(引擎.宽度2, 引擎.高度2, 0, 0, 0, tp.飞行高度, tp.飞行高度)
	安全置变换矩阵(0,0,0,0,0,0,0)
	end
	if not self.显示2 then
		return 0
	end

	self:更新(dt,x,y,pys)
	if jls(tp.角色坐标,self.坐标) < 800 or self.国境怪物移动 or self.境外怪物移动 then
		if self.行走时间 ~= nil then
			self.行走时间 = self.行走时间 - 1
			if self.行走时间 <= 0 then
				local 临时目标 = self.初始坐标
				if self.国境怪物移动 then
					临时目标 = xys(floor(self.国境移动[self.国境移动位置].x)+random(-6,6),floor(self.国境移动[self.国境移动位置].y))
				elseif self.境外怪物移动 then
					临时目标 = xys(floor(self.境外移动[self.境外移动位置].x)+random(-6,6),floor(self.境外移动[self.境外移动位置].y))
				else
					临时目标 = xys(floor(临时目标.x / 20)+random(-6,6),floor(临时目标.y / 20)+random(-6,6))
				end
				if 临时目标 ~= nil and self.目标格子[1] == nil then
					local a = xys(floor(self.坐标.x / 20),floor(self.坐标.y / 20))
					self.目标格子 = tp.场景.地图.寻路:寻路(a,临时目标)
					self:取目标()
					self.移动 = true
				end
				self.行走时间 = 250+random(-20,10)
				if self.国境怪物移动 or self.境外怪物移动 then
				    self.行走时间=1000
				end
			end
		end
		if tp.窗口.对话栏.可视 == false and self.方向 ~= self.记忆方向 and (self.执行事件 ~= "明雷怪" and not self.行走开关) then
			self:置方向(self.记忆方向)
		end
		----------@@@@@@@@@@@@@@@@@@@@@@@@@@@

		if jls(tp.角色坐标,self.坐标) < 150 then--判断玩家角色与NPC之间的距离是否小于100
			if self.喊话内容 then--只有当NPC有喊话内容时才会继续执行下面的逻辑。
				if self.喊话 == nil then--检查是否已经创建了NPC的喊话实例
					self.喊话 = require("script/display/shout").创建(tp)
				end
				if (self.喊话间隔 or 0)<os.time() then--检查上次喊话的时间间隔是否已经超过设定的间隔时间
					self.喊话间隔 = os.time() + 10--更新喊话间隔，将当前时间加上180秒作为下次喊话的时间。
					local 喊话内容 = self.喊话内容
					local 地图ID = self.地图ID
					if 地图ID == nil and tp ~= nil and tp.当前地图 ~= nil then
						地图ID = tp.当前地图
					end
					if 地图ID == 1208 and self.名称 == "乞丐" then
						喊话内容 = "行行好吧，给点钱吧~"
					end
					self.喊话:写入(self, self.假人, 喊话内容)--调用喊话实例的写入方法，将NPC自身对象、假人对象和喊话内容传入。
				end
			end
		end

		----------@@@@@@@@@@@@@@@@@@@@@@@@@@@

		local s = xys(floor(self.真实坐标.x),floor(self.真实坐标.y))
		--      tp.影子:显示(s + pys)
		self.假人[self.行为]:显示(s +  pys)

		local 名称颜色 = -350300386
		local 称谓颜色 = -931286529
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
		if self.移动 then
			self:开始移动(dt)
		end
		if self.特效 ~= nil then
			self.特效:更新(dt*self.帧率)
			if (self.特效.已载入 >= self.特效.结束帧) then
				self.特效 = nil
				return false
			end
			self.特效:显示(s + pys)
		end
		self.坐标.x = s.x
		self.坐标.y = s.y
		self.显示1 = true
	else
	    self.显示1 = false
	end




	if self.名称=="哭泣的女子"  or self.名称=="无面罗喉" or self.名称=="人族英灵" or self.名称=="魔族英灵"  or self.名称=="鬼族英灵" or self.名称=="仙族英灵" or self.名称=="龙族英灵" or self.名称=="幻音魔女"  then
		self.喊话:显示(self.坐标.x + pys.x,self.坐标.y + pys.y,dt,x,y)
	end

	if self.名称=="哭泣的女子" then
		self.喊话内容="救命！呜~ 有怪物！#15"
	elseif self.名称=="无面罗喉" then
		self.喊话内容="凡人，跪伏于吾脚下战栗吧！#89"
	elseif self.名称=="人族英灵" or self.名称=="魔族英灵" or self.名称=="鬼族英灵" or self.名称=="仙族英灵" or self.名称=="龙族英灵" then
		self.喊话内容="呃~~~~啊！啊！啊！我是谁？这是哪里？"
	elseif self.名称=="幻音魔女"  then
		self.喊话内容="人心鬼蜮，魔劫永存！"
	-- elseif self.名称=="王元宝" then
	-- 	self.喊话内容="#R奇珍异宝 \n#Y走过路过！\n#G 不要错过！\n#Y 零元购 零元购 \n  #147"
	-- elseif self.名称=="超级管家" then
	-- 	self.喊话内容="#R 家是港湾， \n#Y 再苦再累， \n#G 都有人等你！\n#Y 常回家看看！ \n  #110"




	end


end

function 场景类_假人:置方向(d)
	if self.假人["静立"].方向数 <= 1 then
		return false
	end
	if self.假人["行走"] ~= nil then
		self.假人["行走"]:置方向(d)
	end
	self.假人["静立"]:置方向(d)
	if self.假人["武器_静立"] ~= nil then
		self.假人["武器_静立"]:置方向(d)
		self.假人["武器_行走"]:置方向(d)
	end
	self.方向 = d
end

function 场景类_假人:置武器(假人,饰品)
	self:置方向(self.方向)
end

function 场景类_假人:置染色(染色方案,a,b,c)
	self.假人["静立"]:置染色(染色方案,a,b,c)
	if  self.假人["行走"] ~= nil then
		 self.假人["行走"]:置染色(染色方案,a,b,c)
	end
	self:置方向(self.方向)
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
