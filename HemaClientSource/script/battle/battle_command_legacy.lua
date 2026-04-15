
local 战斗命令类 = class()
local 场景类_战斗指令栏 = class()
local tp = nil
local random = 引擎.取随机整数
local keyaz = 引擎.按键按住
local keyax = 引擎.按键按下
local keytq = 引擎.按键弹起
local mouse = 引擎.鼠标弹起
local KEY = KEY
local zts
local 下次点击 = 30

local function 写入命令探针(文本)
  local 文件 = io.open("./codex_runtime_probe.txt", "a")
  if 文件 ~= nil then
    文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
    文件:close()
  end
end

local function 取命令顺序编号(编号列表, 参战单位)
  if type(编号列表) ~= "table" then
    return {}
  end
  local 角色编号 = {}
  local 召唤兽编号 = {}
  local 其他编号 = {}
  for i = 1, #编号列表 do
    local 单位编号 = 编号列表[i]
    local 单位索引 = tonumber(单位编号) or 单位编号
    local 单位 = nil
    if type(参战单位) == "table" then
      单位 = 参战单位[单位索引] or 参战单位[单位编号]
    end
    local 单位类型 = type(单位) == "table" and type(单位.数据) == "table" and 单位.数据.类型 or nil
    if 单位类型 == "角色" then
      角色编号[#角色编号 + 1] = 单位编号
    elseif 单位类型 == "bb" then
      召唤兽编号[#召唤兽编号 + 1] = 单位编号
    else
      其他编号[#其他编号 + 1] = 单位编号
    end
  end
  local 排序结果 = {}
  for i = 1, #角色编号 do
    排序结果[#排序结果 + 1] = 角色编号[i]
  end
  for i = 1, #召唤兽编号 do
    排序结果[#排序结果 + 1] = 召唤兽编号[i]
  end
  for i = 1, #其他编号 do
    排序结果[#排序结果 + 1] = 其他编号[i]
  end
  return 排序结果
end

local function 归一化命令单位编号列表(编号列表)
  if type(编号列表) ~= "table" then
    return {}
  end
  local 结果 = {}
  for i = 1, #编号列表 do
    local 单位编号 = 编号列表[i]
    结果[i] = tonumber(单位编号) or 单位编号
  end
  return 结果
end

function 战斗命令类:初始化(根)
  self.ID = 1
	self.x = 730
	self.y = 185
	self.xx = 0
	self.yy = 0
  self.道具栏 = require("script/game_battle_legacy/battle_item_bar").创建(根)
	self.注释 = "战斗"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
  local 按钮 = 根._按钮
  local 资源 = 根.资源
  local 自适应 = 根._dh自适应1
  	self.人物资源组 = {
  		[1] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"法术"),
  		[2] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"道具"),
  		[3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"防御"),
  		[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"保护"),
  		[5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召唤"),
  		[6] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召还"),
  		[7] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"捕捉"),
  		[8] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"逃跑"),
  		[9] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"自动"),
  	}
    for i=1,9 do
      self.人物资源组[i]:置偏移(3,-3)
    end
  	self.召唤兽资源组 = {
      [1] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"法术"),
      [2] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"道具"),
      [3] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"防御"),
      [4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"保护"),
      [5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"自动"),
  	}
    for i=1,5 do
      self.召唤兽资源组[i]:置偏移(3,-3)
    end
  self.指令 = nil
  self.对象 = nil
  self.队形 = nil
  self.使用 = nil
  self.技能 = nil
  self.特技 = nil
  self.物品 = nil
  self.召唤兽 = nil
  self.物品对象 = nil
  self.窗口时间 = 0
  self.剩余时间 = nil
  self.格子 = nil
  tp = 根
  self.法术界面= require("script/game_battle_legacy/battle_skill_bar").创建(根)
  self.召唤界面=require("script/game_battle_legacy/battle_summon_bar").创建(根)
  self.法术开关=false
  self.特技开关=false
  self.召唤开关=false
  self.人物开关=false
  zts = tp.字体表.描边字体
end
---------------------------------
function 战斗命令类:更新熟练度(内容)
  self.法术界面:更新熟练度(内容)
