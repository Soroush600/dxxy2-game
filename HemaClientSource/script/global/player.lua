--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-10-03 12:31:45
--======================================================================--
local 场景类_玩家 = class()
local floor = math.floor
local random = 引擎.取随机整数
local xys = 生成XY
local qmxs = 引擎.取大话模型
local qmx = 引擎.取大话战斗模型
local remove = table.remove
local insert = table.insert
local rwzt,tp
local jds = 取两点角度
local jls = 取两点距离
local yds = 取移动坐标
local szb = 取四至八方向
local ARGB = ARGB
local mouse = 引擎.鼠标弹起
local pairs = ipairs
local qyg = 引擎.取野怪
local 光环补差x,光环补差y = 0,0
local 坐骑补差x,坐骑补差y=0,0
local 名称颜色 = -350300386
local 称谓颜色 = -931286529
local qhz = 引擎.取徽章特效
local qcwk = 引擎.取称谓框特效
local qzj = 引擎.取脚印特效
local function 安全置变换矩阵(...)
	if 引擎 ~= nil and type(引擎.置变换矩阵) == "function" then
		引擎.置变换矩阵(...)
	end
end
local js = 0
local js2 = 0
function 场景类_玩家:初始化(玩家)
	if tp == nil then
		tp = 引擎.场景
		rwzt = tp.字体表.人物字体_
	end
	玩家.x = (玩家.x or 0)
	玩家.y = (玩家.y or 0) + (random(1,12) / 100)
	self.玩家 = {}
	self.组队标志=tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000010)
	self.战斗动画=tp.资源:载入('dhdh.wdf',"网易假人动画",0x00000342)
	self.战神=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000076)
	self.战将=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000068)
	self.勇士=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000067)
	self.仙=tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000019)
	self.魔=tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000022)
	self.人=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000093)
	self.鬼=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000094)
	self.飞升1=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000059)
	self.名称 = 玩家.名称
	self.坐标 = xys(floor(玩家.x),floor(玩家.y)+0.1)
	self.真实坐标 = xys(floor(玩家.x),floor(玩家.y)+0.1)
	self.编号 = 玩家.编号
	self.x=玩家.x
	self.y=玩家.y
	self.行动速度=3
	self.玩家ID = 玩家.id
	self.行为 = "静立"
	self.方向 = 玩家.方向
	self.记忆方向 = self.方向
	self.真实编号 = 玩家.真实编号
	self.当前称谓=玩家.当前称谓
	self.执行事件 = nil
	self.初始坐标 = xys(floor(玩家.x),floor(玩家.y)+0.1)
	self.行走坐标 = xys(floor(玩家.x),floor(玩家.y)+0.1)
	self.事件ID = 玩家.事件ID
	self.武器 = 玩家.武器
	self.模型 = 玩家.模型
	self.组合 = 玩家.组合
	self.行走开关 = false
	self.队长开关 = 玩家.队长
	self.队伍 = 玩家.队伍
	self.类型 = "玩家"
	self.足迹特效={}
	self.所在地图 = nil
	self.组员数量 = 0
	self.队员编号 = 玩家.队员编号
	self.坐骑 = 玩家.坐骑
	self.染色组 = 玩家.染色组
	self.时装 = 玩家.时装
	self.染色方案 = 玩家.染色方案
	self.等级 = 玩家.等级
	self.性别 = 玩家.性别
	self.种族 = 玩家.种族
	self.帮派 = 玩家.帮派
	self.转生 = 玩家.转生
	self.战斗开关=玩家.战斗开关
	self.摊位名称=玩家.摊位名称
	self.变身=玩家.变身数据
	self.还童丹=玩家.还童丹
	self.飞升=玩家.飞升
	self.pk开关 = 玩家.pk开关
	self.强p开关 = 玩家.强p开关
	self.申请玩家 = nil
	self.飞行器 = 玩家.飞行器
	self.飞行层级 = 0
	self.飞行=玩家.飞行
	self.飞行驭器=玩家.飞行驭器
	self.飞行阶段=玩家.飞行阶段
	self.特效组={}
	self.记录路径={}
	local 资源 = qmxs(self.模型)
	self.飞行层级 =0
	self.飞行=玩家.飞行
	self.飞行驭器=玩家.飞行驭器

	if self.还童丹~=nil then
	    资源=qmxs(self.还童丹)
	elseif self.变身~=nil then
	    资源=qmxs(self.变身)

	end

	self.玩家 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
	if self.飞行 and self.飞行驭器 ~=nil then
		self:飞行改变()
	end
	if not self.飞行 then
		if self.坐骑~=nil then
			self:坐骑改变()
		end
	end
	if self.时装~=nil then
	    self:时装改变(self.时装)
	end


	self.喊话=require("script/display/shout").创建(tp)
	self.名称偏移 = xys(tp.字体表.人物字体_:取宽度(self.名称) / 2,-15)
	if 玩家.称谓 ~= "" and 玩家.称谓 ~= 0 and 玩家.称谓 ~= nil then
		self.称谓 = 玩家.当前称谓
		self.称谓偏移 = xys(tp.字体表.人物字体_:取宽度(self.称谓) / 2,-15)
		self.名称偏移.y = -35
	elseif 玩家.当前称谓 ~= "" and 玩家.当前称谓 ~= 0 and 玩家.当前称谓 ~= nil then
		self.称谓 = 玩家.当前称谓
		self.称谓偏移 = xys(tp.字体表.人物字体_:取宽度(self.称谓) / 2,-15)
		self.名称偏移.y = -35
	end

	self.目标格子 = {}
	self.方向开关 = 4--self.玩家.静立.方向数 == 8
	self.移动 = false
	if self.玩家.静立 ~= nil then
		self.静止转移 = self.玩家.静立.帧数 <= 4 or (self.执行事件 == "明雷怪" or self.行走开关)
		self:置方向(self.方向)
	end
	self.触发事件 = 玩家.触发事件
	self.触发计次 = 0
	self.显示1 = true

