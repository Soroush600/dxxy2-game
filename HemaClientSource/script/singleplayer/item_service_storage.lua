return function(本地道具服务, 共享)
  local 取包裹回包 = 共享.取包裹回包
  local 同步当前道具缓存 = 共享.同步当前道具缓存
  local 写入当前道具缓存 = 共享.写入当前道具缓存
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 确保道具仓库 = 共享.确保道具仓库
  local 取仓库页数据 = 共享.取仓库页数据
  local 任务刷新回包 = 共享.任务刷新回包 or 共享.生成任务刷新回包
  local 整理道具列表 = 共享.整理道具列表

  local function 刷新存档队列(self)
    if self.存档 ~= nil and self.存档.强制刷新 ~= nil then
      self.存档:强制刷新()
    end
  end

  function 本地道具服务:处理刷新道具(道具列表)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    刷新存档队列(self)
    if type(道具列表) == "table" then
      写入当前道具缓存(self, 道具列表)
      return 取包裹回包(self.存档, 当前账号, 角色, 道具列表)
    end
    同步当前道具缓存(self, 角色, 当前账号)
    return 取包裹回包(self.存档, 当前账号, 角色)
  end

  function 本地道具服务:处理打开仓库页(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 页数 = 1
    if type(内容) == "table" then
      页数 = tonumber(内容.页数 or 内容.页 or 1) or 1
    end
    同步当前道具缓存(self, 角色, 当前账号)
    local 仓库 = 确保道具仓库(self.存档, 当前账号, 角色)
    local 实际页数, 页数据 = 取仓库页数据(仓库, 页数)
    self.存档:保存仓库(当前账号, 角色.数字id, 仓库)
    return {
      {序号 = 3524, 内容 = {道具 = {道具 = 页数据}, 页数 = 实际页数}}
    }
  end

  function 本地道具服务:处理打开仓库快捷入口(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 仓库 = 确保道具仓库(self.存档, 当前账号, 角色)
    local 页数 = 1
    if type(内容) == "table" then
      页数 = tonumber(内容.仓库编号 or 内容.页数 or 1) or 1
    end
    同步当前道具缓存(self, 角色, 当前账号)
    local 实际页数, 页数据 = 取仓库页数据(仓库, 页数)
    self.存档:保存仓库(当前账号, 角色.数字id, 仓库)
    local 回包 = {
      {序号 = 3523, 内容 = {道具 = {道具 = 页数据}, 总数 = #仓库}}
    }
    local 刷新回包 = self:处理刷新道具()
    if type(刷新回包) == "table" then
      for i = 1, #刷新回包 do
        回包[#回包 + 1] = 刷新回包[i]
      end
    end
    return 回包
  end

  function 本地道具服务:处理整理包裹(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 新列表, 已整理 = 整理道具列表(道具列表, 1, 120)
    local 二段列表, 二段已整理 = 整理道具列表(新列表, 121, 144)
    新列表 = 二段列表
    已整理 = 已整理 or 二段已整理
    self.存档:保存道具(当前账号, 角色.数字id, 新列表)
    local 回包 = self:处理刷新道具()
    回包[#回包 + 1] = {序号 = 7, 内容 = 已整理 and "#Y/包裹已经整理完成。" or "#Y/当前包裹已经整理完毕。"}
    return 回包
  end

  function 本地道具服务:处理仓库存入(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 页数 = 1
    local 格子 = 0
    if type(内容) == "table" then
      页数 = tonumber(内容.页数 or 内容.页 or 1) or 1
      格子 = tonumber(内容.物品 or 内容.格子 or 内容.id) or 0
    end
    if 格子 <= 0 then
      return {}
    end
    同步当前道具缓存(self, 角色, 当前账号)
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理刷新道具()
    end
    local 仓库 = 确保道具仓库(self.存档, 当前账号, 角色)
    local 实际页数, 页数据 = 取仓库页数据(仓库, 页数)
    local 仓库格子 = 0
    for i = 1, 24 do
      if 页数据[i] == nil then
        仓库格子 = i
        break
      end
    end
    if 仓库格子 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/当前仓库页已经放满了，请切换其他页或先取出物品。"}
      }
    end
    页数据[仓库格子] = 道具
    道具列表[格子] = nil
    仓库[实际页数] = 页数据
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存仓库(当前账号, 角色.数字id, 仓库)
    if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 14 then
      角色.单机任务.已当铺存入 = true
      self.存档:保存角色(当前账号, 角色)
    end
    local 回包 = {
      {序号 = 3524, 内容 = {道具 = {道具 = 页数据}, 页数 = 实际页数}},
      {序号 = 3525, 内容 = {道具 = 格子}},
      {序号 = 7, 内容 = "#Y/你已将#R/" .. 道具.名称 .. "#Y/存入当铺仓库。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    if 角色.单机任务 ~= nil and 任务刷新回包 ~= nil then
      local 任务回包 = 任务刷新回包(角色)
      for i = 1, #任务回包 do
        回包[#回包 + 1] = 任务回包[i]
      end
    end
    return 回包
  end

  function 本地道具服务:处理仓库取出(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 页数 = 1
    local 仓库格子 = 0
    if type(内容) == "table" then
      页数 = tonumber(内容.页数 or 内容.页 or 1) or 1
      仓库格子 = tonumber(内容.物品 or 内容.格子 or 内容.id) or 0
    end
    if 仓库格子 <= 0 then
      return {}
    end
    同步当前道具缓存(self, 角色, 当前账号)
    local 仓库 = 确保道具仓库(self.存档, 当前账号, 角色)
    local 实际页数, 页数据 = 取仓库页数据(仓库, 页数)
    local 道具 = 页数据[仓库格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理打开仓库页({页数 = 实际页数})
    end
    local 成功, 包裹格子, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 道具)
    if not 成功 then
      return {
        {序号 = 7, 内容 = "#Y/" .. tostring(包裹格子 or 信息 or "包裹空间不足，无法取出该物品。")}
      }
    end
    页数据[仓库格子] = nil
    仓库[实际页数] = 页数据
    self.存档:保存仓库(当前账号, 角色.数字id, 仓库)
    if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 14 and 角色.单机任务.已当铺存入 then
      角色.单机任务.阶段 = 15
      角色.单机任务.已当铺存入 = nil
      self.存档:保存角色(当前账号, 角色)
    end
    local 回包 = {
      {序号 = 3524, 内容 = {道具 = {道具 = 页数据}, 页数 = 实际页数}},
      {序号 = 3526, 内容 = {格子 = 包裹格子, 道具 = 仓库格子}},
      {序号 = 7, 内容 = "#Y/你已从当铺仓库取回#R/" .. 道具.名称 .. "#Y/。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    if 角色.单机任务 ~= nil and 任务刷新回包 ~= nil then
      local 任务回包 = 任务刷新回包(角色)
      for i = 1, #任务回包 do
        回包[#回包 + 1] = 任务回包[i]
      end
    end
    return 回包
  end

  function 本地道具服务:处理整理仓库(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 页数 = 1
    if type(内容) == "table" then
      页数 = tonumber(内容.页数 or 内容.页 or 1) or 1
    end
    同步当前道具缓存(self, 角色, 当前账号)
    local 仓库 = 确保道具仓库(self.存档, 当前账号, 角色)
    local 实际页数, 页数据 = 取仓库页数据(仓库, 页数)
    local 新页 = {}
    local 序号 = 0
    for i = 1, 24 do
      if 页数据[i] ~= nil then
        序号 = 序号 + 1
        新页[序号] = 页数据[i]
      end
    end
    仓库[实际页数] = 新页
    self.存档:保存仓库(当前账号, 角色.数字id, 仓库)
    return {
      {序号 = 3524, 内容 = {道具 = {道具 = 新页}, 页数 = 实际页数}},
      {序号 = 7, 内容 = "#Y/当前仓库页已经整理完毕。"}
    }
  end

  function 本地道具服务:处理钱庄存取(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 类型 = 1
    local 数额 = 0
    if type(内容) == "table" then
      类型 = tonumber(内容.类型 or 1) or 1
      数额 = tonumber(内容.数额 or 0) or 0
    end
    if 数额 <= 0 then
      return {
        {序号 = 7, 内容 = "#Y/请输入正确的存取金额。"}
      }
    end
    if 类型 == 1 then
      if (角色.银子 or 0) < 数额 then
        return {
          {序号 = 7, 内容 = "#Y/你身上的银子不足这么多。"}
        }
      end
      角色.银子 = (角色.银子 or 0) - 数额
      角色.存银 = (角色.存银 or 0) + 数额
      if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 13 then
        角色.单机任务.已钱庄存入 = true
      end
    else
      if (角色.存银 or 0) < 数额 then
        return {
          {序号 = 7, 内容 = "#Y/你在钱庄里的存银不足这么多。"}
        }
      end
      角色.银子 = (角色.银子 or 0) + 数额
      角色.存银 = (角色.存银 or 0) - 数额
      if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 13 and 角色.单机任务.已钱庄存入 then
        角色.单机任务.阶段 = 14
        角色.单机任务.已钱庄存入 = nil
      end
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 64, 内容 = {银子 = 角色.银子 or 0, 存银 = 角色.存银 or 0}},
      {序号 = 65, 内容 = {银子 = 角色.银子 or 0, 存银 = 角色.存银 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = 类型 == 1 and "#Y/存款成功。" or "#Y/取款成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
