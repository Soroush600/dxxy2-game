local 本地服务入口 = class()
local floor = math.floor
local 单机可用地图白名单 = {
  [1208] = {编号 = 1208, x = 34 * 20, y = 11 * 20},
  [1209] = {编号 = 1209, x = 23 * 20, y = 18 * 20},
  [1210] = {编号 = 1210, x = 16 * 20, y = 18 * 20},
  [1211] = {编号 = 1211, x = 26 * 20, y = 19 * 20},
}

local function 提取可用坐标(坐标对象)
  if 坐标对象 == nil then
    return nil
  end
  local 成功, x, y = pcall(function()
    return 坐标对象.x or 坐标对象.X, 坐标对象.y or 坐标对象.Y
  end)
  if not 成功 then
    return nil
  end
  x = tonumber(x)
  y = tonumber(y)
  if x == nil or y == nil then
    return nil
  end
  return {x = x, y = y}
end

local function 同步当前角色地图数据(角色, 保存内容)
  if type(角色) ~= "table" then
    return
  end
  local 当前地图 = nil
  local 当前坐标 = nil
  if type(保存内容) == "table" then
    当前地图 = tonumber(保存内容.地图 or 保存内容.地图编号 or 保存内容.map or (type(保存内容.地图数据) == "table" and 保存内容.地图数据.编号) or 0) or nil
    当前坐标 = 提取可用坐标(保存内容.坐标)
      or 提取可用坐标(保存内容.真实坐标)
      or 提取可用坐标(保存内容.角色坐标)
      or 提取可用坐标(保存内容.地图数据)
      or 提取可用坐标(保存内容)
    if 当前地图 ~= nil and 当前地图 <= 0 then
      当前地图 = nil
    end
  end
  if type(tp) == "table" then
    if 当前地图 == nil then
      当前地图 = tonumber(tp.当前地图 or 0) or nil
    end
    if 当前坐标 == nil then
      当前坐标 = 提取可用坐标(tp.角色坐标)
    end
    if 当前坐标 == nil and type(tp.场景) == "table" and type(tp.场景.人物) == "table" then
      当前坐标 = 提取可用坐标(tp.场景.人物.坐标)
        or 提取可用坐标(tp.场景.人物.真实坐标)
        or 提取可用坐标(tp.场景.人物)
    end
    if 当前坐标 == nil and type(tp.队伍) == "table" and type(tp.队伍[1]) == "table" then
      当前坐标 = 提取可用坐标(tp.队伍[1].角色坐标)
        or 提取可用坐标(tp.队伍[1].坐标)
        or 提取可用坐标(tp.队伍[1].真实坐标)
        or 提取可用坐标(tp.队伍[1].地图数据)
    end
  end
  if 当前地图 == nil and type(角色.地图数据) == "table" then
    当前地图 = tonumber(角色.地图数据.编号 or 0) or nil
  end
  if 当前坐标 == nil then
    当前坐标 = 提取可用坐标(角色.地图数据)
      or 提取可用坐标(角色.角色坐标)
      or 提取可用坐标(角色.坐标)
      or 提取可用坐标(角色.真实坐标)
      or 提取可用坐标(角色)
  end
  if 当前坐标 == nil then
    return
  end
  角色.地图数据 = 角色.地图数据 or {}
  local 默认地图 = 单机可用地图白名单[1208]
  local 目标地图 = 单机可用地图白名单[tonumber(当前地图 or 0) or 0] or 默认地图
  角色.地图数据.编号 = 目标地图.编号
  角色.地图数据.x = floor(tonumber(当前坐标.x or 当前坐标.X or 0) or 0)
  角色.地图数据.y = floor(tonumber(当前坐标.y or 当前坐标.Y or 0) or 0)
  if 角色.地图数据.x <= 0 or 角色.地图数据.y <= 0 then
    角色.地图数据.x = 目标地图.x
    角色.地图数据.y = 目标地图.y
  end
  角色.角色坐标 = 角色.角色坐标 or {}
  角色.角色坐标.x = 角色.地图数据.x
  角色.角色坐标.y = 角色.地图数据.y
end

