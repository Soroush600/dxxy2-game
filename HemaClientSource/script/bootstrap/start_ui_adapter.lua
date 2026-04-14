local floor = math.floor
local min = math.min

local 设计宽度 = 1024
local 设计高度 = 720

local function 取启动界面适配参数()
	local 窗口宽度 = tonumber(全局游戏宽度 or 800) or 800
	local 窗口高度 = tonumber(全局游戏高度 or 600) or 600
	local 缩放 = min(窗口宽度 / 设计宽度, 窗口高度 / 设计高度)
	if 缩放 <= 0 then
		缩放 = 1
	end
	local 显示宽度 = floor(设计宽度 * 缩放 + 0.5)
	local 显示高度 = floor(设计高度 * 缩放 + 0.5)
	local 偏移x = floor((窗口宽度 - 显示宽度) / 2 + 0.5)
	local 偏移y = floor((窗口高度 - 显示高度) / 2 + 0.5)
	local 轴心x = 0
	local 轴心y = 0
	if 缩放 ~= 1 then
		轴心x = 偏移x / (1 - 缩放)
		轴心y = 偏移y / (1 - 缩放)
	end
	return {
		设计宽度 = 设计宽度,
		设计高度 = 设计高度,
		窗口宽度 = 窗口宽度,
		窗口高度 = 窗口高度,
		scale = 缩放,
		x = 偏移x,
		y = 偏移y,
		w = 显示宽度,
		h = 显示高度,
		pivot_x = 轴心x,
		pivot_y = 轴心y,
	}
end

local function 适配坐标(适配参数, x, y)
	return floor(适配参数.x + x * 适配参数.scale + 0.5), floor(适配参数.y + y * 适配参数.scale + 0.5)
end

local function 适配尺寸(适配参数, w, h)
	return floor((w or 0) * 适配参数.scale + 0.5), floor((h or 0) * 适配参数.scale + 0.5)
end

local function 适配矩形(适配参数, x, y, w, h)
	local 左, 上 = 适配坐标(适配参数, x, y)
	local 宽, 高 = 适配尺寸(适配参数, w, h)
	return 左, 上, 左 + 宽, 上 + 高, 宽, 高
end

local function 安全置变换矩阵(...)
	if type(引擎) == "table" and type(引擎.置变换矩阵) == "function" then
		引擎.置变换矩阵(...)
	end
end

local function 开始启动界面缩放(适配参数)
	if 适配参数.scale ~= 1 then
		安全置变换矩阵(适配参数.pivot_x, 适配参数.pivot_y, 0, 0, 0, 适配参数.scale, 适配参数.scale)
	end
end

local function 结束启动界面缩放()
	安全置变换矩阵(0, 0, 0, 0, 0, 0, 0)
end

return {
	取启动界面适配参数 = 取启动界面适配参数,
	适配坐标 = 适配坐标,
	适配尺寸 = 适配尺寸,
	适配矩形 = 适配矩形,
	开始启动界面缩放 = 开始启动界面缩放,
	结束启动界面缩放 = 结束启动界面缩放,
}
