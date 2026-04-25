function 取飞行驭器升级数据(类型,名称)
	local 总表={
	莲={"净心荷","定魂莲","画水尘莲","碧影琉璃台","金玉宝莲台"}
	,毯={"富贵锦","无妄锦","玲珑素锦","遮霞闭月锦","叠彩狮王锦"}
	,筝={"奔云燕","冰霓蝶","妙音彩鱼","紫蜈追梦筝","飞龙流珠席"}
	,云={"筋斗云","旋霜云","万象星云","电闪雷鸣云","五色祥云"}
	,羽={"轻鸿羽","藏虹羽","百灵风羽","青澜牵星羽","流冥翠羽"}
	,扇={"香叶扇","寒露扇","雕龙玉扇","春秋乾坤扇","火凰焚天扇"}}
	local 位置=0
	for i=1,#总表[类型] do
		if 名称==总表[类型][i] then
			位置=i+1
			break
		end
	end
	if 位置~=0 and 总表[类型][位置]~=nil then
		return 总表[类型][位置]
	end
	return 0
end

function 取随机飞行器(阶数,名称)
	local 飞行器={
		[1]={"净心荷","富贵锦","奔云燕","筋斗云","轻鸿羽","香叶扇"},
		[2]={"定魂莲","无妄锦","冰霓蝶","旋霜云","藏虹羽","寒露扇"},
		[3]={"画水尘莲","玲珑素锦","妙音彩鱼","万象星云","百灵风羽","雕龙玉扇"},
		[4]={"碧影琉璃台","遮霞闭月锦","紫蜈追梦筝","电闪雷鸣云","青澜牵星羽","春秋乾坤扇"},
		[5]={"金玉宝莲台","叠彩狮王锦","飞龙流珠席","五色祥云","流冥翠羽","火凰焚天扇"}}
	local 飞行器类型={"莲","毯","筝","云","羽","扇"}
	local 随机=取随机数(1,#飞行器[阶数])
	local 转换=飞行器[阶数][随机]
	while 转换==名称 do
		随机=取随机数(1,#飞行器[阶数])
		转换=飞行器[阶数][随机]
	end
	local 数据={名称=转换,类型=飞行器类型[随机]}
	return 数据
end
function 取受克制五行(五行)
	local 克制表={金="火",木="金",水="土",火="水",土="木"}
	return 克制表[五行]
end

function 取受增益五行(五行)
	local 克制表={金="土",木="水",水="金",火="木",土="火"}
	return 克制表[五行]
end

local function 确保物品数据库()
	if type(物品数据库) == "table" and type(物品数据库.数据) == "table" then
		return true
	end
	local ok, 模块 = pcall(require, "script/game_data_center/item_database")
	if ok and type(模块) == "table" and type(模块.创建) == "function" then
		local okCreate, 实例 = pcall(模块.创建, 模块)
		if okCreate and type(实例) == "table" and type(实例.数据) == "table" then
			物品数据库 = 实例
			return true
		end
	end
	return false
end

function 取大话物品数据(wd)
	if wd==nil then
			print("要求取一个空的物品")
		return
	end
	if not 确保物品数据库() then
		return
	end
	if 物品数据库.数据[wd]~=nil then
	    return 物品数据库.数据[wd]
	else
		local wds = {}
		wds[1] = wd.."是个未知物品,请通知管理员更新,谢谢!"
		wds[2] = 1
		wds[3] = 0
		wds[4] = 0
		wds[5] = 0
		wds[6] = 1
		wds[7] = 0
		wds[8] = 0
		wds[9] = 0
		wds[10] = 0
		wds[11] = "item.wdf"
		wds[12] = 0x00001594
		wds[13] = 0x00001595
		wds[14] = true
		return wds
	end
end