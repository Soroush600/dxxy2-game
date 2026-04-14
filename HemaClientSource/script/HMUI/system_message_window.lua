--======================================================================--
-- 左下系统消息窗：与右侧聊天窗互斥显示
--======================================================================--
local 系统类_系统消息窗 = class()

local insert = table.insert
local remove = table.remove
local mousea = 引擎.鼠标按下

local function isSystemChannel(channel)
    channel = tostring(channel or "")
    return channel == "系统" or channel == "xt" or channel == "信息" or channel == "xx"
end

function 系统类_系统消息窗:初始化(根)
    self.ID = 90
    self.x = 14
    self.y = 全局游戏高度 - 240
    self.xx = 0
    self.yy = 0
    self.注释 = "系统消息窗口"
    self.可视 = not (外部分屏 == true)
    self.鼠标 = false
    self.焦点 = false
    self.可移动 = false
    self.模式 = "系统"
    self.消息记录 = {}
    self.资源组 = {}

    local 按钮 = 根._按钮
    local 自适应 = 根._dh自适应1

    self.资源组[1] = 自适应.创建(6, 1, 360, 200, 3, 9)
    self.资源组[2] = 按钮(自适应.创建(6, 1, 58, 20, 3, 9), 0, 0, 1, true, true, "系统")
    self.资源组[3] = 按钮(自适应.创建(6, 1, 58, 20, 3, 9), 0, 0, 1, true, true, "信息")
    self.资源组[4] = 按钮(自适应.创建(6, 1, 58, 20, 3, 9), 0, 0, 1, true, true, "全部")
    self.资源组[5] = 按钮(自适应.创建(6, 1, 58, 20, 3, 9), 0, 0, 1, true, true, "返回")
    self.资源组[6] = 按钮(自适应.创建(6, 1, 58, 20, 3, 9), 0, 0, 1, true, true, "关闭")

    self.资源组[2]:置偏移(12, 6)
    self.资源组[3]:置偏移(76, 6)
    self.资源组[4]:置偏移(140, 6)
    self.资源组[5]:置偏移(204, 6)
    self.资源组[6]:置偏移(268, 6)
    for i = 2, 6 do
        self.资源组[i]:绑定窗口_(self.ID)
    end

    tp = 根
end

function 系统类_系统消息窗:打开()
    if self.可视 then
        return
    end
    self.可视 = true
    if tp and tp.窗口 and tp.窗口.消息框 and type(tp.窗口.消息框.设置右侧信息视图可视) == "function" then
        tp.窗口.消息框:设置右侧信息视图可视(false)
    end
end

function 系统类_系统消息窗:关闭()
    self.可视 = false
end

function 系统类_系统消息窗:接收消息(文本, 频道, 超链)
    tp.系统消息缓存 = tp.系统消息缓存 or {}
    insert(tp.系统消息缓存, {
        文本 = tostring(文本 or ""),
        频道 = tostring(频道 or "系统"),
        超链 = 超链,
    })
    while #tp.系统消息缓存 > 120 do
        remove(tp.系统消息缓存, 1)
    end
    if isSystemChannel(频道) and not self.可视 then
        self:打开()
    end
end

function 系统类_系统消息窗:取消息列表()
    local all = tp and tp.系统消息缓存 or {}
    local list = {}
    for i = #all, 1, -1 do
        local item = all[i]
        local channel = tostring(item.频道 or "")
        local show = false
        if self.模式 == "全部" then
            show = true
        elseif self.模式 == "信息" then
            show = channel == "信息" or channel == "xx"
        else
            show = channel == "" or channel == "系统" or channel == "xt"
        end
        if show then
            list[#list + 1] = item
        end
        if #list >= 6 then
            break
        end
    end
    return list
end

function 系统类_系统消息窗:显示(dt, x, y)
    if not self.可视 then
        return
    end

    self.y = 全局游戏高度 - 240
    self.焦点 = false
    if tp and tp.字体表 and tp.字体表.普通字体 then
        love.graphics.setFont(tp.字体表.普通字体)
    end

    self.资源组[1]:显示(self.x, self.y)
    for i = 2, 6 do
        self.资源组[i]:更新(x, y)
    end

    self.资源组[2]:显示(self.x + 12, self.y + 6)
    self.资源组[3]:显示(self.x + 76, self.y + 6)
    self.资源组[4]:显示(self.x + 140, self.y + 6)
    self.资源组[5]:显示(self.x + 204, self.y + 6)
    self.资源组[6]:显示(self.x + 268, self.y + 6)

    if self.资源组[2]:事件判断() then
        self.模式 = "系统"
    elseif self.资源组[3]:事件判断() then
        self.模式 = "信息"
    elseif self.资源组[4]:事件判断() then
        self.模式 = "全部"
    elseif self.资源组[5]:事件判断() then
        self:打开()
        return
    elseif self.资源组[6]:事件判断() then
        self:关闭()
        return
    end

    local list = self:取消息列表()
    local baseX = self.x + 12
    local baseY = self.y + 34
    local lineHeight = 20
    local maxWidth = 330

    love.graphics.setColor(1, 0.88, 0.52, 1)
    love.graphics.print("系统消息", baseX, self.y + 10)
    love.graphics.setColor(1, 1, 1, 0.95)
    for i, item in ipairs(list) do
        local channel = tostring(item.频道 or "系统")
        local color = {1, 1, 1, 0.95}
        if channel == "系统" or channel == "xt" then
            color = {1, 0.92, 0.45, 0.98}
        elseif channel == "信息" or channel == "xx" then
            color = {0.8, 0.95, 1, 0.98}
        end
        love.graphics.setColor(color)
        love.graphics.printf(string.format("[%s] %s", channel, tostring(item.文本 or "")), baseX, baseY + (i - 1) * lineHeight, maxWidth, "left")
    end

    if self.资源组[1]:是否选中(x, y) then
        tp.按钮焦点 = true
    end
end

return 系统类_系统消息窗
