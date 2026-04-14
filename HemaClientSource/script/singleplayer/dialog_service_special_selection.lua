return function(本地对话服务, 共享)
  local 取本地系统服务 = 共享.取本地系统服务
  local 取孩子职业说明文本 = 共享.取孩子职业说明文本
  local 处理超级管家事件 = require("script/singleplayer/dialog_service_special_selection_steward_handler")
  local 处理孩子事件 = require("script/singleplayer/dialog_service_special_selection_child_handler")
  local 处理固定对话事件 = require("script/singleplayer/dialog_service_special_selection_dialogs_handler")
  local 处理钱庄事件 = require("script/singleplayer/dialog_service_special_selection_bank_handler")
  local 选择工具 = require("script/singleplayer/dialog_service_special_selection_utils")

  local 清上下文 = 选择工具.清上下文
  local 返回固定序号 = 选择工具.返回固定序号

  local function 取道具服务(self)
    local 道具服务 = self.道具服务
    if 道具服务 == nil then
      道具服务 = require("script/singleplayer/item_service")(self.状态, self.存档)
    end
    return 道具服务
  end

  local 返回提示 = 选择工具.返回提示

  function 本地对话服务:处理特殊选择(当前账号, 角色, 事件, 上下文)
    -- 1) 上下文驱动的选择分支（来自道具/系统二级面板）
    if 上下文.类型 == "召唤兽技能冲突" and self.道具服务 ~= nil then
      return self.道具服务:处理召唤兽技能冲突选择(事件, 上下文)
    elseif 上下文.类型 == "终极宝宝自选" and self.道具服务 ~= nil then
      return self.道具服务:处理终极宝宝自选选择(事件, 上下文)
    elseif 上下文.类型 == "终极技能自选" and self.道具服务 ~= nil then
      return self.道具服务:处理终极技能自选选择(事件, 上下文)
    elseif 上下文.类型 == "六级神兵自选" and self.道具服务 ~= nil then
      return self.道具服务:处理六级神兵自选选择(事件, 上下文)
    elseif 上下文.类型 == "封印卡使用" and self.道具服务 ~= nil then
      return self.道具服务:处理封印卡使用选择(事件, 上下文)
    elseif 上下文.类型 == "终极技能修炼丹" and self.道具服务 ~= nil then
      return self.道具服务:处理终极技能修炼丹选择(事件, 上下文)
    elseif 上下文.类型 == "双倍时间领取" then
      local 系统服务 = 取本地系统服务(self)
      return 系统服务:处理双倍时间选择(事件)
    -- 2) 即时动作（不进入二级面板）
    elseif 事件 == "为本庙供奉香火" and self.道具服务 ~= nil then
      return self.道具服务:处理开始烧香供奉()
    elseif 事件 == "取消供奉香火" and self.道具服务 ~= nil then
      return self.道具服务:处理取消烧香供奉()
    else
      -- 3) 固定文本对话（说明/引导）
      local 固定对话回包 = 处理固定对话事件({
        事件 = 事件,
        上下文 = 上下文,
        取孩子职业说明文本 = 取孩子职业说明文本
      })
      if 固定对话回包 ~= nil then
        return 固定对话回包
      end
      -- 4) 超级管家相关功能分发
      local 超级管家回包 = 处理超级管家事件({
        self = self,
        当前账号 = 当前账号,
        角色 = 角色,
        事件 = 事件,
        清上下文 = 清上下文,
        返回固定序号 = 返回固定序号,
        返回提示 = 返回提示,
        取本地系统服务 = 取本地系统服务,
        取道具服务 = 取道具服务
      })
      if 超级管家回包 ~= nil then
        return 超级管家回包
      end
    end
    -- 5) 钱庄动作（存取款）
    local 钱庄回包 = 处理钱庄事件({
      self = self,
      角色 = 角色,
      事件 = 事件,
      清上下文 = 清上下文
    })
    if 钱庄回包 ~= nil then
      return 钱庄回包
    end
    -- 6) 孩子职业/修炼分支
    local 孩子回包 = 处理孩子事件({
      self = self,
      角色 = 角色,
      事件 = 事件,
      上下文 = 上下文,
      清上下文 = 清上下文,
      取本地系统服务 = 取本地系统服务,
      返回提示 = 返回提示
    })
    if 孩子回包 ~= nil then
      return 孩子回包
    end
    return nil
  end
end