end

function 场景类_玩家:取目标()
	if self.目标格子[1] == nil then
		return
	end
	self.终点 =  xys(floor(self.目标格子[1].x*20),floor(self.目标格子[1].y*20))
end


function 场景类_玩家:更改称谓(内容)
	if  内容.当前称谓 ~= 0 and 内容.当前称谓 ~= nil then
		if self.称谓 ~= nil and self.称谓 ~= "" then
			self.名称偏移.y = self.名称偏移.y + 35
		end

		if 内容.当前称谓 ~= "" then
			--print(666)
			self.称谓 = 内容.当前称谓
			self.称谓偏移 = xys(tp.字体表.人物字体_:取宽度(self.称谓) / 2,-15)
			self.名称偏移.y =  -35
		elseif 内容.当前称谓 == "" and self.称谓 ~= "" then
			--print(77)
			self.名称偏移 = xys(tp.字体表.人物字体_:取宽度(self.名称) / 2,-15)
			--self.名称偏移.y = 0
			self.称谓 =""
		end

	end
end

function 场景类_玩家:开始移动()
	if self.目标格子[1] == nil then
		self:停止移动()
		return
	end
	if self.行为 == "行走" then
		self.行动速度=1.5
	elseif self.行为 == "奔跑" then
	    self.行动速度=4
	end
	if  self.飞行 and self.队长开关==true and (self.飞行驭器=="净心荷" or self.飞行驭器=="富贵锦" or self.飞行驭器=="奔云燕" or self.飞行驭器=="筋斗云" or self.飞行驭器=="轻鸿羽" or self.飞行驭器=="香叶扇")then
		self.行动速度=4.5
	elseif self.飞行 and self.队长开关==true and (self.飞行驭器=="定魂莲" or self.飞行驭器=="无妄锦" or self.飞行驭器=="冰霓蝶" or self.飞行驭器=="旋霜云" or self.飞行驭器=="藏虹羽" or self.飞行驭器=="寒露扇") then
		self.行动速度=4.8
	elseif self.飞行 and self.队长开关==true and (self.飞行驭器=="画水尘莲" or self.飞行驭器=="玲珑素锦" or self.飞行驭器=="妙音彩鱼" or self.飞行驭器=="万象星云" or self.飞行驭器=="百灵风羽" or self.飞行驭器=="雕龙玉扇") then
		self.行动速度=5
	elseif self.飞行 and self.队长开关==true and (self.飞行驭器=="碧影琉璃台" or self.飞行驭器=="遮霞闭月锦" or self.飞行驭器=="紫蜈追梦筝" or self.飞行驭器=="电闪雷鸣云" or self.飞行驭器=="青澜牵星羽" or self.飞行驭器=="春秋乾坤扇") then
		self.行动速度=5.5
	elseif self.飞行 and self.队长开关==true and (self.飞行驭器=="金玉宝莲台" or self.飞行驭器=="叠彩狮王锦" or self.飞行驭器=="飞龙流珠席" or self.飞行驭器=="五色祥云" or self.飞行驭器=="流冥翠羽" or self.飞行驭器=="火凰焚天扇") then
		self.行动速度=6
	else
	    if self.飞行  and (self.飞行驭器=="净心荷" or self.飞行驭器=="富贵锦" or self.飞行驭器=="奔云燕" or self.飞行驭器=="筋斗云" or self.飞行驭器=="轻鸿羽" or self.飞行驭器=="香叶扇")then
	      self.行动速度=4.5
	    elseif self.飞行  and (self.飞行驭器=="定魂莲" or self.飞行驭器=="无妄锦" or self.飞行驭器=="冰霓蝶" or self.飞行驭器=="旋霜云" or self.飞行驭器=="藏虹羽" or self.飞行驭器=="寒露扇") then
	      self.行动速度=4.8
	    elseif self.飞行  and (self.飞行驭器=="画水尘莲" or self.飞行驭器=="玲珑素锦" or self.飞行驭器=="妙音彩鱼" or self.飞行驭器=="万象星云" or self.飞行驭器=="百灵风羽" or self.飞行驭器=="雕龙玉扇") then
	      self.行动速度=5
	    elseif self.飞行  and (self.飞行驭器=="碧影琉璃台" or self.飞行驭器=="遮霞闭月锦" or self.飞行驭器=="紫蜈追梦筝" or self.飞行驭器=="电闪雷鸣云" or self.飞行驭器=="青澜牵星羽" or self.飞行驭器=="春秋乾坤扇") then
	      self.行动速度=5.5
	    elseif self.飞行  and (self.飞行驭器=="金玉宝莲台" or self.飞行驭器=="叠彩狮王锦" or self.飞行驭器=="飞龙流珠席" or self.飞行驭器=="五色祥云" or self.飞行驭器=="流冥翠羽" or self.飞行驭器=="火凰焚天扇") then
	      self.行动速度=6
	   end
	end

	local 方向 = 取八方向(jds(self.真实坐标,self.终点),not self.方向开关)
	if jls(self.真实坐标,self.终点) < 4 then -- 小于可移动点直接到达位置
		self.真实坐标 = self.终点
		remove(self.目标格子, 1)
		if #self.目标格子 <= 0 then
			self:停止移动()
		end
		self:取目标()
		return false
	end
	self.真实坐标 = yds(self.真实坐标,self.终点,self.行动速度)
	self.x,self.y=self.真实坐标.x,self.真实坐标.y
	if self.显示1 then
		self:置方向(方向)
	end