local function 取单机占位提示(序号)
  if type(序号) ~= "number" then
    return nil
  end
  if 序号 >= 101 and 序号 <= 106 then
    return "#Y/作坊总管与加入作坊流程当前只保留最小可用入口。"
  elseif 序号 == 118 then
    return "#Y/作坊基础数据当前只保留最小可用入口。"
  end
  if 序号 >= 4000 and 序号 < 4500 then
    return "#Y/单机模式下队伍与多人协作功能当前只保留最小可用入口。"
  elseif 序号 >= 4500 and 序号 < 4600 then
    return "#Y/作坊、套装、玉符、宝石镶嵌与相关打造系统当前只保留最小可用入口。"
  elseif 序号 >= 4600 and 序号 < 5500 then
    return "#Y/单机模式下好友、聊天或其他多人交互功能当前只保留最小可用入口。"
  elseif 序号 >= 6000 and 序号 < 6100 then
    return "#Y/单机模式下聊天频道与扩展消息功能当前只保留最小可用入口。"
  elseif 序号 >= 6100 and 序号 < 6200 then
    return "#Y/单机模式下帮派管理类联机功能当前只保留最小可用入口。"
  elseif 序号 >= 6200 and 序号 < 6300 then
    return "#Y/该扩展玩法当前只保留最小可用入口。"
  elseif 序号 >= 6300 and 序号 < 6400 then
    return "#Y/坐骑与孩子基础功能已支持，当前只保留少量单机提示。"
  elseif 序号 >= 6400 and 序号 < 6500 then
    return "#Y/七十二变与变身卡基础功能已支持，当前只保留少量单机提示。"
  elseif 序号 >= 6500 and 序号 < 7000 then
    return "#Y/该扩展系统当前只保留最小可用入口。"
  elseif 序号 >= 8000 then
    return "#Y/单机模式下后台或跨玩家扩展功能当前只保留最小可用入口。"
  end
  return nil
end

local function 打包回包(序号, 内容)
  return table.tostring({序号 = 序号, 内容 = 内容})
end

local function 创建战斗异常回包(分发器, 原因)
  if type(分发器) == "table"
    and type(分发器.战斗服务) == "table"
    and 分发器.战斗服务.创建战斗异常恢复回包 ~= nil then
    return 分发器.战斗服务:创建战斗异常恢复回包(原因)
  end
  return {
    {序号 = 7, 内容 = "#Y/单机战斗状态异常：" .. tostring(原因 or "未知原因") .. "。"}
  }
end

local function 记录单机服务探针(文本)
  local 文件 = io.open("./codex_runtime_probe.txt", "a")
  if 文件 ~= nil then
    文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
    文件:close()
  end
end

function 本地服务入口:初始化()
  self.状态 = require("script/singleplayer/runtime/player_state")()
  self.存档 = require("script/singleplayer/storage/storage_interface")()
  self.分发器 = require("script/singleplayer/protocol_dispatcher")(self.状态, self.存档)
end

function 本地服务入口:连接(ip, 端口)
  self.状态:设置连接状态(true)
  return true
end

function 本地服务入口:发送数据(序号, 内容, 数组转换)
  if self.存档 ~= nil and self.存档.更新 ~= nil then
    self.存档:更新()
  end
  local 成功, 结果 = pcall(function()
    return self.分发器:处理客户端请求(序号, 内容, 数组转换) or {}
  end)
  local 回包列表 = 成功 and 结果 or {}
  if not 成功 then
    回包列表 = 创建战斗异常回包(self.分发器, "处理客户端请求失败:" .. tostring(结果))
  end
  if 序号 == 5502 and #回包列表 == 0 then
    回包列表 = 创建战斗异常回包(self.分发器, "5502空回包")
  end
  if #回包列表 == 0 then
    local 提示文本 = 取单机占位提示(序号)
    if 提示文本 ~= nil then
      回包列表 = {
        {序号 = 7, 内容 = 提示文本}
      }
    end
  end
  for i = 1, #回包列表 do
    记录单机服务探针("service_entry 回包 序号=" .. tostring(回包列表[i].序号) .. " 来自请求=" .. tostring(序号))
    local 派发成功, 派发结果 = pcall(function()
      self:派发回包(回包列表[i].序号, 回包列表[i].内容)
    end)
    if not 派发成功 then
      记录单机服务探针(
        "service_entry 派发失败 请求=" .. tostring(序号)
          .. " 回包=" .. tostring(回包列表[i].序号)
          .. " 错误=" .. tostring(派发结果)
      )
      if 序号 == 5502 then
        local 恢复回包 = 创建战斗异常回包(self.分发器, "派发回包失败:" .. tostring(派发结果))
        for j = 1, #恢复回包 do
          pcall(function()
            self:派发回包(恢复回包[j].序号, 恢复回包[j].内容)
          end)
        end
      end
      break
    end
  end
  if self.存档 ~= nil and self.存档.更新 ~= nil then
    self.存档:更新()
  end
  return true
end

function 本地服务入口:派发回包(序号, 内容)
  local 网络回调 = require("script/network/data_exchange")
  网络回调:数据到达(打包回包(序号, 内容))
end

function 本地服务入口:保存当前角色(保存内容)
  local 角色 = self.状态:取角色()
  local 账号 = self.状态:取账号()
  if type(账号) == "string" and 账号 ~= "" and type(角色) == "table" then
    同步当前角色地图数据(角色, 保存内容)
    self.存档:保存角色(账号, 角色)
    if self.存档 ~= nil and self.存档.强制刷新 ~= nil then
      self.存档:强制刷新()
    end
    return true
  end
  return false
end

function 本地服务入口:断开(保存内容)
  self:保存当前角色(保存内容)
  系统参数.账号 = nil
  系统参数.密码 = nil
  系统参数.选中玩家id = nil
  self.状态:设置连接状态(false)
  self.状态:重置()
  return true
end

return 本地服务入口
