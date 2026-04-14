--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-11-19 13:39:04
--======================================================================--
local 场景类_战斗技能栏 = class()
local tp
local ARGB = ARGB
local zt
local zts
local zts1
local zts2
local ta = {"法\n门","天\n赋","其\n他"}
local qz=math.floor
local bw = require("gge_bounding_box")(0,0,100,18)
local 战斗界面布局 = require("script/battle/battle_ui_layout")
local 战斗基准宽度 = 840
local 战斗基准高度 = 620

local function 适配战斗窗口坐标(x, y)
	local 宽度 = tonumber(rawget(_G, "全局游戏宽度")) or 战斗基准宽度
	local 高度 = tonumber(rawget(_G, "全局游戏高度")) or 战斗基准高度
	local 缩放x = 宽度 / 战斗基准宽度
	local 缩放y = 高度 / 战斗基准高度
	return qz((tonumber(x) or 0) * 缩放x), qz((tonumber(y) or 0) * 缩放y)
end

local function 取战斗窗口居中坐标(窗口宽度, 窗口高度)
	local 宽度 = tonumber(rawget(_G, "全局游戏宽度")) or 战斗基准宽度
	local 高度 = tonumber(rawget(_G, "全局游戏高度")) or 战斗基准高度
	return qz((宽度 - (tonumber(窗口宽度) or 0)) / 2), qz((高度 - (tonumber(窗口高度) or 0)) / 2)
end

local function 创建空技能图标()
	local 图标 = {名称 = "", 信息 = {名称 = "", 消耗 = 0}}
	function 图标:显示() end
	function 图标:是否选中()
		return false
	end
	return 图标
end

local function 安全取技能定义(名称)
	if 名称 == nil then
		return nil
	end
	local 成功, 数据 = pcall(function()
		return 引擎.取大话技能(名称)
	end)
	if 成功 and type(数据) == "table" then
		return 数据
	end
	return nil
end

local function 安全载入技能图标(资源, 技能定义)
	if 资源 ~= nil and 资源.载入 ~= nil and type(技能定义) == "table" and 技能定义[6] ~= nil and 技能定义[3] ~= nil then
		local 成功, 图标 = pcall(function()
			return 资源:载入(技能定义[6], "网易WDF动画", 技能定义[3])
		end)
		if 成功 and 图标 ~= nil then
			return 图标
		end
	end
	return 创建空技能图标()
end

local function 创建人物空技能槽()
	local 技能 = 创建空技能图标()
	技能.信息.熟练度 = 0
	技能.信息.熟练度上限 = 0
	技能.信息.门派 = ""
	技能.信息.介绍1 = ""
	技能.信息.介绍2 = ""
	技能.信息.介绍3 = ""
	技能.信息.资源地址 = nil
	技能.信息.资源序号 = nil
	return 技能
end

local function 创建宠物空技能槽()
	local 技能 = 创建空技能图标()
	技能.信息.说明 = ""
	技能.信息.资源地址 = nil
	技能.信息.资源序号 = nil
	return 技能
end
function 场景类_战斗技能栏:初始化(根)
    ----------------
    self.更新技能={}
    ----------------
	self.ID = 103
	local 默认x, 默认y = 战斗界面布局.取窗口默认位置("法术栏")
	self.x, self.y = 适配战斗窗口坐标(默认x, 默认y)
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.计时=0
	local 按钮 = 根._按钮
	local 资源 = 根.资源
	local 自适应 = 根._dh自适应1
	self.资源组 = {
		[1] = 自适应.创建(37,1,1,1,3,9),
		[2] = 自适应.创建(37,1,1,1,3,9),
		[3] = 资源:载入('dhdh.wdf',"网易WDF动画",0xD5B25F6C),
    [4] = 自适应.创建(37,1,1,1,3,9),

	}
	self.资源组[1]:置宽高(420,350)
	self.资源组[2]:置宽高(420,45)
  self.资源组[4]:置宽高(420,45)
	self.技能 = {}
	local 格子 = 根._技能格子
	self.窗口时间 = 0
	self.上回合 = nil
	self.上回合人物 = nil
	self.上回合宠物 = nil
	self.上回合人物特技 = nil
	self.偏移 = {0,0}
	tp = 根
	zt=tp.字体表.大话字体4
	zts=tp.字体表.普通字体
  zts1=tp.字体表.普通字体16
   zts2=tp.字体表.普通字体16
	self.当前类型=nil
	self.法术类型=nil
