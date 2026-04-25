
--======================================================================--

--======================================================================--
local 回调
if 单机模式 then
  回调 = class()()
else
  回调 = require("script/network/hpclient_class")()
end
封包加密=require("script/network/packet_crypto")
local dataRecord = ""
local deepCopyData
local 表文件工具 = require("script/role_handler/offline_role_tool")

local function 记录战斗接收探针(文本)
  local 文件 = io.open("./codex_love_probe.txt", "a")
  if 文件 ~= nil then
    文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
    文件:close()
  end
end

local function ensurePrimaryTeamInitialized()
  if tp == nil then
    return nil
  end
  tp.队伍 = tp.队伍 or {}
  if tp.队伍[1] == nil and tp._队伍 ~= nil and tp._队伍.创建 ~= nil then
    tp.队伍[1] = tp._队伍.创建()
  end
  return tp.队伍[1]
end

local function ensureWindowTable()
  if tp == nil then
    return nil
  end
  tp.窗口 = tp.窗口 or {}
  return tp.窗口
end

local function ensureShopWindow()
  local 窗口 = ensureWindowTable()
  if 窗口 == nil then
    return nil
  end
  if type(窗口.商店) ~= "table" then
    local ok, 模块 = pcall(require, "script/HMUI/shop")
    if ok and type(模块) == "table" and type(模块.创建) == "function" then
      local okCreate, 实例 = pcall(模块.创建, tp)
      if okCreate then
        窗口.商店 = 实例
      end
    end
  end
  return 窗口.商店
end

local function ensurePawnShopWindow()
  local 窗口 = ensureWindowTable()
  if 窗口 == nil then
    return nil
  end
  if type(窗口.当铺) ~= "table" then
    local ok, 模块 = pcall(require, "script/HMUI/pawn_shop")
    if ok and type(模块) == "table" and type(模块.创建) == "function" then
      local okCreate, 实例 = pcall(模块.创建, tp)
      if okCreate then
        窗口.当铺 = 实例
      end
    end
  end
  return 窗口.当铺
end

local function ensureDialogWindow()
  local 窗口 = ensureWindowTable()
  if 窗口 == nil then
    return nil
  end
  local 对话栏 = 窗口.对话栏
  local 需要重建 = type(对话栏) ~= "table"
    or 对话栏.__单机桩 == true
    or type(对话栏.文本) ~= "function"
  if 需要重建 then
    local ok, 模块 = pcall(require, "script/HMCJ/dialog_bar")
    if ok and type(模块) == "table" and type(模块.创建) == "function" then
      local okCreate, 实例 = pcall(模块.创建, tp)
      if okCreate then
        窗口.对话栏 = 实例
      end
    end
  end
  return 窗口.对话栏
end

local 解析表数据 = 表文件工具.解析表数据

local function 取统一场景编号(地图编号)
  地图编号 = tonumber(地图编号) or 地图编号
  if 地图编号 == 14101 then
    return 1410
  elseif 地图编号 == 1464 then
    return 1208
  elseif 地图编号 == 11931 then
    return 1193
  elseif 地图编号 == 12031 then
    return 1203
  end
  return 地图编号
end

local function normalizeSummon(宝宝)
  if type(宝宝) ~= "table" then
    return {}
  end
  local 结果 = {}
  for k, v in pairs(宝宝) do
    结果[k] = v
  end
  结果.名称 = tostring(结果.名称 or "")
  结果.等级 = tonumber(结果.等级 or 0) or 0
  结果.转生 = tonumber(结果.转生 or 0) or 0
  结果.忠诚度 = tonumber(结果.忠诚度 or 0) or 0
  结果.亲密度 = tonumber(结果.亲密度 or 0) or 0
  结果.气血 = tonumber(结果.气血 or 0) or 0
  结果.最大气血 = tonumber(结果.最大气血 or 0) or 0
  结果.魔法 = tonumber(结果.魔法 or 0) or 0
  结果.最大魔法 = tonumber(结果.最大魔法 or 0) or 0
  结果.伤害 = tonumber(结果.伤害 or 0) or 0
  结果.速度 = tonumber(结果.速度 or 0) or 0
  结果.当前经验 = tonumber(结果.当前经验 or 0) or 0
  结果.最大经验 = tonumber(结果.最大经验 or 0) or 0
  结果.潜力 = tonumber(结果.潜力 or 0) or 0
  结果.根骨 = tonumber(结果.根骨 or 0) or 0
  结果.灵性 = tonumber(结果.灵性 or 0) or 0
  结果.力量 = tonumber(结果.力量 or 0) or 0
  结果.敏捷 = tonumber(结果.敏捷 or 0) or 0
  if type(结果.内丹) ~= "table" then
    结果.内丹 = {}
  end
  return 结果
end

local function normalizeSummonList(列表)
  if type(列表) ~= "table" then
    return {}
  end
  local 结果 = {}
  for i = 1, #列表 do
    结果[i] = normalizeSummon(列表[i])
  end
  return 结果
end

local function logBattleStageError(阶段, 错误)
  if tp ~= nil and tp.窗口 ~= nil and tp.窗口.消息框 ~= nil and tp.窗口.消息框.添加文本 ~= nil then
    tp.窗口.消息框:添加文本("#Y/战斗初始化失败(" .. 阶段 .. ")：" .. tostring(错误), "系统")
  end
end

local function runBattleStageSafely(阶段, 执行函数)
  local 成功, 结果 = pcall(执行函数)
  if 成功 then
    return true, 结果
  end
  logBattleStageError(阶段, 结果)
  if tp ~= nil then
    tp.战斗中 = false
  end
  if 战斗类 ~= nil and 战斗类.清空残留数据 ~= nil then
    战斗类:清空残留数据()
  end
  return false, 结果
end

function 回调:初始化()
  self.连接账号 = ""
  self.连接密码 = ""
  self.连接结果 = false
end

