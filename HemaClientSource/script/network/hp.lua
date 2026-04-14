--[[
Author: error: error: git config user.name & please set dead value or install git && error: git config user.email & please set dead value or install git & please set dead value or install git
Date: 2023-06-28 20:32:51
LastEditors: error: error: git config user.name & please set dead value or install git && error: git config user.email & please set dead value or install git & please set dead value or install git
LastEditTime: 2023-06-30 09:58:10
FilePath: \河马服务端源码d:\下载\GGElua\大话西游2源码\河马源码\精修4族开服河马端\河马精品开服端\河马客户端源码\script\网络\hp.lua
Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
--]]
--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-05-31 10:42:48
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 客户端类 = class()
local 回调 = require("script/network/data_exchange")
local function 创建本地服务实例()
  package.loaded["script/singleplayer/service_entry"] = nil
  return require("script/singleplayer/service_entry")()
end

local 本地服务 = 创建本地服务实例()

local function 写入连接探针(文本)
  local 文件 = io.open("./codex_runtime_probe.txt", "a")
  if 文件 ~= nil then
    文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
    文件:close()
  end
end

local function 取单机连接参数(ip, 端口)
  local 本地ip = ip or "127.0.0.1"
  local 本地端口 = 端口 or 8088
  if 系统参数 ~= nil and 系统参数.服务器 ~= nil then
    本地ip = 系统参数.服务器.ip or 本地ip
    本地端口 = 系统参数.服务器.端口 or 本地端口
  end
  return 本地ip, 本地端口
end

local function 是否本地单机目标(ip, 端口)
  local 目标ip = tostring(ip or "127.0.0.1")
  local 目标端口 = tonumber(端口 or 8088) or 8088
  return (目标ip == "127.0.0.1" or 目标ip == "localhost") and 目标端口 == 8088
end

local function 单机重置本地服务(ip, 端口)
  if 本地服务 ~= nil and 本地服务.断开 ~= nil then
    本地服务:断开()
  end
  本地服务 = 创建本地服务实例()
  local 本地ip, 本地端口 = 取单机连接参数(ip, 端口)
  local 连接结果 = 本地服务:连接(本地ip, 本地端口)
  当前状态 = 连接结果 == true
  if 连接结果 then
    tp.提示:写入("#G/单机模式已重新初始化，本地服务恢复完成。")
    return true
  end
  tp.提示:写入("#R/单机模式重新初始化失败，请检查本地存档或协议分发配置。")
  return false
end

function 客户端类:初始化()
  self.连接账号=""
  self.连接密码=""
  self.连接结果=false
  self.使用本地服务 = false
  fgf="*-*"
  fgc="@+@"
end

function 客户端类:更新(dt)

end

function 发送数据(id,内容)
  if 内容==nil then 内容={} end
  客户端:发送数据(id,内容,1)
end

function 客户端类:发送数据(序号,内容,数组转换)
  if 序号 == 5502 or 序号 == 5503 then
    写入连接探针("客户端发送战斗请求 序号=" .. tostring(序号) .. " 条目=" .. tostring(type(内容) == "table" and #内容 or type(内容)))
  end
  if 单机模式 or self.使用本地服务 then
    return 本地服务:发送数据(序号,内容,数组转换)
  end
  return 回调:发送数据(序号,内容,数组转换)
end

function 客户端类:连接处理(ip,端口,账号,密码)
  self.使用本地服务 = false
  写入连接探针("连接处理 ip=" .. tostring(ip) .. " 端口=" .. tostring(端口) .. " 单机模式=" .. tostring(单机模式))
  if 单机模式 or 是否本地单机目标(ip, 端口) then
    local 本地ip, 本地端口 = 取单机连接参数(ip, 端口)
    self.连接结果=本地服务:连接(本地ip,本地端口,账号,密码)
    self.使用本地服务 = self.连接结果 == true
    当前状态 = self.连接结果 == true
    写入连接探针("本地连接结果=" .. tostring(self.连接结果) .. " 使用本地服务=" .. tostring(self.使用本地服务))
  else
    self.连接结果=回调:连接(ip,端口)
    写入连接探针("联机连接结果=" .. tostring(self.连接结果))
  end
  if self.连接结果==false then
    if 单机模式 then
      tp.提示:写入("#R/[codex]单机模式初始化失败，请检查本地单机服务或存档配置。")
    else
      tp.提示:写入("#R/[codex]连接服务器失败，请确认服务器是否在维护中或本机网络出现故障")
    end
  end
end

function 客户端类:重新连接2()
  --103.219.39.217",端口=8085
  if 单机模式 or self.使用本地服务 then
    return 单机重置本地服务("127.0.0.1",8088)
  end
  local 连接结果
  连接结果 = 回调:连接("127.0.0.1",8088)
  if 连接结果 then
    当前状态 = true
    self:发送数据(1.1,版本..fgc..系统参数.账号..fgc..系统参数.密码..fgc..f函数.取硬盘序列号())
    self:发送数据(4.1,系统参数.选中玩家id)--变成==1
    tp.提示:写入("#G/重连成功祝您游戏愉快！")

    tp.队伍数据={}
    if tp.窗口.队伍栏.可视 then
      tp.窗口.队伍栏:打开()
    end
  else
    重连计次=重连计次+1
    --print(重连计次)
    停止连接 = false
    -- if 重连计次>10 then
    -- f函数.信息框("尝试重连次数达到上限，请重新打开登录器登录","通知")
    -- 引擎.关闭()
    -- end
  end
end
function 客户端类:重新连接()
  if 单机模式 or self.使用本地服务 then
    return 单机重置本地服务()
  end
  local 连接结果
  连接结果 = 回调:连接(系统参数.服务器.ip,系统参数.服务器.端口)
  if 连接结果 then
    当前状态 = true
    self:发送数据(1.1,版本..fgc..系统参数.账号..fgc..系统参数.密码..fgc..f函数.取硬盘序列号())
    self:发送数据(4.1,系统参数.选中玩家id)--变成==1
    tp.提示:写入("#G/重连成功祝您游戏愉快！")
    tp.队伍数据={}
    if tp.窗口.队伍栏.可视 then
      tp.窗口.队伍栏:打开()
    end
  else


    --print(重连计次)
    停止连接 = false
    if os.time()-重连计时>60 then
    f函数.信息框("尝试重连次数达到上限，请重新打开登录器登录","通知")
    引擎.关闭()
    end
  end
end


function 客户端类:取状态(连接)
  if 单机模式 or self.使用本地服务 then
    return 本地服务.状态 ~= nil and 本地服务.状态.已连接 == true
  end
  return 回调:取状态(连接)
end

function 客户端类:断开(数据)
  if 单机模式 or self.使用本地服务 then
    当前状态 = false
    self.使用本地服务 = false
    return 本地服务:断开(数据)
  end
  return 回调:断开(数据)
end

function 客户端类:保存当前角色(数据)
  if 单机模式 or self.使用本地服务 then
    return 本地服务:保存当前角色(数据)
  end
  return false
end

function 客户端类:数据到达(序号,内容,时间)

end

return 客户端类
