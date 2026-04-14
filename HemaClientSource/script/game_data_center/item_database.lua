-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-06-30 13:39:20
-- @最后修改来自: baidwwy
-- @Last Modified time: 2021-07-02 16:14:09
local 物品数据库 = class(require("script/item_library/item_database_load_equipment"),require('script/item_library/item_database_load_transform_card'),require('script/item_library/item_database_load_item'))
function 物品数据库:初始化()
	self.数据={}
	self:物品数据库_加载装备()
	self:物品数据库_加载道具()
	self:物品数据库_加载变身卡()
end

return 物品数据库