deepCopyData = function(数据, 已拷贝)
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
    副本[deepCopyData(k, 已拷贝)] = deepCopyData(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end

function 回调:数据到达2(序号,内容,时间)
  客户端:数据到达(序号)
end

function 回调:发送数据(序号,内容,数组转换)
  if 内容==nil then
    内容="1"
  end
  -- print(序号,内容)
  if 数组转换~=nil then
    内容=table.tostring(内容)
  end
  -- print(序号,内容)
  self.组合数据=序号..fgf..内容
  --if dataRecord==self.组合数据..时间 then return  end
  self:发送(jm(self.组合数据))
  -- dataRecord=self.组合数据..时间
  -- print(self.组合数据)
end

function 回调:数据到达(内容)
  -- 内容=jm1(内容)
  if 内容==nil or 内容=="" then return  end
  local 数据=解析表数据(内容)
  if 数据==nil or 数据.序号==nil then return end
  数据.序号=数据.序号+0
  if 调试模式 and 数据.序号~=99 then
    -- print(内容)
    --  print(table.loadstring)
  end
   --print(数据.序号)
 -- table.print(数据.内容)
  if 数据.序号<=1000 then
    self:系统处理(数据.序号,数据.内容,内容)
  elseif 数据.序号>1000 and 数据.序号<=1500 then
    self:地图处理(数据.序号,数据.内容)
  elseif 数据.序号>1500 and 数据.序号<=2000 then
    self:对话处理(数据.序号,数据.内容)
  elseif 数据.序号>3500 and 数据.序号<=4000 then
    self:道具处理(数据.序号,数据.内容)
  elseif 数据.序号>4000 and 数据.序号<=4500 then
    self:队伍处理(数据.序号,数据.内容)
  elseif 数据.序号>5500 and 数据.序号<=6000 then
    self:战斗处理(数据.序号,数据.内容)
  elseif 数据.序号>6000 and 数据.序号<=6500 then
    self:挂机处理(数据.序号,数据.内容)
  end
end
function 回调:挂机处理(序号,内容)
  if 序号==6001 then
    tp.日常挂机=内容.日常挂机
    if tp.日常挂机.开启==false then
      self.消息栏焦点 = false
    end
    tp.自动日常脚本.延时=0
  elseif 序号==6002 then
    tp.日常挂机[内容.任务].进度=内容.进度+0
    tp.自动日常脚本.延时=0
  end
end
function 回调:战斗处理(序号,内容)
  记录战斗接收探针("battle处理 收到 序号=" .. tostring(序号))
  if 序号==5501 then--进入战斗

    tp.战斗中=true
    战斗类.队伍id=内容.id
    战斗类.单位总数=内容.总数
    self.地图音乐=nil
    if tp.音乐~=nil then
      tp.音乐:置音量(0)
    end
    -- 战斗音乐=tp.资源:载入(wdf配置.."/Audio/战斗音乐"..内容.音乐..".mp3","音乐",nil)
    -- 战斗音乐:置音量(游戏音量)
    战斗类.背景音乐=内容.音乐+0
    if 游戏音量>0 and tp.音乐开启 and 战斗背景音效表 ~= nil and 战斗背景音效表[内容.音乐+0] ~= nil then
        战斗背景音效表[内容.音乐+0]:停止()
        战斗背景音效表[内容.音乐+0]:播放(true)
        战斗背景音效表[内容.音乐+0]:置音量(游戏音量)
    end
    --
    if tp.场景 ~= nil and tp.场景.抓取物品 ~= nil then
      tp.场景.抓取物品 = nil
      if tp.鼠标 ~= nil and tp.鼠标.置鼠标 ~= nil then
        tp.鼠标.置鼠标("普通")
      end
    end
  elseif 序号==5502 then
    runBattleStageSafely("加载单位", function()
      战斗类:加载单位(内容)
    end)
  elseif 序号==5503 then
    runBattleStageSafely("设置命令回合", function()
      战斗类:设置命令回合(内容)
    end)
  elseif 序号==5503.1 then
    战斗类:更新熟练度(内容)
  elseif 序号==5504 then
    runBattleStageSafely("设置战斗流程", function()
      战斗类:设置战斗流程(内容)
    end)
  elseif 序号==5505 then--结束战斗
    记录战斗接收探针("[audio] 5505 进入结束战斗分支: map=" .. tostring(tp.当前地图)
      .. " bgmFile=" .. tostring(tp.音乐 and tp.音乐.文件 or nil))
    tp.战斗中=false
    战斗类:清空残留数据()
    if 战斗背景音效表[战斗类.背景音乐]~=nil then
      战斗背景音效表[战斗类.背景音乐]:停止()
    end

    触碰延时=时间
    if tp.音乐~=nil then
      tp.音乐:置音量(游戏音量)
    end

    if type(stopBattleBGM) == "function" then
      stopBattleBGM()
    end
    if type(stopCurrentMapBgm) == "function" then
      stopCurrentMapBgm()
    end
    if type(playBGM) == "function" then
      记录战斗接收探针("[audio] 5505 回到地图音乐: map=" .. tostring(tp.当前地图)
        .. " currentFile=" .. tostring(tp.音乐 and tp.音乐.文件 or nil)
        .. " cachedPath=" .. tostring(_bgmPath))
      playBGM(_bgmPath)
    elseif type(restartCurrentMapBgm) == "function" then
      记录战斗接收探针("[audio] 5505 备用重启地图音乐: map=" .. tostring(tp.当前地图)
        .. " currentFile=" .. tostring(tp.音乐 and tp.音乐.文件 or nil)
        .. " cachedPath=" .. tostring(_bgmPath))
      restartCurrentMapBgm()
    elseif tp.场景 ~= nil and type(tp.场景.播放音乐) == "function" then
      记录战斗接收探针("[audio] 5505 走场景播放音乐: map=" .. tostring(tp.当前地图)
        .. " currentFile=" .. tostring(tp.音乐 and tp.音乐.文件 or nil))
      tp.场景:播放音乐()
    end

    tp.鼠标.置鼠标("普通")
  elseif 序号==5505.1 then
    记录战斗接收探针("[battle] 5505.1 到达: 内容=" .. tostring(type(内容) == "table" and 内容.是否逃跑 or 内容))
        if 内容.是否逃跑 == 0 then
         战斗类.战斗指令:设置逃跑()
        end
  elseif 序号==5506 then
    if tp.队伍~=nil and tp.队伍[1]~=nil then
        tp.队伍[1].气血=内容[1].气血
        tp.队伍[1].最大气血=内容[1].最大气血
        tp.队伍[1].魔法=内容[1].魔法
        tp.队伍[1].最大魔法=内容[1].最大魔法
        tp.队伍[1].愤怒=内容[1].愤怒
        if 内容[2]~=nil then
          tp.队伍[1].参战宝宝.气血=内容[2].气血
          tp.队伍[1].参战宝宝.最大气血=内容[2].最大气血
          tp.队伍[1].参战宝宝.魔法=内容[2].魔法
          tp.队伍[1].参战宝宝.最大魔法=内容[2].最大魔法
        end
    end
  elseif 序号==5507 then
    战斗类:取消状态(内容)
  elseif 序号==5508 then
    战斗类:鬼魂复活(内容)
  elseif 序号==5509 then
    tp.道具列表=内容.道具
    战斗类.战斗指令:设置道具()
  elseif 序号==5510 then
    tp.队伍[1].宝宝列表=内容[1]
    战斗类.战斗指令.召唤界面:打开(tp.队伍[1],内容[2])
  elseif 序号==5511 then  --开启自动战斗后进入等待
   -- 战斗类.进程="等待"
  elseif 序号==5512 then
    local 编号=内容.id
    if 战斗类.战斗单位[编号]==nil then return  end
    战斗类.战斗单位[编号].喊话:写入(战斗类.战斗单位[编号],战斗类.战斗单位[编号].动画.动画,内容.文本)
  elseif 序号==5513 then
    for n=1,#内容 do
     战斗类.战斗单位[内容[n].id].数据.自动指令=内容[n].自动
    end
  elseif 序号==5514 then
    for n=1,#内容 do
     战斗类.战斗单位[内容[n].id].数据.自动战斗=内容[n].自动
    end
  elseif 序号==5515 then
    if 内容==nil then
      return
    end
    for n=1,#内容 do
     战斗类:加载单位(内容[n])
    end

 elseif 序号==5516 then
    if 内容==nil then
      return
    end
    for n=1,#内容 do
     战斗类:加载单位(内容[n],"观战")
    end
  elseif 序号==5517 then
    tp.队伍[1].参战宝宝.气血=内容.气血
    tp.队伍[1].参战宝宝.最大气血=内容.最大气血
    tp.队伍[1].参战宝宝.魔法=内容.魔法
    tp.队伍[1].参战宝宝.最大魔法=内容.最大魔法
  elseif 序号==5518 then
    if tp.音效开启 then
      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/防御.mp3","音乐",nil)
      临时音效:播放()
      临时音效:置音量(游戏音效*0.5)
    end
    战斗类.战斗单位[内容.位置]:添加攻击特效("防御",0.5)

  elseif 序号==5519 then
     战斗类:添加明察秋毫(内容)
  elseif 序号==5520 then
     战斗类:添加全场特效(内容)
  elseif 序号==5521 then
     战斗类:添加双管齐下特效(内容)
  elseif 序号==5522 then
    战斗类.人物界面:打开(内容)
  elseif 序号==5523 then
    战斗类.人物抗性:打开(内容)
  elseif 序号==5524 then
    if 内容.名称~=nil then
      战斗类.宝宝界面:打开(内容)
    end

      elseif 序号==5540 then
       战斗类:自动状态检测(内容)


  elseif 序号==5525 then
    -- table.print(内容)
    战斗类:开启星阵特效(内容.星阵)
    战斗类:开启星阵特效1(内容.星阵)
    战斗类:开启星阵特效2(内容.星阵)
    战斗类:开启星阵特效3(内容.星阵)
    战斗类:开启星阵特效4(内容.星阵)
    战斗类:开启星阵特效5(内容.星阵)
  elseif 序号==5526 then
    if tp.音效开启 then
      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/药品.mp3","音乐",nil)
      临时音效:播放()
      临时音效:置音量(游戏音效*0.5)
    end
  end
end

function 回调:队伍处理(序号,内容)
  -- 4001 更改队伍图标
  -- 4002 创建队伍界面
  -- 4003 创建申请界面
  -- 4004 刷新队伍信息
  -- 4005 刷新队伍头像
  -- 4006 添加自身队伍图标
  -- 4007 添加玩家队伍图标
  -- 4008 删除自身队伍图标
  -- 4009 删除玩家队伍图标
  -- 4010 获取申请列表信息
  -- 4011 刷新申请列表
  -- 4012 清除队伍信息
  if 序号==4001 then
    tp.鼠标.置鼠标("组队")
  elseif 序号==4002 then
    tp.队伍数据=内容
    tp.窗口.队伍栏:打开()
    --tp.窗口.底图框:刷新队伍头像(内容)
  elseif 序号==4004 then
    tp.场景.人物.队长路径={}
    tp.场景.人物.队长路径总长=0
    for i,v in ipairs(内容) do --取得队伍位置
      if v.名称==tp.队伍[1].名称 then
          tp.场景.人物.队伍位置=(i-1)*50
          break
      end
    end
    tp.队伍数据=内容
    申请队伍=false
    if tp.窗口.队伍栏 and tp.窗口.队伍栏.可视 then
      tp.窗口.队伍栏:刷新人物()
    end
  elseif 序号==4006 then
    tp.场景.人物.队长开关=true
  elseif 序号==4007 then
    if 内容.逻辑==nil then
      内容.逻辑=false
    end
    if tp.场景.玩家[内容.id]~=nil then
      tp.场景.玩家[内容.id].队长开关=内容.逻辑
    end
  elseif 序号==4008 then
    tp.场景.人物.队长开关=false
  elseif 序号==4010 then
    tp.窗口.队伍申请表:打开(内容)
  elseif 序号==4011 then
    tp.窗口.队伍申请表:刷新(内容)
    申请队伍=true
  elseif 序号==4012 then
    tp.队伍数据={}
    if tp.窗口.队伍栏 and tp.窗口.队伍栏.可视 then
      tp.窗口.队伍栏:打开()
    end
    if tp.窗口.队伍申请表 and tp.窗口.队伍申请表.可视 then
      tp.窗口.队伍申请表:打开()
    end
  elseif 序号==4013 then
    tp.窗口.队伍申请表:刷新(内容)
  elseif 序号==4014 then
    if 内容.逻辑==nil then
      内容.逻辑=false
    end
    if tp.场景.玩家[内容.id] ~= nil then
      tp.场景.玩家[内容.id].战斗开关=内容.逻辑
    end
  elseif 序号==4015 then
    tp.窗口.好友查看:打开(内容,nil,nil,true)
  elseif 序号==4016 then
    tp.窗口.移交队长通知:打开()
  end
end

function 回调:道具处理(序号,内容,原内容)

  if 序号==3501 then--刷新道具栏包裹
    tp.道具列表 = tp.道具列表 or {}
    tp.金钱=内容.银子
    tp.师贡=内容.师贡
    tp.储备=内容.储备
    tp.存银=内容.存银
    内容.银子=nil
    内容.储备=nil
    内容.存银=nil
    for i=1,120 do
    tp.道具列表[i]=内容.道具[i]
    end
    if type(刷新道具) == "function" then
      刷新道具(内容.限制)
    end

  elseif 序号==3502 then--刷新道具栏任务包裹

    for i=121,144 do
    tp.道具列表[i]=内容.道具[i]
    end

    if tp.窗口.道具行囊 and tp.窗口.道具行囊.可视==true then
      tp.窗口.道具行囊:刷新任务道具资源()
    end
  elseif 序号==3503 then --更新装备
    tp.队伍[1].装备=内容
    --table.print(tp.队伍[1].装备)
    tp.窗口.道具行囊:刷新装备()
  elseif 序号==3504 then --佩戴装备
    tp.场景.人物:穿戴装备()
  elseif 序号==3505 then --佩戴装备
    tp.场景.人物:卸下装备()
  elseif 序号==3506 then --打开包裹
    if tp.窗口.道具行囊 and tp.窗口.道具行囊.可视==false then
      tp.窗口.道具行囊:打开()
    else
      tp.窗口.道具行囊:刷新道具资源()
    end
  elseif 序号==3507 then --打开包裹
    tp.窗口.给予:打开(内容.名称,内容.类型)
  elseif 序号==3508 then
    tp.窗口.交易.锁定状态=true
    --tp.窗口.交易.选择:置打勾框(true)
  elseif 序号==3509 then--无用
    --tp.窗口.交易.选择1:置打勾框(true)
  elseif 序号==3510 then
   tp.窗口.交易:设置对方数据(内容)
  elseif 序号==3511 then
    if tp.窗口.交易 and tp.窗口.交易.可视 then
      tp.窗口.交易:打开()
    end
  elseif 序号==3512 then--摆摊钱检测交易宝宝
    tp.队伍[1].宝宝列表=内容
    -- if tp.窗口.交易.可视 then
    --  tp.窗口.交易.bb={}
    -- end
 elseif 序号==3514 then
    tp.窗口.交易:打开(内容.名称,内容.等级)
 elseif 序号==3515 then
    tp.窗口.摊位出售:打开(内容.名称,内容.摊主名称,内容.id,内容.物品,内容.bb,内容.制造)
    摊位名称=内容.名称
 elseif 序号==3516 then --更改自己摊位名称
     摊位名称=内容
 elseif 序号==3517 then
    tp.窗口.摊位出售:刷新(内容.名称,内容.摊主名称,内容.id,内容.物品,内容.bb,内容.制造)
 elseif 序号==3518 then
   摊位名称=nil
   if tp.窗口.摊位出售 and tp.窗口.摊位出售.可视 then tp.窗口.摊位出售:打开() end
elseif 序号==3521 then
   tp.窗口.摊位购买:打开(内容.名称,内容.摊主名称,内容.id,内容.物品,内容.bb,内容.摊主模型)
  elseif 序号==3522 then
    tp.窗口.摊位购买:刷新(内容.名称,内容.摊主名称,内容.id,内容.物品,内容.bb,内容.制造)

 elseif 序号==3519 then
   tp.场景.玩家[内容.id].摊位名称=内容.名称
  elseif 序号==3520 then
   tp.金钱=内容+0

  elseif 序号==3523 then
    local 当铺窗口 = ensurePawnShopWindow()
    if 当铺窗口 and 当铺窗口.可视==false then
        当铺窗口:打开(内容.总数)
        当铺窗口:刷新仓库道具(内容.道具.道具)
    else
      if 当铺窗口 and type(当铺窗口.打开) == "function" then
        当铺窗口:打开()
      end
    end
  elseif 序号==3524 then
   local 当铺窗口 = ensurePawnShopWindow()
   if 当铺窗口 and type(当铺窗口.刷新仓库道具) == "function" then
     当铺窗口:刷新仓库道具(内容.道具.道具,内容.页数)
   end
  elseif 序号==3525 then
    local 当铺窗口 = ensurePawnShopWindow()
    if 当铺窗口 and type(当铺窗口.存入事件) == "function" then
      当铺窗口:存入事件(内容.道具)
    end
  elseif 序号==3526 then
    local 当铺窗口 = ensurePawnShopWindow()
    if 当铺窗口 and type(当铺窗口.取出事件) == "function" then
      当铺窗口:取出事件(内容.道具)
    end

  elseif 序号==3699 then --刷新道具数据
    if tp.场景.抓取物品 ~= nil then
      tp.场景.抓取物品 = nil
      tp.场景.抓取物品ID = nil
      tp.场景.抓取物品注释 = nil
    end
      --if tp.窗口.道具行囊.点击类型=="道具" then
        发送数据(3699)
     -- end

  elseif 序号 == 3700 then
    tp.金钱=内容.银子
    tp.仙玉=内容.仙玉
    tp.窗口.商城:打开()
  elseif 序号 == 3707 then
    tp.道具列表[内容.编号]=内容.道具
    刷新道具()
  elseif 序号 == 3708 then--
    tp.窗口.召唤兽物品栏:刷新指定道具资源(内容.编号)
    刷新道具()
  elseif 序号 == 3709 then--
    tp.法宝列表=内容.道具
    if tp.窗口.灵宝 and tp.窗口.灵宝.可视 then
       tp.窗口.灵宝:刷新法宝列表()
    end
  elseif 序号 == 3710 then--
    tp.法宝=内容.道具
    if tp.窗口.灵宝 and tp.窗口.灵宝.可视 then
       tp.窗口.灵宝:刷新佩戴法宝()
    end
  elseif 序号 == 3711 then--
    tp.窗口.灵宝:打开()
  elseif 序号 == 3712 then--
    tp.队伍[1].法宝抗性=内容.抗性
    if tp.窗口.灵宝 and tp.窗口.灵宝.可视 then
       tp.窗口.灵宝:刷新法宝抗性()
    end



  end
end

-- 3699 刷新所有跟道具有关的界面
function 回调:对话处理(序号,内容)
  if 序号==1501 then
    if love ~= nil and love.graphics ~= nil then
      local ok, love入口 = pcall(require, "script/bootstrap/love_game_entry")
      if ok and type(love入口) == "table" and type(love入口.openPacketDialog) == "function" then
        if love入口.openPacketDialog(内容) then
          return
        end
      end
    end
    local 对话栏窗口 = ensureDialogWindow()
    if 对话栏窗口 and type(对话栏窗口.文本) == "function" then
      对话栏窗口:文本(内容.模型,内容.名称,内容.对话,内容.选项,内容.NPC编号,内容.剧情)
    elseif tp ~= nil and tp.提示 ~= nil and type(tp.提示.写入) == "function" then
      tp.提示:写入("#Y/对话窗口初始化失败，无法显示双倍时间对话。")
    end
  end
end

function 回调:地图处理(序号,内容)

  if 序号==1001 then
    if tp.场景.人物~=nil then
      tp.场景.人物:设置路径(内容)
    end
  elseif  序号==1002 then
    tp.场景.人物:队伍路径(内容)
  elseif  序号==1003 then
    tp.场景:设置假人(内容)
  elseif  序号==1004 then
    if tp.场景.人物~=nil then
      tp.场景.人物:停止移动(1)
    end
    tp.场景.玩家={}
    tp.场景:设置传送(内容)
  elseif  序号==1005 then
   -- table.print(内容[1],内容[3],内容[2])
    local 客户端地图编号 = 取统一场景编号(内容[1])
    tp.场景:传送至(客户端地图编号,内容[2],内容[3],true)
    if 坐标显示 then
      tp.窗口.消息框:添加文本("地图编号:"..客户端地图编号)
    end

    tp.队伍[1].地图数据.编号 = 客户端地图编号
    if  tp.当前地图~=1410 and tp.当前地图~=1003 and tp.当前地图~=1070 and tp.当前地图~=1091 and tp.当前地图~=1092
    and tp.当前地图~=1131 and tp.当前地图~=1135 and tp.当前地图~=1136 and tp.当前地图~=1140 and tp.当前地图~=1142
    and tp.当前地图~=1146 and tp.当前地图~=1174 and tp.当前地图~=1193 and tp.当前地图~=11931 and tp.当前地图~=1201
    and tp.当前地图~=1203 and tp.当前地图~=12031 and tp.当前地图~=1236 and tp.当前地图~=1295 and tp.当前地图~=1299
    and tp.当前地图~=1300 and tp.当前地图~=1349 and tp.当前地图~=1379 and tp.当前地图~=1381 and tp.当前地图~=1395
    and tp.当前地图~=14101 and tp.当前地图~=1461 and tp.当前地图~=1465 and tp.当前地图~=1472
    and tp.当前地图~=1473 and tp.当前地图~=1474 and tp.当前地图~=1477 and tp.当前地图~=1478 and tp.当前地图~=1529
    and tp.当前地图~=1537 and tp.当前地图~=1538 and tp.当前地图~=1635 and tp.当前地图~=1217 and tp.当前地图~=1116
    and tp.当前地图~=1218 then
      tp.飞行=false
      if tp.飞行 ~=nil and tp.队伍[1].飞行驭器~=nil and tp.队伍[1].飞行数据~=nil then
        tp.场景.人物:置模型()
      end
       tp.场景.地图:飞行坐骑(tp.飞行)
    end
  elseif  序号==1006 then  --地图添加玩家
    tp.场景:添加玩家(内容)
  elseif  序号==1007 then--删除玩家
    if 内容.id==nil then
      return
    end
    tp.场景:删除玩家(内容.id)
  elseif  序号==1008 then
    内容.路径.id=内容.路径.数字id+0
    tp.场景:更新行走(内容.路径,内容.路径.id,内容.行为)
  elseif  序号==1009 then
    tp.场景.玩家[内容.id]:穿戴装备(内容.武器)
   elseif  序号==1014 then
    tp.场景.玩家[内容.id]:穿戴锦衣(内容.锦衣)
  elseif  序号==1010 then
    tp.场景.玩家[内容.id]:设置动画(内容.类型)
  elseif  序号==1011 then
    if tp.场景.人物~=nil then
      tp.场景.人物:设置坐标(内容)
    end
  elseif  序号==1012 then
    if tp.场景.玩家[内容.id]==nil then
      return
    end
    tp.场景.玩家[内容.id]:设置坐标(内容)
  elseif  序号==1013 then
    if tp.场景.玩家[内容.id]==nil then
      return
    end
    tp.场景.玩家[内容.id].玩家["静立"]:置染色(内容.染色方案,内容.染色组[1],内容.染色组[2],内容.染色组[3],0)
    tp.场景.玩家[内容.id].玩家["行走"]:置染色(内容.染色方案,内容.染色组[1],内容.染色组[2],内容.染色组[3],0)
  elseif  序号==1015 then
    tp.假人库:添加地图单位(内容)
  elseif  序号==1015.1 then
    tp.假人库:更改地图单位(内容)
  elseif  序号==1016 then  --删除编号
    tp.假人库:删除指定Npc(地图,名称,模型,事件ID,内容.编号,执行事件)
  elseif  序号==1017 then --添加喊话
    tp.喊话:写入(tp.场景.人物,tp.场景.人物.人物,内容)
  elseif  序号==1018 then
    内容.id=内容.id+0
    if tp.场景.玩家[内容.id]==nil then
      return
    end
    tp.场景.玩家[内容.id].喊话:写入(tp.场景.玩家[内容.id],tp.场景.玩家[内容.id].玩家,内容.文本)
  elseif  序号==1019 then
    if tp.场景.玩家[内容.id]==nil then
      return
    end
    tp.场景.玩家[内容.id].坐骑=内容.坐骑
   -- table.print(内容.坐骑)
    if 内容.坐骑==nil then
      tp.场景.玩家[内容.id]:卸下坐骑()
    else
      tp.场景.玩家[内容.id]:坐骑改变()
    end
  elseif  序号==1020 then
    if 内容.当前称谓==nil then
      内容.当前称谓=""
    end
    tp.场景.玩家[内容.id]:更改称谓(内容)
  elseif  序号==1021 then
    if 内容==nil then
      return
    end
    for i=1,#内容 do
      tp.假人库:添加地图单位(内容[i])-- tp.假人库:添加地图单位(内容)
    end
  elseif  序号==1022 then  --地图添加玩家
    if 内容==nil then
      return
    end
    for i=1,#内容 do
      tp.场景:添加玩家(内容[i])-- tp.场景:添加玩家(内容)
    end
  elseif 序号==1023 then
    tp.场景.玩家[内容.id].pk开关 = 内容.开关
  elseif 序号==1024 then
    tp.场景.玩家[内容.id].变身=内容.变身
    tp.场景.玩家[内容.id].还童丹=内容.变异
    tp.场景.玩家[内容.id]:刷新动画()
  elseif 序号==1025 then
    tp.场景.玩家[内容.id].强p开关 = 内容.开关
  elseif 序号==1026 then
    tp.房屋数据 = 内容[1]
    --print(tp.房屋数据)
  elseif  序号==1027 then
      tp.场景.地图:房屋特效(内容[1])
  elseif  序号==1028 then
      tp.如意符 = true
  elseif 序号==1029 then
    if 内容[2] == "庭院" then
      tp.房屋数据.庭院装饰 = 内容[1]
      tp.场景.地图:房屋特效2()
    elseif 内容[2] == "室内" then
      tp.房屋数据.室内装饰 = 内容[1]
      tp.场景.地图:房屋特效2()
    end
  elseif 序号==1030 then
    if 内容[2] == "庭院" then
      tp.房屋数据.庭院装饰 = 内容[1]
      --tp.场景.地图:房屋特效2()
    elseif 内容[2] == "室内" then
      tp.房屋数据.室内装饰 = 内容[1]
      --tp.场景.地图:房屋特效2()
    end
  elseif 序号==1031 then
    tp.窗口.房屋拜访:打开()
  elseif  序号==1032 then
    内容.路径.id=内容.路径.数字id+0
    tp.场景:更新跟随玩家行走(内容.路径,内容.路径.id,内容.路径.行为)
  elseif  序号==1033 then
    --内容.路径.id=内容.路径.数字id+0
    tp.场景:更新行走2(内容.标识,内容.行为,内容.路径)
  elseif  序号==1033.1 then
    tp.场景:更新行走3(内容.单位编号,内容.行为,内容.路径)
  elseif 序号==1034.1 then
    tp.场景:改变飞行(内容.数字id+0,内容.飞行)
------------天涯相随----------------
  elseif  序号==1036 then
    tp.场景:天涯事件(内容.标识,内容.事件,内容.关联id)
  elseif  序号==1037 then
    tp.场景:解除天涯事件(内容.标识,内容.事件)
------------天涯相随----------------
  end
end

function 回调:系统处理(序号,内容,数据)
  if 序号==1 and 内容.用户==nil then
    --print(555)
    self:发送数据(1,版本..fgc..系统参数.账号..fgc..系统参数.密码..fgc..f函数.取硬盘序列号())
  elseif 序号==2 then --选择角色
   -- print("系统处理序号==2")
    --tp.进程 = 6
  elseif 序号==3 then--创建角色
    tp.进程 = 8
  elseif 序号==4 then --选择角色 加载数据
    tp.进程 = 6
    tp.登陆.向上移动=true
    tp.读取:添加角色信息(内容)
  elseif 序号==4.9 then --选择角色 加载数据
    系统参数.选中玩家id=内容.id
  elseif 序号==5 then
    全局界面元素 = 读配置("./config.ini","mhxy","风格")
    全局游戏宽度 = 800
    全局游戏高度 = 600
    if 全局界面元素=="经典红木" then
       全局界面元素="经典红木"
       切换元素()
    end
    if 外部聊天框==true then--+256
      引擎.置宽高(全局游戏宽度+256,全局游戏高度)
    else
      引擎.置宽高(全局游戏宽度,全局游戏高度)
    end
    全局游戏x差=全局游戏宽度-840
    全局游戏y差=全局游戏高度-620

    tp.场景 = require("script/global/main_scene").创建(tp)
    tp.提示误差=0
    --print("重连接1")
    local 主队伍 = ensurePrimaryTeamInitialized()
    if 主队伍 ~= nil then
      主队伍:重置属性(内容)
    end
    tp.宠物=内容.宠物
    withs = 全局游戏宽度
    hegts = 全局游戏高度
    with = 全局游戏宽度/2
    hegt = 全局游戏高度/2
    if tp.音乐 ~= nil then
      if type(tp.音乐.停止) == "function" then
        tp.音乐:停止()
      elseif type(tp.音乐.stop) == "function" then
        tp.音乐:stop()
      end
    end


    local 当日时间 = getTodayTimeStamp()
    local 当前时间 = os.time()
    local 天亮时间 = FormatTime(当日时间,0,6)--自己定义天亮时间
    local 天黑时间 = FormatTime(当日时间,0,19)
    local 夜景地图开关 = false
    if 当前时间>=天亮时间 and 当前时间<=天黑时间 then
        夜景地图开关 = false
    else
        夜景地图开关 = true
    end


    local 地图数据 = type(内容.地图数据) == "table" and 内容.地图数据
      or (主队伍 ~= nil and type(主队伍.地图数据) == "table" and 主队伍.地图数据)
      or {编号 = 1208, x = 34 * 20, y = 11 * 20}
    地图数据.编号 = 取统一场景编号(tonumber(地图数据.编号 or 1208) or 1208)
    地图数据.x = tonumber(地图数据.x or 34 * 20) or (34 * 20)
    地图数据.y = tonumber(地图数据.y or 11 * 20) or (11 * 20)
    tp.场景:转移(地图数据.编号, 地图数据.x, 地图数据.y)
    tp.游戏进程=1
    --全局登陆内容()
    local 地图等级={}
    地图等级[1],地图等级[2]=取场景等级(tp.当前地图)
    if 地图等级[1]~=nil then
      tp.场景.场景最低等级=地图等级[1]
      tp.场景.场景最高等级=地图等级[2]
      tp.窗口.消息框:添加文本("#R/荒郊野外，此乃妖魔出没，杀人放火，寻仇抱怨的地方，行者一路多加小心！（你已进入PK场景）#23","xx")
    else
      tp.场景.场景最低等级=nil
      tp.场景.场景最高等级=nil
    end
    tp.缓冲 = nil
    tp.标题 = nil
    tp.注册 = nil
    tp.分区 = nil
    tp.登陆 = nil
    tp.充值 = nil
    tp.创建 = nil
    tp.读取 = nil
    tp.退出 = nil
    if tp.音乐开启 == false then
      tp.音乐:停止()
    end
    if 比武报名==true then
      窗口标题.分区="比武专区"
    end
    引擎.置标题(全局游戏标题.." $Revision:"..版本 .." - "..窗口标题.分区.." - "..tp.队伍[1].名称.."（ID："..tp.队伍[1].数字id.."）")
        外部聊天框=false
        引擎.置宽高(全局游戏宽度,全局游戏高度)
        tp.窗口.消息框.丰富文本外框:置高度(全局游戏高度-20)
        tp.窗口.消息框.丰富文本外框2:置高度(全局游戏高度/2-20)
        tp.窗口.消息框.丰富文本外框3:置高度(全局游戏高度/2-20)
        -- if tp.窗口.消息框.丰富文本外框.滚动值 > 0 then
        --     tp.窗口.消息框.丰富文本外框:滚动(-tp.窗口.消息框.丰富文本外框.滚动值)
        -- end
        -- if tp.窗口.消息框.丰富文本外框.滚动值 < #tp.窗口.消息框.丰富文本外框.显示表 - floor(h/25) then
        --     tp.窗口.消息框.丰富文本外框:滚动(tp.窗口.消息框.丰富文本外框.滚动值)
        -- end

    发送数据(3699)
    --tp:添加置顶特效("元旦")
    collectgarbage("collect")
  elseif 序号==5.1 then
    local 主队伍 = ensurePrimaryTeamInitialized()
    if 主队伍 == nil then
      return
    end
    主队伍:重置属性(内容)
    tp.宠物=内容.宠物
    tp.场景.人物:置模型()
    --全局登陆内容()-----------
    local 地图等级={}
    地图等级[1],地图等级[2]=取场景等级(tp.当前地图)
    if 地图等级[1]~=nil then
      tp.场景.场景最低等级=地图等级[1]
      tp.场景.场景最高等级=地图等级[2]
      tp.窗口.消息框:添加文本("#R/荒郊野外，此乃妖魔出没，杀人放火，寻仇抱怨的地方，行者一路多加小心！（你已进入PK场景）#23","xx")
    else
      tp.场景.场景最低等级=nil
      tp.场景.场景最高等级=nil
    end
    if tp.音乐开启 == false then
      tp.音乐:停止()
    end
    引擎.置标题(全局游戏标题.." 版本:"..版本 .." - "..窗口标题.分区.." - "..tp.队伍[1].名称.."（数字ID："..tp.队伍[1].数字id.."）")
    发送数据(3699)
    --tp:添加置顶特效("元旦")
    collectgarbage("collect")

  elseif 序号==6 then
   tp.窗口.宠物领养栏:打开()
  elseif 序号==7 then
     tp.提示:写入(内容)
   elseif 序号==8 then --检查宠物领养
    tp.宠物=内容
    if tp.窗口.宠物状态栏 and tp.窗口.宠物状态栏.可视 then
     tp.窗口.宠物状态栏:打开()
     tp.窗口.宠物状态栏:打开()
    end
  elseif 序号==9 then --商店
    tp.金钱=内容.银子
    tp.窗口.商店:打开(内容.商品,内容.名称)
  elseif 序号==10 then  --更新人物界面
    local 主队伍 = ensurePrimaryTeamInitialized()
    if 主队伍 == nil then
      return
    end
    self.临时装备=deepCopyData(主队伍.装备)
    主队伍:重置属性(内容,1)
    if tp.窗口.抗性栏 and tp.窗口.抗性栏.可视 then
     tp.窗口.抗性栏:刷新()
    end
    if tp.窗口.人物状态栏 and tp.窗口.人物状态栏.可视==true then
        tp.窗口.人物状态栏.潜力=内容.潜力
    end

  elseif 序号==11 then
    if tp.音效开启==true then
      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/升级.mp3","音乐",nil)
      临时音效:播放()
      临时音效:置音量(游戏音效)
    end
    tp.场景.人物:加入动画("升级")
  elseif 序号==12 then
    if tp.窗口.人物状态栏.可视 then
     发送数据(7)
    end
  elseif 序号==13 then
    tp.窗口.飞行符:打开()
  elseif 序号==14 then
    tp.金钱=内容.银子
    if tp.窗口.打造 and tp.窗口.打造.可视==false then
      tp.窗口.打造:打开(内容.道具)
    else
      tp.窗口.打造:刷新道具(内容.道具)
    end
    tp.道具列表=内容.道具
  elseif 序号==15 then
    if tp.队伍[1].体力==nil then
      return
    end
    tp.队伍[1].体力=内容.体力
    tp.队伍[1].活力=内容.活力
  elseif 序号==16 then
       --print("我16刷新宝宝列表技能")
    tp.队伍[1].宝宝列表=normalizeSummonList(内容)
  elseif 序号==17 then
    --print("我17刷新宝宝列表技能")
    tp.队伍[1].宝宝列表=normalizeSummonList(内容)
     tp.队伍[1]:刷新宝宝技能()
    tp.窗口.召唤兽属性栏:打开(1)
  elseif 序号==17.1 then
  tp.队伍[1].宝宝列表=normalizeSummonList(内容)
  elseif 序号==17.2 then
    tp.队伍[1].宝宝列表=normalizeSummonList(内容.数据)
    tp.队伍[1]:刷新宝宝技能()
    tp.队伍[1]:刷新宝宝认证技能()
    tp.窗口.召唤兽属性栏:打开(内容.编号)
  elseif 序号==18 then
    for n=1,#tp.队伍[1].宝宝列表 do
      tp.队伍[1].宝宝列表[n].参战信息=nil
      if 内容.认证码 == tp.队伍[1].宝宝列表[n].认证码 then
        tp.队伍[1].宝宝列表[n].参战信息=1
      end
    end
    tp.队伍[1].参战宝宝=normalizeSummon(内容)
    tp.队伍[1]:刷新宝宝技能()
  elseif 序号==19 then
    tp.队伍[1].宝宝列表[内容.序列].名称=内容.名称
  elseif 序号==20 then
    for n=1,#tp.队伍[1].宝宝列表 do
      if 内容.认证码== tp.队伍[1].宝宝列表[n].认证码 then
        tp.队伍[1].宝宝列表[n]=normalizeSummon(内容)
        tp.队伍[1]:刷新宝宝技能()
        if tp.窗口.召唤兽属性栏 and tp.窗口.召唤兽属性栏.可视 then
           if tp.窗口.召唤兽属性栏.选中==n then
              tp.窗口.召唤兽属性栏.潜力=内容.潜力
              tp.窗口.召唤兽属性栏:置形象()
           end
        end
        if tp.窗口.宝宝技能栏 and tp.窗口.宝宝技能栏.可视 then
           if tp.窗口.宝宝技能栏.选中==n then
            tp.窗口.宝宝技能栏:刷新技能(n)
           end
        end
        if tp.窗口.宝宝抗性栏 and tp.窗口.宝宝抗性栏.可视 then
          if tp.窗口.宝宝抗性栏.选中==n then
            tp.窗口.宝宝抗性栏:刷新选中(n)
          end
        end
        if tp.窗口.内丹 and tp.窗口.内丹.可视 then
          if tp.窗口.内丹.选中召唤兽==n then
            tp.窗口.内丹:刷新内丹数据(n)
          end
        end






      end
    end
  elseif 序号==21 then
    tp.窗口.召唤兽属性栏:放生()
  elseif 序号==22 then
    tp.宠物=内容
    tp.窗口.宠物状态栏:打开()
  elseif 序号==23 then
    tp.星符数据=内容.道具
    if tp.窗口.地煞星 and tp.窗口.地煞星.可视 then
      tp.窗口.地煞星:刷新()
    end
    tp.队伍[1].积分组.星芒=内容.星芒
  elseif 序号==24 then
    if tp.窗口.地煞星 and tp.窗口.地煞星.可视 then
      tp.窗口.地煞星.数据=内容
    end
  elseif 序号==25 then
    tp.队伍[1].体力=内容.体力
    if tp.窗口.星符重铸 and tp.窗口.星符重铸.可视 then
      tp.窗口.星符重铸.数据=内容
    else
      tp.窗口.星符重铸:打开(内容)
    end
    if tp.窗口.地煞星 and tp.窗口.地煞星.可视 then
      tp.窗口.地煞星:刷新()
    end
  elseif 序号==27 then  --聊天框文本
    tp.窗口.消息框:添加文本(内容.文本,内容.频道)
  elseif 序号==28 then
    tp.窗口.道具行囊:置形象()
  elseif 序号==31 then  --更新人物界面
    local 主队伍 = ensurePrimaryTeamInitialized()
    if 主队伍 == nil then
      return
    end
    self.临时装备=deepCopyData(主队伍.装备)
    主队伍:重置属性(内容)
    tp.金钱=内容.银子
    tp.储备=内容.储备
    tp.存银=内容.存银
  elseif 序号==33 then
    local 主队伍 = ensurePrimaryTeamInitialized()
    if 主队伍 == nil then
      return
    end
    self.临时装备=deepCopyData(主队伍.装备)
    主队伍:重置属性(内容)
  elseif 序号==35 then
    tp.金钱=内容.银子
    tp.储备=内容.储备
    tp.存银=内容.存银
    tp.队伍[1].当前经验=内容.经验
  elseif 序号==36 then
    if tp.音效开启==true then
      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/药品.mp3","音乐",nil)
      临时音效:播放()
      临时音效:置音量(游戏音效)
    end
    tp.场景.人物:加入动画(内容.动画)
  elseif 序号==37 then
     tp.队伍[1].变身数据=内容.变身数据
     tp.队伍[1].还童丹=内容.变异
    tp.场景.人物:置模型()
    if tp.窗口.道具行囊 and tp.窗口.道具行囊.可视 then
        tp.窗口.道具行囊:刷新动画()
    end
  elseif 序号==38 then
    --table.print(内容)
    tp.窗口.消息框:添加文本(内容.内容,内容.频道,内容.超链)
  elseif 序号==40 then
    if tp.窗口.任务栏 and tp.窗口.任务栏.可视 then
      tp.窗口.任务栏:打开()
    end
    tp.窗口.任务栏:打开(内容)
  elseif 序号==43 then
   tp.窗口.时辰.序列=内容.时辰
  elseif 序号==45 then
    tp.窗口.召唤兽属性栏:放生(1)
 elseif 序号==46 then
   tp.窗口.任务追踪栏:刷新(内容[1],内容[2],内容[3],内容[4],内容[5])
 elseif 序号==47 then
   tp.窗口.任务追踪栏.介绍文本:清空()
   tp.窗口.任务追踪栏.数据记录={}
 elseif 序号==48 then
   tp.队伍[1].自动遇怪=内容.遇怪
 elseif 序号==50 then
   tp.窗口.好友列表:打开(内容)
  elseif 序号==51 then
   tp.窗口.好友列表.查找结果=内容
  elseif 序号==52 then
    if  tp.窗口.好友列表 and tp.窗口.好友列表.可视 then
     发送数据(19)
    end
  elseif 序号==53 then
    if tp.窗口.好友列表 and tp.窗口.好友列表.可视 then
      tp.窗口.好友列表:刷新好友列表(内容)
      tp.窗口.好友列表.数据=内容
    end
  elseif 序号==54 then
    if tp.窗口.好友列表 and tp.窗口.好友列表.可视 then
      for i, v in pairs(内容.数据) do
        tp.窗口.好友列表.数据[内容.类型][内容.序列][i]=内容.数据[i]
        if i~="模型" then
         tp.窗口.好友列表.显示信息[i]=内容.数据[i]
        end
      end
     end
  elseif 序号==55 then
    if tp.窗口.好友消息 and tp.窗口.好友消息.可视 then
      tp.窗口.好友消息.丰富文本:添加文本("#R"..内容.信息)
      tp.窗口.好友消息.丰富文本:添加文本("#W"..内容.内容)
      local 临时内容=读入文件([[data\]]..tp.队伍[1].数字id..[[\]]..内容.id..[[\记录.txt]])
      临时内容=临时内容.."\n".."#R"..内容.信息.."\n".."#W"..内容.内容
      local file =io.open([[data\]]..tp.队伍[1].数字id..[[\]]..内容.id..[[\记录.txt]],"w")
      file:write(临时内容)
      file:close()
    else
      local 临时内容=读入文件([[data\]]..tp.队伍[1].数字id..[[\]]..内容.id..[[\记录.txt]])
      临时内容=临时内容.."\n".."#R"..内容.信息.."\n".."#W"..内容.内容
      local file =io.open([[data\]]..tp.队伍[1].数字id..[[\]]..内容.id..[[\记录.txt]],"w")
      file:write(临时内容)
      file:close()

    end
  elseif 序号==56 then
   消息闪烁=true
   if tp.音效开启 then
      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/消息.wav","音乐",nil)
      临时音效:播放()
      临时音效:置音量(游戏音效*2)
    end
  elseif 序号==57 then
   消息闪烁=false
  elseif 序号==58 then
    --table.print(内容)
    if tp.窗口.好友消息 and tp.窗口.好友消息.可视==true then
      tp.窗口.好友消息:打开()
    end
    tp.窗口.好友消息:打开(内容)
    tp.窗口.好友消息.丰富文本:添加文本("#R"..内容.信息)
    tp.窗口.好友消息.丰富文本:添加文本("#W"..内容.内容)
    if 内容.id+0~=999999 then
      local 临时内容=读入文件([[data\]]..tp.队伍[1].数字id..[[\]]..内容.id..[[\记录.txt]])
      临时内容=临时内容.."\n".."#R"..内容.信息.."\n".."#W"..内容.内容
      local file =io.open([[data\]]..tp.队伍[1].数字id..[[\]]..内容.id..[[\记录.txt]],"w")
      file:write(临时内容)
      file:close()
    end







  elseif 序号==59 then
    local 消息框 = tp and tp.窗口 and tp.窗口.消息框 or nil
    if type(消息框) == "table" and type(消息框.添加文本) == "function" then
      pcall(消息框.添加文本, 消息框, 内容 and 内容.内容, 内容 and 内容.频道)
    end
    local 公告对象 = rawget(_G, "游戏公告")
    if type(公告对象) == "table" and type(公告对象.添加公告) == "function" then
      pcall(公告对象.添加公告, 公告对象, 内容)
    end
  elseif 序号==60 then

    if tp.队伍[1].坐骑列表[内容.编号]~=nil then
     -- tp.队伍[1].坐骑列表[]
      tp.坐骑=deepCopyData(tp.队伍[1].坐骑列表[内容.编号])
      tp.队伍[1].坐骑 = tp.坐骑
      if tp.坐骑=="1" then tp.坐骑=nil end
      if tp.坐骑==nil then
        tp.场景.人物:卸下坐骑()
      else
        tp.场景.人物:坐骑改变(tp.队伍[1].模型,tp.坐骑)
      end
    else
      tp.场景.人物:卸下坐骑()
    end

  elseif 序号==61 then
    tp.队伍[1]=tp._队伍.创建()
    tp.队伍[1].坐骑列表=内容
    tp.坐骑列表=tp.队伍[1].坐骑列表
  elseif 序号==62 then
    if 内容.编号~=nil and tp.队伍[1].坐骑列表[内容.编号]~=nil then
        tp.坐骑=deepCopyData(tp.队伍[1].坐骑列表[内容.编号])
        tp.队伍[1].坐骑 = tp.坐骑
    end


  elseif 序号==63 then
    --table.print(内容)
    tp.窗口.入帮申请:打开(内容)
  elseif 序号 == 66 then --对话输入框系统
    tp.窗口.组合输入框:打开("创建帮派",{"",ARGB(255,255,255,0)})
  elseif 序号==67 then
    --table.print(内容)
    tp.窗口.帮派:打开(内容)
  elseif 序号==69 then
    tp.窗口.帮派:刷新数据(内容)
  elseif 序号==64 then
    tp.窗口.存款:刷新(内容)
  elseif 序号==65 then
    tp.窗口.取款:刷新(内容)

  elseif 序号 == 73 then
    tp.进程 = 7
    窗口标题.分区=tp.注册.服务器数据[tp.注册.默认选区].名称
    系统参数.服务器.ip=tp.注册.服务器数据[tp.注册.默认选区].ip
    系统参数.服务器.端口=tp.注册.服务器数据[tp.注册.默认选区].端口
  elseif 序号 == 79 then--飞行
    tp.飞行=内容.飞行
    if tp.飞行 ~=nil then
      tp.场景.人物:置模型()
    end
    tp.场景.地图:飞行坐骑(tp.飞行)
  elseif 序号==79.1 then
    if tp.飞行 then
      tp.飞行=false
      tp.飞行冷却=os.time()
    end
  elseif 序号 == 79.2 then
    tp.队伍[1].飞行数据=内容.飞行数据
    tp.队伍[1].飞行驭器=内容.飞行驭器
  elseif 序号 == 79.3 then
    tp.队伍[1].飞行数据=内容.飞行数据
    tp.队伍[1].飞行驭器=内容.飞行驭器
    tp.提示:写入(tp.队伍[1].飞行驭器[1].名称)
    tp.窗口.飞行驭器:置模型()
  elseif 序号==80 then
    tp.窗口.地煞星:打开(内容)


  elseif 序号==81 then
    tp.窗口.星芒兑换:打开(内容)
  elseif 序号==82 then
    if tp.窗口.神秘宝箱 and tp.窗口.神秘宝箱.可视 then
      tp.窗口.神秘宝箱:打开()
    end
    tp.窗口.神秘宝箱:打开(内容)
  elseif 序号==82.1 then
    if tp.窗口.仙玉宝箱 and tp.窗口.仙玉宝箱.可视 then
      tp.窗口.仙玉宝箱:打开()
    end
    tp.窗口.仙玉宝箱:打开(内容)
  elseif 序号==82.2 then
    if tp.窗口.凤凰羽宝箱 and tp.窗口.凤凰羽宝箱.可视 then
      tp.窗口.凤凰羽宝箱:打开()
    end
    tp.窗口.凤凰羽宝箱:打开(内容)
  elseif 序号 == 100 then
    tp.窗口.作坊总管:刷新数据(内容)
    if not tp.窗口.作坊总管.可视 then
      tp.窗口.作坊总管:打开()
    end

  elseif 序号==49 then
   tp.窗口.排行榜:打开(内容)
  elseif 序号==49.1 then
   --table.print(内容)
  tp.窗口.天梯:刷新排行(内容)
  elseif 序号==100.43 then
    tp.窗口.天梯:打开(内容)
  elseif 序号==100.46 then
    tp.窗口.天梯.进程=3
  elseif 序号==100.47 then
      tp.窗口.天梯.进程=1
  elseif 序号==100.48 then
    tp.窗口.天梯.是否模式 = 内容.模式




  elseif 序号 == 101 then
    tp.窗口.作坊:刷新数据(内容)
    if tp.窗口.作坊.可视==false then
        tp.窗口.作坊:打开()
    end
  elseif 序号==102 then
    tp.窗口.作坊:清空格子()
  elseif 序号==102.1 then
    tp.窗口.作坊:清空格子2()
  elseif 序号==103 then
    if tp.窗口.炼化通知.可视 then
      tp.窗口.炼化通知:打开()
    end
    tp.窗口.炼化通知:刷新数据(内容)
    if not tp.窗口.炼化通知.可视 then
    tp.窗口.炼化通知:打开()
    end
  elseif 序号==103.1 then
    tp.窗口.炼化通知:刷新新特技(内容)
  elseif 序号==104 then
    tp.窗口.炼化通知:刷新原数据(内容)
  elseif 序号==105 then
    if not tp.窗口.今世来生.可视 then
        tp.窗口.今世来生:刷新今世来生(内容)
        tp.窗口.今世来生:打开()
    end

  elseif 序号==106 then
    tp.队伍[1].坐骑列表=内容
    tp.坐骑列表=tp.队伍[1].坐骑列表
    --table.print(tp.坐骑列表)
    tp.窗口.坐骑:打开()

  elseif 序号==107 then
    tp.窗口.转生:打开("转种族")
  elseif 序号==108 then
    tp.队伍[1].变身数据=内容.变身数据
    --tp.队伍[1].变异=内容.变异
    tp.场景.人物:置模型()

  elseif 序号==110 then
    tp.窗口.仙器炼化:打开(内容.事件)
  elseif 序号==111 then
    tp.窗口.打造界面:打开(内容.事件)
  elseif 序号==112 then
    if tp.窗口.作坊.格子[1].物品~=nil then
      tp.窗口.作坊.格子[1].物品.开光=内容.开光
    end
  elseif 序号==113 then
    if tp.窗口.作坊.可视 then
      tp.窗口.作坊.状态=3
      tp.窗口.作坊:切换状态()
    end
  elseif 序号==114 then
    tp.窗口.仙器炼化:清空格子()
  elseif 序号==114.1 then
    tp.窗口.仙器炼化:清空格子2()




  elseif 序号==115 then
    tp.窗口.打造界面:清空格子()
  elseif 序号==116 then
    tp.窗口.确认购买:打开(内容.购买编号,内容.商品组号,内容.名称,内容.单价+0,内容.数量+0)
  elseif 序号==117 then
      tp.窗口.作坊:刷新格子(内容.事件,内容.数值,内容.属性,内容.次数)
  elseif 序号==117.1 then
      tp.窗口.作坊:刷新格子(内容.事件,内容.数值,内容.属性,内容.次数,内容.附加属性)
  elseif 序号==118 then
    tp.队伍[1].上限限制.卡集限制=内容.空位
  elseif 序号==119 then
    tp.队伍[1].卡册列表=内容
   -- table.print(tp.队伍[1].卡册列表)
   if tp.窗口.七十二变.可视==true then
      tp.窗口.七十二变:加载列表()
   end
  elseif 序号==120 then
    local 商店窗口 = ensureShopWindow()
    if 商店窗口 and 商店窗口.可视==false and type(商店窗口.打开) == "function" then
      商店窗口:打开(内容.事件)
    end
  elseif 序号==121 then--单人任我行
    if tp.窗口.世界大地图.可视 then
      tp.窗口.世界大地图:打开()
    end
    tp.窗口.世界大地图:打开()
  elseif 序号==122 then--坐骑刷新
    for i=1,#tp.队伍[1].坐骑列表 do
      if tp.队伍[1].坐骑列表[i].认证码==内容.认证码 then
        tp.队伍[1].坐骑列表[i]=内容
        if tp.窗口.坐骑.可视 then
            tp.窗口.坐骑:创建动画()
        end
      else
        tp.队伍[1].坐骑列表[i].乘骑=nil
      end
    end
  elseif 序号==123 then--刷新指定坐骑信息
    tp.队伍[1].坐骑列表[内容.编号]=内容.坐骑
    tp.窗口.坐骑:创建动画()
  elseif 序号==124 then--刷新指定坐骑信息
    tp.窗口.变身卡商店:打开()
  elseif 序号==125 then--刷新指定坐骑信息
    tp.窗口.王元宝商店:打开()

  elseif 序号==126 then
    tp:添加置顶特效(内容.特效)
  elseif 序号==127 then
    tp.窗口.一键召唤:打开(内容)
  elseif 序号==128 then
    tp.窗口.兑换商店:打开(内容.事件)
  elseif 序号==129 then
    tp.窗口.兑换商店:刷新积分(内容)
  elseif 序号==130 then
    tp.窗口.输入栏:打开(内容.事件,内容.信息)
    --tp.窗口.提示确认:打开(内容.事件)--数值
  elseif 序号==131 then------水陆
    if tp.水陆数据 ==nil then
    tp.水陆数据={总场次=0,胜利=0,连胜=0,失败=0,积分=0,准备="未准备"}
    end
  elseif 序号==132 then
    tp.水陆数据.准备="未准备"
    tp.水陆数据.总场次=内容.总场次
    tp.水陆数据.胜利=内容.胜利
    tp.水陆数据.连胜=内容.连胜
    tp.水陆数据.失败=内容.失败
    tp.水陆数据.积分=内容.积分
  elseif 序号==133 then
    tp.水陆数据.准备="已准备"
  elseif 序号 == 133.1 then----月卡刷新激活
   tp.窗口.月卡:刷新1(内容)
  elseif 序号==134 then------帮战
    if tp.帮战报名数据 ==nil then
    tp.帮战报名数据={报名="已报名"}
    end
  elseif 序号==140 then
    tp.队伍[1].玉符列表=内容
  elseif 序号==150 then
    tp.窗口.炼妖:刷新包裹道具()
  elseif 序号==151 then
    tp.窗口.作坊:清空合成数据()
  elseif 序号==152 then
    -- if tp.窗口.道具行囊.可视==true then
    --     tp.窗口.道具行囊:打开()
    -- end
   -- tp.窗口.输入栏2:打开(内容.事件,内容.提示)
   --print("我接收到发过来的152啦,开始打开点卡交易界面")
   tp.窗口.点卡交易:打开(内容)
  elseif 序号==153 then
    引擎.置标题(全局游戏标题.." $Revision:"..版本 .." - "..窗口标题.分区.." - "..tp.队伍[1].名称.."（ID："..tp.队伍[1].数字id.."）")
  elseif 序号==154 then
    tp.队伍[1].锁定首发=内容.首发
  elseif 序号==155 then
    tp.窗口.皇宫挑战:打开()
  elseif 序号==156 then
    tp.窗口.作坊:刷新套装属性(内容)
  elseif 序号==157 then
    tp.窗口.查找好友:刷新查询结果(内容)
  elseif 序号==158 then
    tp.窗口.召唤兽仓库:刷新仓库列表(内容)
    if tp.窗口.召唤兽仓库.可视==false then
       tp.窗口.召唤兽仓库:打开()
    end
  elseif 序号==159 then
    if tp.队伍[1].宝宝列表[内容.编号+0]~=nil then
        table.remove(tp.队伍[1].宝宝列表,内容.编号+0)
    end
  elseif 序号==160 then
    tp.队伍[1].宝宝列表[#tp.队伍[1].宝宝列表+1]=内容.召唤兽
  elseif 序号==161 then
    tp.队伍[1].宝宝列表[内容.编号+0]=内容.召唤兽
  elseif 序号==162 then
    if tp.窗口.召唤兽提示栏.可视 then
      tp.窗口.召唤兽提示栏:刷新召唤兽信息(内容)
    else
      tp.窗口.召唤兽提示栏:打开(内容)
    end
  elseif 序号==163 then
    tp.窗口.装备镶嵌:打开()
  elseif 序号==164 then
    tp.窗口.宝石处理:打开()
  elseif 序号==165 then
    tp.窗口.排行榜:刷新显示数据(内容)
    if not tp.窗口.排行榜.可视 then
       tp.窗口.排行榜:打开()
    end
  elseif 序号==166 then
    比武报名=true
    客户端:断开()
    -- 客户端:连接处理("127.0.0.1",8082)
    -- 客户端:发送数据(1,版本..fgc..系统参数.账号..fgc..系统参数.密码..fgc..f函数.取硬盘序列号())
    -- 客户端:发送数据(4,内容.id)

  elseif 序号==167 then
    tp.队伍[1].孩子列表=内容
    tp.窗口.孩子界面:打开()
  elseif 序号==168 then
    tp.队伍[1].孩子列表=内容
  elseif 序号==169 then
    tp.队伍[1].孩子列表[内容.编号+0]=内容.数据
  elseif 序号==170 then
    tp.窗口.孩子界面:刷新孩子动画()
  elseif 序号==171 then
    tp.窗口.宝宝装备打造:打开()
  elseif 序号==172 then
    tp.窗口.宝宝装备重铸:打开()
  elseif 序号==172.1 then
    tp.窗口.修改名称:打开()
  elseif 序号==173 then
    开区测试=内容.测试
  elseif 序号==174 then
    自动寻路目标.类型=内容.类型
    自动寻路目标.编号=内容.地图编号
    自动寻路目标.坐标=内容.坐标
    自动寻路目标.进度=1
    自动寻路目标.开关=true
  elseif 序号==175 then
    tp.队伍[1].签到=内容.签到
  elseif 序号==176 then
    tp.窗口.日历:打开(内容)
  elseif 序号==176.1 then
    tp.窗口.退出游戏:打开(内容)
  elseif 序号==177 then
    tp.窗口.日历:刷新数据(内容.活跃度+0,内容.宝箱)
  elseif 序号==178 then--添加战斗特效
    tp:添加置顶特效("雷劫特效")
    if tp.音效开启 then
      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/雷声.mp3","音乐",nil)
      临时音效:播放()
      临时音效:置音量(游戏音效*0.5)
    end
  elseif 序号==178.1 then--添加战斗特效
    tp:添加置顶特效("孤竹特效")
  elseif 序号==178.2 then
    tp.窗口.烧香界面:打开(内容)
  elseif 序号 == 216 then
    tp.窗口.存款:打开(内容)
  elseif 序号 == 216.1 then
    tp.窗口.累计充值:打开(内容)
   elseif 序号 == 216.2 then
    tp.窗口.快捷日常:打开(内容)
 elseif 序号 == 217 then
    if tp.窗口.存款.可视==true then
      tp.窗口.存款.存款 = 内容.存银
      tp.窗口.存款.银两 = 内容.银子
    end
    tp.队伍[1].银子 = 内容.银子
    tp.队伍[1].存银 = 内容.存银
  elseif 序号 == 218 then
    tp.队伍[1].飞行数据=内容.飞行数据
    tp.队伍[1].飞行驭器=内容.飞行驭器
    tp.窗口.飞行驭器:置模型()
  elseif 序号 == 219 then
    tp.窗口.取款:打开(内容)

  elseif 序号==888 then
    if 内容.重复 then
      tp.提示:写入("#Y/很遗憾,这个昵称已被别人使用！")
    else
      tp.提示:写入("#Y/恭喜你,这个昵称可以使用！")
    end
    tp.窗口.修改名称.可修改=not 内容.重复
  elseif 序号 == 207 then
    tp.窗口.帮派界面:刷新数据(内容.数据)


      elseif 序号==889 then
  tp.招募信息 = 内容 ------------- 加招募

  elseif 序号==990 then--刷新指定坐骑信息



    --tp.窗口.排行:打开(内容[1])


  elseif 序号==991 then--玩法介绍内容
    -- 当前状态=false
    -- 停止连接=false
    系统参数.选中玩家id =内容.切换id
    --当前状态 = true
    -- 客户端:发送数据(1.1,版本..fgc..系统参数.账号..fgc..系统参数.密码..fgc..f函数.取硬盘序列号())
    -- 客户端:发送数据(4.1,系统参数.选中玩家id)--变成==1
    -- tp.提示:写入("#G/重连成功祝您游戏愉快！")
    -- tp.队伍数据={}
    -- if tp.窗口.队伍栏.可视 then
    --   tp.窗口.队伍栏:打开()
    -- end
   -- tp.队伍数据={}
    --tp=nil
    -- yq.场景=nil
    -- yq.场景 = require("script/global/main_controller")()
    -- tp = yq.场景
    --发送数据(115,{原本id=内容.id,切换id=内容.切换id})
    -- tp.窗口.梦幻指引.玩法介绍内容=内容.内容
    -- if tp.窗口.梦幻指引.玩法介绍内容~=nil and tp.窗口.梦幻指引.玩法介绍内容~="" then
    --   tp.窗口.梦幻指引.丰富文本说明:置文本(tp.窗口.梦幻指引.玩法介绍内容)
    --   tp.窗口.梦幻指引.丰富文本说明.滚动值 = tp.窗口.梦幻指引.丰富文本说明.行数量
    --   tp.窗口.梦幻指引.丰富文本说明:滚动(tp.窗口.梦幻指引.丰富文本说明.滚动值)
    --   tp.窗口.梦幻指引.丰富文本说明:滚动(-14)
    -- end
  elseif 序号==999 then
    f函数.信息框(内容,"下线通知")
    引擎.关闭()
  elseif 序号==998 then
    顶号=true
    f函数.信息框(内容,"下线通知")
    引擎.关闭()
-------------充值------------------
  elseif 序号==66.1 then
    --print(内容.累计.."左边是累计信息")
    tp.窗口.充值界面:打开(内容.累计)
  elseif 序号==1520 then
    tp.窗口.点卡交易:打开(内容)
  elseif 序号==1520.1 then
    tp.窗口.点卡交易:刷新(内容)
  elseif 序号==1530 then
    tp.窗口.仙玉兑换:打开(内容)

-------------充值------------------
  end
end

function 回调:更新(dt)

end

function 回调:断开连接(连接)
  if 单机模式 then
    print("单机模式本地服务已关闭")
    return
  end
  print("与服务器连接被断开1")
end

-- function 回调:连接断开(连接)
--   -- if 系统退出 then
--   --   系统退出=false
--   --   tp.进程 = 1
--   --   引擎.置标题(全局游戏标题)
--   -- else
--   --   print(debug.traceback())
--   --   f函数.信息框("服务器连接断开!.....")
--   --   引擎.关闭()
--   -- end
-- end



return 回调
