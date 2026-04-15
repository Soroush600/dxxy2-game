
local 战斗单位类 = class()
local floor=math.floor
local min = math.min
local format = string.format
local remove = table.remove
local qyx =引擎.临时取音效
local yxs = require("script/resources/FSB")
local qz = math.floor
local zts
local 战斗基准宽度 = 840
local 战斗基准高度 = 620

local function 取战斗HUD坐标(x, y)
  local 宽度 = tonumber(引擎 ~= nil and 引擎.宽度) or tonumber(全局游戏宽度) or 战斗基准宽度
  local 高度 = tonumber(引擎 ~= nil and 引擎.高度) or tonumber(全局游戏高度) or 战斗基准高度
  local 缩放x = 宽度 / 战斗基准宽度
  local 缩放y = 高度 / 战斗基准高度
  return qz((x or 0) * 缩放x), qz((y or 0) * 缩放y)
end

local function 创建空图片资源()
  local 资源 = {}
  function 资源:更新() end
  function 资源:显示() end
  function 资源:置颜色() end
  function 资源:置透明() end
  function 资源:置区域() end
  function 资源:置中心() end
  return 资源
end

local function 创建空图片组(数量)
  local 组 = {}
  for i = 1, 数量 do
    组[i] = 创建空图片资源()
  end
  return 组
end

local function 安全载入资源(地址, 类型, 序号)
  if tp ~= nil and tp.资源 ~= nil and tp.资源.载入 ~= nil and 地址 ~= nil and 序号 ~= nil then
    local 资源 = tp.资源:载入(地址, 类型, 序号)
    if 资源 ~= nil then
      return 资源
    end
  end
  return 创建空图片资源()
end

local function 取待战高度(动画)
  if type(动画) ~= "table" or type(动画.动画) ~= "table" then
    return nil
  end
  local 待战动画 = 动画.动画["待战"]
  if type(待战动画) ~= "table" or type(待战动画.信息组) ~= "table" then
    return nil
  end
  local 默认信息 = 待战动画.信息组[0]
  if type(默认信息) ~= "table" then
    return nil
  end
  return tonumber(默认信息[3])
end

local function 取安全站位(位置表, 位置编号)
  local 默认站位 = {x = 100, y = 150}
  if type(位置表) ~= "table" then
    return 默认站位
  end
  local 站位 = 位置表[位置编号]
  if type(站位) ~= "table" then
    return 默认站位
  end
  return {x = tonumber(站位.x) or 默认站位.x, y = tonumber(站位.y) or 默认站位.y}
end

local function 安全执行单位步骤(阶段, 执行函数)
  local 成功, 结果 = pcall(执行函数)
  if 成功 then
    return 结果
  end
  error("创建单位-" .. 阶段 .. ":" .. tostring(结果))
end

local function 创建空喊话对象()
  local 对象 = {}
  function 对象:写入() end
  function 对象:显示() end
  return 对象
end

local function 安全创建喊话对象()
  local 成功, 模块 = pcall(require, "script/display/喊话")
  if not 成功 or type(模块) ~= "table" or 模块.创建 == nil then
    return 创建空喊话对象()
  end
  成功, 模块 = pcall(模块.创建, tp)
  if not 成功 or 模块 == nil then
    return 创建空喊话对象()
  end
  return 模块
end

function 战斗单位类:初始化()
  local 战斗文字 = {}
  if tp ~= nil and type(tp.战斗文字) == "table" then
    战斗文字 = tp.战斗文字
  end
  self.伤害图片 = 战斗文字[1] or 创建空图片组(13)
  self.回复图片 = 战斗文字[2] or 创建空图片组(13)
  self.掉篮图片 = 战斗文字[3] or 创建空图片组(13)
  self.伤害序列={}
  self.倍数={}
  self.编号记录=0
  self.倍数[1]=安全载入资源('rwfsdh.wdf',"网易WDF动画",0x00000101)
  self.倍数[2]=安全载入资源('rwfsdh.wdf',"网易WDF动画",0x00000102)
  self.倍数[3]=安全载入资源('rwfsdh.wdf',"网易WDF动画",0x00000103)
  zts = tp ~= nil and tp.字体表 ~= nil and tp.字体表.描边字体 or nil
end

local function 取攻击帧(模型,zl)
	local 攻击帧,攻击延迟,终结帧 = 2,1.25,nil
	if 模型 == "偃无师" or 模型 == "桃夭夭"  then
		攻击帧 = -1
		攻击延迟 = 1.35
	end
	return 攻击帧,攻击延迟,终极帧
end

function 战斗单位类:创建单位(数据,队伍id,编号)
  数据 = type(数据) == "table" and 数据 or {}
  self.血蓝=数据
  self.编号=编号
  self.数据=数据
  self.更新次数=0
  self.动画=安全执行单位步骤("创建动画对象", function()
    return 战斗动画类()
  end)
  安全执行单位步骤("加载动画资源", function()
    self.动画:创建动画(数据.模型,数据.类型,数据.武器,数据.变身数据,数据.内丹数据,数据.染色方案,数据.染色组,数据.化形,数据.饰品)
  end)
  if 数据.孩子~=nil then
    self.孩子动画=安全执行单位步骤("创建孩子动画对象", function()
      return 孩子动画类()
    end)
    安全执行单位步骤("加载孩子动画资源", function()
      self.孩子动画:创建动画(数据.孩子.性别,数据.孩子.武器,数据.孩子.名称)
    end)
    self.孩子性别=数据.孩子.性别
  end

  self.动作="待战"
  self.显示xy={x=100,y=150}
  self.名称 = 数据.名称 or "单位"
   self.类型 = 数据.类型
  self.门派 = 数据.门派
  self.转生=数据.转生
  if tp ~= nil and tp.字体表 ~= nil and tp.字体表.人物字体 ~= nil and tp.字体表.人物字体.取宽度 ~= nil then
    self.名称宽度 = floor(tp.字体表.人物字体:取宽度(self.名称) / 2)
  else
    self.名称宽度 = 0
  end
  self.附加 = {x=0,y=0}
  self.刷新 = {x=0,y=0}
  self.当前 = {x=0,y=0}
  self.主动技能=数据.主动技能
  self.主动技能2=数据.主动技能2
  self.技能冷却={}
  self.气血=数据.气血
  self.魔法=数据.魔法
  self.最大魔法=数据.最大魔法
  self.最大气血=数据.最大气血
  self.队伍=数据.队伍
  self.模型=self.动画.模型 or 数据.模型 or "剑侠客"
  self.类型=数据.类型 or "怪物"
  self.id=数据.id
  self.染色方案=数据.染色方案
  self.染色组=数据.染色组
  self.内丹数据=数据.内丹数据
  self.化形=数据.化形
  self.饰品=数据.饰品
  if self.类型=="bb" then
    self.飞升=数据.点化
  else
    self.飞升=数据.飞升
  end
  if self.类型=="角色" then
    local 状态 = ""
    if 数据.自动战斗 then
    状态 = "取消"
    else
    状态 = "开启"
    end
    self.编号记录 = self.编号记录 + 1
    安全执行单位步骤("同步自动状态", function()
      if 战斗类 ~= nil and 战斗类.自动状态检测 ~= nil then
        战斗类:自动状态检测({编号=self.编号记录,战斗编号=self.编号,状态=状态})
      end
    end)
  end
  self.变异=数据.变异
  self.武器=数据.武器
  self.变身数据=数据.变身数据
  self.复活技能=数据.复活
  self.强法符文=数据.强法符文
  self.吉人天相=数据.吉人天相
  self.涅槃=数据.涅槃
  self.怨气冲天=数据.怨气冲天
  if self.复活技能=="1" or self.复活技能==1 then
    self.复活技能=1
  else
    self.复活技能=nil
  end
  if self.吉人天相=="1" or self.吉人天相==1 then
    self.吉人天相=1
  else
    self.吉人天相=nil
  end
  if self.涅槃=="1" or self.涅槃==1 then
    self.涅槃=1
  else
    self.涅槃=nil
  end
  if self.怨气冲天=="1" or self.怨气冲天==1 then
    self.怨气冲天=1
  else
    self.怨气冲天=nil
  end

  self.怨气=149
  self.怒气=0
  self.移动坐标={}
  self.移动上限=90
  self.单位消失=false
  self.移动频率=20
  if 全局游戏宽度==840 then
    self.移动频率=35
  end
  self.移动数据={}
  self.角度数据={}
  self.方向数据={}
  self.攻击特效={}
  self.法术特效={}
  self.状态特效={}
  self.掉血开关=false
  self.孟极移动=false
  self.孟极特效={}
  self.大圣特效={}
  self.心猿移动=false
  self.心猿特效={}
  self.心猿特效2={}
  self.水中探月=nil
  self.捕捉开关=false
  self.是否显示=true
  self.气血显示=false
  self.位置 = tonumber(数据.位置) or 1
  if 数据.武器~=nil then
    self.武器子类=数据.武器.子类
 	end
  self.攻击帧,self.攻击延迟,self.终极帧 = 取攻击帧(self.模型,self.武器子类)
  self.高度 = 取待战高度(self.动画)
  if self.高度 == nil then
    self.高度 = 80
  end
	if self.高度 > 120 then
		self.高度 = 120
	elseif self.高度 < 60 then
		self.高度 = 60
	elseif self.高度 < 85 then
		self.高度 = 85
	end
	if self.位置 == 2 then
		self.高度 = self.高度 + 20
	else
		self.高度 = self.高度 + 20
	end
  if 数据.队伍==战斗类.队伍id then
    位置=战斗类:刷新阵法位置(true)
    self.初始方向=2
    self.敌我=1
    self.逃跑方向=0
  else
    位置=战斗类:刷新阵法位置(false)
    self.初始方向=0
    self.敌我=2
    self.逃跑方向=2
 	end
  安全执行单位步骤("设置敌我方向", function()
    self.动画:置敌我(self.敌我)
  end)

  -- if 数据.附加阵法~="普通" then
  --   if  self.敌我==1 then
  --     位置=战斗类.阵型位置[数据.附加阵法].我方
  --   else
  --     位置=战斗类.阵型位置[数据.附加阵法].敌方
  --   end
  -- end
  self.方向=self.初始方向
  安全执行单位步骤("设置待战方向", function()
    self.动画:置方向(self.方向,self.动作)
  end)
  if self.孩子动画~=nil then
     安全执行单位步骤("设置孩子方向", function()
       self.孩子动画:置敌我(self.敌我)
       self.孩子动画:置方向(self.方向)
     end)
  end

  local 站位 = 取安全站位(位置, self.位置)
  self.显示xy={x=站位.x,y=站位.y}
  if self.类型 == "bb" and self.敌我 == 1 then
    self.显示xy.x = self.显示xy.x - 25
    self.显示xy.y = self.显示xy.y - 120
  end
    if self.敌我==1 then
      if self.位置<=5 then
        self.显示xy.x,self.显示xy.y=self.显示xy.x,self.显示xy.y
      else
        self.显示xy.x,self.显示xy.y=self.显示xy.x,self.显示xy.y
      end
      self.躲避参数=8
      self.躲避坐标=2.5
      self.反震误差={x=50,y=10}
      self.逃跑坐标=3
    else
      self.显示xy.x,self.显示xy.y=self.显示xy.x,self.显示xy.y
      self.反震误差={x=-50,y=-10}
      self.躲避坐标=-2.5
      self.躲避参数=-8
      self.逃跑坐标=-3
    end
  self.初始xy={}
  self.初始xy.x,self.初始xy.y= self.显示xy.x,self.显示xy.y
  self.x,self.y=self.显示xy.x,self.显示xy.y
  self.色相变身=0
  self.特技内容开关=false
  self.抖动数据={开关=false,进程=0,x=0,y=0}
  self.喊话=安全创建喊话对象()
  self.鼠标跟随=false
  self.飞镖开关=false
  self.操作圈=安全载入资源('rwfsdh.wdf',"网易WDF动画",0x00000140)