end

-------------------
function 场景类_战斗技能栏:更新熟练度(内容)
    self.更新技能.名称=内容[1]
    self.更新技能.熟练度=内容[2]
  end
-------------------
function 场景类_战斗技能栏:打开(id,技能组,法术类型,人物或宠物,门派,技能冷却,技能组2,技能组3,血蓝数据)
       self.血蓝数据=血蓝数据
  技能组 = type(技能组) == "table" and 技能组 or {}
  技能冷却 = type(技能冷却) == "table" and 技能冷却 or {}
  技能组2 = type(技能组2) == "table" and 技能组2 or {}

  if 血蓝数据 ~= nil then
    --print("tp.队伍[1].魔法",tp.队伍[1].魔法,self.血蓝数据.魔法)
    tp.队伍[1].魔法=self.血蓝数据.魔法
  end
	if self.可视 then
		self.背景 = 1
		self.可视 = false
		self.当前类型=nil
		self.法术类型=nil
		--self.技能=nil
		战斗类.战斗指令.法术开关=false
	else
		self.当前类型=人物或宠物
		self.法术类型=法术类型
		if 门派~=nil then
			if type(门派) == "table" then
				self.门派=门派
			else
				self.门派={门派}
			end
		end

     self.操作id=id


		if self.当前类型=="人物" then
			self.技能 = {}
      self.其他 = {}
			if 技能组[1] == nil and 技能组2[1] == nil then
				tp.提示:写入("#Y/当前角色未配置主动法术")
				return
			end
			self.资源组[1]:置宽高(420,350)
			self.资源组[2]:置宽高(420,45)
       self.资源组[4]:置宽高(420,45)
			for w=1,15 do
				local 技能数据 = 技能组[w]
				if type(技能数据) == "table" and 技能数据.名称 ~= nil then
					local jn = 安全取技能定义(技能数据.名称)
					self.技能[w]=安全载入技能图标(tp.资源, jn)
					self.技能[w].名称=技能数据.名称
					self.技能[w].信息={}
					self.技能[w].信息.名称=技能数据.名称
					self.技能[w].信息.熟练度=技能数据.熟练度 or 0
                if self.更新技能.名称==技能数据.名称 then----------修改
                    self.技能[w].信息.熟练度=self.更新技能.熟练度
                end
					self.技能[w].信息.熟练度上限=技能数据.熟练度上限 or 0
					self.技能[w].信息.门派=jn ~= nil and jn[1] or ""
        self.技能[w].信息.消耗=self:技能消耗(self.技能[w].信息.熟练度,技能数据.名称)-------修改
					self.技能[w].信息.介绍1=jn ~= nil and jn[7] or ""
					self.技能[w].信息.介绍2=jn ~= nil and jn[8] or ""
					self.技能[w].信息.介绍3=jn ~= nil and jn[9] or ""
					self.技能[w].信息.资源地址=jn ~= nil and jn[6] or nil
					self.技能[w].信息.资源序号=jn ~= nil and jn[5] or nil
					for k=1,#技能冷却 do
						if 技能冷却[k]~=nil and 技能冷却[k].名称 == self.技能[w].名称 then
							self.技能[w].信息.冷却=技能冷却[k].剩余回合
						end
					end
				else
					self.技能[w] = 创建人物空技能槽()
				end
			end
      for i=1,#技能组2 do
        if type(技能组2[i]) == "table" and 技能组2[i].名称 ~= nil then
          local jnzy = 安全取技能定义(技能组2[i].名称)
          self.其他[i]=安全载入技能图标(tp.资源, jnzy)
          self.其他[i].信息={}
          self.其他[i].信息.名称=技能组2[i].名称
          self.其他[i].信息.说明=jnzy ~= nil and jnzy[1] or ""
          self.其他[i].信息.熟练度=技能组2[i].熟练度 or 0
          self.其他[i].信息.消耗=100
          self.其他[i].信息.资源地址=jnzy ~= nil and jnzy[6] or nil
          self.其他[i].信息.资源序号=jnzy ~= nil and jnzy[5] or nil
          for k=1,#技能冷却 do
            if 技能冷却[k]~=nil and 技能冷却[k].名称 == self.其他[i].信息.名称 then
              self.其他[i].信息.冷却=技能冷却[k].剩余回合
            end
          end
        end
      end
		elseif self.当前类型=="宠物" then
			if 技能组[1]==nil then
				tp.提示:写入("#Y/当前召唤兽未学习主动法术")
				return
			else
				self.资源组[1]:置宽高(290,290)
				self.资源组[2]:置宽高(290,45)
				self.技能 = {}
				for i=1,#技能组 do
					if type(技能组[i]) == "table" and 技能组[i].名称 ~= nil then
						local jn = 安全取技能定义(技能组[i].名称)
						self.技能[i]=安全载入技能图标(tp.资源, jn)
						self.技能[i].名称=技能组[i].名称
						self.技能[i].信息={}
						self.技能[i].信息.名称=技能组[i].名称
						self.技能[i].信息.说明=jn ~= nil and jn[1] or ""
						self.技能[i].信息.资源地址=jn ~= nil and jn[6] or nil
						self.技能[i].信息.资源序号=jn ~= nil and jn[5] or nil
						for k=1,#技能冷却 do
							if 技能冷却[k]~=nil and 技能冷却[k].名称 == self.技能[i].名称 then
							    self.技能[i].信息.冷却=技能冷却[k].剩余回合
							end
						end
						self.技能[i].按钮=按钮类.创建("image/001/0015.png",3,self.技能[i].名称,3,nil,"白色2",16,nil,110)
					else
						self.技能[i] = 创建宠物空技能槽()
					end
				end



			end
		elseif self.当前类型=="宠物" and self.法术类型=="法术" and 技能组[1]==nil then
			tp.提示:写入("#Y/当前召唤兽为学习主动法术")
			return
		end

		tp.运行时间 = tp.运行时间 + 1
		if self.当前类型 == "宠物" then
			self.x, self.y = 取战斗窗口居中坐标(290,290)
		else
			self.x, self.y = 取战斗窗口居中坐标(420,350)
		end
	  	self.窗口时间 = tp.运行时间
	  	self.可视 = true
	  	战斗类.战斗指令.法术开关=true
	end
