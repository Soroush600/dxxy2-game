return function(本地系统服务, 共享)
  local 确保单机日历数据 = 共享.确保单机日历数据
  local 构造单机日历面板数据 = 共享.构造单机日历面板数据

function 本地系统服务:处理打开活动日历()
  return {}
end

function 本地系统服务:处理每日签到()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  if 角色.签到 == true then
    return {
      {序号 = 175, 内容 = {签到 = true}},
      {序号 = 7, 内容 = "#Y/今天已经签过到了。"}
    }
  end
  角色.签到 = true
  角色.银子 = (tonumber(角色.银子 or 0) or 0) + 50000
  self:保存当前角色数据(角色)
  return {
    {序号 = 175, 内容 = {签到 = true}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/签到成功，获得了#R/50000#Y/两银子。"}
  }
end

end