end
---------------------------------
function 战斗命令类:设置指令(编号)
  if self:检查人物零血出手并跳过() then
    return
  end
  self:关闭其它界面()
  if self.命令类型=="攻击" and 编号==self.单位编号[self.操作对象] then
    return
  end
  self.完成指令[self.操作对象]={类型=self.命令类型,目标=编号,敌我=0,参数=self.命令参数,附加=self.命令附加}
  if self.操作对象>=self.对象上限 then
    战斗类.进程="等待"
    self.命令版面=false
    发送数据(5502,self.完成指令)
    self:重置高亮()
  else
    self.命令参数=""
    self.操作对象=self.操作对象+1
    self:重置高亮()
    self.命令版面=true
  end
  tp.鼠标.置鼠标("普通")
  self.命令类型="攻击"
  self.命令附加=4
end

function 战斗命令类:设置指令1(编号)
  if self:检查人物零血出手并跳过() then
    return
  end
  self:关闭其它界面()
  self.完成指令[self.操作对象]={类型=self.命令类型,目标=编号,敌我=0,参数=self.命令参数,附加=self.命令附加}
  if self.操作对象>=self.对象上限 then
    战斗类.进程="等待"
    self.命令版面=false
    发送数据(5502,self.完成指令)
    self:重置高亮()
  else
    self.操作对象=self.操作对象+1
    self:重置高亮()
    self.命令版面=true
    tp.鼠标.置鼠标("普通")
    self.命令类型="攻击"
    self.命令附加=4
  end
  tp.鼠标.置鼠标("普通")
end
function 战斗命令类:更新自动数据(编号,自动)
  if self.参战单位 ~= nil and self.参战单位[编号] ~= nil then
self.参战单位[编号].数据.自动战斗 = 自动
end
end

function 战斗命令类:取当前操作单位()
  if type(self.单位编号) ~= "table" or self.操作对象 == nil then
    return nil, nil
  end
  local 单位编号 = self.单位编号[self.操作对象]
  if 单位编号 == nil or type(self.参战单位) ~= "table" then
    return nil, 单位编号
  end
  local 索引 = tonumber(单位编号) or 单位编号
  return self.参战单位[索引] or self.参战单位[单位编号], 单位编号
end

function 战斗命令类:检查人物零血出手并跳过()
  local 单位, 单位编号 = self:取当前操作单位()
  if type(单位) ~= "table" or type(单位.数据) ~= "table" or 单位.数据.类型 ~= "角色" then
    return false
  end
  local 当前气血 = tonumber(单位.气血 or (单位.数据 and 单位.数据.气血) or 0) or 0
  if 当前气血 > 0 then
    return false
  end
  self.完成指令[self.操作对象] = {类型 = "防御", 目标 = 1, 敌我 = 0, 参数 = "", 附加 = 1, 零血跳过 = true}
  写入命令探针("战斗命令1 人物零血跳过 idx=" .. tostring(self.操作对象) .. " unit=" .. tostring(单位编号))
  if tp and tp.提示 and tp.提示.写入 then
    tp.提示:写入("#Y/当前人物气血为0，本回合无法出手，已切换下一个单位。")
  end
  self.操作对象 = self.操作对象 + 1
  self:重置高亮()
  if self.操作对象 > self.对象上限 then
    战斗类.进程 = "等待"
    self.命令版面 = false
    发送数据(5502, self.完成指令)
  else
    self:关闭其它界面()
    self.命令版面 = true
    self.命令类型 = "攻击"
    self.命令附加 = 4
    self.命令参数 = ""
    if tp and tp.鼠标 and tp.鼠标.置鼠标 then
      tp.鼠标.置鼠标("普通")
    end
  end
  return true
end

