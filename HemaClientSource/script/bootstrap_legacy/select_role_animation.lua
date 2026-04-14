
local 人物动画类 = class()

local txk = 引擎.取特殊头像
local mxs = 引擎.取大话模型
local insert = table.insert
local tonumber = tonumber
local pairs = pairs
local tq  = 引擎.鼠标弹起
local 临时资源
local 临时资源包
local qmxs = 引擎.取大话模型

local function 取模型名(模型)
  if type(模型) == "table" then
    模型 = 模型.造型 or 模型.模型 or 模型.shape_name or 模型.model_name
  end
  模型 = tostring(模型 or "")
  if 模型 == "" then
    模型 = "逍遥生"
  end
  return 模型
end

function 人物动画类:初始化(类型,根,模型)
  local 模型名 = 取模型名(模型)
  local q = mxs(模型名) or mxs("逍遥生") or mxs("剑侠客")
  local z = txk(模型名) or txk("逍遥生") or txk("剑侠客")
  if q == nil or z == nil then
    return
  end
    self.选择人物头像 = 根._按钮.创建(tp.资源:载入(z[10],"网易WDF动画",z[11]),0,0,4,true,true)
    self.动作="静立"
    self[self.动作] = 根.资源:载入(q[5],"网易WDF动画",q[1])
end

function 人物动画类:点击事件()
  if self[self.动作]:是否选中(鼠标.x,鼠标.y) and 引擎.鼠标弹起(左键) then
    return true
  end
end

function 人物动画类:更新(dt)
   self[self.动作]:更新(dt)
end

function 人物动画类:显示(x,y)
    self[self.动作]:显示(x,y)

end

return 人物动画类
