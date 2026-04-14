


--=================,=====================================================--
local 场景类_对话栏 = class()
local bw = require("gge_bounding_box")
local floor = math.floor
local ceil = math.ceil
local insert = table.insert
local remove = table.remove
local format = string.format
local random = 引擎.取随机整数
local tp
local max = math.max
local tx = 引擎.取大话头像
local sort = table.sort
local mousea = 引擎.鼠标按住
local mouseb = 引擎.鼠标弹起
local insert = insert
local qbb = 引擎.取宝宝
local zts
local _isLoveBackend = (love ~= nil and love.graphics ~= nil)
if _isLoveBackend then
	local function makeDialogStub()
		return {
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
	return {
		创建 = function()
			return makeDialogStub()
		end,
	}
end
function 场景类_对话栏:初始化(根)
	self.ID = 2
	self.x = 127
	self.y = 300
	self.xx = 0
	self.yy = 0
	self.注释 = "对话栏"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	tp = 根
	local 资源 = tp.资源
	self.背景窗口 = 资源:载入('dhdh.wdf',"网易WDF动画",0x6286E0B4)
	self.背景窗口2 = 资源:载入('dhdh.wdf',"网易WDF动画",0xF89BABE0)
	self.状态=1
	self.头像 = ""
	self.名称 = ""
	self.头像宽度 = 0
	self.头像高度 = 0
	self.文本高度 = 0
	self.选项 = {}
	self.记录文本 = {}
	self.丰富文本 = 根._丰富文本(500,120)
	self.窗口时间 = 0
	self.坐标 = 0
	self.关闭事件 = false
	self.接触按钮 = false
	self.缓冲时间 = 0 -- 都有缓冲时间，避免重复点击
	self.模型头像 = ""
	zts = tp.字体表.普通字体
end

function 场景类_对话栏:打开()
	if _isLoveBackend then
		self.可视 = false
		return
	end
	if self.可视 then
		self.丰富文本:清空()
		self.选项 = {}
		self.记录文本 = {}
		self.可视 = false
		self.模型头像 = nil
		self.第二列 = nil
		self.第三列 = nil
		self.第四列 = nil
		--self.剧情=nil
		self.文本内容 = nil
		tp.场景.事件选中 = false
		if self.剧情~=nil then
		    self:剧情对话回调(self.剧情)
		end
	else
	    tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end
function 场景类_对话栏:剧情对话回调(剧情)
	local tx = tp.队伍[1].模型
	local mc = tp.队伍[1].名称
	local dh
	local xx

	if 剧情==0 then
		dh = "果然一切都是当年的样子，渔村、村长、海岛……#89"
		self:文本(tx,mc,dh,nil,nil,1)
	elseif 剧情==1 then
		tx ="日用百货"
		dh = "哈哈#89村长也是很是思念你#98，他正在渔村(33.27)等你。"
		self:文本(tx,mc,dh,nil,nil,2)
	elseif 剧情==2 then
		dh = "好的，我现在就去找村长#98"
		self:文本(tx,mc,dh)
	elseif 剧情==4 then
		dh = "好的，有需要我会去看#35。"
		self:文本(tx,mc,dh,nil,nil,4.1)
	elseif 剧情==4.1 then
		tx ="日用百货"
		dh = "快去探望(112.89)看望江湖郎中。"
		self:文本(tx,mc,dh)
	elseif 剧情==5 then
		tx ="日用百货"
		dh = "听说服装店老板(165.51)为你准备了惊喜，快读看看是什么#35。"
		self:文本(tx,mc,dh)
	elseif 剧情==6 then
		dh = "谢谢老板的好意，后会有期！#11"
		self:文本(tx,mc,dh,nil,nil,6.1)
	elseif 剧情==6.1 then
		tx ="日用百货"
		dh = "昨日上千万，今日穷光蛋。#83坐标(40.117)的乞丐以前是个很豪横的富豪，最后因为赌博，一夜之间就成了乞丐，给他100两银子可怜可怜他#136。"
		self:文本(tx,mc,dh)
	elseif 剧情==8 then
		dh = "哈哈谢谢老板，我会常来看你的#98。"
		self:文本(tx,mc,dh,nil,nil,8.1)
	elseif 剧情==8.1 then
		tx ="日用百货"
		dh = "找到#Y/东海渔村(45.16)#G/情花仙子#W/，看看他想对有什么说的。"
		self:文本(tx,mc,dh)
	elseif 剧情==9 then
		tx ="日用百货"
		dh = "找到#Y/东海渔村(161.146)#W/的#G/渔夫。"
		self:文本(tx,mc,dh)
	elseif 剧情==10 then
		tx ="日用百货"
		dh = "#24有人托长安桥头那个遇难路人，打听你的下落，去看看发生了什么事情#35！"
		self:文本(tx,mc,dh)
	elseif 剧情=="要账" then
		dh = "这么痛快就把银票给了,看来不能过手瘾了！#4"
		self:文本(tx,mc,dh)
	elseif 剧情==11 then
		dh = "我没说要抓你，正相反，我要助你一臂之力。#24"
		self:文本(tx,mc,dh,nil,nil,12)
	elseif 剧情==12 then
		dh = "少侠为何如此高义？"
		self:文本("逆天魔","奎木狼",dh,nil,nil,13)
	elseif 剧情==13 then
		dh = "拳套大的不一定是道理，谈恋爱就算天王老子也管不到嘛！#28"
		self:文本(tx,mc,dh)
	elseif 剧情==14 then
		tx ="日用百货"
		dh = "去看看#Y/长安(226.183)饰品店#W/找#G/饰品店老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==15 then
		dh = "品种齐全吗#35量大能不能便宜些#35"
		self:文本(tx,mc,dh,nil,nil,15.1)
	elseif 剧情==15.1 then
		dh = "你放心，种类绝对齐全，这种内丹只有我们一家有售#89，只是价格…本店利薄，给你的价格都是最低价了#17。"
		self:文本(tx,mc,dh,nil,nil,15.2)
	elseif 剧情==15.2 then
		dh = "那好啦，我就不为难你了，有需要的时候我过了找你#98。"
		self:文本(tx,mc,dh,nil,nil,15.3)
	elseif 剧情==15.3 then
		tx ="日用百货"
		dh = "去看看#Y/长安(206.195)书店#W/找#G/丹青生#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==16 then
		dh = "我了解了，买变身卡就来你这里。#98"
		self:文本(tx,mc,dh,nil,nil,16.1)
	elseif 剧情==16.1 then
		tx ="日用百货"
		dh = "去看看#Y/长安城(188.132)#W/找#G/王元宝#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==17 then

		dh = "我先到处转转看看，有需要我自来找你#35。"
		self:文本(tx,mc,dh,nil,nil,17.1)
	elseif 剧情==17.1 then
		tx ="日用百货"
		dh = "去看看#Y/长安城(159.126)#W/找#G/超级管家#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==18 then
		dh = "哈哈#86，不错，以后有多余的召唤兽就找你寄存。"
		self:文本(tx,mc,dh,nil,nil,18.1)
	elseif 剧情==18.1 then
		tx ="日用百货"
		dh = "去看看#Y/长安城(127.126)服装店#W/找#G/服装店老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==19 then
		dh = "怪不得这么多人#86，原来你这里卖的三级和九级的高级装备，回头我一定要买一件穿穿，我去别处先看看去#98"
		self:文本(tx,mc,dh,nil,nil,19.1)
	elseif 剧情==19.1 then
		tx ="日用百货"
		dh = "去#Y/长安(116.121)当铺#W/找#G/当铺老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==20 then
		dh = "就是仓库嘛#35说的那么高级#17"
		self:文本(tx,mc,dh,nil,nil,20.1)
	elseif 剧情==20.1 then
		tx ="日用百货"
		dh = "去#Y/长安(81.104)杂货店#W/找#G/杂货店老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==21 then
		dh = "你什么都别说，我自己在店里看看都有什么#35"
		self:文本(tx,mc,dh,nil,nil,21.1)
	elseif 剧情==21.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(80.130)#W/找#G/超级巫医#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==22 then
		dh = "好哒好哒#35宝宝被打残了就来找你#89"
		self:文本(tx,mc,dh,nil,nil,22.1)
	elseif 剧情==22.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(137.131)#W/找#G/物品回收#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==23 then
		dh = "貌似我现在没有什么用不上的废品，以后有了在找你。"
		self:文本(tx,mc,dh,nil,nil,23.1)
	elseif 剧情==23.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(127.167)#W/找#G/矿石商人#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==24 then
		dh = "甚好甚好，那你这里的矿石到时候可以解解燃眉之急了#89。"
		self:文本(tx,mc,dh,nil,nil,24.1)
	elseif 剧情==24.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(83.186)酒店#W/找#G/莫问尘#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==25 then
		dh = "喝酒？好色？听不懂#35以后洗点就找你了#35"
		self:文本(tx,mc,dh,nil,nil,25.1)
	elseif 剧情==25.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(299.118)#W/找#G/科举报名官员#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==26 then
		dh = "那好，等到周末一定要试试#89"
		self:文本(tx,mc,dh,nil,nil,26.1)
	elseif 剧情==26.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(69.47)#W/找#G/慈恩寺方丈#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==27 then
		dh = "想要除魔义不容辞，待我把装备做好，找几个伙伴一起帮大师分担#17。"
		self:文本(tx,mc,dh,nil,nil,27.1)
	elseif 剧情==27.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(69.47)#W/找旁边的#G/慈恩寺监院#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==28 then
		dh = "如此甚好，降妖除魔还能得到奖励，以后会有更多的人参与进来的#35"
		self:文本(tx,mc,dh,nil,nil,28.1)
	elseif 剧情==28.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(279.79)#W/找#G/杜老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==29 then
		dh = "那等我有宝宝了再说#17现在连娘子都还没有#24"
		self:文本(tx,mc,dh,nil,nil,29.1)
	elseif 剧情==29.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(421.19)#W/找#G/一品侍卫#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==30 then
		dh = "#35原来是领取双倍经验，以后要经常来找你了#89"
		self:文本(tx,mc,dh,nil,nil,30.1)
	elseif 剧情==30.1 then
		tx ="日用百货"
		dh = "去#Y/皇宫(75.105)#W/找#G/黄大仙#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==31 then
		dh = "#24大仙我错了#35，等我需要换种族的时候在来找你#109"
		self:文本(tx,mc,dh,nil,nil,31.1)
	elseif 剧情==31.1 then
		tx ="日用百货"
		dh = "去#Y/皇宫(88.99)#W/找#G/作坊老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==32 then
		dh = "明白了，想炼化就需要先在你这里加入作坊然后才能锻造装备。"
		self:文本(tx,mc,dh,nil,nil,32.1)
	elseif 剧情==32.1 then
		tx ="日用百货"
		dh = "去#Y/皇宫(228.117)#W/找#G/凌烟阁守将#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==33 then
		dh = "估计需要一些实力才能进去地宫降魔吧，不然就是死路一条了#35"
		self:文本(tx,mc,dh,nil,nil,33.1)
	elseif 剧情==33.1 then
		tx ="日用百货"
		dh = "去#Y/皇宫(231.123)#W/找#G/功绩官#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==34 then
		dh = "明白了，我有积分了就来找你兑换#35"
		self:文本(tx,mc,dh,nil,nil,34.1)
	elseif 剧情==34.1 then
		tx ="日用百货"
		dh = "去#Y/皇宫(120.83)W/找#G/魏征#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==35 then
		dh = "原来如此那我以后要每周都参加#89"
		self:文本(tx,mc,dh,nil,nil,35.1)
	elseif 剧情==35.1 then
		tx ="日用百货"
		dh = "去#Y/金銮殿(46.39)#W/找#G/胡敬德#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==36 then
		dh = "原来如此，那这个地方倒是个发泄仇恨的地方#35"
		self:文本(tx,mc,dh,nil,nil,36.1)
	elseif 剧情==36.1 then
		tx ="日用百货"
		dh = "去#Y/洛阳城(419.130)铁匠铺#W/找#G/何大雷#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==37 then
		dh = "神兵好升级就不挨打#35看来神兵的升级的几率提高了啊#89"
		self:文本(tx,mc,dh,nil,nil,37.1)
	elseif 剧情==37.1 then
		tx ="日用百货"
		dh = "去#Y/洛阳城(419.130)铁匠铺#W/找#G/何大雷旁边的崔无眠#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==38 then
		dh = "好久没回来，必须要搞把仙器才能在江湖上走的更远#24"
		self:文本(tx,mc,dh,nil,nil,38.1)
	elseif 剧情==38.1 then
		tx ="日用百货"
		dh = "去#Y/洛阳城(393.132)#W/找#G/洛阳集市药店老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==39 then
		dh = "那就是人人都身体健康啦，哈哈#86，怪不得你生意不好#35"
		self:文本(tx,mc,dh,nil,nil,39.1)
	elseif 剧情==39.1 then
		tx ="日用百货"
		dh = "去#Y/洛阳城(379.155)#W/找#G/洛阳集市武器店老板#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==40 then
		dh = "了解了，有需要就来找你购置兵器#17"
		self:文本(tx,mc,dh,nil,nil,40.1)
	elseif 剧情==40.1 then
		tx ="日用百货"
		dh = "去#Y/洛阳城(183.189)#W/找#G/灵兽仙#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==41 then
		dh = "一定呢大仙，我最多可以拥有18个宝宝，以后肯定要经常来找你转生召唤兽#86"
		self:文本(tx,mc,dh,nil,nil,41.1)
	elseif 剧情==41.1 then
		tx ="日用百货"
		dh = "去#Y/长安城(383.239)#W/找#G/仙族使者#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==42 then
		dh = "这么方便吗#35那我可以通过你去找天宫的神兽大将了#89"
		self:文本(tx,mc,dh,nil,nil,42.1)
	elseif 剧情==42.1 then
		tx ="日用百货"
		dh = "去#Y/天宫(180.139)#W/找#G/神兽大将#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==43 then
		dh = "了解了，大仙后会有期#32"
		self:文本(tx,mc,dh,nil,nil,43.1)
	elseif 剧情==43.1 then
		tx ="日用百货"
		dh = "去#Y/凌霄宝殿(80.33)#W/找#G/王母娘娘#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==44 then
		dh = "搜寻令不是在大雁塔降魔中得到的积分在慈恩寺监院哪里兑换的嘛#35那我一定要多去大雁塔降魔除妖了。"
		self:文本(tx,mc,dh,nil,nil,44.1)
	elseif 剧情==44.1 then
		tx ="日用百货"
		dh = "去#Y/天宫(141.62)#W/找#G/李靖#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==45 then
		dh = "上仙稍安勿躁，待我到70级了就前来报到，为天庭铲除妖魔#32"
		self:文本(tx,mc,dh,nil,nil,45.1)
	elseif 剧情==45.1 then
		tx ="日用百货"
		dh = "去#Y/天宫(12.77)#W/找#G/太上老君#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==46 then
		dh = "好的老君，我这就去看看（通过老君传送至长安师门处）"
		self:文本(tx,mc,dh,nil,nil,46.1)
	elseif 剧情==46.1 then
		tx ="日用百货"
		dh = "通过#G/太上老君#W/传送至长安，在从长安#G/仙族使者#W/传送至#Y/普陀山(13.39)#W/找#G/善财童子#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==47 then
		dh = "我明白，在长安杜老板处购买子母河水和落婴果#89"
		self:文本(tx,mc,dh,nil,nil,47.1)
	elseif 剧情==47.1 then
		tx ="日用百货"
		dh = "去#Y/潮音洞(20.12)#W/找#G/善财龙女#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==48 then
		dh = "好的仙女，养了孩子肯定要对孩子好啊#89"
		self:文本(tx,mc,dh,nil,nil,48.1)
	elseif 剧情==48.1 then
		tx ="日用百货"
		dh = "通过#G/观音姐姐#W/传送至#G/长安城，#W/找#G/长安城(216.66)#W/的#G/袁天罡#W/聊聊。"
		self:文本(tx,mc,dh)
	elseif 剧情==49 then
		dh = "好的老头，我现在就去找他#89"
		self:文本(tx,mc,dh,nil,nil,49.1)
	elseif 剧情==49.1 then
		tx ="日用百货"
		dh = "通过长安城(333,260)魔族使者前往地府找钟馗问问他有什么事！"
		self:文本(tx,mc,dh)
	elseif 剧情==100 then
		tx ="袁天罡"
        dh = "这是地琉璃，你拿好#17"
		self:文本(tx,mc,dh)
	elseif 剧情==101 then
		tx ="王母娘娘"
        dh = "这是天琉璃，你拿好#17"
		self:文本(tx,mc,dh)
	elseif 剧情==102 then
		tx ="阎罗王蓝"
        dh = "这是天琉璃，你拿好#17"
		self:文本(tx,mc,dh)
	elseif 剧情==103 then
		tx ="何大雷"
        dh = "这是天琉璃，你拿好#17"
		self:文本(tx,mc,dh)
	elseif 剧情==104 then
        dh = "恭喜你成功渡过雷劫#89"
		self:文本(tx,mc,dh)
	end


end
function 场景类_对话栏:显示(dt,x,y)
	if _isLoveBackend then
		self.可视 = false
		return
	end
	if self.缓冲时间 > 0  then
	  	self.缓冲时间 = self.缓冲时间 - 0.2
	end
	self.y = 全局游戏高度 - 170
	self.接触按钮 = false
	if self.头像 ~= "" then
		local v = self.头像宽度
		if v > 50 then
			v = self.x + 13
		end
		self.头像:显示(self.x+60+self.头像.信息组[0][2],self.y-self.头像高度+2,1)
	end
	if self.状态==1 then
	self.背景窗口:显示(self.x,self.y)
	else
	self.背景窗口2:显示(self.x,self.y)
	end

	self.丰富文本:显示(self.x+17,self.y+17)
	self:选项解析(x,y)
	self.焦点 = false
	if self.鼠标 then
		if not self.接触按钮 and not (self.头像 ~= "" and self.头像:是否选中(x,y)) and self.缓冲时间 <= 0 then
			if mouseb(0) then
				if #self.记录文本 > 0 then
					--self:下一页()
				else
					if self.选项 == nil or (self.选项 ~= nil and self.选项[1] == nil) then
						if self.结束事件 == nil then
							self:打开()
						else
							--self:下一页()
							self.结束事件 = nil
						end
					end
					return false
				end
			end
		end
	end

 if 引擎.鼠标弹起(右键) then self:打开() end
end

function 场景类_对话栏:选项解析(x,y)
	if #self.选项 > 0 then
		local 第二列 = self.第二列 or 120
		local 第三列 = self.第三列 or (第二列 + 120)
		local 第四列 = self.第四列 or (第三列 + 120)
		for n=1, #self.选项 do
			local 选项 = self.选项[n]
			if type(选项) == "table" then
				if 选项.选中判断 == nil then
					选项.选中判断 = bw(0,0,0,14)
				end
				local xx = 0
				local yy = 0
				if n<=5 then
					选项.选中判断:置坐标(self.x+19,self.y + self.文本高度+((n-1) * 17) -3)
				elseif n <= 10 then
					选项.选中判断:置坐标(self.x+第二列,self.y + self.文本高度+((n-6) * 17)-3)
				elseif n <= 15 then
					选项.选中判断:置坐标(self.x+第三列,self.y + self.文本高度+((n-11) * 17)-3)
				elseif n <= 20 then
					选项.选中判断:置坐标(self.x+第四列 ,self.y + self.文本高度+((n-16) * 17)-3)
				end
				if self.鼠标 and 选项.选中判断:检查点(x,y) and not self.焦点  and not tp.日常挂机.开启 then
					self.接触按钮 = true
					self.焦点 = true
					if mousea(0) then
						xx = 1
						yy = 1
					end
					if mouseb(0) then
						if 选项.跳转链接 ~= nil then
							local 当前地图 = tp.当前地图
							self:事件解析(选项.跳转链接,当前地图,self.名称,nil,n)
							if self.关闭事件 then
								self.关闭事件 = false
								break
							end
						end
					end
					zts:置颜色(黄色)
				else
					zts:置颜色(绿色)
				end
				if n<=5 then
					zts:显示(self.x+19 + xx,self.y  + yy + self.文本高度+((n-1) * 17)-3 ,选项.基本内容)
				elseif n <= 10 then
					zts:显示(self.x+第二列 + xx,self.y  + yy + self.文本高度+((n-6) * 17)-3,选项.基本内容)
				elseif n <= 15 then
					zts:显示(self.x+第三列 + xx,self.y  + yy + self.文本高度+((n-11) * 17)-3,选项.基本内容)
				elseif n <= 20 then
					zts:显示(self.x+第四列 + xx,self.y  + yy + self.文本高度+((n-16) * 17)-3,选项.基本内容)
				end
			end
		end
	end
end

local 大小排序 = function(a,b)
	return a < b
end
-- tp.窗口.对话栏:文本(内容.模型,内容.名称,内容.对话,内容.选项,内容.NPC编号)
function 场景类_对话栏:文本(头像,名称,内容,选项,NPC编号,剧情)
--	print(头像)
	if _isLoveBackend then
		self.可视 = false
		self.第二列 = nil
		self.第三列 = nil
		self.第四列 = nil
		self.NPC编号 = NPC编号
		self.剧情 = 剧情
		return
	end
	if self.可视 then self:打开() end
	if 内容==nil then return  end
	for i=1,#tp.窗口_ do
		if tp.窗口_[i] == self then
			remove(tp.窗口_,i)
			break
		end
	end
	insert(tp.窗口_,self)
	self.第二列 = nil
	self.第三列 = nil
	self.第四列 = nil
	self.NPC编号=nil
	self.剧情=nil
	if NPC编号~=nil then
	 self.NPC编号=NPC编号
	end
	if 剧情~=nil then
	   self.剧情=剧情
	end
	self.文本内容 = 内容


	if not self.可视 then
		self:打开()
		self.选项 = {}
		self.名称 = 名称
		self.丰富文本:清空()
		local ab = self.丰富文本:添加文本(内容)
		if 头像 ~= "" and 头像 ~= nil then
			local 头像资源 = tx(头像)
			if 头像资源[5]~=nil and 头像资源[3]~=nil then
				self.头像 = tp.资源:载入(头像资源[5],"网易WDF动画",头像资源[3])
				self.头像高度 = self.头像.高度-- + tp:取y偏移(头像)
				self.模型头像 = 头像
			else
				self.头像 = ""
				self.模型头像 = ""
			end
		else
			self.头像 = ""
			self.模型头像 = ""
		end
		self.文本高度 = ab+23
		if 选项 ~= nil and 选项 ~= "" and type(选项)=="table" and 选项[1] ~= nil then
			local jc = nil
			if #选项 > 5 then
				jc = {}
			end
			for i=1,#选项 do
				if jc ~= nil then
					insert(jc,zts:取宽度(选项[i]))
					if #jc >= 5 then
						sort(jc,大小排序)
						if self.第二列 == nil then
							self.第二列 = jc[#jc] + 24 + 35
						elseif self.第三列 == nil then
							self.第三列 = self.第二列 + jc[#jc] + 35
						elseif self.第四列 == nil then
							self.第四列 = self.第三列 + jc[#jc] + 35
						end
						jc = {}
					end
				end
				self.选项[i] = {
					基本内容 = 选项[i],
					跳转链接 = 选项[i],
					选中判断 = bw(0,0,zts:取宽度(选项[i]),14)
				}
			end
			if #选项 > 5 and self.第二列 == nil then
				local 最大宽度 = 0
				for i = 1, math.min(5, #选项) do
					最大宽度 = math.max(最大宽度, zts:取宽度(选项[i]))
				end
				self.第二列 = 最大宽度 + 24 + 35
			end
			if #选项 > 10 and self.第三列 == nil then
				local 最大宽度 = 0
				for i = 6, math.min(10, #选项) do
					最大宽度 = math.max(最大宽度, zts:取宽度(选项[i]))
				end
				self.第三列 = (self.第二列 or 0) + 最大宽度 + 35
			end
			if #选项 > 15 and self.第四列 == nil then
				local 最大宽度 = 0
				for i = 11, math.min(15, #选项) do
					最大宽度 = math.max(最大宽度, zts:取宽度(选项[i]))
				end
				self.第四列 = (self.第三列 or self.第二列 or 0) + 最大宽度 + 35
			end
		end
		self.缓冲时间 = 2

	if #self.选项>5 and self.文本高度> 39 then
	    self.状态=2
	else
		if self.文本高度+#self.选项*16>135 then
		    self.状态=2
		else
			self.状态=1
		end
	end







	else
		local 记录 = {
			头像_ = 头像,
			名称_ = 名称,
			内容_ = 内容,
			选项_ = 选项,


		}
		insert(self.记录文本,记录)
	end












end
function 场景类_对话栏:检查点(x,y)
	if self.可视 and (self.背景窗口:是否选中(x,y)  or self.背景窗口2:是否选中(x,y)  or (self.头像 ~= nil and self.头像 ~= "" and self.头像:是否选中(x,y))) then
		return true
	else
		return false
	end
end

function 场景类_对话栏:初始移动()
	tp.运行时间 = tp.运行时间 + 1
  	self.窗口时间 = tp.运行时间
end

function 场景类_对话栏:开始移动()

end

function 场景类_对话栏:事件解析(事件,地图1,名称,名称1,编号)
	-- print("对话栏事件解析",事件,地图1,名称,名称1)
	if 事件 == "不了不了" or 事件 == "算了算了"  then
		self.可视 = false
		self.文本栏焦点 = false
		return 0
	else
	--	print(编号)

		客户端:发送数据(1502,{事件=事件,地图=地图1,名称=名称,名称1=名称1,NPC编号=self.NPC编号},1)
		self.NPC编号=nil
	end
	self.可视 = false
	self.文本栏焦点 = false
end



return 场景类_对话栏