function 战斗命令类:更新类型(编号)
  self.命令版面=true
  self.类型=1
  self.参战单位=战斗类.战斗单位
  self.单位编号=取命令顺序编号(编号,self.参战单位)
  if type(self.单位编号) ~= "table" or #self.单位编号 == 0 then
    self.单位编号=编号
  end
  local 已有人物 = false
  for i = 1, #self.单位编号 do
    local 单位编号 = self.单位编号[i]
    local 单位 = type(self.参战单位) == "table" and (self.参战单位[tonumber(单位编号) or 单位编号] or self.参战单位[单位编号]) or nil
    if type(单位) == "table" and type(单位.数据) == "table" and 单位.数据.类型 == "角色" then
      已有人物 = true
      break
    end
  end
  if not 已有人物 and type(self.参战单位) == "table" then
    local 兜底人物编号 = nil
    for i = 1, #self.参战单位 do
      local 单位 = self.参战单位[i]
      if type(单位) == "table"
        and type(单位.数据) == "table"
        and 单位.数据.类型 == "角色"
        and 单位.敌我 == 1
        and 单位.离场 ~= true then
        兜底人物编号 = i
        break
      end
    end
    if 兜底人物编号 ~= nil then
      table.insert(self.单位编号, 1, 兜底人物编号)
      写入命令探针("战斗命令1 回合兜底插入人物 unit=" .. tostring(兜底人物编号))
    end
  end
  self.单位编号=归一化命令单位编号列表(self.单位编号)
  self.操作对象=1
  local 首个人物操作对象 = nil
  for i = 1, #self.单位编号 do
    local 单位编号 = self.单位编号[i]
    local 单位 = type(self.参战单位) == "table" and (self.参战单位[tonumber(单位编号) or 单位编号] or self.参战单位[单位编号]) or nil
    if type(单位) == "table" and type(单位.数据) == "table" and 单位.数据.类型 == "角色" then
      首个人物操作对象 = i
      local 是主角 = type(tp) == "table"
        and type(tp.队伍) == "table"
        and type(tp.队伍[1]) == "table"
        and tonumber(单位.数据.id or 0) == tonumber(tp.队伍[1].数字id or -1)
      if 是主角 and 战斗类 and 战斗类.自动开关 ~= true and 单位.数据.自动战斗 == true then
        单位.数据.自动战斗 = false
        写入命令探针("战斗命令1 回合起始强制主角手动 unit=" .. tostring(单位编号))
      end
      break
    end
  end
  if 首个人物操作对象 ~= nil then
    self.操作对象 = 首个人物操作对象
  end
  self.完成指令={}
  self.对象上限=#self.单位编号
  self.命令类型="攻击"
  self.命令附加=4
  self.命令参数=""
  self.鼠标更改=true
  self.法术开关=false
  self.道具开关=false
  self.法宝开关=false
  self.召唤开关=false
  self._调试最近操作对象 = nil
  local 顺序描述 = {}
  for i = 1, #self.单位编号 do
    local 单位编号 = self.单位编号[i]
    local 单位 = type(self.参战单位) == "table" and (self.参战单位[tonumber(单位编号) or 单位编号] or self.参战单位[单位编号]) or nil
    local 单位类型 = type(单位) == "table" and type(单位.数据) == "table" and tostring(单位.数据.类型 or "?") or "?"
    local 自动 = type(单位) == "table" and type(单位.数据) == "table" and (单位.数据.自动战斗 and "auto" or "manual") or "unknown"
    顺序描述[#顺序描述 + 1] = tostring(单位编号) .. ":" .. 单位类型 .. ":" .. 自动
  end
  写入命令探针("战斗命令1 更新类型 顺序=" .. table.concat(顺序描述, ","))
 -- print(self.对象上限)
  for n=1,#self.单位编号 do
    self.完成指令[n]={}
  end
end

function 战斗命令类:设置道具参数(编号,对象)
  self.命令类型="道具"
  self.命令附加=对象
  self.命令参数=编号
  self.命令版面=false
  tp.鼠标.置鼠标("道具")
end

function 战斗命令类:设置逃跑(id)
  self.完成指令[self.操作对象]={类型="逃跑",目标=1,敌我=0,参数=self.命令参数,附加=1}
  if self.操作对象>=self.对象上限 then
    战斗类.进程="等待"
    发送数据(5502,self.完成指令)
    self:重置高亮()
  else
    self.操作对象=self.操作对象+1
    self:重置高亮()
  end
end

function 战斗命令类:设置召唤(id)
  self.命令类型="召唤"
  self.完成指令[self.操作对象]={类型=self.命令类型,目标=id,敌我=0,参数=self.命令参数,附加=self.命令附加}
  if self.操作对象>=self.对象上限 then
    战斗类.进程="等待"
    发送数据(5502,self.完成指令)
    self:重置高亮()
  else
    self.操作对象=self.操作对象+1
    self:重置高亮()
  end
  self.召唤开关=false
  self.命令类型="攻击"
  tp.鼠标.置鼠标("普通")
end
function 战斗命令类:设置捕捉(法术)
  self.命令类型="捕捉"
  self.命令附加=4
  self.命令版面=false
  self.法术开关=false
  tp.鼠标.置鼠标("捕捉")
end

function 战斗命令类:设置法术参数(法术,对象)
  if 法术.名称==nil then
    return
  end
  if self.操作对象==2 and 对象~=nil then
      return
  end


  self.命令类型="法术"
  self.命令参数=法术.名称
  local 临时种类=引擎.取大话技能(法术.名称)
  self.命令附加=临时种类[10]
  self.命令版面=false
  self.法术开关=false
  tp.鼠标.置鼠标("道具")
  -- if 法术名称=="妙手空空" then
  --   self.命令附加=4
  -- end
  if self.命令附加==66 then
    --self.法术界面.可视 = false

    self:设置指令(self.单位编号[self.操作对象])
    self.法术界面:打开()

  end
  -- print( self.命令类型,self.命令参数,self.命令附加)
end

function 战斗命令类:设置宠物法术参数(法术)
  if 法术==nil then
    return
  end
  self.命令类型="法术"
  self.命令参数=法术.名称
  local 临时种类=引擎.取大话技能(法术.名称)--引擎.取技能(法术.名称)
  self.命令附加=临时种类[10]
  self.命令版面=false
  self.法术开关=false
  tp.鼠标.置鼠标("道具")
end
function 战斗命令类:关闭其它界面(类型)
  if 类型=="道具" then
    if self.召唤界面.可视 then
    self.召唤界面:打开()
    end
    if self.法术界面.可视 then
    self.法术界面:打开()
    end
  elseif 类型=="法术" then
    if self.道具栏.可视 then
    self.道具栏:打开()
    end
    if self.召唤界面.可视 then
    self.召唤界面:打开()
    end
  elseif 类型=="召唤" then
    if self.道具栏.可视 then
    self.道具栏:打开()
    end
    if self.法术界面.可视 then
    self.法术界面:打开()
    end
  else
    if self.道具栏.可视 then
    self.道具栏:打开()
    end
    if self.召唤界面.可视 then
    self.召唤界面:打开()
    end
    if self.法术界面.可视 then
    self.法术界面:打开()
    end
  end

end
function 战斗命令类:更新(dt,x,y,类型)
  if self.道具栏.可视 then
    self.道具栏:更新(dt,x,y)
  end
  if tp.窗口.好友列表:检查点(x,y) then
    return true
  elseif tp.窗口.好友消息:检查点(x,y) then
    return true
  end

战斗类.操作序号 = self.单位编号[self.操作对象]
  local 当前单位, 当前操作编号 = self:取当前操作单位()
  local 当前单位编号 = 当前操作编号
  if self._调试最近操作对象 ~= self.操作对象 then
    self._调试最近操作对象 = self.操作对象
    local 单位类型 = type(当前单位) == "table" and type(当前单位.数据) == "table" and tostring(当前单位.数据.类型 or "?") or "nil"
    local 自动 = type(当前单位) == "table" and type(当前单位.数据) == "table" and tostring(当前单位.数据.自动战斗 == true) or "nil"
    写入命令探针("战斗命令1 操作对象切换 idx=" .. tostring(self.操作对象)
      .. " unit=" .. tostring(当前单位编号)
      .. " type=" .. 单位类型
      .. " auto=" .. 自动)
  end
  if type(当前单位) == "table" and type(当前单位.数据) == "table" and 当前单位.数据.自动战斗 then
    写入命令探针("战斗命令1 自动跳过 idx=" .. tostring(self.操作对象)
      .. " unit=" .. tostring(当前操作编号)
      .. " type=" .. tostring(当前单位.数据.类型 or "?"))
    self.操作对象 = self.操作对象 + 1
    if self.操作对象 > self.对象上限 then
    战斗类.进程="等待"
    发送数据(5502,self.完成指令)
    self:重置高亮()
    end
  end






  if self.命令版面 then
      local 当前单位类型 = type(当前单位) == "table" and type(当前单位.数据) == "table" and 当前单位.数据.类型 or nil
      local 当前单位自动 = type(当前单位) == "table" and type(当前单位.数据) == "table" and 当前单位.数据.自动战斗 == true
      if 当前单位类型=="角色" and not 当前单位自动 then-------------------人物命令 加招募
      local 操作id=当前操作编号

   -- if self.操作对象==1 then-------------------人物命令
      self.人物资源组[1]:更新1(x,y)
      self.人物资源组[2]:更新1(x,y)
      self.人物资源组[3]:更新1(x,y)
      self.人物资源组[4]:更新1(x,y)
      self.人物资源组[5]:更新1(x,y)
      self.人物资源组[6]:更新1(x,y)
      self.人物资源组[7]:更新1(x,y)
      self.人物资源组[8]:更新1(x,y)
      --self.人物资源组[9]:更新1(x,y)
      if (keyaz(KEY.ALT) and keyax(KEY.S)) then
        if 战斗类.战斗快捷键法术[操作id]~=nil and type(战斗类.战斗快捷键法术[操作id])=="table" then
          战斗类.战斗指令:设置法术参数(战斗类.战斗快捷键法术[操作id])
        else
          tp.提示:写入("#Y/为设置快捷键技能!")
          --self:设置指令1(0)
        end
          --self:关闭其它界面()
      elseif (keyaz(KEY.ALT) and keyax(KEY.A)) then
        self:设置指令1(0)
          --self:关闭其它界面()
      elseif self.人物资源组[1]:事件判断() or (keyaz(KEY.ALT) and keytq(KEY.W)) then
        tp.鼠标.置鼠标("普通")
        self:关闭其它界面("法术")
        self.法术界面:打开(操作id, 当前单位.主动技能,"法术","人物",当前单位.门派,当前单位.技能冷却,当前单位.主动技能2,当前单位.主动技能3,当前单位:血蓝显示())
      elseif self.人物资源组[2]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.E)) then
        self:关闭其它界面("道具")
        发送数据(5504,{操作对象=操作id})--道具
      elseif self.人物资源组[3]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.D)) then
        self.命令类型="防御"
        发送数据(5508,{操作对象=操作id})
        self:设置指令1(0)
        self:关闭其它界面()
      elseif self.人物资源组[4]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.T)) then
        self.命令版面=false
        self.命令类型="保护"
        tp.鼠标.置鼠标("保护")
      elseif self.人物资源组[5]:事件判断() then
        self:关闭其它界面("召唤")
        if self.召唤界面.可视 then
          self.召唤界面:打开(tp.队伍[1])
        else
          发送数据(5505,{操作对象=操作id})
        end
      elseif self.人物资源组[6]:事件判断() then
        self.命令类型="召还"
        self:设置指令1(0)
        --self:关闭其它界面()
      elseif self.人物资源组[8]:事件判断() then
        self:设置逃跑()
      elseif self.人物资源组[7]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.G))  then
        self:设置捕捉(法术)
      end
    else
      if 当前单位类型=="bb" and not 当前单位自动 then -------------------人物命令 加招募
             local 操作id=当前操作编号
        self.召唤兽资源组[1]:更新1(x,y)
        self.召唤兽资源组[2]:更新1(x,y)
        self.召唤兽资源组[3]:更新1(x,y)
        self.召唤兽资源组[4]:更新1(x,y)
        if (keyaz(KEY.ALT) and keyax(KEY.S)) then
          if 战斗类.宠物战斗快捷键法术[操作id]~=nil and type(战斗类.宠物战斗快捷键法术[操作id])=="number" and 当前单位~=nil and 当前单位.主动技能~=nil then
            if 当前单位.主动技能[战斗类.宠物战斗快捷键法术[操作id]]~=nil and 当前单位.主动技能[战斗类.宠物战斗快捷键法术[操作id]].名称~=nil then
              战斗类.战斗指令:设置宠物法术参数(当前单位.主动技能[战斗类.宠物战斗快捷键法术[操作id]])
            else
              tp.提示:写入("#Y/未设置快捷键技能!")
              --self:设置指令1(0)
            end

          else
            tp.提示:写入("#Y/未设置快捷键技能!")
            --self:设置指令1(0)
          end
          --self:关闭其它界面()
        elseif (keyaz(KEY.ALT) and keyax(KEY.A)) then
          self:设置指令1(0)

        elseif self.召唤兽资源组[1]:事件判断() or (keyaz(KEY.ALT) and keytq(KEY.W)) then
          self:关闭其它界面("法术")
          tp.鼠标.置鼠标("普通")
          self.法术界面:打开(操作id,当前单位.主动技能,"法术","宠物",nil,当前单位.技能冷却)

        elseif self.召唤兽资源组[2]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.E)) then
          self:关闭其它界面("道具")
          发送数据(5504,{操作对象=操作id})
        elseif self.召唤兽资源组[3]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.D)) then
          self.命令类型="防御"
          发送数据(5508,{操作对象=操作id})  ------------- 加招募
          self:设置指令1(0)
          self:关闭其它界面()
        elseif self.召唤兽资源组[4]:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.T)) then
          self.命令版面=false
          self.命令类型="保护"
          tp.鼠标.置鼠标("保护")
        end
      end
    end
  end
  if 引擎.鼠标弹起(右键) and not (战斗类 ~= nil and 战斗类._右键已处理 == true) then
    if self.命令类型=="保护" or self.命令类型=="捕捉" or self.命令类型=="法术" or self.命令类型=="道具"  then
      self.命令版面=true
      self.命令类型="攻击"
    end
    tp.鼠标.置鼠标("普通")
  end
  self:选择单位(x,y)

