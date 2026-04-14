-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 今世来生 = class()
local insert = table.insert
local qtx = 引擎.取大话头像
local zts
local tp
function 今世来生:初始化(根)
  self.ID = 22
  self.x = 200
  self.y = 115
  self.xx = 0
  self.yy = 0
  self.注释 = "今世来生"
  self.可视 = false
  self.鼠标 = true
  self.焦点 = false
  self.可移动 = true
  self.窗口时间 = 0
  tp = 根
  zts=tp.字体表.普通字体_
end

function 今世来生:打开()
  if self.可视 then
    self.窗口时间 = 0
    self.可视 = false
    窗口音效(self.可视)
    self.资源组 = nil
    return
  else
    insert(tp.窗口_,self)
    self:加载数据()
    tp.运行时间 = tp.运行时间 + 1
      self.窗口时间 = tp.运行时间
      self.可视 = true
      窗口音效(self.可视)
  end
end

function 今世来生:加载数据()
  local 资源 = tp.资源
  local 按钮 = tp._按钮
  local 自适应 = tp._dh自适应1
  self.资源组={
  [1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000303),--底图
  [2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
  [3] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000304),--底图
  [4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 确 定"),
  [5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 取 消"),
  [6] = 按钮(自适应.创建(13,4,53,16,1,3),0,0,3,true,true,"重选修正"),
  }
  self.资源组[4]:置偏移(0,-3)
  self.资源组[5]:置偏移(0,-3)
  self.资源组[6]:置偏移(-8,-1)
  self.资源组[2]:绑定窗口_(22)
  for i=4,6 do
  self.资源组[i]:绑定窗口_(22)
  end
end

function 今世来生:刷新今世来生(数据)
  local tx = qtx(tp.队伍[1].模型)
  self.今世头像=tp.资源:载入(tx[5],"网易WDF动画",tx[2])
  self.来生头像=tp.资源:载入(tx[5],"网易WDF动画",tx[2])
  self.今世={}
  self.来生={}
  for k,v in pairs(数据) do
    self.来生[k]=数据[k]
    self.今世[k]=数据[k]
  end
  local zz = tp.队伍[1].种族
  local xb = tp.队伍[1].性别
  local zs = tp.队伍[1].转生+1
  self.来生=self:计算来世修正(zz,xb,zs)
  self.组合名称3 = ""
  self.组合名称4 = ""
  self.组合名称1 = ""
  self.组合名称2 = ""
  local z = 0
  local zs = 0
  for k,v in pairs(self.来生) do
    if v~=0 and k~="HP成长"and k~="MP成长"and k~="SP成长"then
      z=z+1
      if z>=2 then
        self.组合名称3=self.组合名称3..k.."+"..v.."%\n"
        z=0
      else
        self.组合名称3=self.组合名称3..k.."+"..v.."%    "
      end
    elseif v~=0 and (k~="HP成长"or k~="MP成长"or k~="SP成长")then
      zs=zs+1
      if zs>=2 then
        self.组合名称4=self.组合名称4..k.."+"..v.."%\n"
        zs=0
      else
        self.组合名称4=self.组合名称4..k.."+"..v.."%    "
      end
    end
  end
  for k,v in pairs(self.今世) do
    if v~=0 and k~="HP成长"and k~="MP成长"and k~="SP成长"then
      z=z+1
      if z>=2 then
        self.组合名称1=self.组合名称1..k.."+"..v.."%\n"
        z=0
      else
        self.组合名称1=self.组合名称1..k.."+"..v.."%    "
      end
    elseif v~=0 and (k~="HP成长"or k~="MP成长"or k~="SP成长")then
      zs=zs+1
      if zs>=2 then
        self.组合名称2=self.组合名称2..k.."+"..v.."%\n"
        zs=0
      else
        self.组合名称2=self.组合名称2..k.."+"..v.."%    "
      end
    end
  end
end
function 今世来生:计算来世修正(种族,性别,转生)
  local 临时修正 = self.来生
  --table.print(临时修正)

  if 种族=="人" then
    if 性别=="男" then
      if 转生==1 then
        临时修正.抗混乱=临时修正.抗混乱+10.25
        临时修正.抗封印=临时修正.抗封印+10.25
        临时修正.抗昏睡=临时修正.抗昏睡+10.25
      elseif 转生==2 then
        临时修正.抗混乱=临时修正.抗混乱+15.37
        临时修正.抗封印=临时修正.抗封印+15.37
        临时修正.抗昏睡=临时修正.抗昏睡+15.37
      elseif 转生==3 then
        临时修正.抗混乱=临时修正.抗混乱+20.5
        临时修正.抗封印=临时修正.抗封印+20.5
        临时修正.抗昏睡=临时修正.抗昏睡+20.5
      end
    else
      if 转生==1 then
        临时修正.抗中毒=临时修正.抗中毒+13.83
        临时修正.抗中毒伤害=临时修正.抗中毒伤害+820
        临时修正.抗封印=临时修正.抗封印+10.25
        临时修正.抗昏睡=临时修正.抗昏睡+10.25
      elseif 转生==2 then
        临时修正.抗中毒=临时修正.抗中毒+20.83
        临时修正.抗中毒伤害=临时修正.抗中毒伤害+1230
        临时修正.抗封印=临时修正.抗封印+15.37
        临时修正.抗昏睡=临时修正.抗昏睡+15.37
      elseif 转生==3 then
        临时修正.抗中毒=临时修正.抗中毒+27.67
        临时修正.抗中毒伤害=临时修正.抗中毒伤害+1640
        临时修正.抗封印=临时修正.抗封印+20.5
        临时修正.抗昏睡=临时修正.抗昏睡+20.5
      end
    end
  elseif 种族=="魔" then
    if 性别=="男" then
      if 转生==1 then
        临时修正.HP成长=临时修正.HP成长+0.082
        临时修正.MP成长=临时修正.MP成长+0.082
        临时修正.SP成长=临时修正.SP成长+0.061
      elseif 转生==2 then
        临时修正.HP成长=临时修正.HP成长+0.123
        临时修正.MP成长=临时修正.MP成长+0.123
        临时修正.SP成长=临时修正.SP成长+0.092
      elseif 转生==3 then
        临时修正.HP成长=临时修正.HP成长+0.164
        临时修正.MP成长=临时修正.MP成长+0.164
        临时修正.SP成长=临时修正.SP成长+0.123
      end
    else--SP成长=0,HP成长=0,MP成长=0,物理吸收=0,抗震慑=0,
      if 转生==1 then
        临时修正.HP成长=临时修正.HP成长+0.082
        临时修正.MP成长=临时修正.MP成长+0.082
        临时修正.物理吸收=临时修正.物理吸收+15.37
        临时修正.抗震慑=临时修正.抗震慑+9.21
      elseif 转生==2 then
        临时修正.HP成长=临时修正.HP成长+0.123
        临时修正.MP成长=临时修正.MP成长+0.123
        临时修正.物理吸收=临时修正.物理吸收+23.05
        临时修正.抗震慑=临时修正.抗震慑+13.82
      elseif 转生==3 then
        临时修正.HP成长=临时修正.HP成长+0.164
        临时修正.MP成长=临时修正.MP成长+0.164
        临时修正.物理吸收=临时修正.物理吸收+30.74
        临时修正.抗震慑=临时修正.抗震慑+18.42
      end
    end
  elseif 种族=="仙" then
    if 性别=="男" then
      if 转生==1 then
        临时修正.抗水=临时修正.抗水+13.83
        临时修正.抗雷=临时修正.抗雷+13.83
        临时修正.抗风=临时修正.抗风+13.83
      elseif 转生==2 then
        临时修正.抗水=临时修正.抗水+20.75
        临时修正.抗雷=临时修正.抗雷+20.75
        临时修正.抗风=临时修正.抗风+20.75
      elseif 转生==3 then
        临时修正.抗水=临时修正.抗水+27.67
        临时修正.抗雷=临时修正.抗雷+27.67
        临时修正.抗风=临时修正.抗风+27.67
      end
    else-- 抗风=0,抗火=0,抗水=0,抗雷=0,
      if 转生==1 then
        临时修正.抗水=临时修正.抗水+13.83
        临时修正.抗雷=临时修正.抗雷+13.83
        临时修正.抗火=临时修正.抗火+13.83
      elseif 转生==2 then
        临时修正.抗水=临时修正.抗水+20.75
        临时修正.抗雷=临时修正.抗雷+20.75
        临时修正.抗火=临时修正.抗火+20.75
      elseif 转生==3 then
        临时修正.抗水=临时修正.抗水+27.67
        临时修正.抗雷=临时修正.抗雷+27.67
        临时修正.抗火=临时修正.抗火+27.67
      end
    end
  elseif 种族=="鬼" then
    if 性别=="男" then
      if 转生==1 then
        临时修正.抗鬼火=临时修正.抗鬼火+13.84
        临时修正.抗遗忘=临时修正.抗遗忘+10.25
        临时修正.抗三尸虫=临时修正.抗三尸虫+2050
      elseif 转生==2 then
        临时修正.抗鬼火=临时修正.抗鬼火+20.76
        临时修正.抗遗忘=临时修正.抗遗忘+15.38
        临时修正.抗三尸虫=临时修正.抗三尸虫+3075
      elseif 转生==3 then
        临时修正.抗鬼火=临时修正.抗鬼火+27.68
        临时修正.抗遗忘=临时修正.抗遗忘+20.5
        临时修正.抗三尸虫=临时修正.抗三尸虫+4100
      end
    else-- 反震率=0,反震程度=0,抗三尸虫=0,抗鬼火=0,抗遗忘=0,
      if 转生==1 then
        临时修正.抗鬼火=临时修正.抗鬼火+13.84
        临时修正.抗遗忘=临时修正.抗遗忘+10.25
        临时修正.反震率=临时修正.反震率+5.13
        临时修正.反震程度=临时修正.反震程度+10.25
      elseif 转生==2 then
        临时修正.抗鬼火=临时修正.抗鬼火+20.76
        临时修正.抗遗忘=临时修正.抗遗忘+15.38
        临时修正.反震率=临时修正.反震率+7.69
        临时修正.反震程度=临时修正.反震程度+15.38
      elseif 转生==3 then
        临时修正.抗鬼火=临时修正.抗鬼火+27.68
        临时修正.抗遗忘=临时修正.抗遗忘+20.5
        临时修正.反震率=临时修正.反震率+10.25
        临时修正.反震程度=临时修正.反震程度+20.5
      end
    end
  elseif 种族=="龙" then
    if 性别=="男" then
      if 转生==1 then
        临时修正.HP成长=临时修正.HP成长+8.2
        临时修正.物理闪避=临时修正.物理闪避+5.2
        临时修正.伤害抵抗=临时修正.伤害抵抗+2.7
      elseif 转生==2 then
        临时修正.HP成长=临时修正.HP成长+12.3
        临时修正.物理闪避=临时修正.物理闪避+7.8
        临时修正.伤害抵抗=临时修正.伤害抵抗+4.1
      elseif 转生==3 then
        临时修正.HP成长=临时修正.HP成长+16.4
        临时修正.物理闪避=临时修正.物理闪避+10.4
        临时修正.伤害抵抗=临时修正.伤害抵抗+5.4
      end
    else-- 反震率=0,反震程度=0,抗三尸虫=0,抗鬼火=0,抗遗忘=0,
      if 转生==1 then
        临时修正.HP成长=临时修正.HP成长+8.2
        临时修正.物理闪避=临时修正.物理闪避+5.2
        临时修正.法术闪避=临时修正.法术闪避+1.2
      elseif 转生==2 then
        临时修正.HP成长=临时修正.HP成长+12.3
        临时修正.物理闪避=临时修正.物理闪避+7.8
        临时修正.法术闪避=临时修正.法术闪避+1.8

      elseif 转生==3 then
        临时修正.HP成长=临时修正.HP成长+16.4
        临时修正.物理闪避=临时修正.物理闪避+10.4
        临时修正.法术闪避=临时修正.法术闪避+2.4
      end
    end
  end
  return 临时修正
end
function 今世来生:确保默认数据()
  if self.今世头像 == nil or self.来生头像 == nil then
    local 模型 = type(tp.队伍) == "table" and tp.队伍[1] and tp.队伍[1].模型 or "逍遥生"
    local tx = qtx(模型)
    if type(tx) == "table" and tx[5] ~= nil and tx[2] ~= nil then
      self.今世头像 = tp.资源:载入(tx[5],"网易WDF动画",tx[2])
      self.来生头像 = tp.资源:载入(tx[5],"网易WDF动画",tx[2])
    end
  end
  self.今世 = self.今世 or {}
  self.来生 = self.来生 or {}
  self.组合名称1 = self.组合名称1 or ""
  self.组合名称2 = self.组合名称2 or ""
  self.组合名称3 = self.组合名称3 or ""
  self.组合名称4 = self.组合名称4 or ""
end
function 今世来生:显示(dt,x,y)
  self:确保默认数据()
  self.焦点 = false
  self.资源组[1]:显示(self.x,self.y)
  self.资源组[2]:更新(x,y)
  self.资源组[2]:显示(self.x+418,self.y+8)
  self.今世头像:显示(self.x+25,self.y+64)
  self.来生头像:显示(self.x+234,self.y+64)
  self.资源组[3]:显示(self.x+23,self.y+61)--23-61 232-61
  self.资源组[3]:显示(self.x+232,self.y+61)
  zts:显示(self.x+131,self.y+64,tp.队伍[1].名称)
  zts:显示(self.x+131,self.y+85,tp.队伍[1].种族)
  zts:显示(self.x+131,self.y+106,tp.队伍[1].根骨)
  zts:显示(self.x+131,self.y+127,tp.队伍[1].灵性)
  zts:显示(self.x+131,self.y+148,tp.队伍[1].力量)
  zts:显示(self.x+131,self.y+169,tp.队伍[1].敏捷)--131 -64--85 -106+21
  zts:显示(self.x+339,self.y+64,"未知")
  zts:显示(self.x+339,self.y+85,"未知")
  zts:显示(self.x+339,self.y+106,"未知")
  zts:显示(self.x+339,self.y+127,"未知")
  zts:显示(self.x+339,self.y+148,"未知")
  zts:显示(self.x+339,self.y+169,"未知")
  zts:显示(self.x+30,self.y+215,self.组合名称1)
  zts:显示(self.x+30,self.y+280,self.组合名称2)
  zts:显示(self.x+242,self.y+215,self.组合名称3)
  zts:显示(self.x+242,self.y+280,self.组合名称4)
  self.资源组[4]:更新(x,y)
  self.资源组[5]:更新(x,y)
  self.资源组[6]:更新(x,y)
  self.资源组[4]:显示(self.x+118,self.y+321,nil,3)
  self.资源组[5]:显示(self.x+261,self.y+321,nil,3)
  self.资源组[6]:显示(self.x+20,self.y+324,nil,4)
  if self.资源组[4]:事件判断() then
      tp.窗口.转生:打开("转生")
      return
    -- if tp.窗口.转生.可视 then
    --    tp.窗口.转生:打开()
    -- end

  elseif self.资源组[5]:事件判断() then
    self:打开()
  elseif self.资源组[6]:事件判断() then
      tp.窗口.转生:打开("转种族","免费")
      return
  elseif self.资源组[2]:事件判断() then
    self:打开()
  end
end

function 今世来生:检查点(x,y)
  if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
    return true
  end
end

function 今世来生:初始移动(x,y)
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

function 今世来生:开始移动(x,y)
  if self.鼠标 then
    self.x = x - self.xx
    self.y = y - self.yy
  end
end


return 今世来生