end



function 场景类_战斗技能栏:门派转换(门派)
	local x = ""

	if 门派=="方寸山" then
		x="睡"
	elseif 门派=="化生寺" then
    	x="混"
	elseif 门派=="程府" then
    	x="冰"
	elseif 门派=="女儿村" then
    	x="毒"
	elseif 门派=="魔王寨" then
		x="牛"
	elseif 门派=="盘丝洞" then
    	x="盘"
	elseif 门派=="地府" then
    	x="震\n慑"
	elseif 门派=="狮驼岭" then
    	x="速"
	elseif 门派=="五庄观" then
		x="风"
	elseif 门派=="天宫" then
    	x="雷"
	elseif 门派=="普陀山" then
    	x="火"
	elseif 门派=="龙宫" then
    	x="水"
	elseif 门派=="三尸派" then
		x="三\n尸\n虫"
	elseif 门派=="阴都" then
    	x="遗\n忘"
	elseif 门派=="兰若寺" then
    	x="魅\n惑"
	elseif 门派=="白骨洞" then
    	x="鬼\n火"
    elseif 门派=="瀛洲" then
		x="苍\n波"
	elseif 门派=="流洲" then
    	x="霹\n雳"
	elseif 门派=="蓬莱" then
    	x="甘\n霖"
	elseif 门派=="方壶" then
    	x="扶\n摇"
	end
	return x
