local M = {}

M.月卡奖励序号列表 = {104.3, 105.1, 105.2, 105.3, 105.4, 105.5}
M.累计礼包序号范围 = {起始 = 1, 结束 = 14, 基础协议 = 3795}
M.日历快捷传送序号列表 = {3813, 3813.1, 3813.2, 3813.3, 3813.4, 3813.5, 3813.6, 3813.7, 3813.8, 3813.9, 3814}

function M.追加累计礼包事件(列表, 模板)
  if type(列表) ~= "table" then
    return
  end
  模板 = 模板 or "领取累计礼包(%d)"
  for i = M.累计礼包序号范围.起始, M.累计礼包序号范围.结束 do
    列表[#列表 + 1] = string.format(模板, i)
  end
end

function M.追加月卡奖励事件(列表, 模板)
  if type(列表) ~= "table" then
    return
  end
  模板 = 模板 or "领取月卡类奖励(%s)"
  for _, 序号 in ipairs(M.月卡奖励序号列表) do
    列表[#列表 + 1] = string.format(模板, tostring(序号))
  end
end

function M.追加日历快捷传送事件(列表, 模板)
  if type(列表) ~= "table" then
    return
  end
  模板 = 模板 or "打开日历快捷传送(%s)"
  for _, 序号 in ipairs(M.日历快捷传送序号列表) do
    列表[#列表 + 1] = string.format(模板, tostring(序号))
  end
end

return M