end

function 场景类_玩家:停止移动()
	self.目标格子 = {}
	self.行为 = "静立"
	self.移动 = false
	self.行走开关 = false
end

function 场景类_玩家:更新(dt,x,y)
	if self.行走开关 == true then
		self:取目标()
		self.移动 = true
	end
	if self.显示1 then
		local asa = 1
		if self.行为 == "行走" then
			asa = 1
		end
		if self.玩家[self.行为] ~= nil then
			if self.玩家["飞行_"..self.行为] ~= nil then
				self.玩家["飞行_"..self.行为]:更新(dt*asa)
				if self.玩家["飞行阴影_"..self.行为] ~= nil then
					self.玩家["飞行阴影_"..self.行为]:更新(dt*asa)
				end
			end
			self.玩家[self.行为]:更新(dt*asa)
			if self.玩家[self.行为]:是否选中(x,y) and tp:可操作() and not tp.第一窗口移动中 then
				tp.选中玩家 = true
				if mouse(0) and jls(tp.角色坐标,self.坐标) < 250 and self.执行事件 ~= "摆摊" and not self.开启跟随 and self.特效 == nil then
					if not self.静止转移 then
						-- self:事件开始()
						if tp.窗口.对话栏.可视 then
							self:事件方向(tp.角色坐标,self.坐标)
						end
					end
				end
			end
		end
	 	for i=1,#self.特效组 do
			if self.特效组[i] ~= nil then
			self.特效组[i]:更新(dt)
			end
     	end
	end