end
function 战斗单位类:添加怨气(类型)
  local 数额 = 0
  if self.强法符文=="珊瑚怨气符文" then
    数额=50
  end
  if 类型==1 then
    self.怨气=self.怨气+25+数额
  elseif 类型==2 then
    self.怨气=self.怨气+50+数额
  else
    self.怨气=self.怨气+20
  end
  local 怨气上限 = 500
  if self.怨气冲天~=nil then
    怨气上限=600
  end
  if self.怨气>怨气上限 then
     self.怨气=怨气上限
  end
end
function 战斗单位类:减少怨气(数额)
self.怨气=self.怨气-数额
  if self.怨气<0 then
     self.怨气=0
  end
end
function 战斗单位类:恢复模型()
  self.重置模型开始=1
  self.动画:创建动画(self.模型,self.类型,self.武器,self.变身数据,self.内丹数据,self.染色方案,self.染色组,self.化形)
  self.动画:置方向(self.方向,self.动作)
  self.重置模型开始=nil
end
function 战斗单位类:重置模型(模型)
  self.重置模型开始=1
  self.动画:创建动画(模型,"bb")
  self.动画:置方向(self.方向,self.动作)
  self.重置模型开始=nil
end
function 战斗单位类:取txz(特效)--技能特效更新速度-提速
  local txz = 0.02
	if 特效 == "唧唧歪歪" then
		txz = 1.15
  elseif 特效 == "天诛地灭" or 特效 == "袖里乾坤"or 特效 == "乘风破浪" or 特效 == "龙卷雨击" or   特效 == "舍生取义"  or   特效 == "回头是岸"  then
    txz = 0.01
  elseif  特效 == "唧唧歪歪"  then
    txz = 0.03
  elseif  特效 == "太乙生风"   then
    txz = 0.04
  elseif  特效 == "春回大地"  or  特效 == "水中探月"or 特效 == "水中探月2" or  特效 == "绝境逢生" or   特效 == "仙风道骨" or   特效 == "妙手仁心"    or   特效 == "涅槃"   then
    txz = 0
  elseif 特效 == "闪现"  or   特效 == "清明术"or   特效 == "脱困术"or 特效 == "强心术" or 特效 == "如有神助"   then
    txz = -0.005
  elseif 特效 == "如虎添翼" or 特效 == "如鱼得水"or 特效 == "射" then
    txz = 0.09




	end
	return txz
end
function 战斗单位类:清除遗忘()
  local 技能组 = {"麻沸散","鬼失惊","乱魂钉","失心疯","孟婆汤"}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
  for i=1,#self.技能冷却 do
    if self.技能冷却[i]~=nil and self.技能冷却[i].遗忘~=nil then
      remove(self.技能冷却,i)
    end
  end
end
function 战斗单位类:清除混乱()
  local 技能组 = {"反间之计","情真意切","谗言相加","借刀杀人","失心狂乱"}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
end
function 战斗单位类:解冰()
  local 技能组 = {"作茧自缚","金蛇缠丝","天罗地网","作壁上观","四面楚歌"}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
end
function 战斗单位类:解混()
  local 技能组 = {"反间之计","情真意切","谗言相加","借刀杀人","失心狂乱"}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
end
function 战斗单位类:解毒()
  local 技能组 = {"蛇蝎美人","追魂迷香","断肠烈散","鹤顶红粉","万毒攻心"}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
