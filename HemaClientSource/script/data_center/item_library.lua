------------总类
--1道具:分类--1材料
--2装备:分类-1披风2帽子3武器4衣服5挂坠6鞋子7面具8项链9戒指10腰带11护符
	--分类3子类 1刀 2剑 3枪 4棒 5钩 6鞭 7斧 8拳 9扇 10锤 11书 12爪 13环 14幡 15飘
--3召唤道具:分类--1内丹--亲密丹
--5变身卡:分类--1变身卡2属性卡
--6任务道具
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

function 引擎.取大话物品(wd)
	if wd==nil then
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
		return wds
	end
end

