return function(本地对话服务, 共享)
  local 生成商店选项 = 共享.生成商店选项
  local 取包裹回包 = 共享.取包裹回包
  local 取本地系统服务 = 共享.取本地系统服务
  local 统计指定名称道具数量 = 共享.统计指定名称道具数量
  local 扣减指定名称道具 = 共享.扣减指定名称道具
  local 更新单机任务阶段 = 共享.更新单机任务阶段
  local 发放新手奖励 = 共享.发放新手奖励
  local 取四阶仙器礼盒名称 = 共享.取四阶仙器礼盒名称

  function 本地对话服务:处理物品入口(当前账号, 角色, 事件, 上下文)
    if 事件 == "兑换高级藏宝图（需要3本见闻录）" then
      if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
        self.状态:清理对话上下文()
        return {}
      elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "见闻录") < 3 then
        self.状态:清理对话上下文()
        return {
          {序号 = 7, 内容 = "#Y/需要3本见闻录才可以"}
        }
      end
      local 成功, _, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {
        名称 = "高级藏宝图",
        总类 = 1,
        分类 = 2,
        子类 = 0,
        可叠加 = true,
        数量 = 1
      })
      if not 成功 then
        self.状态:清理对话上下文()
        return {
          {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法兑换高级藏宝图。")}
        }
      end
      扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "见闻录", 3)
      self.存档:保存角色(当前账号, 角色)
      self.状态:清理对话上下文()
      local 回包 = {
        {序号 = 7, 内容 = "#Y/恭喜你！你获得了高级藏宝图"},
        {序号 = 10, 内容 = 角色}
      }
      local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
      for i = 1, #包裹回包 do
        回包[#回包 + 1] = 包裹回包[i]
      end
      return 回包
    elseif 事件 == "兑换超级藏宝图（需要5本指南录）" then
      if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
        self.状态:清理对话上下文()
        return {}
      elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "指南录") < 5 then
        self.状态:清理对话上下文()
        return {
          {序号 = 7, 内容 = "#Y/需要5本指南录才可以"}
        }
      end
      local 成功, _, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {
        名称 = "超级藏宝图",
        总类 = 1,
        分类 = 2,
        子类 = 0,
        可叠加 = true,
        数量 = 1
      })
      if not 成功 then
        self.状态:清理对话上下文()
        return {
          {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法兑换超级藏宝图。")}
        }
      end
      扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "指南录", 5)
      self.存档:保存角色(当前账号, 角色)
      self.状态:清理对话上下文()
      local 回包 = {
        {序号 = 7, 内容 = "#Y/恭喜你！你获得了超级藏宝图"},
        {序号 = 10, 内容 = 角色}
      }
      local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
      for i = 1, #包裹回包 do
        回包[#回包 + 1] = 包裹回包[i]
      end
      return 回包
    elseif 事件 == "打开当铺仓库" then
      if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
        self.状态:清理对话上下文()
        return {}
      end
      self.状态:清理对话上下文()
      local 道具服务 = self.道具服务 or require("script/singleplayer/item_service")(self.状态, self.存档)
      return 道具服务:处理打开仓库页({页数 = 1})
    elseif 事件 == "杜老板好久不见！" then
      local 获得奖励 = false
      if type(角色) == "table" and type(当前账号) == "string" and 当前账号 ~= "" then
        更新单机任务阶段(角色, 9)
        获得奖励 = 发放新手奖励(self.存档, 当前账号, 角色)
        self.存档:保存角色(当前账号, 角色)
      end
      self.状态:清理对话上下文()
      local 回包 = {
        {序号 = 7, 内容 = 获得奖励 and "#Y/渔村基础引导已经打通，你获得了一份新手补给。" or "#Y/渔村基础引导已经打通。"}
      }
      if 角色 ~= nil and 获得奖励 then
        回包[#回包 + 1] = {序号 = 10, 内容 = 角色}
        local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
        for i = 1, #包裹回包 do
          回包[#回包 + 1] = 包裹回包[i]
        end
      end
      if 角色 ~= nil then
        local 任务回包 = 共享.生成任务刷新回包(角色)
        for i = 1, #任务回包 do
          回包[#回包 + 1] = 任务回包[i]
        end
      end
      return 回包
    elseif 事件 == "我想镶嵌/拆除宝石" then
      self.状态:清理对话上下文()
      return {
        {序号 = 163, 内容 = {}}
      }
    elseif 事件 == "我要打造/分解宝宝装备" then
      self.状态:清理对话上下文()
      return {
        {序号 = 171, 内容 = {}}
      }
    elseif 事件 == "我要重铸宝宝装备" then
      self.状态:清理对话上下文()
      return {
        {序号 = 172, 内容 = {}}
      }
    elseif 事件 == "我要升级神兵" then
      self.状态:清理对话上下文()
      return {
        {序号 = 111, 内容 = {事件 = "神兵升级"}}
      }
    elseif 事件 == "我要改造神兵" then
      self.状态:清理对话上下文()
      local 系统服务 = 取本地系统服务(self)
      return 系统服务:处理打开作坊神兵改造()
    elseif 事件 == "我要打造神兵石" then
      self.状态:清理对话上下文()
      local 系统服务 = 取本地系统服务(self)
      return 系统服务:处理打开便捷商店("东海渔村武器店")
    elseif 事件 == "我要神兵炼化" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "神兵炼化"}}
      }
    elseif 事件 == "我要锻造特技" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "锻造特技"}}
      }
    elseif 事件 == "我要合成九煅毡" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "合成九煅毡"}}
      }
    elseif 事件 == "我要灌输灵气" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "灌输灵气"}}
      }
    elseif 事件 == "我要升级仙器" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "仙器升级"}}
      }
    elseif 事件 == "我要用一阶仙器炼化仙器" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "仙器炼化"}}
      }
    elseif 事件 == "我要用悔梦石重炼仙器" then
      self.状态:清理对话上下文()
      return {
        {序号 = 110, 内容 = {事件 = "仙器重铸"}}
      }
    elseif 事件 == "我要兑换四阶仙器" then
      local 礼盒名称 = 取四阶仙器礼盒名称(角色)
      if type(角色) == "table" and type(当前账号) == "string" and 当前账号 ~= "" then
        角色.单机奖励 = 角色.单机奖励 or {}
        if 角色.单机奖励.四阶仙器兑换 then
          self.状态:清理对话上下文()
          return {
            {序号 = 7, 内容 = "#Y/这份四阶仙器礼盒你已经兑换过了。"}
          }
        end
        local 成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {
          名称 = 礼盒名称,
          总类 = 1,
          分类 = 2,
          子类 = 0,
          可叠加 = true,
          数量 = 1
        })
        if not 成功 then
          self.状态:清理对话上下文()
          return {
            {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法领取四阶仙器礼盒。")}
          }
        end
        角色.单机奖励.四阶仙器兑换 = true
        self.存档:保存角色(当前账号, 角色)
        self.状态:清理对话上下文()
        local 回包 = {
          {序号 = 7, 内容 = "#Y/你获得了#R/" .. 礼盒名称 .. "#Y/，可在包裹中直接使用。"},
          {序号 = 10, 内容 = 角色}
        }
        local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
        for i = 1, #包裹回包 do
          回包[#回包 + 1] = 包裹回包[i]
        end
        return 回包
      end
      self.状态:清理对话上下文()
      return {
        {序号 = 7, 内容 = "#Y/当前角色暂未满足四阶仙器礼盒领取条件。"}
      }
    elseif 事件 == "我想合成/重铸宝石" then
      self.状态:清理对话上下文()
      return {
        {序号 = 164, 内容 = {}}
      }
    elseif 事件 == "大人在这里作甚？" or 事件 == "我要报名皇宫挑战" then
      self.状态:清理对话上下文()
      return {
        {序号 = 155, 内容 = {}}
      }
    elseif 事件 == "购买" then
      local 选项 = 生成商店选项(上下文.商店键)
      if 选项 ~= nil then
        return {
          {
            序号 = 1501,
            内容 = {
              模型 = "",
              名称 = 上下文.NPC名称 or "商人",
              对话 = "先挑一样试试，买完后会直接刷新你的银子和包裹。",
              选项 = 选项,
              NPC编号 = 上下文.NPC编号
            }
          }
        }
      end
      self.状态:清理对话上下文()
      return {
        {序号 = 7, 内容 = "#Y/武器店当前已接通基础购买入口。"}
      }
    elseif 事件 == "领取新手补给" or 事件 == "我想看看你都有哪些装备" then
      if 上下文.NPC名称 ~= "渔村村长" then
        local 选项 = 生成商店选项(上下文.商店键)
        if 选项 ~= nil then
          return {
            {
              序号 = 1501,
              内容 = {
                模型 = "",
                名称 = 上下文.NPC名称 or "商人",
                对话 = "当前先开放几件基础装备购买，后面再补完整展示列表。",
                选项 = 选项,
                NPC编号 = 上下文.NPC编号
              }
            }
          }
        end
      end
      self.状态:清理对话上下文()
      local 获得奖励 = false
      if type(角色) == "table" and type(当前账号) == "string" and 当前账号 ~= "" then
        获得奖励 = 发放新手奖励(self.存档, 当前账号, 角色)
        self.存档:保存角色(当前账号, 角色)
      end
      return {
        {
          序号 = 1501,
          内容 = {
            模型 = "",
            名称 = 上下文.NPC名称 or "渔村村长",
            对话 = 获得奖励 and "这份新手补给你先拿着，足够你在渔村附近继续熟悉流程。" or "新手补给已经领过了，你可以先继续熟悉渔村。",
            选项 = {"我知道了"},
            NPC编号 = 上下文.NPC编号
          }
        }
      }
    elseif 事件 == "给你100两" then
      if type(角色) == "table" and type(当前账号) == "string" and 当前账号 ~= "" and (角色.银子 or 0) >= 100 then
        角色.银子 = (角色.银子 or 0) - 100
        self.存档:保存角色(当前账号, 角色)
        self.状态:清理对话上下文()
        local 回包 = {
          {序号 = 7, 内容 = "#Y/你施舍了100两银子。"},
          {序号 = 10, 内容 = 角色}
        }
        local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
        for i = 1, #包裹回包 do
          回包[#回包 + 1] = 包裹回包[i]
        end
        local 任务回包 = 共享.生成任务刷新回包(角色)
        for i = 1, #任务回包 do
          回包[#回包 + 1] = 任务回包[i]
        end
        return 回包
      end
      self.状态:清理对话上下文()
      return {
        {序号 = 7, 内容 = "#Y/你身上的银子不够100两。"}
      }
    end
    return nil
  end
end
