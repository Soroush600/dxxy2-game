return function(本地系统服务, 共享)
  local 生成追踪回包 = 共享.生成追踪回包
  local 取单机任务内容 = 共享.取单机任务内容
  local 清理过期变身状态 = 共享.清理过期变身状态
  local 清理过期摄妖香状态 = 共享.清理过期摄妖香状态
  local 清理无效六脉状态 = 共享.清理无效六脉状态
  local 清理过期符文状态 = 共享.清理过期符文状态
  local 清理过期一倍经验状态 = 共享.清理过期一倍经验状态
  local 清理过期双倍时间状态 = 共享.清理过期双倍时间状态
  local 取当前时辰序列 = 共享.取当前时辰序列

  local function 构造退出统计内容(角色)
    return {
      小鬼 = tonumber(type(角色) == "table" and (角色.每日小鬼 or 角色.小鬼) or 0) or 0,
      天庭 = tonumber(type(角色) == "table" and (角色.每日天庭 or 角色.天庭) or 0) or 0,
      鬼王 = tonumber(type(角色) == "table" and (角色.每日鬼王 or 角色.鬼王) or 0) or 0,
      修罗 = tonumber(type(角色) == "table" and (角色.每日修罗 or 角色.修罗) or 0) or 0,
      降魔 = tonumber(type(角色) == "table" and 角色.降魔次数 or 0) or 0,
      移山 = tonumber(type(角色) == "table" and 角色.移山大殿 or 0) or 0,
      前殿 = tonumber(type(角色) == "table" and 角色.魔王前殿 or 0) or 0,
      基础 = 0,
      地宫 = tonumber(type(角色) == "table" and 角色.地宫 or 0) or 0,
      孤竹 = tonumber(type(角色) == "table" and 角色.孤竹 or 0) or 0,
      寻芳 = tonumber(type(角色) == "table" and 角色.寻芳 or 0) or 0,
      明堂 = tonumber(type(角色) == "table" and 角色.神都疑云 or 0) or 0,
      秦陵 = tonumber(type(角色) == "table" and 角色.秦陵 or 0) or 0
    }
  end

  function 本地系统服务:处理刷新人物()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    return {
      {序号 = 10, 内容 = 角色}
    }
  end

  function 本地系统服务:处理任务信息()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {
        {序号 = 40, 内容 = {}},
        {序号 = 47, 内容 = {}}
      }
    end
    local 状态已过期 = 清理过期变身状态(角色)
    local 摄妖香状态已过期 = 清理过期摄妖香状态(角色)
    local 六脉状态已清理 = 清理无效六脉状态(角色)
    local 强法符文状态已过期 = 清理过期符文状态(角色, "强法符文状态", "强法符文")
    local 抗性符文状态已过期 = 清理过期符文状态(角色, "抗性符文状态", "抗性符文")
    local 增益符文状态已过期 = 清理过期符文状态(角色, "增益符文状态", "增益符文")
    local 一倍经验状态已过期 = 清理过期一倍经验状态(角色)
    local 双倍时间状态已过期 = 清理过期双倍时间状态(角色)
    if 状态已过期 or 摄妖香状态已过期 or 六脉状态已清理 or 强法符文状态已过期 or 抗性符文状态已过期 or 增益符文状态已过期 or 一倍经验状态已过期 or 双倍时间状态已过期 then
      self:保存当前角色数据(角色)
    end
    local 任务数据 = 取单机任务内容(角色)
    local 回包 = {
      {序号 = 40, 内容 = 任务数据},
      {序号 = 47, 内容 = {}}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 2, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    if 状态已过期 then
      回包[#回包 + 1] = {序号 = 108, 内容 = {变身数据 = nil}}
    end
    return 回包
  end

  function 本地系统服务:处理快捷技能()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    return {
      {序号 = 41, 内容 = 角色.快捷技能 or {}}
    }
  end

  function 本地系统服务:处理自动遇怪切换()
    local 角色 = self:取当前角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    角色.自动遇怪 = not 角色.自动遇怪
    self:重置系统遇怪计数()
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 48, 内容 = {遇怪 = 角色.自动遇怪}},
      {序号 = 7, 内容 = 角色.自动遇怪 and "#Y/你已开启单机自动遇怪，在部分地图移动时会触发战斗。" or "#Y/你已关闭单机自动遇怪。"}
    }
  end

  function 本地系统服务:处理聊天发送(内容)
    local 当前账号 = self.状态:取账号()
    if type(当前账号) ~= "string" or 当前账号 == "" then
      self.状态:清理对话上下文()
      return {}
    end
    local 角色 = self:取当前角色()
    local 频道 = type(内容) == "table" and tonumber(内容.频道 or 0) or 0
    local 文本 = type(内容) == "table" and tostring(内容.文本 or "") or ""
    if type(角色) ~= "table" then
      self.状态:清理对话上下文()
      return {}
    elseif 文本 == "" then
      return {
        {序号 = 7, 内容 = "#Y/请输入聊天内容后再发送。"}
      }
    end
    local 发言者 = tostring(角色.名称 or "我")
    local 频道映射 = {
      [1] = "dq",
      [2] = "dw",
      [3] = "bp",
      [4] = "sj",
      [5] = "gm",
      [6] = "lm",
      [7] = "td",
      [8] = "ql",
      [9] = "dm"
    }
    local 频道标记 = 频道映射[频道]
    if 频道标记 ~= nil then
      local 回包 = {}
      -- 先派发1017，确保玩家气泡不受59分支(UI公告/消息框)异常影响
      if 频道 == 1 then
        回包[#回包 + 1] = {序号 = 1017, 内容 = 文本}
      end
      回包[#回包 + 1] = {序号 = 59, 内容 = {频道 = 频道标记, 内容 = 发言者 .. "：" .. 文本}}
      return 回包
    end
    return {
      {序号 = 7, 内容 = "#Y/当前聊天频道在单机里只保留最小可用链路，基础频道仍可正常发言。"}
    }
  end

  function 本地系统服务:处理单机占位提示(文本)
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(文本 or "当前功能在单机里只保留最小交互入口。")}
    }
  end

  function 本地系统服务:处理打开退出界面()
    local 角色 = self:取当前角色()
    return {
      {序号 = 1420, 内容 = 构造退出统计内容(角色)}
    }
  end

  function 本地系统服务:处理刷新时辰()
    return {
      {序号 = 43, 内容 = {时辰 = 取当前时辰序列()}}
    }
  end
end