end

function 战斗命令类:重置高亮(x,y)
  local 单位选中=0
  for n=1,#self.参战单位 do
    if self.参战单位[n].高亮显示 then
      self.参战单位[n]:取消高亮()
      self.参战单位[n].高亮显示=nil
    end
  end
  tp.鼠标.置鼠标("普通")
end

function 战斗命令类:取类型选择(敌我,类型,类型2)

  if self.命令类型=="法术" or self.命令类型=="道具"  then
    if 类型2~=nil and 类型2=="bb"  and (self.命令参数=="魔之飞步" or self.命令参数=="急速之魔" or self.命令参数=="魔神飞舞" or self.命令参数=="天外飞魔"  ) then
      return true
    elseif 敌我==2 and  self.命令附加==4 then--只能选敌方
      return true
    elseif 敌我==1 and (self.命令附加==5 or self.命令附加==6 or self.命令附加==3) then--只能选我方
      return true
    elseif self.命令附加==44  then--双方可选
      return true
    elseif self.命令附加==55 and 敌我==1 and 类型=="bb" then--只能选我方召唤兽
      return true
    elseif self.命令附加==77 and 敌我==1 and 类型=="角色" then--只能选我方召唤兽
      return true
    end
  elseif self.命令类型=="保护"  then
    if 敌我==1 then
      return true
    end
  elseif self.命令类型=="攻击"  then
    return true
  elseif self.命令类型=="捕捉"  then
    if 敌我==2 then
      return true
    end
  end
  return false
