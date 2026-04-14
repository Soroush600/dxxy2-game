return function(本地系统服务, 共享)
  local 构造单机可申请帮派列表 = 共享.构造单机可申请帮派列表
  local 确保单机帮派数据 = 共享.确保单机帮派数据

  local function 本地确保单机帮派数据(角色)
    if type(确保单机帮派数据) == "function" then
      return 确保单机帮派数据(角色)
    end
    角色.单机帮派数据 = type(角色.单机帮派数据) == "table" and 角色.单机帮派数据 or {}
    local 帮派数据 = 角色.单机帮派数据
    if tostring(角色.帮派 or "") == "" then
      角色.帮派 = 帮派数据.帮派名称 or "单机同盟"
    end
    帮派数据.帮派名称 = tostring(帮派数据.帮派名称 or 角色.帮派 or "单机同盟")
    帮派数据.帮派规模 = tostring(帮派数据.帮派规模 or "初级")
    帮派数据.帮派资金 = type(帮派数据.帮派资金) == "table" and 帮派数据.帮派资金 or {当前 = 500000}
    帮派数据.帮派资金.当前 = tonumber(帮派数据.帮派资金.当前 or 500000) or 500000
    帮派数据.帮派宗旨 = tostring(帮派数据.帮派宗旨 or "单机模式下可查看本地帮派信息，联机型帮派操作将逐步迁移。")
    帮派数据.成员数据 = type(帮派数据.成员数据) == "table" and 帮派数据.成员数据 or {}
    帮派数据.申请数据 = type(帮派数据.申请数据) == "table" and 帮派数据.申请数据 or {}
    帮派数据.成员数量 = {当前 = #帮派数据.成员数据, 上限 = 50}
    帮派数据.现任帮主 = type(帮派数据.现任帮主) == "table" and 帮派数据.现任帮主 or {名称 = tostring(角色.名称 or "主角")}
    return 帮派数据
  end

  function 本地系统服务:处理打开帮派入口()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    if tostring(角色.帮派 or "") == "" then
      return self:处理打开申请入帮()
    end
    return self:处理打开帮派()
  end

  function 本地系统服务:处理打开申请入帮()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    return {{
      序号 = 63,
      内容 = 构造单机可申请帮派列表(角色)
    }}
  end

  function 本地系统服务:处理打开帮派()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 帮派数据 = 本地确保单机帮派数据(角色)
    self:保存当前角色数据(角色)
    return {{
      序号 = 67,
      内容 = {帮派数据}
    }}
  end

  function 本地系统服务:处理创建帮派(内容)
    local 角色 = self:取当前角色()
    local 帮派名称 = type(内容) == "table" and tostring(内容.文本 or "") or ""
    local 帮派宗旨 = type(内容) == "table" and tostring(内容.宗旨 or "") or ""
    帮派名称 = 帮派名称:gsub("^%s+", ""):gsub("%s+$", "")
    帮派宗旨 = 帮派宗旨:gsub("^%s+", ""):gsub("%s+$", "")
    if type(角色) ~= "table" then
      return {}
    elseif 帮派名称 == "" then
      return {{序号 = 7, 内容 = "#Y/请输入要创建的帮派名称。"}}
    elseif string.len(帮派名称) <= 4 then
      return {{序号 = 7, 内容 = "#Y/帮派名称至少需要3个字符。"}}
    elseif 帮派宗旨 == "" then
      return {{序号 = 7, 内容 = "#Y/请输入帮派宗旨后再确认。"}}
    elseif tostring(角色.帮派 or "") ~= "" and tostring(角色.帮派 or "") ~= "无帮派" then
      return {{序号 = 7, 内容 = "#Y/你当前已经加入帮派，无法重复创建。"}}
    end
    角色.帮派 = 帮派名称
    角色.单机帮派数据 = nil
    local 帮派数据 = 本地确保单机帮派数据(角色)
    帮派数据.帮派名称 = 帮派名称
    帮派数据.帮派规模 = "初级"
    帮派数据.帮派资金 = {当前 = 1000000}
    帮派数据.帮派宗旨 = 帮派宗旨 ~= "" and 帮派宗旨 or tostring(帮派数据.帮派宗旨 or "欢迎加入本地创建的单机帮派。")
    帮派数据.现任帮主 = {名称 = tostring(角色.名称 or "主角")}
    帮派数据.申请数据 = {}
    self:保存当前角色数据(角色)
    return {
      {序号 = 67, 内容 = {帮派数据}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/帮派创建成功。"}
    }
  end

  function 本地系统服务:处理申请加入帮派(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 帮派序号 = type(内容) == "table" and (tonumber(内容.帮派序号 or 0) or 0) or 0
    if 帮派序号 <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要申请的帮派。"}}
    end
    local 帮派列表 = 构造单机可申请帮派列表(角色)
    local 目标帮派 = nil
    for i = 1, #帮派列表 do
      if (tonumber(帮派列表[i].编号 or 0) or 0) == 帮派序号 then
        目标帮派 = 帮派列表[i]
        break
      end
    end
    if type(目标帮派) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/未找到要申请的帮派。"}}
    end
    角色.帮派 = 目标帮派.帮派名称
    local 帮派数据 = 本地确保单机帮派数据(角色)
    帮派数据.帮派名称 = 目标帮派.帮派名称
    帮派数据.帮派规模 = tostring(目标帮派.帮派等级 or "初级")
    帮派数据.帮派宗旨 = tostring(目标帮派.帮派宗旨 or 帮派数据.帮派宗旨 or "")
    帮派数据.帮派资金 = {当前 = 500000}
    帮派数据.现任帮主 = type(目标帮派.现任帮主) == "table" and 目标帮派.现任帮主 or 帮派数据.现任帮主
    self:保存当前角色数据(角色)
    return {
      {序号 = 67, 内容 = {帮派数据}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/你已加入#R/" .. tostring(目标帮派.帮派名称) .. "#Y/。"}
    }
  end

  function 本地系统服务:处理修改帮派宗旨(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 文本 = type(内容) == "table" and tostring(内容.文本 or "") or ""
    if 文本 == "" then
      return {{序号 = 7, 内容 = "#Y/请输入帮派宗旨后再确认。"}}
    end
    local 帮派数据 = 本地确保单机帮派数据(角色)
    帮派数据.帮派宗旨 = 文本
    self:保存当前角色数据(角色)
    return {
      {序号 = 69, 内容 = 帮派数据},
      {序号 = 7, 内容 = "#Y/帮派宗旨已更新。"}
    }
  end

  function 本地系统服务:处理帮派竞赛报名(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    elseif tostring(角色.帮派 or "") == "" or tostring(角色.帮派 or "") == "无帮派" then
      return {{序号 = 7, 内容 = "#Y/请先创建或加入帮派后再报名。"}}
    end
    local 报名费 = type(内容) == "table" and (tonumber(内容.文本 or 0) or 0) or 0
    if 报名费 < 500000 then
      return {{序号 = 7, 内容 = "#Y/最低报名费用不能低于50W。"}}
    elseif (tonumber(角色.银子 or 0) or 0) < 报名费 then
      return {{序号 = 7, 内容 = "#Y/当前银两不足。"}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 报名费
    local 帮派数据 = 本地确保单机帮派数据(角色)
    帮派数据.竞赛报名 = {
      费用 = 报名费,
      时间 = os.time(),
      帮派名称 = tostring(帮派数据.帮派名称 or 角色.帮派 or "本地帮派")
    }
    帮派数据.帮派资金 = type(帮派数据.帮派资金) == "table" and 帮派数据.帮派资金 or {当前 = 0}
    帮派数据.帮派资金.当前 = (tonumber(帮派数据.帮派资金.当前 or 0) or 0) + 报名费
    self:保存当前角色数据(角色)
    return {
      {序号 = 69, 内容 = 帮派数据},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/已完成本地帮派竞赛报名。"}
    }
  end

  function 本地系统服务:处理请离帮派成员(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 目标id = type(内容) == "table" and (tonumber(内容.玩家id or 0) or 0) or 0
    if 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要请离的帮派成员。"}}
    end
    local 帮派数据 = 本地确保单机帮派数据(角色)
    local 自己id = tonumber(角色.数字id or 0) or 0
    if 目标id == 自己id then
      return {{序号 = 7, 内容 = "#Y/当前角色不能通过该入口请离自己。"}}
    end
    local 删除下标 = 0
    local 成员名称 = "该成员"
    for i = 1, #帮派数据.成员数据 do
      local 成员 = 帮派数据.成员数据[i]
      if type(成员) == "table" and (tonumber(成员.id or 0) or 0) == 目标id then
        删除下标 = i
        成员名称 = tostring(成员.名称 or 成员名称)
        break
      end
    end
    if 删除下标 <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要请离的帮派成员。"}}
    end
    table.remove(帮派数据.成员数据, 删除下标)
    帮派数据.成员数量 = {当前 = #帮派数据.成员数据, 上限 = 50}
    self:保存当前角色数据(角色)
    return {
      {序号 = 69, 内容 = 帮派数据},
      {序号 = 7, 内容 = "#Y/已将#R/" .. 成员名称 .. "#Y/请离帮派。"}
    }
  end

  function 本地系统服务:处理任命帮派官职(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 目标id = type(内容) == "table" and (tonumber(内容.玩家id or 0) or 0) or 0
    local 新职务 = type(内容) == "table" and tostring(内容.事件 or "") or ""
    if 目标id <= 0 or 新职务 == "" then
      return {{序号 = 7, 内容 = "#Y/帮派官职任命参数无效。"}}
    end
    local 帮派数据 = 本地确保单机帮派数据(角色)
    local 自己id = tonumber(角色.数字id or 0) or 0
    if 目标id == 自己id then
      return {{序号 = 7, 内容 = "#Y/当前角色不能通过该入口任命自己。"}}
    end
    local 目标成员 = nil
    for i = 1, #帮派数据.成员数据 do
      local 成员 = 帮派数据.成员数据[i]
      if type(成员) == "table" and (tonumber(成员.id or 0) or 0) == 目标id then
        目标成员 = 成员
        break
      end
    end
    if type(目标成员) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/未找到要任命的帮派成员。"}}
    end
    目标成员.职务 = 新职务
    self:保存当前角色数据(角色)
    return {
      {序号 = 69, 内容 = 帮派数据},
      {序号 = 7, 内容 = "#Y/已将#R/" .. tostring(目标成员.名称 or "该成员") .. "#Y/任命为#R/" .. 新职务 .. "#Y/。"}
    }
  end

  function 本地系统服务:处理同意帮派申请(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 目标id = type(内容) == "table" and (tonumber(内容.玩家id or 0) or 0) or 0
    if 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要同意的申请人。"}}
    end
    local 帮派数据 = 本地确保单机帮派数据(角色)
    帮派数据.申请数据 = type(帮派数据.申请数据) == "table" and 帮派数据.申请数据 or {}
    local 申请下标 = nil
    local 申请人 = nil
    for i = 1, #帮派数据.申请数据 do
      local 条目 = 帮派数据.申请数据[i]
      if type(条目) == "table" and (tonumber(条目.id or 0) or 0) == 目标id then
        申请下标 = i
        申请人 = 条目
        break
      end
    end
    if 申请下标 == nil or type(申请人) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/未找到要同意的申请人。"}}
    end
    table.remove(帮派数据.申请数据, 申请下标)
    帮派数据.成员数据 = type(帮派数据.成员数据) == "table" and 帮派数据.成员数据 or {}
    table.insert(帮派数据.成员数据, {
      id = 目标id,
      名称 = tostring(申请人.名称 or "新成员"),
      职务 = "帮众",
      种族 = tostring(申请人.种族 or "人"),
      等级 = tonumber(申请人.等级 or 80) or 80,
      成就 = tonumber(申请人.成就 or 0) or 0,
      贡献 = tonumber(申请人.贡献 or 0) or 0,
      战功 = tonumber(申请人.战功 or 0) or 0,
      在线 = false
    })
    帮派数据.成员数量 = {当前 = #帮派数据.成员数据, 上限 = 50}
    self:保存当前角色数据(角色)
    return {
      {序号 = 69, 内容 = 帮派数据},
      {序号 = 7, 内容 = "#Y/已同意#R/" .. tostring(申请人.名称 or "该申请人") .. "#Y/加入帮派。"}
    }
  end

  function 本地系统服务:处理拒绝帮派申请(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 目标id = type(内容) == "table" and (tonumber(内容.玩家id or 0) or 0) or 0
    if 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要拒绝的申请人。"}}
    end
    local 帮派数据 = 本地确保单机帮派数据(角色)
    帮派数据.申请数据 = type(帮派数据.申请数据) == "table" and 帮派数据.申请数据 or {}
    local 申请下标 = nil
    local 申请人名称 = "该申请人"
    for i = 1, #帮派数据.申请数据 do
      local 条目 = 帮派数据.申请数据[i]
      if type(条目) == "table" and (tonumber(条目.id or 0) or 0) == 目标id then
        申请下标 = i
        申请人名称 = tostring(条目.名称 or 申请人名称)
        break
      end
    end
    if 申请下标 == nil then
      return {{序号 = 7, 内容 = "#Y/未找到要拒绝的申请人。"}}
    end
    table.remove(帮派数据.申请数据, 申请下标)
    self:保存当前角色数据(角色)
    return {
      {序号 = 69, 内容 = 帮派数据},
      {序号 = 7, 内容 = "#Y/已拒绝#R/" .. 申请人名称 .. "#Y/的入帮申请。"}
    }
  end

  function 本地系统服务:处理脱离帮派()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 当前帮派 = tostring(角色.帮派 or "")
    if 当前帮派 == "" and type(角色.单机帮派数据) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前没有可脱离的帮派。"}}
    end
    角色.帮派 = ""
    角色.单机帮派数据 = nil
    self:保存当前角色数据(角色)
    return {
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/你已脱离当前帮派。"}
    }
  end
end
