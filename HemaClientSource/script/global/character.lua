--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-04-08 22:40:22
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 场景类_人物 = class()
local pi = math.pi/8
local floor = math.floor
local ceil  = math.ceil
local insert = table.insert
local remove = table.remove
local min = math.min
local random = 引擎.取随机整数
local xys = 生成XY
local mtb = 取八方向
local jlb = 取两点距离
local yds = 取移动坐标
local jdb = 取两点角度
local tp = 引擎.场景

local function 深拷贝数据(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end
  local 副本 = {}
  已拷贝[数据] = 副本
  for k, v in pairs(数据) do
    副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end
local tpc = 引擎.场景.场景
local hds = 取两点孤度
local ARGB = ARGB
local qmxs = 引擎.取大话模型
local mouses = 引擎.鼠标按住
local mousea = 引擎.鼠标弹起
local mousax = 引擎.鼠标按下
local qhz = 引擎.取徽章特效
local qcwk = 引擎.取称谓框特效
local txk = 引擎.取头像框特效
local qzj = 引擎.取脚印特效
-- local ems = 引擎.取敌人信息
-- local emj = 引擎.取等级怪
local bzs = 取四至八方向
local 坐骑补差x,坐骑补差y=0,0
local 光环补差x,光环补差y = 0,0
local 人物字体
local js = 0

function 场景类_人物:初始化()
	self.人物模型=tp.队伍[1].模型
	local 资源 = qmxs(tp.队伍[1].模型)
	self.人物 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
	self.id=tp.队伍[1].数字id
	self.特效组 = {}
	self.队伍令牌=false
	self.行为 = "静立"
	self.方向 = 4
	self.行动速度=1.5
	self.组队延迟恢复 = 0
	self.足迹特效={}
	self.移动 = false
	self.目标格子 = {}
	self.目标格子索引 = 1
	self.名称偏移 = xys(tp.字体表.人物字体_:取宽度(tp.队伍[1].名称) / 2,-15)
	self.称谓宽度 = 0
	self:置模型()
	self.鼠标点击动画组 = {}
	self.标识 = true
	self.坐标 = xys()
	self.类型 = "主角"
	self.x,self.y=tp.角色坐标.x,tp.角色坐标.y
	self.增加 = {x=0,y=0}
	self.延时 = 0
	self.标识 = true
	self.移动计时=0
	self.鼠标点击特效 = tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000339)
	self.队伍令牌=tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000010)
	self.战斗动画=tp.资源:载入('addon.wdf',"网易WDF动画",0x97C79EDB)
	self.战神=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000076)
	self.战将=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000068)
	self.勇士=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000067)
	self.仙=tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000019)
	self.魔=tp.资源:载入('cestup.wdf',"网易WDF动画",0x00000022)
	self.人=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000093)
	self.鬼=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000094)
	self.飞升1=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000059)
	人物字体 = tp.字体表.人物字体_
	--tp.坐骑列表=tp.队伍[1].坐骑列表
	--table.print(tp.队伍[1].时装)
	tp.坐骑=深拷贝数据(tp.队伍[1].坐骑)
	if tp.坐骑~=nil then
       self:坐骑改变(tp.队伍[1].模型,tp.队伍[1].坐骑[1],tp.队伍[1].坐骑[2])
	end


	if tp.队伍[1].时装~=nil and tp.队伍[1].时装[1]~=nil then
	    self:时装改变(tp.队伍[1].时装)
	end
	self.飞行层级 = 1
end
--table.print(tp.队伍[1])

function 场景类_人物:置传送(m)
	if tp.剧情开关.押镖 ~= false then
		tp.提示:写入("#Y/押镖过程中还是走的比较安全一点")
		return false
	elseif tp.剧情开关.副本 ~= false then
		tp.提示:写入("#Y/副本进行中不能使用该功能")
		return false
	end

end

function 场景类_人物:取目标(xy)
	local 当前目标 = self.目标格子 and self.目标格子[self.目标格子索引]
	if 当前目标 == nil then
		return
	end
	-- tp.场景.地图.增加.z = 2.5
	zd =  xys(floor(当前目标.x*20),floor(当前目标.y*20))
end

function 场景类_人物:推进目标格子()
	if self.目标格子 == nil then
		return nil
	end
	local 目标格子 = self.目标格子[self.目标格子索引]
	if 目标格子 == nil then
		return nil
	end
	repeat
		self.目标格子索引 = self.目标格子索引 + 1
		目标格子 = self.目标格子[self.目标格子索引]
		if 目标格子 == nil then
			return nil
		end
	until 目标格子.x ~= floor(tp.角色坐标.x / 20) or 目标格子.y ~= floor(tp.角色坐标.y / 20)
	return 目标格子
