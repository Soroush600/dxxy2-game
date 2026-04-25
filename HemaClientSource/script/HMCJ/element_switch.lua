local 切换元素进行中 = false
local function makeDialogStub()
	return {
		__单机桩 = true,
		可视 = false,
		显示 = function() end,
		打开 = function() end,
		关闭 = function() end,
		文本 = function() end,
		下一页 = function() end,
		事件解析 = function() end,
		检查点 = function() return false end,
		选项解析 = function() end,
		初始移动 = function() end,
		开始移动 = function() end,
		剧情对话回调 = function() end,
	}
end

function 切换元素()
	if 切换元素进行中 then
		return
	end
	切换元素进行中 = true
	local ok, err = xpcall(function()
		tp.进程=10
		if 全局界面元素=="经典红木" then
		tp.窗口.人物框=require("script/HMCJ/character_frame").创建(tp)
		tp.窗口.时辰=require("script/HMCJ/time_indicator").创建(tp)
    	tp.窗口.小地图 = require("script/HMCJ/mini_map").创建(tp)--ID1
		if love ~= nil and love.graphics ~= nil then
			tp.窗口.对话栏 = makeDialogStub()
		else
			tp.窗口.对话栏 = require("script/HMCJ/dialog_bar").创建(tp)
		end
		tp.窗口.文本栏 = require("script/display/text_bar_1").创建(tp)
		tp.窗口.人物框 = require("script/HMCJ/character_frame").创建(tp)
		tp.窗口.消息框 = require("script/HMCJ/chat_box").创建(tp)
		tp.窗口.快捷技能栏 = require("script/HMCJ/quick_skill_bar").创建(tp)
		tp.窗口.任务追踪栏 = require("script/HMCJ/quest_tracker_bar").创建(tp)
		tp.窗口.底图框 = require("script/HMCJ/bottom_frame").创建(tp)
		tp.窗口.人物状态栏 = require("script/HMUI/character_status_bar").创建(tp)
		tp.窗口.抗性栏 = require("script/HMUI/resistance_bar").创建(tp)
		tp.窗口.道具行囊 = require("script/HMUI/item_bag").创建(tp)
		tp.窗口.召唤兽属性栏 = require("script/HMUI/summon_status_bar").创建(tp)
		tp.窗口.宝宝抗性栏 = require("script/HMUI/pet_resistance_bar").创建(tp)
		tp.窗口.宝宝技能栏 = require("script/HMUI/pet_skill_bar").创建(tp)
		tp.窗口.人物技能栏 = require("script/HMUI/character_skill_bar").创建(tp)
		tp.窗口.队伍栏 = require("script/HMUI/team_bar").创建(tp)
		tp.窗口.队伍申请表 = require("script/HMUI/team_request_list").创建(tp)
		tp.窗口.世界大地图= require("script/HMCJ/world_map").创建(tp)
		tp.窗口.作坊总管= require("script/HMUI/workshop_manager").创建(tp)
		tp.窗口.作坊= require("script/HMUI/workshop").创建(tp)
		tp.窗口.炼化通知= require("script/HMUI/refining_result_panel").创建(tp)
		tp.窗口.商城= require("script/HMUI/mall").创建(tp)
		tp.窗口.七十二变= require("script/HMUI/transformation_panel").创建(tp)
		tp.窗口.灵宝= require("script/HMUI/spirit_treasure").创建(tp)
		tp.窗口.坐骑= require("script/HMUI/mount").创建(tp)
		tp.窗口.转生= require("script/HMUI/rebirth_ui").创建(tp)
		tp.窗口.今世来生= require("script/HMUI/karma_panel").创建(tp)
		tp.窗口.召唤兽物品栏= require("script/HMUI/summon_item_bar").创建(tp)
		tp.窗口.系统设置= require("script/HMUI/settings").创建(tp)
		tp.窗口.内丹= require("script/HMUI/neidan_panel").创建(tp)
		tp.窗口.退出游戏= require("script/HMUI/exit_game").创建(tp)
		tp.窗口.好友列表= require("script/HMUI/friend_list").创建(tp)
		tp.窗口.任务栏 = require("script/HMUI/quest_bar").创建(tp)
		tp.窗口.仙器炼化 = require("script/HMUI/celestial_refining").创建(tp)
		tp.窗口.打造界面 = require("script/HMUI/forge_ui").创建(tp)
		tp.窗口.表情窗口 = require("script/HMUI/emoji_window").创建(tp)
		tp.窗口.确认购买 = require("script/HMUI/confirm_purchase").创建(tp)
		tp.窗口.给予 = require("script/HMUI/give_item").创建(tp)
		tp.窗口.变身卡商店 = require("script/HMUI/transform_card_shop").创建(tp)
		tp.窗口.商店 = require("script/HMUI/shop").创建(tp)
		tp.窗口.摊位出售 = require("script/HMUI/stall_sell_class").创建(tp)
		tp.窗口.摊位购买 = require("script/HMUI/stall_buy_class").创建(tp)
		tp.窗口.交易 = require("script/HMUI/trade_class").创建(tp)
		tp.窗口.移交队长通知 = require("script/HMUI/captain_notice").创建(tp)
		tp.窗口.召唤兽提示栏 = require("script/HMUI/summon_prompt_class").创建(tp)
		tp.窗口.当铺 = require("script/HMUI/pawn_shop").创建(tp)
		tp.窗口.坐骑技能 = require("script/HMUI/mount_skill").创建(tp)
		tp.窗口.帮派 = require("script/HMUI/guild").创建(tp)
		tp.窗口.入帮申请 = require("script/HMUI/guild_apply").创建(tp)
		tp.窗口.召唤兽染色 = require("script/HMUI/summon_dyeing").创建(tp)
		tp.窗口.炼妖 = require("script/HMUI/alchemy_ui").创建(tp)
		tp.窗口.支援列表 = require("script/HMUI/support_list").创建(tp)
		tp.窗口.王元宝商店 = require("script/HMUI/wang_yuanbao_shop").创建(tp)
		tp.窗口.称谓 = require("script/HMUI/title_panel").创建(tp)
		tp.窗口.好友查看 = require("script/HMUI/friend_view").创建(tp)
		tp.窗口.好友消息 = require("script/HMUI/friend_info").创建(tp)
		tp.窗口.屏蔽频道 = require("script/HMUI/channel_block").创建(tp)
		tp.窗口.兑换商店 = require("script/HMUI/exchange_shop").创建(tp)
		tp.窗口.拆分 = require("script/HMUI/split_dialog").创建(tp)
		tp.窗口.输入栏 = require("script/HMUI/input_bar").创建(tp)
		tp.窗口.输入栏2 = require("script/HMUI/input_bar_2").创建(tp)
		tp.窗口.皇宫挑战 = require("script/HMUI/palace_challenge").创建(tp)
		tp.窗口.查找好友 = require("script/HMUI/find_friend").创建(tp)
		tp.窗口.召唤兽仓库 = require("script/HMUI/summon_storage").创建(tp)
		tp.窗口.宝石处理 = require("script/HMUI/gem_processing").创建(tp)
		tp.窗口.装备镶嵌 = require("script/HMUI/equipment_inlay").创建(tp)
		tp.窗口.排行榜 = require("script/HMUI/ranking_list").创建(tp)
		tp.窗口.孩子界面 = require("script/HMUI/child_ui").创建(tp)
		tp.窗口.宝宝装备打造 = require("script/HMUI/pet_equipment_forge").创建(tp)
		tp.窗口.宝宝装备重铸 = require("script/HMUI/pet_equipment_recast").创建(tp)
		tp.窗口.孩子技能 = require("script/HMUI/child_skill").创建(tp)
		tp.窗口.日历 = require("script/HMUI/calendar").创建(tp)
		tp.窗口.组合输入框 = require("script/scene/composite_input_box_1").创建(tp)
		tp.窗口.一键召唤 = require("script/HMUI/one_click_summon").创建(tp)
		tp.窗口.天梯 = require("script/ui/ladder").创建(tp)
		tp.窗口.存款 = require("script/HMUI/deposit").创建(tp)
		tp.窗口.取款 = require("script/HMUI/withdraw").创建(tp)
		tp.窗口.飞行驭器= require("script/HMUI/flying_mount").创建(tp)
		tp.窗口.累计充值= require("script/HMUI/cumulative_recharge_ui").创建(tp)
		tp.窗口.修改名称= require("script/HMUI/rename_settings").创建(tp)
		tp.窗口.帮派修正宗旨= require("script/HMUI/guild_notice_edit").创建(tp)
		tp.窗口.地煞星 = require("script/HMUI/evil_star").创建(tp)
		tp.窗口.星符重铸 = require("script/HMUI/star_talisman_recast").创建(tp)
		tp.窗口.星芒兑换 = require("script/HMUI/star_glow_exchange").创建(tp)
		tp.窗口.快捷积分商店 = require("script/HMUI/quick_points").创建(tp)
		tp.窗口.快捷日常 = require("script/HMUI/quick_daily").创建(tp)
		tp.窗口.烧香界面 = require("script/HMUI/incense_ui").创建(tp)
		tp.窗口.月卡 = require("script/HMCJ/monthly_card").创建(tp)
		战斗类=require("script/battle/battle_scene_legacy")(tp)
		tp.提示 = require("script/display/prompt_class_1").创建(tp)
		tp.喊话 = require("script/display/shout_1").创建(tp)
		tp.提示框 = tp._dh自适应1.创建(6,1,1,1,3,9)
    	tp.大话提示框 = tp._dh自适应1.创建(6,1,1,1,3,9)
    	tp.取消自动=tp._按钮(tp._dh自适应1.创建(12,4,100,26,1,3),0,0,3,nil,nil,"关闭寻怪")
    	tp.取消自动:置偏移(5,-3)
    	tp.队伍格子确定_ = tp.资源:载入('dhsz.wdf',"网易WDF动画",0x00000105)
    	摊位=tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000031)
		tp.窗口.时辰:刷新()
		end

		tp.进程=4
	end, debug.traceback)
	切换元素进行中 = false
	if not ok then
		error(err)
	end
end