end
function 战斗命令类:按钮重叠(x,y)
  if self.人物资源组[1]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[2]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[3]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[4]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[5]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[6]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[7]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[8]:是否选中(x,y) then
    return true
  end
  if self.人物资源组[9]:是否选中(x,y) then
    return true
  end
  if self.召唤兽资源组[1]:是否选中(x,y) then
    return true
  end
  if self.召唤兽资源组[2]:是否选中(x,y) then
    return true
  end
  if self.召唤兽资源组[3]:是否选中(x,y) then
    return true
  end
  if self.召唤兽资源组[4]:是否选中(x,y) then
    return true
  end
return false
end
function 战斗命令类:界面重叠(x,y)
  if self.法术开关 and self.法术界面:检查点(x,y) then
    return true
  elseif self.道具开关 and self.道具栏:检查点(x,y) then
    return true
  elseif self.召唤开关 and self.召唤界面:检查点(x,y) then
    return true
  elseif 战斗类.自动开关 and 战斗类.自动栏:检查点(x,y) then
    return true
  elseif 战斗类.人物界面:检查点(x,y) then
    return true
  elseif 战斗类.人物抗性:检查点(x,y) then
    return true
  elseif 战斗类.宝宝界面:检查点(x,y) then
    return true
  elseif 战斗类.宝宝技能:检查点(x,y) then
    return true
  elseif 战斗类.宝宝抗性:检查点(x,y) then
    return true
  elseif tp.窗口.好友列表:检查点(x,y) then
    return true
  elseif tp.窗口.好友消息:检查点(x,y) then
    return true



  elseif self:按钮重叠(x,y) then
    return true
  end
  return false