end
function 场景类_战斗技能栏:显示(dt,x,y)
	if not self.可视 then
		return
	end
	self:检查点(x,y)
	self.焦点 = false
	local jj = 0
	if self.当前类型=="人物" then
		self.资源组[1]:显示(self.x,self.y)

                    self.资源组[4]:显示(self.x,self.y+350)

  if self.血蓝数据 ~= nil then
    tp.队伍[1].魔法=self.血蓝数据.魔法
    zts2:置颜色(绿色)
    zts2:显示(self.x+5,self.y+362,self.血蓝数据.名称.."  魔法值："..self.血蓝数据.魔法.."/"..self.血蓝数据.最大魔法)
  end
    for n=1,3 do
      local mp = self:门派转换(self.门派[n])
      zt:置颜色(0xffcbb55b)
      zt:显示(self.x-132+n*142,self.y+10,mp)
      zt:显示(self.x-132+n*142,self.y+180,ta[n])
      for i=1,5 do
        jj =jj +1
        --if self.技能[jj].学会 then
        if self.技能[jj].信息.消耗~=0 then
          self.技能[jj]:显示(self.x-110+n*142,self.y+i*28+10-25)
          bw:置坐标(self.x-110+n*142+26,self.y+i*28+10-25+5)
          if 战斗类.战斗快捷键法术[self.操作id]~=nil and 战斗类.战斗快捷键法术[self.操作id].名称==self.技能[jj].名称 then
            zts1:置颜色(黄色)
          else
            zts1:置颜色(白色)
          end
          zts1:显示(self.x-110+n*142+26,self.y+i*28+10-25+5,self.技能[jj].信息.名称)
					if self.技能[jj].信息.冷却~=nil or tp.队伍[1].魔法<self.技能[jj].信息.消耗 then
					self.资源组[3]:显示(self.x-110+n*142+10,self.y+i*28+10-25+10)
					end
					if self.技能[jj]:是否选中(x,y) or bw:检查点(x,y) then--self.技能[jj].按钮:是否选中(x,y,1)
  					tp.提示:技能(x,y,self.技能[jj].信息,nil,nil,2)
  					self.资源组[2]:显示(self.x,self.y-45)
  					if tp.队伍[1].魔法<self.技能[jj].信息.消耗 then
  					   zts:置颜色(红色)
  					end
  					zts:显示(self.x+5,self.y-30,"消耗MP:"..self.技能[jj].信息.消耗..",当前MP:"..tp.队伍[1].魔法)
  					self.焦点 = true
						if 引擎.鼠标弹起(左键) and self.当前类型=="人物" and self.法术类型=="法术" then
							战斗类.战斗指令:设置法术参数(self.技能[jj].信息)
							self:打开()
						elseif 引擎.鼠标弹起(右键) and self.当前类型=="人物" and self.法术类型=="法术" then
							self.上回合人物=jj
							 战斗类.战斗快捷键法术[self.操作id]=self.技能[jj]
						end
					end
				end
			end
		end
    for i=1,#self.其他 do
      self.其他[i]:显示(self.x+316,self.y+155+i*28)
      bw:置坐标(self.x+316+26,self.y+155+i*28+5)
        if 战斗类.战斗快捷键法术[self.操作id]~=nil and 战斗类.战斗快捷键法术[self.操作id].名称==self.其他[i].信息.名称 then
          zts1:置颜色(黄色)
        else
          zts1:置颜色(白色)
        end
        zts1:显示(self.x+316+26,self.y+155+i*28+5,self.其他[i].信息.名称)
        if self.其他[i].信息.冷却~=nil then
          self.资源组[3]:显示(self.x+316+9,self.y+155+i*28+10)
        end
        if self.其他[i]:是否选中(x,y) or bw:检查点(x,y) then
          self.焦点 = true
          tp.提示:套装技能(x,y,self.其他[i].信息)
          if 引擎.鼠标弹起(左键) and self.当前类型=="人物" and self.法术类型=="法术" then
            战斗类.战斗指令:设置法术参数(self.其他[i].信息)
            self:打开()
          elseif 引擎.鼠标弹起(右键) and self.当前类型=="人物" and self.法术类型=="法术" then
            self.上回合人物=jj
            战斗类.战斗快捷键法术[self.操作id]=self.其他[i]
          end

        end
    end
    --print(x-self.x,y-self.y)


	elseif self.当前类型=="宠物" then
		self.资源组[1]:显示(self.x+100,self.y)
    zt:置颜色(0xffcbb55b)
		zt:显示(self.x+110,self.y+10,"召\n唤\n兽")
		zt:显示(self.x+110+145,self.y+10,"其\n他")
		for i=1,#self.技能 do
			self.技能[i]:显示(self.x+130,self.y+i*28-15)
			-- self.技能[i].按钮:更新(dt)
			-- self.技能[i].按钮:显示(self.x+160,self.y+i*28-10)
      bw:置坐标(self.x+160,self.y+i*28-10)
      if 战斗类.宠物战斗快捷键法术[self.操作id]==i then
         zts1:置颜色(黄色)
      end
      zts1:显示(self.x+160,self.y+i*28-10,self.技能[i].名称)
      zts1:置颜色(白色)
			if self.技能[i].信息.冷却~=nil then
			    self.资源组[3]:显示(self.x+130+12,self.y+i*28-15+12)
			end
			if self.技能[i]:是否选中(x,y) or bw:检查点(x,y) then--self.技能[i].按钮:是否选中(x,y,1)
				self.焦点 = true
				tp.提示:宠物技能(x,y,self.技能[i].信息,nil,nil,2)
				if 引擎.鼠标弹起(左键) and self.当前类型=="宠物" and self.法术类型=="法术" then
					if self.技能[i].信息.冷却~=nil then
						tp.提示:写入("#Y/剩余冷却回合:#R/"..self.技能[i].信息.冷却.."#Y/，无法使用！")
					else
						战斗类.战斗指令:设置法术参数(self.技能[i].信息)
						--战斗类.宠物战斗快捷键法术=i
						self:打开()
					end
				elseif 引擎.鼠标弹起(右键) and self.当前类型=="宠物" and self.法术类型=="法术" then
				self.上回合宠物=i
				战斗类.宠物战斗快捷键法术[self.操作id]=i
				end
			end
		end
	end

	if self.资源组[1]:是否选中(x,y) and not self.焦点 then
	    if 引擎.鼠标弹起(右键) then
			self:打开()
			return false
	    end
	end