end
function 战斗单位类:添加技能冷却(名称,结束回合,回合数,遗忘)
  self.技能冷却[#self.技能冷却+1]={}
  self.技能冷却[#self.技能冷却].名称=名称
  self.技能冷却[#self.技能冷却].结束回合=结束回合
  self.技能冷却[#self.技能冷却].剩余回合=结束回合-回合数
  self.技能冷却[#self.技能冷却].遗忘=遗忘
  --table.print(self.技能冷却[#self.技能冷却])
end
function 战斗单位类:解除异常状态()
  local 技能组 = {"夺魂","反间之计","情真意切","谗言相加",
  "借刀杀人","失心狂乱","作茧自缚","金蛇缠丝","天罗地网",
  "作壁上观","四面楚歌","催眠咒","瞌睡咒","离魂咒","迷魂醉",
  "蛇蝎美人","追魂迷香","断肠烈散","鹤顶红粉","万毒攻心","百日眠",
  "麻沸散","鬼失惊","乱魂钉","失心疯","孟婆汤"}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
  self.状态特效["隐身"]=nil
  self:取消变相()
  self:清除遗忘()
end
function 战斗单位类:解除控制状态()
  local 技能组 = {"反间之计","情真意切","谗言相加","借刀杀人","失心狂乱","作茧自缚","金蛇缠丝","天罗地网","作壁上观","四面楚歌","蛇蝎美人","追魂迷香","断肠烈散","鹤顶红粉","万毒攻心","催眠咒","瞌睡咒","离魂咒","迷魂醉","百日眠","麻沸散","鬼失惊","乱魂钉","失心疯","孟婆汤",}
  for i=1,#技能组 do
    self.状态特效[技能组[i]]=nil
  end
  self:清除遗忘()
end
function 战斗单位类:清空技能冷却()
  self.技能冷却={}
end
function 战斗单位类:复活()
  self:换动作("待战")
  self.停止更新=false
  self.移动开关=false
  self.倒地开关=false
  self.返回开关=false
  self.躲避开关=false
  if self.显示xy.x~=self.初始xy.x or self.显示xy.y~=self.初始xy.y  then
    self.返回开关=true
  end
end
function 战斗单位类:取法术附加高度(名称)
  local y = 0
  if 名称=="春回大地" then
      y=-30
  elseif 名称=="饮鸩止渴" then
    y=30
  end


  return  y
end
function 战斗单位类:添加法术特效(名称,加速,攻击模型,染色方案,染色组,方向)
  if tp==nil then return  end
  local 名称1=名称
  if 名称=="玄妙神通" then
    self:破隐()
  end
  if not self:无需特效(名称) then
    self.法术特效[#self.法术特效+1]=tp:载入特效(名称1)
    self.法术特效[#self.法术特效].附加y=self:取法术附加高度(名称)
    self.法术特效[#self.法术特效].加速=self:取txz(名称)
    if 加速~=nil then
      self.法术特效[#self.法术特效].加速=self.法术特效[#self.法术特效].加速+加速
    end
    if 方向~=nil then
        self.法术特效[#self.法术特效]:置方向(方向)
    end
    if 名称=="孟极撤回" then
      if 攻击模型=="孟极" and 染色方案~=nil then
         self.法术特效[#self.法术特效]:置染色(染色方案,染色组[1],染色组[1],染色组[1])
      end
    elseif 名称=="射"  then
        qyx("射" ,"hz")
    end
  end
end

function 战斗单位类:加载特效(名称)
  local txt=self:取txz(名称)
  local cp = tp:载入特效(名称,txz,不显示)
  cp:置提速(txz)
  return cp
end

function 战斗单位类:换方向(方向)
  self.动画:置方向(方向,self.动作)
end

function 战斗单位类:取当前帧()
  return self.动画:取当前帧(self.动作)
end

function 战斗单位类:取结束帧()
  return self.动画:取结束帧(self.动作)
end

function 战斗单位类:取开始帧()
  return self.动画:取开始帧(self.动作)
end

function 战斗单位类:取间隔()
  if self.动画 == nil or self.动画.动画 == nil or self.动画.动画[self.动作] == nil then
    return 0
  end
  return self.动画.动画[self.动作]:取间隔()
end

function 战斗单位类:取中间()
  if self.动画 == nil or self.动画.动画 == nil or self.动画.动画[self.动作] == nil then
    return 0
  end
  return self.动画.动画[self.动作]:取中间()
end

function 战斗单位类:状态前置(特效)--or 特效 == "万古同悲"
  if 特效 ~= nil then
    local cp = true
    local py={0,0}
    -- 调整偏移值
    if 特效 == "夺魂" then
      cp = false
    elseif 特效 == "炊金镶玉2" or 特效=="余音袅袅2" or 特效=="七宝玲珑塔" or 特效=="万籁俱寂" or 特效=="绝情鞭"or 特效=="锦斓袈裟" or 特效=="将军令"or 特效=="黑龙珠" or 特效=="金箍儿" or 特效=="情网" or  特效 == "大势锤" or 特效 == "枯木逢春2"or 特效 == "饮鸩止渴"or 特效 == "西天净土2"or 特效 == "如人饮水2"or 特效 == "烽火燎原2"  then
      cp = false

    end
    return {cp=cp,py=py}
  end
end
function 战斗单位类:添加法宝状态(名称,参数)
  if 名称~=nil and tp~=nil then
  local 技能名称={"将军令","银索金铃","大势锤","七宝玲珑塔","黑龙珠","幽冥鬼手","大手印","绝情鞭","情网","宝莲灯","金箍儿","番天印","锦斓袈裟","白骨爪"}
  for i=1,#技能名称 do
    self.状态特效[技能名称[i]]=nil
  end





    local 状态参数=self:状态前置(名称)
    self.状态特效[名称]=状态参数
    local 名称1=名称
    if not self:透明状态("状态_"..名称1) and not self:无需状态特效(名称1) then
      self.状态特效[名称].动画=tp:载入特效("状态_"..名称1,self:取txz(名称))
    end
    self.法宝参数=参数
  end
end
function 战斗单位类:增加状态(名称)
  if 名称~=nil and tp~=nil then
    local 状态参数=self:状态前置(名称)
    self.状态特效[名称]=状态参数
    local 名称1=名称
    if not self:透明状态("状态_"..名称1) and not self:无需状态特效(名称1) then
      self.状态特效[名称].动画=tp:载入特效("状态_"..名称1,self:取txz(名称))
    end
  end
end
function 战斗单位类:破隐()
  self.状态特效.隐身=nil
  self:取消变相()
end
function 战斗单位类:解睡()
  local 技能名称={"催眠咒","瞌睡咒","离魂咒","迷魂醉","百日眠"}
  for i=1,#技能名称 do
    self.状态特效[技能名称[i]]=nil
  end
end
function 战斗单位类:透明状态(效果)
  local xxg = false
  if 效果=="状态_金刚护法"  or 效果=="状态_隐身" then
    xxg = true
  end
  return xxg
end

function 战斗单位类:无需状态特效(效果)
  local xxg = false
  if  效果=="高级连击" or 效果=="隐身"or 效果=="庇护" then
    xxg = true
  end
  return xxg
end

function 战斗单位类:无需特效(效果)
  local xxg = false
  if  效果=="高级连击" or 效果=="被击中"or 效果=="白骨爪"or 效果=="七宝玲珑塔"or 效果=="将军令"or 效果=="幽冥鬼手"or 效果=="情网"or 效果=="绝情鞭"or 效果=="大势锤"or 效果=="雪上加霜" or 效果=="泽披天下"or 效果=="回光返照" or 效果=="隐身" or 效果=="春暖花开"or 效果=="开山裂石" or 效果=="戟指怒目"or 效果=="气贯长虹"or 效果=="恭行天罚" or 效果=="飞花溅玉" then
    xxg = true
  end
  return xxg
end
function 战斗单位类:取状态3()
  if self.法术特效~=nil  and #self.法术特效>0   then--
    return false
  else
    return true
  end
end
function 战斗单位类:取状态2()
  if self.移动开关  or self.倒地开关 or self.返回开关 or self.躲避开关   then--
    return false
  else
    return true
  end
end
function 战斗单位类:取状态()
  if self.移动开关  or self.死亡  or self.倒地开关 or self.返回开关 or self.躲避开关   then--
    return false
  else
    return true
  end
end
function 战斗单位类:换动作(动作,复原,更新,添加状态,取消状态,结尾气血,法术,连击)
  self.动作=动作
  self.动画:置方向(self.方向,self.动作)
  self.动作复原=复原
  self.停止更新=更新
  self.更新次数=0
  if self.添加状态==nil then
    self.添加状态=添加状态
  end
  if self.取消状态==nil then
    self.取消状态=取消状态
  end
  if self.结尾掉血==nil and 结尾气血~=0 then
    self.结尾掉血=结尾气血
  end
  if 连击==true then
      self.连击=true
  end
  local 临时模型=self.数据.模型
  if self.变身数据~=nil then
    qyx(self.动作,"bb",self.变身数据,法术)
  else
    qyx(self.动作,self.数据.类型,临时模型,法术)
  end
end
function 战斗单位类:音效类2(文件号)
  if 文件号 ~= nil and 文件号 ~= 0 and  游戏音效>0 and tp~=nil and tp.音效开启 then
    local 临时音效 = FMOD类6(wdf配置.."/Audio/"..文件号..".wav",2,nil,nil,0 or 0)--tp.资源:载入(wdf配置.."/Audio/"..文件号..".wav","音乐",nil)
    临时音效:播放()
    临时音效:置音量(游戏音效)
  end
end
function 战斗单位类:音效类(文件号,资源包,子类)
  if 文件号 ~= nil and 文件号 ~= 0 and  游戏音效>0 and tp~=nil and tp.音效开启 then
    yxs(tp.资源:读数据(资源包,文件号)):播放(false):置音量(游戏音效)
  end
end

function 战斗单位类:开启击退(死亡)
  self.击退开关=true
  self.停止偏移=1
  self.死亡参数=死亡
end

function 战斗单位类:击退处理()
  if self.动作=="挨打" then
      if self.动画:取当前帧("挨打")== self.动画:取结束帧("挨打")then
        if self.死亡参数==2  then
          self.击退开关=false
          self:死亡处理()
        elseif self.死亡参数==1  then
          self.击退开关=false
          self:死亡处理()
        else
          self.动作="待战"
          self:换动作(self.动作,nil,nil)
          self.击退开关=false
        end
      end
  end
end

function 战斗单位类:死亡处理1(死亡)
  self.死亡参数=死亡
  self:死亡处理()
end

function 战斗单位类:死亡处理()
  self.动画:置帧率(self.动作,0.1)
  self.死亡开关=true
  if self.死亡参数==1 then
    self.墓碑计时=0
    self.动作="死亡"
    self.停止更新=true
    self.死亡=true
    self:换方向(self.方向)
  elseif self.死亡参数==2 then
    self.动作="死亡"
    self.停止更新=false
    self:换方向(self.方向)
    self.倒地开关=true
    self.停止更新=true
  end
end

function 战斗单位类:倒地处理()
  if self.动画:取当前帧(self.动作)==self.动画:取结束帧(self.动作) then
    self.动作="死亡"
    self.停止更新=true
    self.倒地开关=false

  end
end

function 战斗单位类:击飞处理()
  if self.击飞流程==1 then
    self.显示xy.x,self.显示xy.y=self.显示xy.x-self.击飞数据[self.击飞流程].x,self.显示xy.y-self.击飞数据[self.击飞流程].y
    if 引擎.取游戏时间()-self.击飞时间>=0.005 then
      self.方向=self.方向-1
      if self.方向<0 then self.方向=3 end
      self.击飞时间=引擎.取游戏时间()
      self:换方向(self.方向)
    end
  if(取两点距离(生成XY(self.初始xy.x,self.初始xy.y),生成XY(self.显示xy.x,self.显示xy.y))>全局游戏高度-100)then
    self.击飞流程=2
  end
  elseif self.击飞流程==2 then
    self.显示xy.x,self.显示xy.y=self.显示xy.x+self.击飞数据[self.击飞流程].x,self.显示xy.y+self.击飞数据[self.击飞流程].y
    if 引擎.取游戏时间()-self.击飞时间>=0.005 then
      self.方向=self.方向-1
      if self.方向<0 then self.方向=3 end
      self.击飞时间=引擎.取游戏时间()
      self:换方向(self.方向)
    end
    if (取两点距离(生成XY(self.初始xy.x,self.初始xy.y),生成XY(self.显示xy.x,self.显示xy.y))>1100) then
      self.击飞流程=0
      self.击飞开关=false
    end
  end
end

function 战斗单位类:返回事件()
  self.动作="跑去"-------测试动画取当前帧报错
	if 取两点距离(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动坐标.x,self.移动坐标.y))>=20 then
		self.移动距离=取移动坐标(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动坐标.x,self.移动坐标.y),20)
		self.角度=取两点角度(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动距离.x,self.移动距离.y))
		self:换方向(角度算四方向(self.角度))
		self.显示xy.x,self.显示xy.y=self.移动距离.x,self.移动距离.y
	else
		self.返回开关=false
		self.动作="待战"
		self:换方向(self.初始方向)
		self.显示xy.x,self.显示xy.y=self.初始xy.x,self.初始xy.y
	end
end

function 战斗单位类:移动事件()
  self.动作="跑去"
	if 取两点距离(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动坐标.x,self.移动坐标.y))>=self.移动上限 then
		self.移动距离=取移动坐标(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动坐标.x,self.移动坐标.y),self.移动频率)
		self.角度=取两点角度(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动距离.x,self.移动距离.y))
		self.方向=角度算四方向(self.角度)
		self.动画:置方向(角度算四方向(self.角度),self.动作)
		self.显示xy.x,self.显示xy.y=self.移动距离.x,self.移动距离.y
	else
		self.角度=取两点角度(生成XY(self.显示xy.x,self.显示xy.y),生成XY(self.移动坐标.x,self.移动坐标.y))
		self.方向=角度算四方向(self.角度)
		self.动画:置方向(角度算四方向(self.角度),self.动作)
		self.移动开关=false
	end
end
function 战斗单位类:添加孟极特效(名称,加速,py,数量,目标x,目标y,x1,y2)
  local 名称1=名称
    self.孟极特效[#self.孟极特效+1]=tp:载入特效(名称1,self:取txz(名称))
    self.孟极特效[#self.孟极特效].加速=加速
    self.孟极特效[#self.孟极特效].目标={x=目标x,y=目标y}
    self.孟极特效[#self.孟极特效].xy={x=x1,y=y2}
    if py~=nil then
        self.孟极特效[#self.孟极特效].py=py
    end
    if self.模型=="孟极" and self.染色方案~=nil then
       self.孟极特效[#self.孟极特效]:置染色(self.染色方案,self.染色组[1],self.染色组[1],self.染色组[1])
    end
end

function 战斗单位类:添加大圣特效(加速,方向)
  local py组 = {[1]={x=100,y=20},[2]={x=-80,y=-20}}
    self.大圣特效[1]=tp:载入特效("心猿待机",0.02)
    self.大圣特效[1].加速=0
    self.大圣特效[1].xy={x=self.初始xy.x+py组[方向].x,y=self.初始xy.y+py组[方向].y}
    if 方向==1 then--
      self.大圣特效[1]:置方向(2)
    end
    self.大圣特效[2]=tp:载入特效("心猿攻击8",0.02)
    self.大圣特效[2].加速=加速
    self.大圣特效[2].xy={x=self.初始xy.x+py组[方向].x,y=self.初始xy.y+py组[方向].y}
    if 方向==1 then--
      self.大圣特效[2]:置方向(2)
    end
    self.大圣特效[3]=tp:载入特效("闪现",-0.005)
    self.大圣特效[3].加速=0.014
    self.大圣特效[3].xy={x=self.初始xy.x+py组[方向].x,y=self.初始xy.y+py组[方向].y}
end

function 战斗单位类:孟极攻击事件(m)
  for i=1,#self.孟极特效 do
    if self.孟极特效[i]~=nil then
      if 取两点距离(self.孟极特效[i].xy,self.孟极特效[i].目标)>=100 then
        self.移动数据[i]=取移动坐标(self.孟极特效[i].xy,self.孟极特效[i].目标,self.移动频率)
        self.角度数据[i]=取两点角度(self.孟极特效[i].xy,生成XY(self.移动数据[i].x,self.移动数据[i].y))
        self.方向数据[i]=角度算四方向(self.角度数据[i])
        self.孟极特效[i]:置方向(角度算四方向(self.角度数据[i]))
        self.孟极特效[i].xy.x,self.孟极特效[i].xy.y=self.移动数据[i].x,self.移动数据[i].y
      else
        self.角度数据[i]=取两点角度(self.孟极特效[i].xy,self.孟极特效[i].目标)
        self.方向数据[i]=角度算四方向(self.角度数据[i])
        self.孟极特效[i]:置方向(角度算四方向(self.角度数据[i]))
        remove(self.孟极特效,i)
      end
    end
  end
  if #self.孟极特效==0 then
    self.移动数据={}
    self.角度数据={}
    self.方向数据={}
    self.孟极特效={}
    self.孟极移动=false
  end
end
-------------------心猿-----------------------
function 战斗单位类:添加心猿特效(名称,加速,py,数量,目标x,目标y,x1,y2)
  local 名称1=名称
    self.心猿特效[#self.心猿特效+1]=tp:载入特效(名称1,self:取txz(名称))
    self.心猿特效[#self.心猿特效].加速=加速
    self.心猿特效[#self.心猿特效].目标={x=目标x,y=目标y}
    self.心猿特效[#self.心猿特效].xy={x=x1,y=y2}
    if py~=nil then
        self.心猿特效[#self.心猿特效].py=py
    end
    if self.模型=="心猿" and self.染色方案~=nil then
       self.心猿特效[#self.心猿特效]:置染色(self.染色方案,self.染色组[1],self.染色组[1],self.染色组[1])
    end
end

function 战斗单位类:添加心猿特效2(名称,加速,py,攻击模型,染色方案,染色组)

  local 名称1=名称
  if 染色方案~=nil then
      if 名称=="心猿攻击4" then
          名称="心猿攻击5"
          名称1="心猿攻击6"
      end
  end
    self.心猿特效2[#self.心猿特效2+1]=tp:载入特效(名称1,self:取txz(名称))
    self.心猿特效2[#self.心猿特效2].加速=加速
    if py~=nil then
        self.心猿特效2[#self.心猿特效2].py=py
    end
    if 攻击模型=="心猿" and 染色方案~=nil then
      self.心猿特效2[#self.心猿特效2]:置染色(染色方案,染色组[1],染色组[1],染色组[1])
    end
end

function 战斗单位类:心猿攻击事件(m)
  for i=1,#self.心猿特效 do
    if self.心猿特效[i]~=nil then
      if 取两点距离(self.心猿特效[i].xy,self.心猿特效[i].目标)>=100 then
        self.移动数据[i]=取移动坐标(self.心猿特效[i].xy,self.心猿特效[i].目标,self.移动频率)
        self.角度数据[i]=取两点角度(self.心猿特效[i].xy,生成XY(self.移动数据[i].x,self.移动数据[i].y))
        self.方向数据[i]=角度算四方向(self.角度数据[i])
        self.心猿特效[i]:置方向(角度算四方向(self.角度数据[i]))
        self.心猿特效[i].xy.x,self.心猿特效[i].xy.y=self.移动数据[i].x,self.移动数据[i].y
      else
        self.角度数据[i]=取两点角度(self.心猿特效[i].xy,self.心猿特效[i].目标)
        self.方向数据[i]=角度算四方向(self.角度数据[i])
        self.心猿特效[i]:置方向(角度算四方向(self.角度数据[i]))
        remove(self.心猿特效,i)
      end
    end
  end
  if #self.心猿特效==0 then
    self.移动数据={}
    self.角度数据={}
    self.方向数据={}
    self.心猿特效={}
    self.心猿移动=false
  end
end
----------------------------------------------
function 战斗单位类:开启躲避()
	self.躲避类型=1
	self.停止躲避=75
	self.躲避开关=true
	self.躲避数量=0
	self.躲避xy={}
	self.躲避xy.x,self.躲避xy.y=self.显示xy.x,self.显示xy.y
end

function 战斗单位类:躲避事件()
	if self.躲避类型==1 then
		self.显示xy.x,self.显示xy.y=self.显示xy.x+self.躲避坐标,self.显示xy.y+self.躲避坐标
		self.躲避数量=math.floor(取两点距离(生成XY(self.初始xy.x,self.初始xy.y),生成XY(self.显示xy.x,self.显示xy.y))/15)
		if(取两点距离(生成XY(self.初始xy.x,self.初始xy.y),生成XY(self.显示xy.x,self.显示xy.y))>=self.停止躲避)then
		self.躲避类型=2
		end
	elseif self.躲避类型==2 then
		self.显示xy.x,self.显示xy.y=self.显示xy.x-self.躲避坐标,self.显示xy.y-self.躲避坐标
		self.躲避数量=math.floor(取两点距离(生成XY(self.初始xy.x,self.初始xy.y),生成XY(self.显示xy.x,self.显示xy.y))/15)
		if(取两点距离(生成XY(self.初始xy.x,self.初始xy.y),生成XY(self.显示xy.x,self.显示xy.y))<=5)then
		self.显示xy.x,self.显示xy.y=self.初始xy.x,self.初始xy.y
		self.躲避类型=0
		self.躲避开关=false
		end
	end
end

function 战斗单位类:是否选中(x,y)
  if self.动画 == nil or self.动画.动画 == nil or self.动画.动画[self.动作] == nil then
    return false
  end
  return self.动画.动画[self.动作]:是否选中(x,y)
end

function 战斗单位类:置高亮()
  if self.动画 == nil or self.动画.动画 == nil or self.动画.动画[self.动作] == nil then
    return
  end
	self.动画.动画[self.动作]:置高亮()
	if self.动画.武器~=nil and self.动画.武器[self.动作]~=nil then
	self.动画.武器[self.动作]:置高亮()
	end
end

function 战斗单位类:取消高亮()
  if self.动画 == nil or self.动画.动画 == nil or self.动画.动画[self.动作] == nil then
    return
  end
	self.动画.动画[self.动作]:取消高亮()
	if self.动画.武器~=nil and self.动画.武器[self.动作]~=nil  then
	self.动画.武器[self.动作]:取消高亮()
	end
end
function 战斗单位类:召还()
  self.气血=0
  self.显示xy.x=全局游戏宽度+100
  self.显示xy.y=全局游戏高度+100
end
function 战斗单位类:更新(dt)
	if self.显示xy==nil then
	self.显示xy={}
	self.显示xy.x,self.显示xy.y=鼠标.x,鼠标.y
	end
	self.x,self.y=self.显示xy.x,self.显示xy.y
	if self.停止更新 and self.动画:取当前帧(self.动作)>=self.动画:取结束帧(self.动作) then
		if self.动作=="死亡" and self.倒地开关  then
		self.倒地开关=false
		elseif self.动作=="死亡" and self.死亡 then
			self.墓碑计时=self.墓碑计时+1
			if self.墓碑计时>=50 and #self.法术特效==0 then
			self.倒地开关=false
			self.死亡=false
			self.显示xy.x=全局游戏宽度+100
			self.显示xy.y=全局游戏高度+100
			self.墓碑计时=0
			end
		end
  else
    if self.状态特效 ~=nil and  (self.状态特效.作茧自缚~=nil or self.状态特效.金蛇缠丝~=nil or self.状态特效.天罗地网~=nil or self.状态特效.作壁上观~=nil or self.状态特效.四面楚歌~=nil) then

    else
      self.动画:更新(dt,self.动作)
    end
	end
	if self.动画:取当前帧(self.动作)>=self.动画:取结束帧(self.动作) then
		if self.添加状态~=nil and not self:无需特效(self.添加状态) then
		local 状态参数=self:状态前置(self.添加状态)
		self.状态特效[self.添加状态]=状态参数
		self.状态特效[self.添加状态].动画=tp:载入特效("状态_"..self.添加状态,self:取txz(self.添加状态))
		self.添加状态=nil
		end
		if self.取消状态~=nil then
		self.状态特效[self.取消状态]=nil
		self.取消状态=nil
		end
		if self.结尾掉血~=nil then
		self:设置掉血(self.结尾掉血,1)
		self.结尾掉血=nil
		end
	end
  if self.孩子动画~=nil then
     self.孩子动画:更新(dt)
  end



	if self.移动开关 then
	self:移动事件()
	end
	if self.击退开关 then
	self:击退处理()
	end

  if self.孟极移动 then
  self:孟极攻击事件({x=self.显示xy.x,y=self.显示xy.y})
  end
  if self.心猿移动 then
  self:心猿攻击事件({x=self.显示xy.x,y=self.显示xy.y})
  end

	if self.返回开关 then self:返回事件() end
	-- if self.击飞开关 then self:击飞处理() end
	if self.躲避开关 then self:躲避事件() end
	if self.动作复原  then
		if self.动画:取当前帧(self.动作)>=self.动画:取结束帧(self.动作) then
			if self.动作=="攻击" then
			self.动画:置帧率("攻击",0.1)
			end
      if self.连击==true then
         self:换动作("攻击")
        self.连击=nil
      else
        self:换动作("待战")
      end

		end
	end
end

function 战斗单位类:孩子喊话(技能)
  local 内容 = "看我的#G/"..技能.."#46"
  self.孩子动画.喊话:写入(self.孩子动画,self.孩子动画.动画,内容)
  qyx(self.孩子性别,"hz")
end
function 战斗单位类:孩子施法(技能)
  self.孩子动画:施法(技能)
end
function 战斗单位类:施法动作检测()
  if self.孩子动画.动画.施法.当前帧>=self.孩子动画.动画.施法.结束帧*0.8  then
    return true
  end
  if self.孩子动画.动作~="施法" then
     return true
  end
   return false
end
function 战斗单位类:孩子施法完毕()
  if self.孩子动画.动作~="施法" then
     return true
  end
   return false
end
function 战斗单位类:显示(dt,x,y)
  if self.id~=nil and self.id==tp.队伍[1].数字id and self.类型=="角色" then
    local 怨值x, 怨值y = 取战斗HUD坐标(370,10)
    local 怒值x, 怒值y = 取战斗HUD坐标(427,10)
    zts:置颜色(0xFFbd8ece)
    zts:显示(怨值x,怨值y,self.怨气)
    zts:置颜色(0xFFffc794)
    zts:显示(怒值x,怒值y,self.怒气)
    zts:置颜色(白色)
  end

  if self.是否显示==false then return  end
  if self.水中探月==nil then
    for i, v in pairs(self.状态特效) do
      if self.状态特效[i]~=nil then
        if self.状态特效[i].cp==false and self.状态特效[i].动画~=nil then
        self.状态特效[i].动画:更新(dt*1.5)
          if self.躲避开关 then
          self.状态特效[i].动画:显示(self.躲避xy.x+self.躲避参数+self.状态特效[i].py[1],self.躲避xy.y+self.躲避参数+self.状态特效[i].py[2])
          else
          self.状态特效[i].动画:显示(self.显示xy.x+self.抖动数据.x+self.状态特效[i].py[1],self.显示xy.y+self.抖动数据.y+self.状态特效[i].py[2])
          end
        end
      end
    end
  end
  if self.状态特效["隐身"]~=nil  then
    self.动画.动画["待战"]:置颜色(1694498815)
  end
  if self.躲避开关 then
  self.动画:显示(self.躲避xy.x+self.躲避参数,self.躲避xy.y+self.躲避参数,self.动作)
  else
    if self.水中探月==nil then

            if 战斗类.进程=="命令" then
        if 战斗类.战斗指令.单位编号 and 战斗类.战斗指令.单位编号[战斗类.战斗指令.操作对象] then
          if self.编号==战斗类.战斗指令.单位编号[战斗类.战斗指令.操作对象]  then
            self.操作圈:更新(dt)
            self.操作圈:显示(self.显示xy.x+self.抖动数据.x,self.显示xy.y+self.抖动数据.y)
          end
        end
      end


    self.动画:显示(self.显示xy.x+self.抖动数据.x,self.显示xy.y+self.抖动数据.y,self.动作)
    end
  end
  if self.孩子动画~=nil then
    if self.敌我==1 then
      self.孩子动画:显示(self.初始xy.x+70,self.初始xy.y)
      self.孩子动画:喊话显示(self.初始xy.x+70,self.初始xy.y)
    else
      self.孩子动画:显示(self.初始xy.x-70,self.初始xy.y)
      self.孩子动画:喊话显示(self.初始xy.x-70,self.初始xy.y)
    end


  end
  -- if self.抓捕开关 then
  -- self.抓捕动画:显示(self.抓捕xy.x,self.抓捕xy.y)
  -- 名称显示(self.抓捕名称,self.抓捕xy)
  -- end
  if self.水中探月==nil then
    for i, v in pairs(self.状态特效) do
      if self.状态特效[i]~=nil then
        if self.状态特效[i].cp and self.状态特效[i].动画~=nil then
        self.状态特效[i].动画:更新(dt*1.5)
          if self.躲避开关 then
            self.状态特效[i].动画:显示(self.躲避xy.x+self.躲避参数+self.状态特效[i].py[1],self.躲避xy.y+self.躲避参数+self.状态特效[i].py[2])
          else
            self.状态特效[i].动画:显示(self.显示xy.x+self.抖动数据.x+self.状态特效[i].py[1],self.显示xy.y+self.抖动数据.y+self.状态特效[i].py[2])
          end
        end
      end
    end
  end
  if self.水中探月==nil then
    if self.躲避开关 then
    名称显示(self.名称,{x=self.躲避xy.x+self.躲避参数,y=self.躲避xy.y+self.躲避参数},self.转生,self.类型,self.飞升)
    else
    名称显示(self.名称,{x=self.显示xy.x+self.抖动数据.x,y=self.显示xy.y+self.抖动数据.y},self.转生,self.类型,self.飞升)
    end
  end
  for n=1,#self.攻击特效 do
    if  self.攻击特效[n]~=nil then
      if self.攻击特效[n].倒序==nil then
        self.攻击特效[n]:更新(dt+ (self.攻击特效[n].加速 or 0))
      else
        self.攻击特效[n]:反更新(dt+ (self.攻击特效[n].加速 or 0))
      end
      if self.攻击特效[n].py~=nil then
        if self.攻击特效[n].初始xy~=nil then
          self.攻击特效[n]:显示(self.初始xy.x+self.攻击特效[n].py.x,self.初始xy.y+self.攻击特效[n].py.y)
        elseif self.攻击特效[n].固定~=nil then
          self.攻击特效[n]:显示(self.攻击特效[n].xxx+self.攻击特效[n].py.x,self.攻击特效[n].yyy+self.攻击特效[n].py.y)
        else
          self.攻击特效[n]:显示(self.显示xy.x+self.攻击特效[n].py.x,self.显示xy.y+self.攻击特效[n].py.y)
        end
      else
        if self.攻击特效[n].固定~=nil then
        self.攻击特效[n]:显示(self.攻击特效[n].xxx,self.攻击特效[n].yyy)
        else
        self.攻击特效[n]:显示(self.显示xy.x,self.显示xy.y)
        end
      end
      if self.攻击特效[n].倒序==nil then
        if self.攻击特效[n].当前帧==self.攻击特效[n].结束帧 then
        table.remove(self.攻击特效,n)
        end
      else
        if self.攻击特效[n].当前帧==self.攻击特效[n].开始帧 then
         table.remove(self.攻击特效,n)
        end
      end
    end
  end
  for i=1,#self.孟极特效 do
    if self.孟极特效[i]~=nil then
      self.孟极特效[i]:更新(dt)
      self.孟极特效[i]:显示(self.孟极特效[i].xy.x,self.孟极特效[i].xy.y)
      -- if self.孟极特效[1].当前帧==self.孟极特效[1].开始帧 then
      --     remove(self.孟极特效,1)
      -- end
    end
  end
  for i=1,#self.心猿特效 do
    if self.心猿特效[i]~=nil then
      self.心猿特效[i]:更新(dt)
      self.心猿特效[i]:显示(self.心猿特效[i].xy.x,self.心猿特效[i].xy.y)
      -- if self.孟极特效[1].当前帧==self.孟极特效[1].开始帧 then
      --     remove(self.孟极特效,1)
      -- end
    end
  end
  if self.回头是岸~=nil and #self.法术特效==0 then
     self:增加状态("回头是岸")
     self.回头是岸=nil
  end

end

function 战斗单位类:取消变相(dt,x,y)
  self.动画.动画["待战"]:取消高亮()
end

function 战斗单位类:添加攻击特效(名称,加速,py,初始xy,固定,倒序,方向)
  if self.饰品~=nil and self.模型=="龙兔" then
    if 名称=="龙兔起跳" or 名称=="龙兔起跳2"or 名称=="龙兔起跳3"  then
      名称="配饰"..名称
    end
  elseif self.饰品~=nil and self.模型=="水月镜花" then
    if 名称=="水中探月" or 名称=="水中探月2"or 名称=="水中探月3" or 名称=="水中探月4" or 名称=="水中探月5"   then
      名称="配饰"..名称
    end
  end
  local 名称1=名称
  if not self:无需特效(名称) then
    self.攻击特效[#self.攻击特效+1]=tp:载入特效(名称1,self:取txz(名称))
    self.攻击特效[#self.攻击特效].加速=加速
    if py~=nil then
      self.攻击特效[#self.攻击特效].py=py
    end
    if 名称=="水中探月" then
      self.攻击特效[#self.攻击特效]:置方向(1)
    end
    if 方向~=nil then--
      self.攻击特效[#self.攻击特效]:置方向(方向)
    end
    if 名称=="水中探月" or 名称=="水中探月2"or 名称=="水中探月3" or 名称=="水中探月4" or 名称=="水中探月5"   then
      if self.模型=="水月镜花" and self.染色方案~=nil then
         self.攻击特效[#self.攻击特效]:置染色(self.染色方案,self.染色组[1],self.染色组[1],self.染色组[1])
      end
    elseif 名称=="心猿攻击1" then
      if self.模型=="心猿" and self.染色方案~=nil then
         self.攻击特效[#self.攻击特效]:置染色(self.染色方案,self.染色组[1],self.染色组[1],self.染色组[1])
      end
    elseif 名称=="猛击攻击1" then
      if self.模型=="孟极" and self.染色方案~=nil then
         self.攻击特效[#self.攻击特效]:置染色(self.染色方案,self.染色组[1],self.染色组[1],self.染色组[1])
      end
    elseif 名称=="龙兔起跳" or 名称=="龙兔起跳2"or 名称=="龙兔起跳3"  then
      if self.模型=="龙兔" and self.染色方案~=nil then
         self.攻击特效[#self.攻击特效]:置染色(self.染色方案,self.染色组[1],self.染色组[1],self.染色组[1])
      end
    end




    if 倒序~=nil then
      self.攻击特效[#self.攻击特效].当前帧=self.攻击特效[#self.攻击特效].结束帧
      self.攻击特效[#self.攻击特效].倒序=true
    end
    if 初始xy~=nil then
      self.攻击特效[#self.攻击特效].初始xy=true
    end
    if 固定~=nil then
      self.攻击特效[#self.攻击特效].固定=true
      self.攻击特效[#self.攻击特效].xxx=固定.x
      self.攻击特效[#self.攻击特效].yyy=固定.y
    end
  end
end


function 战斗单位类:喊话显示(x,y)
self.喊话:显示(self.显示xy.x,self.显示xy.y-20)
end
function 战斗单位类:血条显示(x,y)
  if self.是否显示==false then  return  end
  if  self.水中探月==true then return  end
  if self.敌我==1 or self.气血显示==true then
    local 最大气血 = tonumber(self.最大气血 or 0) or 0
    local 当前气血 = tonumber(self.气血 or 0) or 0
    local 最大魔法 = tonumber(self.最大魔法 or 0) or 0
    local 当前魔法 = tonumber(self.魔法 or 0) or 0
    if 最大气血 < 1 then 最大气血 = 1 end
    if 最大魔法 < 1 then 最大魔法 = 1 end
    if 当前气血 < 0 then 当前气血 = 0 end
    if 当前气血 > 最大气血 then 当前气血 = 最大气血 end
    if 当前魔法 < 0 then 当前魔法 = 0 end
    if 当前魔法 > 最大魔法 then 当前魔法 = 最大魔法 end
    local 气血宽度 = (当前气血 / 最大气血) * 58
    local 魔法宽度 = (当前魔法 / 最大魔法) * 58
    if self.躲避开关 then
      战斗类.血条背景:显示(floor(self.躲避xy.x+self.躲避参数 + self.附加.x - 40),floor(self.躲避xy.y+self.躲避参数+ self.附加.y -self.高度+5))
      战斗类.血条背景:显示(floor(self.躲避xy.x+self.躲避参数 + self.附加.x - 40),floor(self.躲避xy.y+self.躲避参数+ self.附加.y -self.高度+11))
      战斗类.血条栏:置区域(0,0,气血宽度,4)
      战斗类.血条栏:显示(floor(self.躲避xy.x+self.躲避参数+ self.附加.x -39),floor(self.躲避xy.y+self.躲避参数 + self.附加.y -self.高度 + 6))
      战斗类.魔法栏:置区域(0,0,魔法宽度,4)
      战斗类.魔法栏:显示(floor(self.躲避xy.x+self.躲避参数+ self.附加.x -39),floor(self.躲避xy.y+self.躲避参数 + self.附加.y -self.高度 + 12))
    else
      战斗类.血条背景:显示(floor(self.显示xy.x+self.抖动数据.x + self.附加.x - 40),floor(self.显示xy.y +self.抖动数据.y+ self.附加.y -self.高度+5))
      战斗类.血条背景:显示(floor(self.显示xy.x+self.抖动数据.x + self.附加.x - 40),floor(self.显示xy.y +self.抖动数据.y+ self.附加.y -self.高度+11))
      战斗类.血条栏:置区域(0,0,气血宽度,4)
      战斗类.血条栏:显示(floor(self.显示xy.x +self.抖动数据.x+ self.附加.x -39),floor(self.显示xy.y+self.抖动数据.y + self.附加.y -self.高度 + 6))
      战斗类.魔法栏:置区域(0,0,魔法宽度,4)
      战斗类.魔法栏:显示(floor(self.显示xy.x +self.抖动数据.x+ self.附加.x -39),floor(self.显示xy.y+self.抖动数据.y + self.附加.y -self.高度 + 12))
    end
  end
  if  self.特技内容开关 then
    self:特技文本显示()
  end

end

function 战斗单位类:右键补满血法(x,y)
  if self.是否显示 == false or self.水中探月 == true then
    return false
  end
  if not (self.敌我 == 1 or self.气血显示 == true) then
    return false
  end
  local 基准x, 基准y
  if self.躲避开关 then
    基准x = floor(self.躲避xy.x + self.躲避参数 + self.附加.x - 39)
    基准y = floor(self.躲避xy.y + self.躲避参数 + self.附加.y - self.高度 + 6)
  else
    基准x = floor(self.显示xy.x + self.抖动数据.x + self.附加.x - 39)
    基准y = floor(self.显示xy.y + self.抖动数据.y + self.附加.y - self.高度 + 6)
  end
  local 命中血条 = x >= 基准x and x <= 基准x + 58 and y >= 基准y and y <= 基准y + 4
  local 命中法条 = x >= 基准x and x <= 基准x + 58 and y >= 基准y + 6 and y <= 基准y + 10
  if 命中血条 then
    local 最大气血 = tonumber(self.最大气血 or 0) or 0
    if 最大气血 > 0 then
      self.气血 = 最大气血
    end
    return true
  end
  if 命中法条 then
    local 最大魔法 = tonumber(self.最大魔法 or 0) or 0
    if 最大魔法 > 0 then
      self.魔法 = 最大魔法
    end
    return true
  end
  return false
end


function 战斗单位类:血蓝显示()

  self.血蓝.气血=self.气血
  self.血蓝.魔法=self.魔法
  self.血蓝.最大魔法=self.最大魔法
  self.血蓝.最大气血=self.最大气血

  -- print("名称  ",self.血蓝.名称,self.血蓝.类型,self.血蓝.魔法,self.血蓝.魔法 / self.血蓝.最大魔法)
  return self.血蓝
end


function 战斗单位类:设置掉蓝(数额,类型)
  if 数额==nil then 数额=1 end
  local  掉血=0

  if self.状态特效.锦斓袈裟~=nil and self.法宝参数~=nil then
    掉血=qz(数额*self.法宝参数)
    数额=qz(数额*(1-self.法宝参数))
  end
  if 类型==1  then
    self.魔法=self.魔法-数额
    if self.魔法<=0 then
    self.魔法=0
    end
  else
    self.魔法=self.魔法+数额
    if self.魔法>self.最大魔法 then
    self.魔法=self.最大魔法
    end
  end
  if self.状态特效.锦斓袈裟~=nil and  self.法宝参数~=nil then
    self:设置掉血(掉血,1)
  end

end

function 战斗单位类:设置掉蓝2(数额,类型)
  --if 1==1 then
  --self:设置掉蓝(数额,类型)
  --  return
  --end
  if 数额==nil then 数额=1 end
  local  掉血=0
  if self.状态特效.锦斓袈裟~=nil and self.法宝参数~=nil then
    掉血=qz(数额*self.法宝参数)
    数额=qz(数额*(1-self.法宝参数))
  end
  self.伤害数额=数额
  self.伤害数额=math.floor(self.伤害数额)
  self.伤害总数=string.len(tostring(self.伤害数额))
  self.伤害序列[#self.伤害序列+1]={}
  self.伤害类型=类型
  self.掉血开关=true
  if 类型==1  then
    self.魔法=self.魔法-数额
    if self.魔法<=0 then
    self.魔法=0
    end
  else
    self.魔法=self.魔法+数额
    if self.魔法>self.最大魔法 then
    self.魔法=self.最大魔法
    end
  end
  if 类型==1 then
    类型=5
  else
    类型=6
  end
  for n=1,self.伤害总数 do
  self.伤害序列[#self.伤害序列][n]={}
  self.伤害序列[#self.伤害序列][n].数字=string.sub(self.伤害数额,n,n)
  self.伤害序列[#self.伤害序列][n].高度=0
  self.伤害序列[#self.伤害序列][n].x=self.显示xy.x-self.伤害总数*2-self.伤害总数*1.5
  self.伤害序列[#self.伤害序列][n].y=self.显示xy.y
  self.伤害序列[#self.伤害序列].开关=true
  self.伤害序列[#self.伤害序列].类型=类型
  end
  if self.状态特效.锦斓袈裟~=nil and self.法宝参数~=nil then
    self:设置掉血(掉血,1)
  end


end
function 战斗单位类:同步气血魔法(数额,类型)
  if 类型==1 then
    self.气血=数额
  else
    self.魔法=数额
  end
  if self.气血<0 then
      self.气血=0
  end
  if self.魔法<0 then
      self.魔法=0
  end
  if self.气血>self.最大气血 then
      self.气血=self.最大气血
  end
  if self.魔法>self.最大魔法 then
      self.魔法=self.最大魔法
  end
  if self.气血>0 then
    self:复活()
  end

end
function 战斗单位类:设置气血(数额)
  self.气血=数额
  if self.气血>self.最大气血 then
      self.气血=self.最大气血
  end
end
function 战斗单位类:设置魔法(数额)
  self.魔法=数额
  if self.魔法>self.最大魔法 then
      self.魔法=self.最大魔法
  end
end
function 战斗单位类:设置掉血(数额,类型,死亡,神掌)
  if 数额==0 then
    return
  end
  if 类型~=2 then
    self:解睡()
  end
  if self.状态特效.回光返照~=nil then
      类型=2
      if self.气血<1  then
         self.气血=1
      end
  end
  if self.气血<=0 and 类型~=2 then
    return
  end
  if self.状态特效.银索金铃~=nil and self.法宝参数~=nil then
    local dl = qz(数额*self.法宝参数)
    数额=qz(数额-dl)
    self:设置掉蓝2(dl,1)
  end


	if 数额==nil or 数额<1 then 数额=1 end
	self.伤害数额=数额
	self.伤害数额=math.floor(self.伤害数额)
	self.伤害总数=string.len(tostring(self.伤害数额))
	self.伤害序列[#self.伤害序列+1]={}
	self.伤害类型=类型
	self.掉血开关=true
	if 类型==2  then
    self.气血=self.气血+数额
    if self.气血>self.最大气血 then
    self.气血=self.最大气血
    end
	else
    self.气血=self.气血-数额
    if self.气血<=0 then
    self.动作复原=nil
    self.气血=0
    end
	end
  -- print(类型)
  -- print(self.名称.."最大气血:"..self.最大气血.."掉血："..数额.."剩余："..self.气血)
  if  类型~=2 and self.气血<=0 and 死亡~= 0 and 死亡~= 1 and 死亡~= 2  then--
    if self.类型=="角色" then
      死亡=2
    else
      死亡=1
      if self.复活技能==1 then
        死亡=2
      else
        if 战斗类.回合数>3 and self.吉人天相==1 then
          死亡=2
          self.吉人天相=nil
          self.涅槃=nil
        elseif self.涅槃==1 then
          死亡=2
          self.吉人天相=nil
          self.涅槃=nil
        end
      end
    end
  end





	for n=1,self.伤害总数 do
	self.伤害序列[#self.伤害序列][n]={}
	self.伤害序列[#self.伤害序列][n].数字=string.sub(self.伤害数额,n,n)
	self.伤害序列[#self.伤害序列][n].高度=0
	self.伤害序列[#self.伤害序列][n].x=self.显示xy.x-self.伤害总数*2-self.伤害总数*1.5
	self.伤害序列[#self.伤害序列][n].y=self.显示xy.y
  self.伤害序列[#self.伤害序列].开关=true
  self.伤害序列[#self.伤害序列].类型=类型
    if 神掌~=nil then
      self.伤害序列[#self.伤害序列].倍数=神掌-1
    end
	end




  if 死亡~=nil   then
    死亡=死亡+0
    if 死亡==1 or 死亡==2 then
      self:死亡处理1(死亡)
    end
  end

end
function 战斗单位类:设置掉血2(数额)
  if 数额==nil then 数额=1 end
  self.气血=self.气血+数额
  if self.气血>self.最大气血 then
  self.气血=self.最大气血
  end
end
function 战斗单位类:加血显示()--
	for n=1,#self.伤害序列 do
		for i=1,#self.伤害序列[n] do
			if self.伤害序列[n].开关 and self.伤害序列[n].类型==2 then
			self.伤害序列[n][i].高度=self.伤害序列[n][i].高度+1
				if i==1 then
				self.回复图片[11]:显示(self.伤害序列[n][i].x-20,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
				end
				self.回复图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*10,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
				if self.伤害序列[n][i].高度>=60 then
				self.伤害序列[n].开关=false
				end
			end
		end
	end
	for n=1,#self.伤害序列 do
		if self.伤害序列[n]~=nil then
			if not self.伤害序列[n].开关 then
			table.remove(self.伤害序列,n)
			end
		end
	end
	if #self.伤害序列==0 then
	self.掉血开关=false
	end
end
function 战斗单位类:掉血显示(类型)
	for n=1,#self.伤害序列 do
    if n==1 then
  		for i=1,#self.伤害序列[n] do
  			if self.伤害序列[n].开关 then
          local 类型 = self.伤害序列[n].类型
  				self.伤害序列[n][i].高度=self.伤害序列[n][i].高度+1
  				if i==1 then
  					if 类型==4 then
  					self.伤害图片[12]:显示(self.伤害序列[n][i].x-57,self.伤害序列[n][i].y-53-self.伤害序列[n][i].高度)--狂暴
  					elseif 类型==3 then
  					self.伤害图片[13]:显示(self.伤害序列[n][i].x-57,self.伤害序列[n][i].y-53-self.伤害序列[n][i].高度)--致命
  					end
            if 类型==5  then
              self.掉篮图片[11]:显示(self.伤害序列[n][i].x-22,self.伤害序列[n][i].y-46-self.伤害序列[n][i].高度)
            elseif 类型==6 then

            elseif 类型==2 then
              self.回复图片[11]:显示(self.伤害序列[n][i].x-22,self.伤害序列[n][i].y-46-self.伤害序列[n][i].高度)
            else
              self.伤害图片[11]:显示(self.伤害序列[n][i].x-22,self.伤害序列[n][i].y-46-self.伤害序列[n][i].高度)
            end
  				end
          if 类型==6 or 类型==5 then
            self.掉篮图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*9,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
          elseif 类型==2 then
            self.回复图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*9,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
          else
            self.伤害图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*9,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
          end
          if self.伤害序列[n].倍数~=nil then
              self.倍数[self.伤害序列[n].倍数]:显示(self.伤害序列[n][i].x-20+ #self.伤害序列[n]*9+5,self.伤害序列[n][i].y-30-self.伤害序列[n][i].高度)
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
                if 类型==4 then
                self.伤害图片[12]:显示(self.伤害序列[n][i].x-57,self.伤害序列[n][i].y-53-self.伤害序列[n][i].高度)--狂暴
                elseif 类型==3 then
                self.伤害图片[13]:显示(self.伤害序列[n][i].x-57,self.伤害序列[n][i].y-53-self.伤害序列[n][i].高度)--致命
                end
                if 类型==5  then
                  self.掉篮图片[11]:显示(self.伤害序列[n][i].x-22,self.伤害序列[n][i].y-46-self.伤害序列[n][i].高度)
                elseif 类型==6 then
                elseif 类型==2 then
                  self.回复图片[11]:显示(self.伤害序列[n][i].x-22,self.伤害序列[n][i].y-46-self.伤害序列[n][i].高度)
                else
                  self.伤害图片[11]:显示(self.伤害序列[n][i].x-22,self.伤害序列[n][i].y-46-self.伤害序列[n][i].高度)
                end
              end
              if 类型==6 or 类型==5 then
                self.掉篮图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*10,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
              elseif 类型==2 then
                self.回复图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*10,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
              else
                self.伤害图片[self.伤害序列[n][i].数字+1]:显示(self.伤害序列[n][i].x-20+i*10,self.伤害序列[n][i].y-50-self.伤害序列[n][i].高度)
              end
              if self.伤害序列[n].倍数~=nil then
              self.倍数[self.伤害序列[n].倍数]:显示(self.伤害序列[n][i].x-20+ #self.伤害序列[n]*9+5,self.伤害序列[n][i].y-30-self.伤害序列[n][i].高度)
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

local function 取偏移(模型)
	local pysa,pysy
	if 模型 == "蛤蟆精"  then
		pysa = -20
	end
	return pysa,pysy
end

local function 取攻击帧(模型,zl)
	local 攻击帧,攻击延迟,终结帧 = 2,1.25,nil
	return 攻击帧,攻击延迟,终极帧
end

function 战斗单位类:特技文本显示()
  self.关闭计次=self.关闭计次+1
  for n=1,self.特技总数 do
    if n==self.特技顺序 then
      self.特技序列[n].高度=self.特技序列[n].高度+self.特技间隔
      if(self.特技序列[n].高度>=self.特技次数) then
        self.特技顺序=self.特技顺序+1
      end
    elseif self.特技序列[n].高度>0 then
      self.特技序列[n].高度=self.特技序列[n].高度-1
    end
    self.特技文字:显示(self.特技序列[n].x-20+n*12,self.特技序列[n].y-30-self.特技序列[n].高度,self.特技序列[n].文本)
  end
  if self.关闭计次>=50 then self.特技内容开关=false end
end

return 战斗单位类