end
function 战斗命令类:查看人物属性(属性)
  self.人物界面:打开(属性)
end
function 战斗命令类:设置道具()
  self.道具栏:打开()
end
function 战斗命令类:取鼠标所选单位(x,y)
  for n=#self.参战单位,1,-1 do
    if self.参战单位[n]:是否选中(x,y) and self:界面重叠(x,y)==false then
      return n
    end
  end
  return 0
end
function 战斗命令类:选择单位(x,y)
  local 单位选中=self:取鼠标所选单位(x,y)
  --print(单位选中)
  if 单位选中~=0 then
    战斗类.提示=self.参战单位[单位选中].名称
    self.参战单位[单位选中]:置高亮()
    self.参战单位[单位选中].高亮显示=true
    local 允许选择=false
    if self.命令类型=="攻击"  then--and self.参战单位[n].敌我==2 and self:取类型选择(self.参战单位[n].敌我)
      tp.鼠标.置鼠标("攻击")
      允许选择=true
    elseif self.命令类型=="保护" and 单位选中~=self.单位编号[self.操作对象] and self.参战单位[单位选中].敌我==1 then --
      允许选择=true
    elseif self.命令类型=="法术" and self:取类型选择(self.参战单位[单位选中].敌我,self.参战单位[单位选中].类型,self.参战单位[self.单位编号[self.操作对象]].类型) then
      允许选择=true
    elseif self.命令类型=="道具" and self:取类型选择(self.参战单位[单位选中].敌我) then
      允许选择=true
    elseif self.参战单位[单位选中].敌我==2 and self.命令类型=="捕捉"  and 单位选中~=self.操作对象 and self:取类型选择(self.参战单位[单位选中].敌我) then
      允许选择=true
    end
    if 允许选择 and 引擎.鼠标弹起(左键) and 下次点击<=0 then
      self:设置指令(单位选中)
      下次点击=30
    end
  end
  for n=1,#self.参战单位 do
    if n~=单位选中 then
      self.参战单位[n]:取消高亮()
      self.参战单位[n].高亮显示=nil
    end
  end
  if 下次点击>0 then
     下次点击=下次点击-1
  end
  if 单位选中==0 then  战斗类.提示=nil end
  if self.命令类型=="攻击" and 单位选中==0 then
    tp.鼠标.置鼠标("普通")
  end