end

function 场景类_人物:取跟随坐标(i)
	return xys(tp.角色坐标.x,tp.角色坐标.y)
end

function 场景类_人物:开始移动(pys,dt)
	if self.目标格子==nil or self.目标格子[self.目标格子索引] == nil then
		self:停止移动(1)
		return
	end
	if 屏蔽玩家==1 then
	    屏蔽玩家=0
	end
	if 屏蔽名称==1  then
	    屏蔽名称=0
	end
	if self.行为 == "行走" then
		self.行动速度=1.5
	elseif self.行为 == "奔跑" then
	    self.行动速度=4
	end

	local 飞行速度 = 0
	 if  tp.飞行 and tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].阶段==1  then
		 self.行动速度=4.5
	 elseif tp.飞行 and tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].阶段==2  then
		 self.行动速度=4.8
	 elseif tp.飞行 and tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].阶段==3  then
		 self.行动速度=5
	 elseif tp.飞行 and tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].阶段==4  then
		 self.行动速度=5.5
	 elseif tp.飞行 and tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].阶段==5  then
		 self.行动速度=6
	 end
	local 帧倍率 = 1
	if type(dt) == "number" and dt > 0 and dt < 1 then
		帧倍率 = dt * 60
		if 帧倍率 > 2.5 then
			帧倍率 = 2.5
		end
	end
	local dsa = mtb(jdb(tp.角色坐标,zd))
	if tp.队伍[1].变身[1] then
		dsa = bzs(dsa)
	end
	if jlb(tp.角色坐标,{x=self.目标格子[#self.目标格子].x*20,y=self.目标格子[#self.目标格子].y*20})<=self.移动距离 then
		self:停止移动(2)
		return
	end
	if jlb(tp.角色坐标,zd) <= 4  then -- 小于可移动点直接到达位置
		if self.目标格子索引 >= #self.目标格子 then
		   self:停止移动(3)
		   return
		end
		self:推进目标格子()
		tp.场景.跟随坐标 = {self.目标格子}
		if self.目标格子==nil or self.目标格子[self.目标格子索引]==nil then
			self:停止移动(3)
			return
		end
		self:取目标(self.目标格子[self.目标格子索引])
	end
	local 当前距离 = jlb(tp.角色坐标,zd)
	local 移动步长 = self.行动速度 * 帧倍率
	if 当前距离 < 移动步长 then
		移动步长 = 当前距离
	end
	tp.角色坐标 = yds(tp.角色坐标,zd,移动步长)------移动速度

	self.x,self.y=tp.角色坐标.x,tp.角色坐标.y

	if 系统参数.时间2-self.移动计时>=0.2 then
		self.移动计时=os.clock ()
		客户端:发送数据(1002,{x=math.floor(tp.角色坐标.x),行为=self.行为,y=math.floor(tp.角色坐标.y)},1)
	end
	self:置方向(dsa)
end

function 场景类_人物:停止移动(原因)
	self.目标格子 = {}
	self.目标格子索引 = 0
	self.鼠标点击动画组 = {}
	self.行为 = "静立"
	self.移动 = false
	-- tpc.地图.增加.z = 1
	zd = nil
	tp.窗口.小地图:清空()
	local d = self.方向
	if tp.队伍[1].坐骑~=nil and tp.队伍[1].坐骑.模型~=nil then
	  self:置方向(d)
	end
end

function 场景类_人物:队伍移动(xy)
	local 格子 = 生成XY(floor(xy.x/20),floor(xy.y/20))
	local 内容={x=格子.x,y=格子.y,距离=0}
	self.行为="奔跑"
	格子.行为="奔跑"
	self:设置路径(内容)
	格子.队伍=true
	客户端:发送数据(1001,格子,1)

end

function 场景类_人物:队伍路径(xy)
	if tp.场景.人物.队长路径[1] then
		xy.距离 =取两点距离(xy,tp.场景.人物.队长路径[1])
		tp.场景.人物.队长路径总长=tp.场景.人物.队长路径总长+xy.距离
	else
		xy.距离 =0
	end
	table.insert(tp.场景.人物.队长路径, 1, xy)
end
function 场景类_人物:更新(dt,x,y) end


function 场景类_人物:显示(dt,x,y,pys)
	self:更新(dt,x,y,pys)
	人物点击=false
	if self.隐藏 then
		return
	end
    self.队伍令牌:更新()
    self.战斗动画:更新()
	local asa = 1-----------
	self.人物[self.行为]:更新(dt*asa)

	if self.人物["飞行_"..self.行为]~=nil then
	    self.人物["飞行_"..self.行为]:更新(dt*asa)
	    if self.人物["飞行阴影_"..self.行为]~=nil then
	    self.人物["飞行阴影_"..self.行为]:更新(dt*asa)
	    end
	end
	local 名称颜色 =  -350300386
	local 称谓颜色 =  -931286529
	local yx = false
	if self.人物["飞行_"..self.行为]~=nil and self.人物["飞行_"..self.行为]:是否选中(x,y) then
	    yx = true
	end
	if (self.人物[self.行为]:是否选中(x,y) or yx) and tp:可操作() and not tp.第一窗口移动中 then
		self.人物[self.行为]:置高亮()
		名称颜色 = -419495936
		称谓颜色 = -419495936
	else
		self.人物[self.行为]:取消高亮()
	end
	if tp.当前称谓 ~= "" and tp.当前称谓 ~= "无称谓" and tp.当前称谓 ~= nil then
		if self.名称偏移.y ~= -35 then
			self.名称偏移.y = -35
		end
	else
		if self.名称偏移.y ~= -15 then
			self.名称偏移.y = -15
		end
	end
	if self.组队延迟恢复 ~= 0 then

self.组队延迟恢复 = self.组队延迟恢复 + 1
if self.组队延迟恢复 >= 10 then
tp.鼠标.还原鼠标()
self.组队延迟恢复 = 0
	end
	end
	if mouses(0) and (self.队长开关==nil and #tp.队伍数据 >= 1) then
		tp.可对话=false
	else
		tp.可对话=true
		if self.队长开关 or (#tp.队伍数据==0 and 摊位名称==nil) then
			if mouses(0) and not tp.选中假人  then
				if self.延时 <= 0 and tp:可通行() and tp:可通行2() then
					if tp.鼠标.取当前()=="组队" and (self.人物[self.行为]:是否选中(x,y) or yx)  then
						if self.组队延迟恢复==0 then
					    人物点击=true

						客户端:发送数据(4002,{
							id=tp.队伍[1].数字id,
							名称=tp.队伍[1].名称,
							模型=tp.队伍[1].模型,
							等级=tp.队伍[1].等级,
							转生=tp.队伍[1].转生,
							飞升=tp.队伍[1].飞升,
							种族=tp.队伍[1].种族,
							性别=tp.队伍[1].性别
						},1)


						self.组队延迟恢复 = 1
						end

					elseif tp.鼠标.取当前()=="普通"  then
						if self.延时 <= 0 then
							tp.窗口.小地图:清空()
							local 格子 = xys(floor(x / 20 - pys.x / 20),floor(y / 20 - pys.y / 20))
							local v = {
								x = floor(x - pys.x),
								y = floor(y - pys.y),
								ani = self.鼠标点击特效
							}
							self.鼠标点击动画组[1]=v
							--insert(self.鼠标点击动画组,v,1)
							local 内容={x=格子.x,y=格子.y,距离=0}
							self:设置路径(内容)
							格子.行为="行走"
							self.行为="行走"
							if tp.飞行 then
							    格子.行为="静立"
							end
							格子.飞行=tp.飞行
							客户端:发送数据(1001,格子,1)
							客户端:发送数据(1002,{x=math.floor(tp.角色坐标.x),行为="行走",y=math.floor(tp.角色坐标.y)},1)
						end
					end
				end
				鼠标延时2=鼠标延时2+1
			elseif mouses(1) and not tp.选中假人  then
			    if self.延时 <= 0 and tp:可通行() and tp:可通行2() then
					if 全局自动走路开关 == true then
						全局自动走路开关 = false
						全局自动走路秒 = 0
						tp.提示:写入("#Y/自动挂机已关闭!在按住Ctrl + Z 开启自动遇怪.....")
					end
					if tp.鼠标.取当前()=="组队" and (self.人物[self.行为]:是否选中(x,y) or yx)  then
						if self.组队延迟恢复==0 then
						人物点击=true
						客户端:发送数据(4002,{
							id=tp.队伍[1].数字id,
							名称=tp.队伍[1].名称,
							模型=tp.队伍[1].模型,
							等级=tp.队伍[1].等级,
							转生=tp.队伍[1].转生,
							飞升=tp.队伍[1].飞升,
							种族=tp.队伍[1].种族,
							性别=tp.队伍[1].性别
						},1)
						--tp.鼠标.还原鼠标()
							self.组队延迟恢复 = 1
						end

					elseif tp.鼠标.取当前()=="普通" then
						if self.延时 <= 0 then
							tp.窗口.小地图:清空()
							local 格子 = xys(floor(x / 20 - pys.x / 20),floor(y / 20 - pys.y / 20))
							local v = {
								x = floor(x - pys.x),
								y = floor(y - pys.y),
								ani = self.鼠标点击特效
							}
							self.鼠标点击动画组[1]=v
							--insert(self.鼠标点击动画组,v,1)
							local 内容={x=格子.x,y=格子.y,距离=0}
							self.行为="奔跑"
							格子.行为="奔跑"
							if tp.飞行 then
							    格子.行为="静立"
							end
							格子.飞行=tp.飞行
							self:设置路径(内容)
							客户端:发送数据(1001,格子,1)
							客户端:发送数据(1002,{x=math.floor(tp.角色坐标.x),行为="奔跑",y=math.floor(tp.角色坐标.y)},1)
						end
					end
				end

				鼠标延时2=鼠标延时2+1
			end

			-- table.print(xys(floor(x / 20 - pys.x / 20),floor(y / 20 - pys.y / 20)))
			-- table.print(tp.角色坐标)
			--table.print(xys(floor(tp.角色坐标.x/20),floor(tp.角色坐标.y/20)))
			if mousax(0)or mousax(1)  or mouses(2) then--or mouses(1)
				鼠标延时2=0
			end

			if 鼠标延时2 >=175 and not tp.选中假人 and self.行为~="静立" then
				if self.延时 <= 0 and tp:可通行() and tp:可通行2() then
					tp.窗口.小地图:清空()
					local 格子 = xys(floor(x / 20 - pys.x / 20),floor(y / 20 - pys.y / 20))
					self.延时 = 10
					self.移动 = true
					local v = {
						x = floor(x - pys.x),
						y = floor(y - pys.y),
						ani = tp.资源:载入('dhdh.wdf',"网易WDF动画",0x00000339)--鼠标点击特效
					}
					--self.行为="奔跑"
					if self.鼠标点击动画组[1]==nil then
					    self.鼠标点击动画组[1]=v
					end

					--insert(self.鼠标点击动画组,v,1)
					local 内容={x=格子.x,y=格子.y,距离=0}
					self:设置路径(内容)
					格子.行为=self.行为
					if tp.飞行 then
						格子.行为="静立"
					end
					格子.飞行=tp.飞行
					客户端:发送数据(1001,格子,1)
					客户端:发送数据(1002,{x=math.floor(tp.角色坐标.x),行为=self.行为,y=math.floor(tp.角色坐标.y)},1)
				end
			end
			if 全局自动走路开关 and not tp.选中假人 and 全局自动走路秒 >= 1 and tp:可通行() and not self.移动 then
		 		全局自动走路秒 = 0
		 		if 全局自动走路标志==false then --保存自动遇到初始坐标
		 			runx = tp.角色坐标.x
		 			runy = tp.角色坐标.y
		 			全局自动走路标志=true
		 		end
		 		local xxQ,yyQ,mmxQ,mmyQ
				mmxQ,mmyQ = floor(tp.场景.地图.宽度/20),floor(tp.场景.地图.高度/20)
				xxQ = random(-10,10)
				yyQ = random(-10,10)
				mmxQ = math.floor(tp.角色坐标.x/20) + xxQ
				mmyQ = math.floor(tp.角色坐标.y/20) + yyQ
				tp.窗口.小地图:清空()

				if 取两点距离(生成XY(mmxQ*20,mmyQ*20),生成XY(runx,runy)) >500 then --乱跑距离过大,回到原始位置
					mmxQ = math.floor(runx/20)
					mmyQ = math.floor(runy/20)
				end

				if self.延时 <= 0  then
					tp.窗口.小地图:清空()
					local 格子 = xys(mmxQ,mmyQ)
					self.延时 = 10
					self.移动 = true
					local v = {
						x = mmxQ*20,
						y = mmyQ*20,
						ani = self.鼠标点击特效
					}
					self.鼠标点击动画组[1]=v
					insert(self.鼠标点击动画组,v)
					local 内容={x=格子.x,y=格子.y,距离=0}
					self:设置路径(内容)
					self.行为="奔跑"
					格子.行为=self.行为
					if tp.飞行 then
						格子.行为="静立"
					end
					格子.飞行=tp.飞行
					客户端:发送数据(1001,格子,1)
					客户端:发送数据(1002,{x=math.floor(tp.角色坐标.x),行为=self.行为,y=math.floor(tp.角色坐标.y)},1)

				end
			end



		end
	end
	if self.延时 > 0 then
		self.延时 = self.延时 - 1
	end
	if not self.行走 and not self.移动 and self.行为 ~= "静立" then
		self.行为 = "静立"
	end

	for i=1,#self.足迹特效 do
		if self.足迹特效[i]~=nil then
			--self.足迹特效[i].动画:置方向(self.足迹特效[i].方向)
		   self.足迹特效[i].动画:更新(dt)
		   self.足迹特效[i].动画:显示(self.足迹特效[i].x+pys.x,self.足迹特效[i].y+pys.y)
		   if self.足迹特效[i].动画.当前帧>=self.足迹特效[i].动画.结束帧 then
		       remove(self.足迹特效,i)
		   end
		end
	end
    if not self.移动 and mouses(1) or mouses(2) then
        if mouses(1) and not tp.选中假人 and tp:可通行()and tp:可通行2()  then
        	self.移动 = false
        	if self.行为 ~= "静立" then
				self.行为 = "静立"
			end
        	--======
			local Qzd =  xys(floor(x  - pys.x),floor(y  - pys.y))
			local dsaQ = mtb(jdb(tp.角色坐标,Qzd))
			self:置方向(dsaQ)
		end
    end
	for i=1,#self.鼠标点击动画组 do
		if self.鼠标点击动画组[i] ~= nil then
			if self.鼠标点击动画组[i].ani ~= nil then
				self.鼠标点击动画组[i].ani:更新(dt)
				self.鼠标点击动画组[i].ani:显示(self.鼠标点击动画组[i] + pys)
				if (self.鼠标点击动画组[i].ani.已载入 == 5) then
					self.鼠标点击动画组[i].ani = nil
					remove(self.鼠标点击动画组,i)
				end
			end
		end
	end
	local s = xys(tp.角色坐标.x,tp.角色坐标.y)
	if self.人物["飞行阴影_"..self.行为]~=nil then
		local 修正={x=0,y=110}
		self.人物["飞行阴影_"..self.行为]:显示(s + pys+修正)
	end
	if self.人物["飞行_"..self.行为]~=nil then
		self.人物["飞行_"..self.行为]:显示(s + pys)
	end

	self.人物[self.行为]:显示(s.x + floor(pys.x)  + 光环补差x + 坐骑补差x,s.y + floor(pys.y)  +光环补差y+坐骑补差y)
	if tp.当前称谓 ~= "无称谓" then--0.720.35
		if tp.当前称谓=="水陆大会·战神" then
			self.战神:更新(dt)
			self.战神:显示(s + pys+{x=-25,y=20}-self.名称偏移)
		elseif tp.当前称谓=="水陆大会·战将" then
			self.战将:更新(dt)
			self.战将:显示(s + pys+{x=-25,y=20}-self.名称偏移)
		elseif tp.当前称谓=="水陆大会·勇士" then
			self.勇士:更新(dt)
			self.勇士:显示(s + pys+{x=-23,y=20}-self.名称偏移)
		elseif tp.当前称谓=="跨服·季军战队成员" then
					称谓颜色=黄色
		elseif tp.当前称谓=="跨服·亚军战队成员" then
					称谓颜色=黄色
		elseif tp.当前称谓=="跨服·冠军战队成员" then
					称谓颜色=黄色
		elseif tp.当前称谓=="九玄仙尊" then
					称谓颜色=黄色
            self.飞升1:更新(dt)
			self.飞升1:显示(s + pys+{x=-72,y=30})
            self.仙:更新(dt)
			self.仙:显示(s + pys+{x=-3,y=10})
		elseif tp.当前称谓=="人界人皇" then
					称谓颜色=黄色
            self.飞升1:更新(dt)
			self.飞升1:显示(s + pys+{x=-72,y=30})
            self.人:更新(dt)
			self.人:显示(s + pys+{x=1,y=14})
		elseif tp.当前称谓=="九幽魔帝" then
					称谓颜色=黄色
            self.飞升1:更新(dt)
			self.飞升1:显示(s + pys+{x=-72,y=30})
            self.魔:更新(dt)
			self.魔:显示(s + pys+{x=1,y=12})
		elseif tp.当前称谓=="无敌鬼仙" then
					称谓颜色=黄色
            self.飞升1:更新(dt)
			self.飞升1:显示(s + pys+{x=-72,y=30})
            self.鬼:更新(dt)
			self.鬼:显示(s + pys+{x=-1,y=10})
		end

		人物字体:置颜色(称谓颜色)
		if self.称谓偏移==nil then
		   tp.场景.人物.称谓偏移 = 生成XY(tp.字体表.人物字体_:取宽度(tp.队伍[1].当前称谓) / 2,-15)
		end
		if self.称谓框~=nil then
		   self.称谓框:更新(dt)
		   self.称谓框:显示(s + pys - self.称谓偏移-{x=-30,y=-15})
		end

		人物字体:显示x(s + pys - self.称谓偏移,tp.当前称谓)
		人物字体:置阴影颜色(ARGB(200,0,0,0))
		人物字体:置颜色(ARGB(180,0,255,0))
		if tp.队伍[1].转生==0 then
		人物字体:置颜色(ARGB(180,0,255,0))
		elseif tp.队伍[1].转生==1 then
		人物字体:置颜色(ARGB(170,250,120,20))
		elseif tp.队伍[1].转生==2 then
		人物字体:置颜色(ARGB(200,0,255,255))
		elseif tp.队伍[1].转生==3 then
		人物字体:置颜色(ARGB(200,178,34,34))
		end
		if tp.队伍[1].飞升~=nil then
		   人物字体:置颜色(ARGB(200,75,0,108))
		end
		人物字体:显示x(s + pys - self.名称偏移,tp.队伍[1].名称)
		人物字体:置阴影颜色(-1275068416)

	else
		人物字体:置颜色(名称颜色)
		人物字体:置阴影颜色(ARGB(170,0,0,0)):显示x(s + pys - self.名称偏移,tp.队伍[1].名称)
		人物字体:置阴影颜色(-1275068416)
	end
	if self.徽章~=nil then
	    self.徽章:更新(dt)
	    self.徽章:显示(s + pys- self.名称偏移-{x=35,y=-15})
	end
	if  self.行为~="静立" and self.足迹~=nil then
	    js=js+1
	    if js>30 then
	    	local zjzy = qzj(self.足迹)
	    	self.足迹特效[#self.足迹特效+1]={}
	        self.足迹特效[#self.足迹特效].动画=tp.资源:载入(zjzy[2],"网易WDF动画",zjzy[1])
	        self.足迹特效[#self.足迹特效].动画:置方向(self.方向)
	       -- self.足迹特效[#self.足迹特效].方向=self.方向
	        self.足迹特效[#self.足迹特效].x=s.x--+pys.x--+pys.x
	        self.足迹特效[#self.足迹特效].y=s.y--+pys.y--s.y--+pys.y
	        js=0

	        --self.足迹特效[#self.足迹特效].方向=tp.资源:载入(zjzy[2],"网易WDF动画",zjzy[1])
	    end
	end


	--显示摊位
	if 摊位名称~=nil then
		local 摊位xy=s + pys
		local 摊位长度=string.len(摊位名称)--2*14
		--print(摊位长度)
		全局界面元素 = 读配置("./config.ini","mhxy","风格")
		if 全局界面元素=="经典红木" then
			摊位:显示(摊位xy.x,摊位xy.y-119)
			摊位文字:显示(摊位xy.x-50+(54-摊位长度/2*14/2),摊位xy.y-114,摊位名称)
	    end
		if 摊位:是否选中(x,y) and 引擎.鼠标弹起(左键) and tp.所在窗口==0 then
			发送数据(3720)--,tp.队伍[1].bb
		end

	end
	for i=1,#self.特效组 do
		if self.特效组[i] ~= nil then
			self.特效组[i]:更新(dt)
			self.特效组[i]:显示(s + pys)
			if (self.特效组[i].已载入 >= self.特效组[i].帧数-2) then
				self.特效组[i] = nil
				remove(self.特效组,i)
			end
		end
	end
	if self.队长开关 then
      self.显示坐标=s + pys
      self.队伍令牌:显示(self.显示坐标.x,self.显示坐标.y-130)
	end
	local _人物=tp.场景.人物
	if _人物.队长路径 and _人物.队长路径[1] and _人物.队长路径总长>_人物.队伍位置 then
        local xy = table.remove(tp.场景.人物.队长路径)
        tp.场景.人物.队长路径总长 = tp.场景.人物.队长路径总长 - xy.距离
        self:队伍移动(xy)
	end
	self.坐标.x = floor(tp.角色坐标.x)
	self.坐标.y = floor(tp.角色坐标.y)
end

function 场景类_人物:设置坐标(格子)
	tp.角色坐标.x,tp.角色坐标.y=格子.x,格子.y
	tp.场景.滑屏.x,tp.场景.滑屏.y = tp.角色坐标.x,tp.角色坐标.y
	--tp.场景.屏幕坐标 = 取画面坐标(tp.角色坐标.x,tp.角色坐标.y,tp.场景.地图.宽度,tp.场景.地图.高度)
	self:停止移动()
end

function 场景类_人物:设置路径(格子)
	--self.移动计时=os.time()
    tp.窗口.小地图:清空()
    self.移动距离=格子.距离
	local a = xys(floor(tp.角色坐标.x / 20),floor(tp.角色坐标.y / 20))
    self.目标格子 = tp.场景.地图.寻路:寻路(a,格子)
    self.目标格子索引 = 1
    while self.目标格子 ~= nil and self.目标格子[self.目标格子索引] ~= nil and self.目标格子[self.目标格子索引].x == a.x and self.目标格子[self.目标格子索引].y == a.y do
		self.目标格子索引 = self.目标格子索引 + 1
	end
	if self.目标格子 ~= nil and self.目标格子[self.目标格子索引] ~= nil then
		tp.场景.跟随坐标 = {self.目标格子}
		if 格子.行为~=nil then
		    self.行为=格子.行为
		end
		self.延时 = 10
		self.移动 = true
		self:取目标(self.目标格子[self.目标格子索引])
	else
		self.目标格子 = {}
		self.目标格子索引 = 0
	end

end
function 场景类_人物:置方向(d)
	if tp.队伍[1].变身数据~=nil or self.行为=="静立" then
		d= 取四至八方向(d)
	end
	self.人物["静立"]:置方向(d)
	self.人物["行走"]:置方向(d)
	self.人物["奔跑"]:置方向(d)
	if self.人物["飞行_静立"]~=nil and self.人物["飞行_静立"].方向数==8 then
		self.人物["飞行_静立"]:置方向(d)
    	self.人物["飞行_行走"]:置方向(d)
    	self.人物["飞行_奔跑"]:置方向(d)
    	if self.人物["飞行阴影_静立"]~=nil and self.人物["飞行_静立"].方向数==8 then
	    	self.人物["飞行阴影_静立"]:置方向(d)
	    	self.人物["飞行阴影_行走"]:置方向(d)
	    	self.人物["飞行阴影_奔跑"]:置方向(d)
    	end
	end
	self.方向 = d
end

function 场景类_人物:置染色(染色方案,a,b,c,d)
	if tp.队伍[1].变身[1] ~= nil then
		return false
	end
	if 染色方案 ~= nil and 染色方案~=0 then
		self.人物["静立"]:置染色(染色方案,a,b,c,0)
		self.人物["行走"]:置染色(染色方案,a,b,c,0)
		self:置方向(self.方向)
	end
end

function 场景类_人物:置模型()
	local mx = tp.队伍[1].模型
	if tp.队伍[1].变身数据 ~= nil then
		mx = tp.队伍[1].变身数据
	end
	if tp.队伍[1].还童丹 ~= nil then
		mx = tp.队伍[1].还童丹
	end
    self.方向=1
	local 资源 = qmxs(mx)
	self.人物 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
	if tp.队伍[1].装备[3] ~= nil and tp.队伍[1].变身数据 == nil then
		self:穿戴装备()
	else
		self:置方向(self.方向)
	end
	if tp.队伍[1].时装~=nil then
	    self:时装改变(tp.队伍[1].时装)
	end
	if tp.飞行 then
		self:飞行改变(mx,tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].名称)
	elseif tp.队伍[1].坐骑 ~= nil  and tp.队伍[1].变身数据 == nil and tp.队伍[1].还童丹 == nil then
		self:坐骑改变(mx,tp.队伍[1].坐骑)
	end
	self:置方向(self.方向)
end

function 场景类_人物:时装改变(时装)
	local zy = {}
	if 时装[1]~=nil then
		zy = qhz(时装[1].名称)
	    self.徽章= tp.资源:载入(zy[2],"网易WDF动画",zy[1])
	end
	if 时装[2]~=nil then
		zy = qcwk(时装[2].名称)
	    self.称谓框= tp.资源:载入(zy[2],"网易WDF动画",zy[1])
	end
	if 时装[3]~=nil then
		zy = txk(时装[3].名称)
		tp.窗口.人物框.头像框[1]= tp.资源:载入(zy[2],"网易WDF动画",zy[1])
	end

	if 时装[4]~=nil then
		self.足迹=时装[4].名称
	end
	self:置方向(self.方向)
end
function 场景类_人物:坐骑改变(模型,坐骑,饰品)
	local mx = tp.队伍[1].模型
	if tp.队伍[1].变身数据 ~= nil then
		mx = tp.队伍[1].变身数据
	end
	if tp.队伍[1].还童丹 ~= nil then
		mx = tp.队伍[1].还童丹
	end
	if 坐骑==nil or 坐骑.模型==nil then
	   return
	end
	local 资源组 = {}
	local 站立坐骑 = 0
	if tp.队伍[1].变身数据~=nil or tp.队伍[1].还童丹~=nil then
		资源组 =  qmxs(mx)
	else
		资源组 =  qmxs(tp.队伍[1].模型,tp.队伍[1].武器数据.类型,tp.队伍[1].武器数据.光效,坐骑.模型)
	end

	if 资源组==nil then
	   return
	end


	self.人物 = {
	["静立"] = tp.资源:载入(资源组[5],"网易WDF动画",资源组[1]),
	["行走"] = tp.资源:载入(资源组[5],"网易WDF动画",资源组[2]),
	["奔跑"] = tp.资源:载入(资源组[5],"网易WDF动画",资源组[3])}

	tp.窗口.人物框:加入小图标信息(2)
	self:置方向(self.方向)
end

function 场景类_人物:飞行改变(模型,飞行驭器)
	if 飞行驭器~="云鹤" and 飞行驭器~="凌虚扇" and 飞行驭器~="腾龙" and 飞行驭器~="七星龙珠" and 飞行驭器~="引魂鸟" then
		local 飞行资源=引擎.飞行器(tp.队伍[1].飞行驭器[tp.队伍[1].飞行数据.装备].名称)
		if 飞行资源[1]==nil then return end
		self.人物["行走"] = self.人物["静立"]
		self.人物["奔跑"] = self.人物["静立"]
		self.人物["飞行_静立"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[1])
		self.人物["飞行_行走"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[1])
		self.人物["飞行_奔跑"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[1])
	    if 飞行资源[2]==nil then return end
	    self.人物["飞行阴影_静立"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[2])
		self.人物["飞行阴影_行走"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[2])
		self.人物["飞行阴影_奔跑"] = tp.资源:载入(飞行资源[3],"网易WDF动画",飞行资源[2])
	end
	self:置方向(self.方向)
end

function 场景类_人物:卸下坐骑()
	if tp.队伍[1].变身数据 ~= nil and 变身显示  then
		tp.提示:写入("#Y/当前正处于变身状态中，无法显示坐骑效果")
		return false
	end

	tp.队伍[1].坐骑=nil
	tp.坐骑=nil
	坐骑补差x,坐骑补差y=0,0
	tp.窗口.人物框:删除小图标信息(2)
	self:置模型()
end


function 场景类_人物:穿戴装备()
	local mx = tp.队伍[1].模型
	if tp.队伍[1].变身数据 ~= nil then
		mx = tp.队伍[1].变身数据
	end
	if tp.队伍[1].还童丹 ~= nil then
		mx = tp.队伍[1].还童丹
	end
	local 资源 = qmxs(mx)
	self.人物 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
	self:置方向(self.方向)

end

function 场景类_人物:卸下装备()
	local mx = tp.队伍[1].模型
	if tp.队伍[1].变身数据 ~= nil then
		mx = tp.队伍[1].变身数据
	end
	if tp.队伍[1].还童丹 ~= nil then
		mx = tp.队伍[1].还童丹
	end
	local 资源 = qmxs(mx)
		self.人物 = {["静立"] = tp.资源:载入(资源[5],"网易WDF动画",资源[1]),["行走"] = tp.资源:载入(资源[5],"网易WDF动画",资源[2]),["奔跑"] = tp.资源:载入(资源[5],"网易WDF动画",资源[3])}
end

function 场景类_人物:加入动画(动画)
	insert(self.特效组,tp:载入特效(动画))
end

return 场景类_人物