end

function 场景类_玩家:显示(dt,x,y,pys)
	if not self.飞行 then
		安全置变换矩阵(引擎.宽度2, 引擎.高度2,0,0,0,tp.飞行高度,tp.飞行高度)
	end
	self:更新(dt,x,y,pys)
    self.战斗动画:更新()

	if self.移动 then
		self:开始移动(dt)
	end

	名称颜色 = -350300386
	称谓颜色 = -931286529
	local yx = false

	for i=1,#self.足迹特效 do
		if self.足迹特效[i]~=nil then
		   self.足迹特效[i].动画:更新(dt)
		   self.足迹特效[i].动画:显示(self.足迹特效[i].x+pys.x,self.足迹特效[i].y+pys.y)
		   if self.足迹特效[i].动画.当前帧>=self.足迹特效[i].动画.结束帧 then
		       remove(self.足迹特效,i)
		   end
		end
	end

	if jls(tp.角色坐标,self.真实坐标) < 800 then--
		if tp.窗口.对话栏.可视 == false and self.方向 ~= self.记忆方向 and (self.执行事件 ~= "明雷怪" and not self.行走开关) then
			self:置方向(self.方向)
		end
		local s = xys(floor(self.真实坐标.x),floor(self.真实坐标.y))
		if self.玩家[self.行为] ~= nil  and 屏蔽玩家==0 then
			if self.玩家["飞行_"..self.行为] ~= nil then
				self.玩家["飞行_"..self.行为]:显示(s + pys)
				if self.玩家["飞行阴影_"..self.行为] ~= nil then
					local 修正={x=0,y=110}
					self.玩家["飞行阴影_"..self.行为]:显示(s + pys+修正)
				end

			end
			self.玩家[self.行为]:显示(s.x + pys.x + 光环补差x + 坐骑补差x,s.y + pys.y  +光环补差y+坐骑补差y)
			if (self.玩家[self.行为]:是否选中(x,y)  or yx)  and (tp.鼠标.取当前() == "组队" or tp.鼠标.取当前()=="给予"or tp.鼠标.取当前()=="添加" or tp.鼠标.取当前()=="交易" or tp.鼠标.取当前()=="平时攻击") then
				self.移动 = false
				if mouse(0) and tp.鼠标.取当前() == "组队" then
					if self.队长开关 then
						人物点击=true
						发送数据(4002,{id=self.玩家ID,名称=self.名称,模型=self.模型,等级=self.等级,转生=self.转生,飞升=self.飞升,种族=self.种族,性别=self.性别})
						tp.鼠标.还原鼠标()
					else
						tp.提示:写入("#Y/先看下他是不是队长吧")
					end
				elseif mouse(0) and tp.鼠标.取当前()=="给予" then
					人物点击=true
					发送数据(3716,{id=self.玩家ID,名称=self.名称,模型=self.模型,等级=self.等级,转生=self.转生,飞升=self.飞升,种族=self.种族,性别=self.性别,类型="玩家"})
					tp.鼠标.还原鼠标()
				elseif mouse(0) and tp.鼠标.取当前()=="平时攻击" then
					人物点击=true
					tp.鼠标.还原鼠标()
					发送数据(33,{序列=self.玩家ID})
				elseif mouse(0) and tp.鼠标.取当前()=="交易" then
					人物点击=true
					发送数据(3718,{id=self.玩家ID,名称=self.名称,模型=self.模型,等级=self.等级,转生=self.转生,飞升=self.飞升,种族=self.种族,性别=self.性别,类型="场景"})
					tp.鼠标.还原鼠标()
				elseif mouse(0) and tp.鼠标.取当前()=="添加" then
					人物点击=true
					发送数据(21,{id=self.玩家ID,名称=self.名称,模型=self.模型,等级=self.等级,转生=self.转生,飞升=self.飞升,种族=self.种族,性别=self.性别})
					tp.鼠标.还原鼠标()
				end
			end
			if self.玩家[self.行为]:是否选中(x,y) and tp:可操作() and not tp.第一窗口移动中 then
				self.玩家[self.行为]:置高亮()
				名称颜色 = -419495936
				称谓颜色 = -419495936
			else
				self.玩家[self.行为]:取消高亮()
			end
		end
		if self.摊位名称~=nil and 玩家摊位显示开关 then
			local 摊位xy=xys(floor(self.x),floor(self.y)) + pys
			local 摊位长度=string.len(self.摊位名称)
			全局界面元素 = 读配置("./config.ini","mhxy","风格")
		    if 全局界面元素=="经典红木" then
			    摊位:显示(摊位xy.x,摊位xy.y-119)
				摊位文字:显示(摊位xy.x-50+(54-摊位长度/2*14/2),摊位xy.y-114,self.摊位名称)
		    end
			if 摊位:是否选中(x,y) and 引擎.鼠标弹起(左键) and tp.所在窗口==0 then
				发送数据(3725,{id=self.玩家ID,名称=self.名称,模型=self.模型})
			end
		end
		if 屏蔽名称==0 then
			if self.称谓 == nil or self.称谓 == "" then
				--print(self.名称偏移)
				rwzt:置颜色(名称颜色)
				rwzt:置阴影颜色(ARGB(200,0,0,0))
				if self.转生==0 then
					rwzt:置颜色(ARGB(180,0,255,0))
				elseif self.转生==1 then
					rwzt:置颜色(ARGB(170,250,120,20))
				elseif self.转生==2 then
					rwzt:置颜色(ARGB(200,0,255,255))
				elseif self.转生==3 then
					rwzt:置颜色(ARGB(200,178,34,34))
				end
				if self.飞升~=nil then
				rwzt:置颜色(ARGB(200,75,0,108))
				end
				rwzt:显示x(s + pys - self.名称偏移,self.名称)
				rwzt:置阴影颜色(-1275068416)
			else

				if self.称谓=="水陆大会·战神" then
					self.战神:更新(dt)
					self.战神:显示(s + pys+{x=-25,y=20}-self.名称偏移)
				elseif self.称谓=="水陆大会·战将" then
					self.战将:更新(dt)
					self.战将:显示(s + pys+{x=-25,y=20}-self.名称偏移)
				elseif self.称谓=="水陆大会·勇士" then
					self.勇士:更新(dt)
					self.勇士:显示(s + pys+{x=-23,y=20}-self.名称偏移)
				elseif self.称谓=="跨服·季军战队成员" then
					称谓颜色=黄色
				elseif self.称谓=="跨服·亚军战队成员" then
					称谓颜色=黄色
				elseif self.称谓=="跨服·冠军战队成员" then
					称谓颜色=黄色
				elseif self.称谓=="九玄仙尊" then
					称谓颜色=黄色
		            self.飞升1:更新(dt)
					self.飞升1:显示(s + pys+{x=-72,y=30})
		            self.仙:更新(dt)
					self.仙:显示(s + pys+{x=-3,y=10})
				elseif self.称谓=="人界人皇" then
					称谓颜色=黄色
		            self.飞升1:更新(dt)
					self.飞升1:显示(s + pys+{x=-72,y=30})
		            self.人:更新(dt)
					self.人:显示(s + pys+{x=1,y=14})
				elseif self.称谓=="九幽魔帝" then
					称谓颜色=黄色
		            self.飞升1:更新(dt)
					self.飞升1:显示(s + pys+{x=-72,y=30})
		            self.魔:更新(dt)
					self.魔:显示(s + pys+{x=1,y=12})
				elseif self.称谓=="无敌鬼仙" then
					称谓颜色=黄色
		            self.飞升1:更新(dt)
					self.飞升1:显示(s + pys+{x=-72,y=30})
		            self.鬼:更新(dt)
					self.鬼:显示(s + pys+{x=-1,y=10})
				end
				if self.称谓框~=nil then
				   self.称谓框:更新(dt)
				   self.称谓框:显示(s + pys - self.称谓偏移-{x=-30,y=-10})
				end
				rwzt:置颜色(称谓颜色)
				rwzt:显示x(s + pys - self.称谓偏移,self.称谓)

				rwzt:置阴影颜色(ARGB(200,0,0,0))
				if self.转生==0 then
					rwzt:置颜色(ARGB(180,0,255,0))
				elseif self.转生==1 then
					rwzt:置颜色(ARGB(170,250,120,20))
				elseif self.转生==2 then
					rwzt:置颜色(ARGB(200,0,255,255))
				elseif self.转生==3 then
					rwzt:置颜色(ARGB(200,178,34,34))
				end
				if self.飞升~=nil then
				rwzt:置颜色(ARGB(200,75,0,108))
				end
				rwzt:显示x(s + pys - self.名称偏移,self.名称)
				rwzt:置阴影颜色(-1275068416)
			end
			if self.徽章~=nil then
			    self.徽章:更新(dt)
			    self.徽章:显示(s + pys -  self.名称偏移-{x=35,y=-15})
			end
		end
	if  self.行为~="静立" and self.足迹~=nil then
	    js=js+1
	    if js>30 then
	    	local zjzy = qzj(self.足迹)
	    	self.足迹特效[#self.足迹特效+1]={}
	        self.足迹特效[#self.足迹特效].动画=tp.资源:载入(zjzy[2],"网易WDF动画",zjzy[1])
	        self.足迹特效[#self.足迹特效].动画:置方向(self.方向)
	        self.足迹特效[#self.足迹特效].x=s.x--+pys.x--+pys.x
	        self.足迹特效[#self.足迹特效].y=s.y--+pys.y--s.y--+pys.y
	        js=0
	    end
	end
	if self.特效 ~= nil then
		self.特效:更新(dt*self.帧率)
		if (self.特效.已载入 >= self.特效.结束帧) then
			self.特效 = nil
			return false
		end
		self.特效:显示(s + pys)
	end
	for i=1,#self.特效组 do
		if self.特效组[i] ~= nil then
			self.特效组[i]:显示(xys(floor(self.x),floor(self.y)) + pys)
			if (self.特效组[i].已载入 >= self.特效组[i].帧数-2) then
				self.特效组[i] = nil
				remove(self.特效组,i)
			end
		end
	end
	self.坐标.x = s.x
	self.坐标.y = s.y
	if self.队长开关 then
		self.组队标志:更新(dt)
		local Qs = 生成XY(floor(self.真实坐标.x),floor(self.真实坐标.y-100))
		Qs = 生成XY(floor(self.真实坐标.x),floor(self.真实坐标.y-100))
		self.组队标志:显示(Qs + pys)
	end
	self.显示1 = true
	if self.战斗开关 then
		self.显示坐标=xys(floor(self.x),floor(self.y)) + pys
		self.战斗动画:显示(self.显示坐标.x,self.显示坐标.y-100)
	end
		self.喊话:显示()
	else
	    self.显示1 = false
	end
	if  self.飞行 then
		安全置变换矩阵(0,0,0,0,0,0,0)
	end
end

function 场景类_玩家:置方向(d)
	if self.变身~=nil or self.行为== "行走" or self.行为== "静立"  or self.行为== "奔跑" then
		d= 取四至八方向(d)
	end
	if self.玩家["静立"]~=nil  then
		self.玩家["静立"]:置方向(d)
	end
	if self.玩家["行走"]~=nil  then
		self.玩家["行走"]:置方向(d)
	end
	if self.玩家["奔跑"]~=nil  then
		self.玩家["奔跑"]:置方向(d)
	end
	self.方向 = d
	if self.装饰~=nil and self.装饰配置~=nil and self.装饰配置.方向~=0 then
		self.装饰:置方向(d,nil,1)
	end
	if self.玩家["飞行_静立"] ~= nil then
		self.玩家["飞行_静立"]:置方向(d)
		self.玩家["飞行_行走"]:置方向(d)
		self.玩家["飞行_奔跑"]:置方向(d)
		if self.玩家["飞行阴影_静立"] ~= nil then
			self.玩家["飞行阴影_静立"]:置方向(d)
			self.玩家["飞行阴影_行走"]:置方向(d)
			self.玩家["飞行阴影_奔跑"]:置方向(d)
		end
	end

end

function 场景类_玩家:更改染色(数据)
	self.玩家["静立"]:置染色(数据.染色方案,数据.染色组[1],数据.染色组[2],数据.染色组[3],0)
	self.玩家["行走"]:置染色(数据.染色方案,数据.染色组[1],数据.染色组[2],数据.染色组[3],0)
end

function 场景类_玩家:设置动画(类型)
	--if self.特效组~= nil then---状态特效报错添加
	insert(self.特效组,tp:载入特效(类型))
    --end
end
function 场景类_玩家:设置路径2(数据)
    self.移动距离=数据.距离
	local a = xys(floor(self.x / 20),floor(self.y / 20))
    self.目标格子 = tp.场景.地图.寻路:寻路(a,数据)
	if self.目标格子 ~= nil and self.目标格子[1] ~= nil then
		self:取目标(self.目标格子[1],数据.id)
		self.移动=true
		self.行走开关 = true
		if 数据.行为~=nil then
		   self.行为=数据.行为
		end

	else
		self.目标格子 = {}
	end
end
function 场景类_玩家:设置路径(数据)
    self.移动距离=数据.距离
	local a = xys(floor(self.x / 20),floor(self.y / 20))
    self.目标格子 = tp.场景.地图.寻路:寻路(a,数据)
	if self.目标格子 ~= nil and self.目标格子[1] ~= nil then
		self:取目标(self.目标格子[1],数据.id)
		self.移动=true
	else
		self.目标格子 = {}
	end
end

function 场景类_玩家:设置坐标(内容)
	self.x,self.y=内容.x,内容.y
	self:停止移动()
end
function 场景类_玩家:时装改变()
	local zy = {}
	if self.时装[1]~=nil then
		zy = qhz(self.时装[1].名称)
	    self.徽章= tp.资源:载入(zy[2],"网易WDF动画",zy[1])
	end
	if self.时装[2]~=nil then
		zy = qcwk(self.时装[2].名称)
	    self.称谓框= tp.资源:载入(zy[2],"网易WDF动画",zy[1])
	end
	if self.时装[4]~=nil then
		self.足迹=self.时装[4].名称
	end
	self:置方向(self.方向)
end
function 场景类_玩家:坐骑改变()
	if self.变身 ~= nil or self.还童丹~=nil  then return  end

	local 模型=self.模型
	local 坐骑=self.坐骑.模型
	local 资源 =  qmxs(模型,nil,nil,坐骑)
	if 资源==nil then
		return
	end
	self.玩家 = {
	["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),
	["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),
	["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
	坐骑补差x,坐骑补差y=0,0
	self:置方向(self.方向)
end

function 场景类_玩家:卸下坐骑(id)
	if self.变身 ~= nil or self.还童丹~=nil   then return  end
		--self.坐骑 = nil
	    self:置方向(self.方向,id)
		self:刷新动画()
		坐骑补差x,坐骑补差y=0,0
		self.坐骑 = nil

end

function 场景类_玩家:刷新动画()

	local 资源 = qmxs(self.模型)
	if self.还童丹~=nil then
	    资源=qmxs(self.还童丹)
	elseif self.变身~=nil then
	    资源=qmxs(self.变身)
	elseif self.坐骑~=nil and self.坐骑.模型~=nil then
	   资源 =  qmxs(self.模型,nil,nil,self.坐骑.模型)
	end
	self.玩家.静立 = tp.资源:载入(资源[5],"网易WDF动画",资源[1])
	self.玩家.行走 = tp.资源:载入(资源[5],"网易WDF动画",资源[2])
	self.玩家.奔跑 = tp.资源:载入(资源[5],"网易WDF动画",资源[3])
	if self.飞行 and self.飞行驭器~=nil then
		self:飞行改变()
	else
		self.玩家["飞行_静立"] = nil
		self.玩家["飞行_行走"] = nil
		self.玩家["飞行_奔跑"] = nil
		if self.坐骑~=nil and self.坐骑.模型~=nil then
			self:坐骑改变()
		end
	end
end
function 场景类_玩家:飞行改变()
	if self.飞行驭器~="云鹤" and self.飞行驭器~="凌虚扇" and self.飞行驭器~="腾龙" and self.飞行驭器~="七星龙珠" and self.飞行驭器~="引魂鸟" then
		local 飞行资源=引擎.飞行器(self.飞行驭器)
		if 飞行资源[1]==nil then return end

		self.玩家["行走"] = self.玩家["静立"]
		self.玩家["奔跑"] = self.玩家["静立"]
		self.玩家["飞行_静立"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[1])
		self.玩家["飞行_行走"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[1])
		self.玩家["飞行_奔跑"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[1])
		if 飞行资源[2]==nil then return end
	    self.玩家["飞行阴影_静立"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[2])
		self.玩家["飞行阴影_行走"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[2])
		self.玩家["飞行阴影_奔跑"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[2])
	end
	self:置方向(self.方向)
end
function 场景类_玩家:刷新模型(模型,飞升)
	self.模型=模型
	local 资源 = qmxs(self.模型)
	if self.还童丹~=nil then
	    资源=qmxs(self.还童丹)
	elseif self.变身~=nil then
	    资源=qmxs(self.变身)
	elseif self.坐骑~=nil and self.坐骑.模型~=nil then
	   资源 =  qmxs(self.模型,nil,nil,self.坐骑.模型)
	end
	self.飞升=飞升
	self.玩家 = {
	["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),
	["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),
	["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
end
function 场景类_玩家:重新加载动画()
	local 资源 = qmxs(self.模型)
	if self.还童丹~=nil then
	    资源=qmxs(self.还童丹)
	elseif self.变身~=nil then
	    资源=qmxs(self.变身)
	elseif self.坐骑~=nil and self.坐骑.模型~=nil then
	   资源 =  qmxs(self.模型,nil,nil,self.坐骑.模型)
	end
	self.玩家 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
    if self.飞行 and self.飞行驭器~=nil then
		self:飞行改变()
	end
end

function 场景类_玩家:穿戴装备(武器)
	local 资源 = qmxs(self.模型)
	if self.还童丹~=nil then
	    资源=qmxs(self.还童丹)
	elseif self.变身~=nil then
	    资源=qmxs(self.变身)
	elseif self.坐骑~=nil and self.坐骑.模型~=nil then
	   资源 =  qmxs(self.模型,nil,nil,self.坐骑.模型)
	end
	self.玩家 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
	self:置方向(self.方向,id)
	self.静止转移 = self.玩家.静立.帧数 <= 4 or (self.执行事件 == "明雷怪" or self.行走开关)
end









function 场景类_玩家:置染色(染色方案,a,b,c)
	self.玩家["静立"]:置染色(染色方案,a,b,c)
	if self.玩家.行走 ~= nil then
		self.玩家.行走:置染色(染色方案,a,b,c)
	end
	self:置方向(self.方向)
end

function 场景类_玩家:事件方向(a,b)
	if self.方向开关 then
		self:置方向(取八方向(floor(取两点角度(b,a))))
		tp.场景.人物:置方向(取八方向(floor(取两点角度(a,b))))
	else
		self:置方向(szb(取八方向(floor(取两点角度(b,a)))))
		tp.场景.人物:置方向(取八方向(floor(取两点角度(a,b))))
	end
end

return 场景类_玩家