end

function 战斗命令类:结束()
  tp.鼠标.置鼠标("普通")

if self.法术界面.可视 then
 self.法术界面:打开()
end




end

function 战斗命令类:显示(dt,x,y,类型)
  if self.道具栏.可视 then
    self.道具栏:显示(dt,x,y)
  end
  if self.法术开关 then
  self.法术界面:显示(dt,x,y)
  end
  if self.召唤开关 then
  self.召唤界面:更新(dt,x,y)
  self.召唤界面:显示(dt,x,y)
  end
  if self.命令版面 then
      local 显示单位 = self:取当前操作单位()
      local 显示单位类型 = type(显示单位) == "table" and type(显示单位.数据) == "table" and 显示单位.数据.类型 or nil
      local 显示单位自动 = type(显示单位) == "table" and type(显示单位.数据) == "table" and 显示单位.数据.自动战斗 == true
      if 显示单位类型=="角色" and not 显示单位自动 then ----加招募
  --  if self.操作对象==1 then
      self.人物资源组[1]:显示(self.x-30+全局游戏x差,self.y + 4+全局游戏y差/5*3,nil,3)
      self.人物资源组[2]:显示(self.x-30+全局游戏x差,self.y + 4 + 25+全局游戏y差/5*3,nil,3)
      self.人物资源组[3]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 2+全局游戏y差/5*3,nil,3)
      self.人物资源组[4]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 3+全局游戏y差/5*3,nil,3)
      self.人物资源组[5]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 4+全局游戏y差/5*3,nil,3)
      self.人物资源组[6]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 5+全局游戏y差/5*3,nil,3)
      self.人物资源组[7]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 6+全局游戏y差/5*3,nil,3)
      self.人物资源组[8]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 7+全局游戏y差/5*3,nil,3)
      --self.人物资源组[9]:显示(self.x+全局游戏x差+40,self.y +254+全局游戏y差/5*3,nil,3)
        elseif 显示单位类型=="bb" and not 显示单位自动 then
  --  elseif self.参战单位[self.单位编号[self.操作对象]].数据.类型=="bb" then
      self.召唤兽资源组[1]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 3+全局游戏y差/5*3,nil,3)
      self.召唤兽资源组[2]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 4+全局游戏y差/5*3,nil,3)
      self.召唤兽资源组[3]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 5+全局游戏y差/5*3,nil,3)
      self.召唤兽资源组[4]:显示(self.x-30+全局游戏x差,self.y + 4 + 25 * 6+全局游戏y差/5*3,nil,3)
      --self.召唤兽资源组[5]:显示(self.x+全局游戏x差+40,self.y +254+全局游戏y差/5*3,nil,3)
    end

  end
end

return 战斗命令类