end


function 场景类_战斗技能栏:技能消耗(熟练度,名称)
  local 耗蓝 = 1
 ----------------//睡//---------------------
  if 名称=="催眠咒" then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="瞌睡咒"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
    elseif 名称=="离魂咒"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
    elseif 名称=="迷魂醉"  then
      耗蓝=qz(熟练度*0.198)
      return 耗蓝
  elseif 名称=="百日眠"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//混//---------------------
  elseif 名称=="反间之计"  then
      耗蓝=qz(熟练度*0.117)
      return 耗蓝
  elseif 名称=="情真意切"  then
      耗蓝=qz(熟练度*0.153)
      return 耗蓝
  elseif 名称=="馋言相加"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="借刀杀人"  then
      耗蓝=qz(熟练度*0.218)
      return 耗蓝
  elseif 名称=="失心狂乱"  then
      耗蓝=qz(熟练度*0.751)
      return 耗蓝
-----------------//冰//---------------------
  elseif 名称=="作茧自缚"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="金蛇缠丝"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="天罗地网"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="作壁上观"  then
      耗蓝=qz(熟练度*0.198)
      return 耗蓝
  elseif 名称=="四面楚歌"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//毒//---------------------
  elseif 名称=="蛇蝎美人"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="追魂迷香"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="断肠烈散"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="鹤顶红粉"  then
      耗蓝=qz(熟练度*0.198)
      return 耗蓝
  elseif 名称=="万毒攻心"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//雷//---------------------
  elseif 名称=="雷霆霹雳"  then--
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="日照光华"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="雷神怒击"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="电闪雷鸣"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="天诛地灭"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//水//---------------------
  elseif 名称=="龙卷雨击"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="龙腾水溅"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="龙啸九天"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="蛟龙出海"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="九龙冰封"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//风//---------------------
  elseif 名称=="飞砂走石"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="乘风破浪"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="太乙生风"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="风雷涌动"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="袖里乾坤"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//火//---------------------
  elseif 名称=="地狱烈火"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="天雷怒火"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="三味真火"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="烈火骄阳"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="九阴纯火"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//牛//---------------------
  elseif 名称=="妖之魔力"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="力神复苏"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="狮王之怒"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="兽王神力"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="魔神附身"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//震慑//---------------------
  elseif 名称=="夺命勾魂"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="追神摄魄"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="魔音摄心"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="销魂蚀骨"  then
      耗蓝=qz(熟练度*0.175)
      return 耗蓝
  elseif 名称=="阎罗追命"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//盘丝//---------------------
  elseif 名称=="红袖添香"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="莲步轻舞"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="楚楚可怜"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="魔神护体"  then
      耗蓝=qz(熟练度*0.175)
      return 耗蓝
  elseif 名称=="含情脉脉"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//速//---------------------
  elseif 名称=="魔之飞步"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="急速之魔"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="魔神飞舞"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="天外飞魔"  then
      耗蓝=qz(熟练度*0.175)
      return 耗蓝
  elseif 名称=="乾坤借速"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//鬼火//---------------------
  elseif 名称=="幽冥鬼火"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="火影迷踪"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="冥烟销骨"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="落日熔金"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="血海深仇"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
-----------------//遗忘//---------------------
  elseif 名称=="麻沸散"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="鬼失惊"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="乱魂钉"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="失心疯"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="孟婆汤"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
-----------------//三尸//---------------------
  elseif 名称=="吸血水蛭"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="六翅毒蝉"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="啮骨抽髓"  then
      耗蓝=qz(熟练度*0.168)
      return 耗蓝
  elseif 名称=="血煞之蛊"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="吸星大法"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
