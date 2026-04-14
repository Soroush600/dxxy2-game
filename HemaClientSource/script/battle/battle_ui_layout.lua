local 战斗界面布局 = {}

local 道具栏分页坐标 = {
	[0] = {
		任务 = {366, 307},
		包裹1 = {366, 272},
	},
	[1] = {
		任务 = {366, 342},
		包裹1 = {366, 272},
		包裹2 = {366, 307},
	},
	[2] = {
		任务 = {366, 377},
		包裹1 = {366, 272},
		包裹2 = {366, 307},
		包裹3 = {366, 342},
	},
	[3] = {
		任务 = {366, 459},
		包裹1 = {366, 280},
		包裹2 = {366, 315},
		包裹3 = {366, 351},
		包裹4 = {366, 387},
		包裹5 = {366, 423},
	},
}

local function 取数值(值, 默认值)
	local 数字 = tonumber(值)
	if 数字 == nil then
		return 默认值
	end
	return 数字
end

function 战斗界面布局.取全局差值()
	return 取数值(rawget(_G, "全局游戏x差"), 0), 取数值(rawget(_G, "全局游戏y差"), 0)
end

function 战斗界面布局.取命令面板坐标()
	return 730, 185
end

function 战斗界面布局.取命令按钮坐标(单位类型, 序号)
	local 面板x, 面板y = 战斗界面布局.取命令面板坐标()
	local x差, y差 = 战斗界面布局.取全局差值()
	local x = 面板x - 30 + x差
	local y = 面板y + 4 + y差 / 5 * 3
	if 单位类型 == "召唤兽" then
		return x, y + 25 * (序号 + 2)
	end
	return x, y + 25 * (序号 - 1)
end

function 战斗界面布局.取窗口默认位置(名称)
	if 名称 == "法术栏" then
		return 172, 137
	elseif 名称 == "道具栏" then
		return 158, 50
	elseif 名称 == "自动栏" then
		return 350, 230
	elseif 名称 == "人物栏" then
		return 436, 64
	elseif 名称 == "人物抗性栏" then
		return 89, 222
	elseif 名称 == "召唤栏" then
		local 宽度 = 取数值(rawget(_G, "全局游戏宽度"), 840)
		return math.floor(宽度 / 2 - 213), 30
	end
	return 0, 0
end

function 战斗界面布局.取主场景控件坐标(名称)
	local 坐标 = {
		怨气 = {343, 5},
		怒气 = {401, 5},
		回合标题 = {14, 53},
		回合数字 = {32, 53},
		回合文本个位 = {40, 53},
		回合文本十位 = {58, 53},
		双管齐下 = {410, 335},
		观战按钮 = {740, 439},
		自动战斗按钮 = {780, 0},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取道具栏控件坐标(名称)
	local 坐标 = {
		关闭按钮 = {400, 9},
		整理按钮 = {250, 247},
		星录按钮 = {340, 247},
		解锁按钮 = {250, 193},
		存款按钮 = {190, 224},
		清包按钮 = {175, 193},
		当铺按钮 = {213, 193},
		摆摊按钮 = {250, 220},
		换装按钮 = {340, 220},
		金钱显示 = {91, 226},
		师贡显示 = {91, 251},
		人物模型 = {225, 155},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取道具栏分页坐标(转生, 名称)
	local 页面配置 = 道具栏分页坐标[取数值(转生, 0)] or 道具栏分页坐标[0]
	local 值 = 页面配置[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取召唤栏控件坐标(名称)
	local 坐标 = {
		关闭按钮 = {431, 11},
		上翻按钮 = {221, 81},
		下翻按钮 = {221, 283},
		抗性按钮 = {120, 300},
		召唤按钮 = {220, 435},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取召唤栏显示坐标(名称, 序号)
	if 名称 == "列表高亮" then
		return 52, 65 + 取数值(序号, 1) * 20
	elseif 名称 == "列表序号背景" then
		return 52, 66 + 取数值(序号, 1) * 20
	elseif 名称 == "列表名称" then
		return 72, 67 + 取数值(序号, 1) * 20
	elseif 名称 == "列表包围盒" then
		return 52, 67 + 取数值(序号, 1) * 20
	elseif 名称 == "模型预览" then
		return 340, 254
	elseif 名称 == "名称" then
		return 90, 333
	elseif 名称 == "等级" then
		return 90, 358
	elseif 名称 == "忠诚" then
		return 90, 383
	elseif 名称 == "亲密" then
		return 90, 406
	elseif 名称 == "气血" then
		return 298, 333
	elseif 名称 == "魔法" then
		return 298, 358
	elseif 名称 == "伤害" then
		return 298, 383
	elseif 名称 == "速度" then
		return 298, 406
	elseif 名称 == "技能图标" then
		return 426, 35 + 取数值(序号, 1) * 28
	elseif 名称 == "内丹图标" then
		return 240, 115 + 取数值(序号, 1) * 20
	elseif 名称 == "序号文字个位" then
		return 57, 68 + 取数值(序号, 1) * 20
	elseif 名称 == "序号文字十位" then
		return 54, 68 + 取数值(序号, 1) * 20
	end
	return 0, 0
end

function 战斗界面布局.取自动栏控件坐标(名称)
	local 坐标 = {
		取消按钮 = {31, 66},
		设置按钮 = {93, 66},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取自动栏显示坐标(名称)
	local 坐标 = {
		剩余回合标题 = {20, 13},
		人物标题 = {20, 32},
		召唤兽标题 = {20, 48},
		剩余回合值 = {85, 15},
		人物操作 = {79, 32},
		召唤兽操作 = {79, 48},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取人物栏控件坐标(名称)
	local 坐标 = {
		关闭按钮 = {330, 5},
		抗性按钮 = {258, 367},
		作坊按钮 = {258, 402},
		七十二变 = {52, 367},
		人物技能 = {52, 402},
		法宝按钮 = {164, 367},
		坐骑按钮 = {164, 402},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取人物栏显示坐标(名称)
	local 坐标 = {
		头像 = {68, 44},
		经验条 = {89, 317},
		名字 = {220, 35},
		数字ID = {220, 59},
		当前称谓 = {220, 155},
		帮派 = {220, 81},
		声望 = {220, 106},
		战绩 = {220, 130},
		潜力 = {293, 196},
		根骨 = {270, 222},
		灵性 = {270, 246},
		力量 = {270, 270},
		敏捷 = {270, 294},
		模型种族 = {60, 155},
		等级 = {89, 196},
		气血 = {89, 221},
		魔法 = {89, 244},
		伤害 = {89, 269},
		速度 = {89, 293},
		当前经验 = {89, 316},
		名字标签 = {181, 34},
		ID标签 = {181, 58},
		称谓标签 = {181, 155},
	}
	local 值 = 坐标[名称]
	if 值 == nil then
		return 0, 0
	end
	return 值[1], 值[2]
end

function 战斗界面布局.取命令按钮数量()
	return 9, 5
end

function 战斗界面布局.格式化坐标(x, y)
	return tostring(math.floor(取数值(x, 0))) .. "," .. tostring(math.floor(取数值(y, 0)))
end

return 战斗界面布局