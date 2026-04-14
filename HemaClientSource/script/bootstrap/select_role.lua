local 选择角色 = class()
local bs = require("script/resources/backend_selector")
local _isLove = bs.isLoveBackend()

local tp
local qtx = 引擎.取大话头像
local mouseb = 引擎.鼠标按下
local qmx = 引擎.取大话模型
--local qzd = 引擎.取战斗模型
local function 规范化账号名(账号)
  local 值 = tostring(账号 or "")
  值 = 值:gsub("^%s+", ""):gsub("%s+$", "")
  if fgc ~= nil and fgc ~= "" then
    local 标记 = tostring(fgc)
    while 值:sub(1, #标记) == 标记 do
      值 = 值:sub(#标记 + 1)
    end
    while 值:sub(-#标记) == 标记 do
      值 = 值:sub(1, #值 - #标记)
    end
  end
  值 = 值:gsub("^[@%+]+", ""):gsub("[@%+]+$", "")
  return 值
end

local function 取当前账号()
  local 原账号 = type(系统参数) == "table" and 系统参数.账号 or ""
  local 账号 = 规范化账号名(原账号)
  if 账号 == "" then
    return nil
  end
  return 账号
end

local function 取配置路径()
  return (程序目录 or ".\\") .. "配置.ini"
end

local function 取角色记录键()
  local 账号 = 取当前账号()
  if 账号 == nil then
    return nil
  end
  return "最后选中角色_" .. 账号
end

local function 读取上次选中角色ID()
  local 键 = 取角色记录键()
  local 值 = nil
  if 键 ~= nil then
    值 = tonumber(f函数.读配置(取配置路径(), "账号信息", 键)) or nil
  end
  if 值 ~= nil and 值 > 0 then
    return 值
  end
  return nil
end

local function 保存上次选中角色ID(角色ID)
  local 值 = tonumber(角色ID or 0) or 0
  if 值 <= 0 then
    return
  end
  local 键 = 取角色记录键()
  if 键 ~= nil then
    f函数.写配置(取配置路径(), "账号信息", 键, tostring(值))
  end
end

local function 取角色ID(角色)
  if type(角色) ~= "table" then
    return nil
  end
  return tonumber(角色.id or 角色.数字id or 角色.角色ID or 角色.ID)
end

local function 取角色造型(角色)
  if type(角色) == "string" then
    return 角色 ~= "" and 角色 or nil
  elseif type(角色) ~= "table" then
    return nil
  end
  local 造型 = 角色.造型 or 角色.模型 or 角色.shape_name or 角色.model_name
  if type(造型) == "string" and 造型 ~= "" then
    return 造型
  end
  return nil
end

function 选择角色:初始化(根)
  local 资源 = 根.资源
  tp = 根
  self.背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000172)
  self.背景1=资源:载入('dhxui.wdf',"网易WDF动画",0x00000034)
  self.背景2=资源:载入('dhxui.wdf',"网易WDF动画",0x00000171)
  local 按钮 = 根._按钮
  self.返回 = 按钮.创建(根.资源:载入('dhxui.wdf',"网易WDF动画",0x00000003),0,0,1,true,true)
  self.创建 = 按钮.创建(资源:载入('Interface.wdf',"网易WDF动画",0x00001001),0,0,3,true,true)
  self.进入 = 按钮.创建(根.资源:载入('dhxui.wdf',"网易WDF动画",0x00000436),0,0,1,true,true)
  self.头像框={}
  self.位置参数 = {}
  self.选择人物 = false
  self.角色数据={}
  self.角色信息={}
  self.角色选中号码=0
  self.角色选中=1
  self.事件 = false
  self.焦点 = false
  self.开启 = false
  self.编号 = 编号
  self.双击 = nil
  self.时间 = 0
  self.头像显示={[1]={x=580,y=55},[2]={x=580,y=130},[3]={x=580,y=200},[4]={x=580,y=270},[5]={x=580,y=340},[6]={x=580,y=410}}
end

function 选择角色:更新(dt)

end

function 选择角色:显示(dt,x,y)
  self.背景2:更新(dt)
  self.背景:显示(0,0)
  self.背景1:显示(0,0)
  self.背景2:显示(0,0)
  self.返回:更新(x,y)
  self.进入:更新(x,y)
  self.创建:更新(x,y)
  self.返回:显示(22,680)
  self.进入:显示(440,510)
 -- self.测试:显示(440,110)
  local 位置参数=#self.角色数据
  if self.角色选中号码 == 0 and 位置参数 > 0 then
    self.角色选中号码 = 1
    self.角色选中 = 1
  end
  if 位置参数<1 then
    tp.提示:写入("#Y/请先创建一个喜欢的角色")
    tp.创建:置形象(1)
    客户端:发送数据(2)
  end
  if 快捷进入 then

    local 角色ID = 取角色ID(self.角色信息[1])
    if 角色ID ~= nil then
      保存上次选中角色ID(角色ID)
      系统参数.选中玩家id = 角色ID
      客户端:发送数据(4, 角色ID)
    end

  end
  for n=1,位置参数 do
    if n==self.角色选中号码 then
    self.位置参数[n]=920
    else
    self.位置参数[n]=960
    end
    self.角色数据[n].选择人物头像:更新(x,y,self.角色选中号码~=n)
    self.角色数据[n].选择人物头像:显示(730,95+(n-1)*76)
    if self.角色数据[n].选择人物头像:事件判断() then
      self.角色选中号码=n
      local 角色ID = 取角色ID(self.角色信息[n])
      if 角色ID ~= nil then
        保存上次选中角色ID(角色ID)
      end
    end
    if self.角色选中号码==n then
      if 引擎.鼠标弹起(0) then
        if self.双击 == nil then
          self.事件 = true
          self.双击 = 1
          self.角色选中=self.角色选中号码
        else
          self.事件 = nil
          self.载入 = 1
        end
      end
      if self.双击 == 1 then
        self.时间 = self.时间 + 1
        if self.时间 >= 16 then
          self.双击 = nil
          self.时间 = 0
        end
      end
      if self.载入 ~= nil then
        if self.角色选中~=self.角色选中号码 then
          self.双击 = nil
          self.时间 = 0
          self.载入 = nil
          return
        else
            local 角色ID = 取角色ID(self.角色信息[self.角色选中号码])
            if 角色ID == nil then
              提示("#Y/当前角色数据不完整，无法进入游戏")
              self.载入 = nil
              return
            end
            保存上次选中角色ID(角色ID)
            系统参数.选中玩家id = 角色ID
            客户端:发送数据(4, 角色ID)
            全局界面元素 = 读配置("./config.ini","mhxy","风格")
            --if 全局界面元素=="经典红木" then
            --tp.窗口.提示确认1:打开("解锁")
            --elseif 全局界面元素=="水墨江山" then
            --tp.窗口.提示确认:打开("解锁")
            --end
            引擎.停止视频()
            self.载入 = nil
        end
      end
    end


    if n==位置参数 then
      self.创建:显示(700,95+(n)*76)
    end
    tp.字体表.大话字体:显示(self.位置参数[n],110+(n-1)*75,tostring(self.角色信息[n].名称 or ""))
    tp.字体表.大话字体:显示(self.位置参数[n],140+(n-1)*76,tostring(tonumber(self.角色信息[n].等级 or 0) or 0) .. "级")
    if self.角色信息[n].飞升~=nil then
     tp.字体表.大话字体:显示(self.位置参数[n],127+(n-1)*75,"飞升")
    else
     tp.字体表.大话字体:显示(self.位置参数[n],127+(n-1)*75,tostring(tonumber(self.角色信息[n].转生 or 0) or 0).."转")
    end
  end
  if self.角色选中号码~=0 then
    if self.角色信息[self.角色选中号码].转生==0 then
      tp.字体表.大话字体1号:置颜色(绿色)
    elseif self.角色信息[self.角色选中号码].转生==1 then
      tp.字体表.大话字体1号:置颜色(0xffcf7c29)
    elseif self.角色信息[self.角色选中号码].转生==2 then
      tp.字体表.大话字体1号:置颜色(0xff27c1cf)
    elseif self.角色信息[self.角色选中号码].转生==3 then
      tp.字体表.大话字体1号:置颜色(0xffd02727)
    end
    if self.角色信息[self.角色选中号码].飞升~=nil then
      tp.字体表.大话字体1号:置颜色(ARGB(200,75,0,108))
    end
    tp.字体表.大话字体1号:显示(485,485,self.角色信息[self.角色选中号码].名称)
    self.角色数据[self.角色选中号码]:更新(dt)
    self.角色数据[self.角色选中号码]:显示(510,475)
  end
  if self.创建:事件判断() then
    --tp.创建:置形象(1)
    客户端:发送数据(2)
  elseif self.返回:事件判断() then
    self.焦点 = 0
    self.上一焦点 = 0
    self.角色选中号码=0
    if _isLove then
      tp.进程 = 3
    else
      tp.进程 = 7
      tp.登陆.账号输入框:置可视(true,true)
      tp.登陆.密码输入框:置可视(true,true)
      系统退出=true
    end

  elseif self.进入:事件判断() then
    if self.角色选中号码==0 then
      提示("#Y/请先选择一个角色")
      return 0
    else
      local 角色ID = 取角色ID(self.角色信息[self.角色选中号码])
      if 角色ID == nil then
        提示("#Y/当前角色数据不完整，无法进入游戏")
        return 0
      end
      保存上次选中角色ID(角色ID)
      系统参数.选中玩家id = 角色ID
      客户端:发送数据(4, 角色ID)
      全局界面元素 = 读配置("./config.ini","mhxy","风格")
      --if 全局界面元素=="经典红木" then
      --tp.窗口.提示确认1:打开("解锁")
      --elseif 全局界面元素=="水墨江山" then
      --tp.窗口.提示确认:打开("解锁")
      --end
      引擎.停止视频()
    end
  end
end

function 选择角色:添加角色信息(信息)
  self.角色数据={}
  self.角色信息={}
  self.包围盒={}
  local 上次选中角色ID = 读取上次选中角色ID()
  local 默认选中序号 = 0
  for n=1,#信息 do
    local 角色造型 = 取角色造型(信息[n])
    self.角色数据[n]= require("script/bootstrap/select_role_animation")(1,tp,角色造型) --信息[n].武器数据
    self.角色信息[n]=信息[n]
    self.角色信息[n].id = 取角色ID(self.角色信息[n])
    self.角色信息[n].造型 = self.角色信息[n].造型 or 角色造型
    self.角色信息[n].模型 = self.角色信息[n].模型 or 角色造型
    self.包围盒[n]  = require("gge_bounding_box")(0,0,200,45)
    if 上次选中角色ID ~= nil and self.角色信息[n].id == 上次选中角色ID then
      默认选中序号 = n
    end
  end
  if 默认选中序号 == 0 and #信息 > 0 then
    默认选中序号 = 1
  end
  self.角色选中号码 = 默认选中序号
  self.角色选中 = 默认选中序号
  if 默认选中序号 > 0 then
    local 角色ID = 取角色ID(self.角色信息[默认选中序号])
    if 角色ID ~= nil then
      系统参数.选中玩家id = 角色ID
      if 上次选中角色ID == nil then
        保存上次选中角色ID(角色ID)
      end
    end
  end
  --tp.进程 = 2
  tp.选中窗口 = nil
end

return 选择角色