-----------------//魅惑//-------------------------
  elseif 名称=="幽怜魅影我" or 名称=="幽怜魅影敌" or 名称=="幽怜魅影" then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="醉生梦死我" or 名称=="醉生梦死敌" or 名称=="醉生梦死" then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="一曲销魂我" or 名称=="一曲销魂敌" or 名称=="一曲销魂" then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="秦丝冰雾我"or 名称=="秦丝冰雾敌" or 名称=="秦丝冰雾" then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="倩女幽魂我" or 名称=="倩女幽魂敌" or 名称=="倩女幽魂" then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
---------------龙族--------------------
  elseif 名称=="平地生雷"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="惊霆贯顶"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="列缺霹雳"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="风雷万钧"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="震天动地"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝

      ------------------------------------------
  elseif 名称=="久旱初雨"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="兴云致雨"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="润物无声"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="沛然莫御"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="泽被万物"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝

      ------------------------------------------
  elseif 名称=="碧海潮生"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="怒涛拍岸"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="洪波涌起"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="白浪滔天"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="沧海横流"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
      ------------------------------------------
  elseif 名称=="激浊扬清"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="狂飙怒号"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="扶摇而上"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="凌虚御风"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="飞举九天"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
 --------------------召唤兽--------------------
  elseif 名称=="春回大地"  then
      return 21000
  elseif 名称=="夺魂索命"  then
      return 20000
  elseif 名称=="春暖花开"  then
      return  37975
  elseif 名称=="绝境逢生"  then
      return  0
  elseif 名称=="子虚乌有"  then
      return  6300
  elseif 名称=="春意盎然"  then
      return  21000
  elseif 名称=="妙手回春"  then
      return  21000
  elseif 名称=="炊金镶玉"  then
      return  12600
  elseif 名称=="枯木逢春"  then
      return  12600
  elseif 名称=="西天净土"  then
      return  12600
  elseif 名称=="烽火燎原"  then
      return  12600
  elseif 名称=="如人饮水"  then
      return  12600
  elseif 名称=="开山裂石"  then
    return  210
  elseif 名称=="戟指怒目"  then
    return  525
  elseif 名称=="气贯长虹"  then
    return  1260
  elseif 名称=="恭行天罚"  then
    return  2100
  elseif 名称=="泽披天下"  then
    return  6300
  elseif 名称=="拖泥带水"  then
    return  210
  elseif 名称=="迟徊不决"  then
    return  525
  elseif 名称=="神迟魂钝"  then
    return  1260
  elseif 名称=="泥足巨人"  then
    return  2100
  elseif 名称=="濯后涤尘"  then
    return  210
  elseif 名称=="洞若观火"  then
    return  525
  elseif 名称=="慧眼菩提"  then
    return  1260
  elseif 名称=="醍醐灌顶"  then
    return  2100
  elseif 名称=="高级醍醐"  then
    return  2100
  elseif 名称=="余音袅袅"  then
    return  2100
  elseif 名称=="柔若无骨"  then
    return  210
  elseif 名称=="烟行媚视"  then
    return  525
  elseif 名称=="红衰翠减"  then
    return  1260
  elseif 名称=="此恨绵绵"  then
    return  2100
  elseif 名称=="舍生取义"  then
    return  26250
  elseif 名称=="兵临城下" then
    return  0
  elseif 名称=="背水一战"   then
    return  0
  elseif 名称=="天魔解体"  then
    return  0
  elseif 名称=="分光化影"  then
    return  0
  elseif 名称=="青面獠牙"  then

     -- 耗蓝 = qz(攻击方.魔法*攻击方.青面獠牙.消耗*0.01)
     -- 攻击方.青面獠牙.伤害基础=耗蓝
    return 0
  elseif 名称=="小楼夜哭"  then
      -- 耗蓝 = qz(攻击方.魔法*攻击方.小楼夜哭.消耗*0.01)
      -- 攻击方.小楼夜哭.伤害基础=耗蓝
    return 0


  else
   return 0
  end
end





function 场景类_战斗技能栏:检查点(x,y)
	if self.可视 and self.资源组[1]:是否选中(x,y)  then
		self.鼠标=true
		return true
   else
   	    self.鼠标=false
   	    return false
	end
end










function 场景类_战斗技能栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		--tp.场景.战斗.移动窗口 = true
	end
	if self.可视 and self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_战斗技能栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_战斗技能栏
