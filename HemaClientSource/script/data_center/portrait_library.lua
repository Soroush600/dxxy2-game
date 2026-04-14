--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
--======================================================================--

function 引擎.取大话头像(jp)

	local jps = {}


--rwtx.wdf 人物头像   zhstx.wdf 召唤兽头像   npctx.wdf npc头像


--1.小头像 2.中头像 3.对话头像 4.大头像 5.素材地址


--飞升角色暂无


--人物头像
	if jp=="龙战将" then
	    if 老版龙王==1 then
	       jp="龙战将老"
	    end
	end


	if jp== "俏千金" then
		jps[1] = 0x0B100004
		jps[2] = 0x0B200006
		jps[3] = 0x0B300004
		jps[4] = 0x0B400004
		jps[5] = "rwtx.wdf"
	elseif jp== "大话精灵" then
		jps[1] = 0x0B100006
		jps[2] = 0x0B200004
		jps[3] = 0x00000079
		jps[4] = 0x0B400006
		jps[5] = "npctx.wdf"
	elseif jp== "龙战将老" then
		jps[1] = 0x00000081
		jps[2] = 0x00000098
		jps[3] = 0x00000099
		jps[4] = 0x00000080
		jps[5] = "mj.wdf"


	elseif jp== "英女侠" then
		jps[1] = 0x0B100006
		jps[2] = 0x0B200004
		jps[3] = 0x0B300006
		jps[4] = 0x0B400006
		jps[5] = "rwtx.wdf"
	elseif jp== "飞燕女" then
		jps[1] = 0x0B100005
		jps[2] = 0x0B200005
		jps[3] = 0x0B300005
		jps[4] = 0x0B400005
		jps[5] = "rwtx.wdf"
	elseif jp== "燕山雪" then
		jps[1] = 0x0B100053
		jps[2] = 0x0B200048
		jps[3] = 0x0B300054
		jps[4] = 0x0B400034
		jps[5] = "rwtx.wdf"
	elseif jp== "红拂女" then
		jps[1] = 0x0B100055
		jps[2] = 0x0B200054
		jps[3] = 0x0B300049
		jps[4] = 0x0B400056
		jps[5] = "rwtx.wdf"
	elseif jp== "玲珑女" then
		jps[1] = 0x0B400067--40*40
		jps[2] = 0x0B400068--60*80
		jps[3] = 0x0B400069--183*220
		jps[4] = 0x0B400070--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "猛壮士" then
		jps[1] = 0x0B100003
		jps[2] = 0x0B200003
		jps[3] = 0x0B300003
		jps[4] = 0x0B400003
		jps[5] = "rwtx.wdf"
	elseif jp== "逍遥生" then
		jps[1] = 0x0B100001
		jps[2] = 0x0B200001
		jps[3] = 0x0B300001
		jps[4] = 0x0B400001
		jps[5] = "rwtx.wdf"
	elseif jp== "剑侠客" then
		jps[1] = 0x0B100002
		jps[2] = 0x0B200002
		jps[3] = 0x0B300002
		jps[4] = 0x0B400002
		jps[5] = "rwtx.wdf"
	elseif jp== "飞剑侠" then
		jps[1] = 0x0B100056
		jps[2] = 0x0B200047
		jps[3] = 0x0B300055
		jps[4] = 0x0B400050
		jps[5] = "rwtx.wdf"
	elseif jp== "纯阳子" then
		jps[1] = 0x0B100048
		jps[2] = 0x0B200053
		jps[3] = 0x0B300051
		jps[4] = 0x0B400058
		jps[5] = "rwtx.wdf"
	elseif jp== "神秀生" then
		jps[1] = 0x0B400079--40*40
		jps[2] = 0x0B400090--60*80
		jps[3] = 0x0B400081--183*220
		jps[4] = 0x0B400080--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "狐美人" then
		jps[1] = 0x0B100010
		jps[2] = 0x0B200012
		jps[3] = 0x0B300010
		jps[4] = 0x0B400010
		jps[5] = "rwtx.wdf"
	elseif jp== "骨精灵" then
		jps[1] = 0x0B100011
		jps[2] = 0x0B200011
		jps[3] = 0x0B300011
		jps[4] = 0x0B400011
		jps[5] = "rwtx.wdf"
	elseif jp== "小蛮妖" then
		jps[1] = 0x0B100012
		jps[2] = 0x0B200010
		jps[3] = 0x0B300012
		jps[4] = 0x0B400012
		jps[5] = "rwtx.wdf"
	elseif jp== "媚灵狐" then
		jps[1] = 0x0B100057
		jps[2] = 0x0B200050
		jps[3] = 0x0B300056
		jps[4] = 0x0B400051
		jps[5] = "rwtx.wdf"
	elseif jp== "九尾狐" then
		jps[1] = 0x0B100054
		jps[2] = 0x0B200056
		jps[3] = 0x0B300058
		jps[4] = 0x0B400049
		jps[5] = "rwtx.wdf"
	elseif jp== "霜月灵" then
		jps[1] = 0x0B400082--40*40
		jps[2] = 0x0B400083--60*80
		jps[3] = 0x0B400085--183*220
		jps[4] = 0x0B400084--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "夺命妖" then
		jps[1] = 0x0B100008
		jps[2] = 0x0B200008
		jps[3] = 0x0B300008
		jps[4] = 0x0B400008
		jps[5] = "rwtx.wdf"
	elseif jp== "巨魔王" then
		jps[1] = 0x0B100007
		jps[2] = 0x0B200009
		jps[3] = 0x0B300007
		jps[4] = 0x0B400007
		jps[5] = "rwtx.wdf"
	elseif jp== "虎头怪" then
		jps[1] = 0x0B100009
		jps[2] = 0x0B200007
		jps[3] = 0x0B300009
		jps[4] = 0x0B400009
		jps[5] = "rwtx.wdf"
	elseif jp== "逆天魔" then
		jps[1] = 0x0B100052
		jps[2] = 0x0B200049
		jps[3] = 0x0B300050
		jps[4] = 0x0B400035
		jps[5] = "rwtx.wdf"
	elseif jp== "混天魔" then
		jps[1] = 0x0B100047
		jps[2] = 0x0B200055
		jps[3] = 0x0B300047
		jps[4] = 0x0B400053
		jps[5] = "rwtx.wdf"
	elseif jp== "绝影魔" then
		jps[1] = 0x0B400063--40*40
		jps[2] = 0x0B400065--60*80
		jps[3] = 0x0B400066--183*220
		jps[4] = 0x0B400064--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "舞天姬" then
		jps[1] = 0x0B100016
		jps[2] = 0x0B200017
		jps[3] = 0x0B300016
		jps[4] = 0x0B400016
		jps[5] = "rwtx.wdf"
	elseif jp== "玄剑娥" then
		jps[1] = 0x0B100018
		jps[2] = 0x0B200018
		jps[3] = 0x0B300018
		jps[4] = 0x0B400018
		jps[5] = "rwtx.wdf"
	elseif jp== "精灵仙" then
		jps[1] = 0x0B100017
		jps[2] = 0x0B200016
		jps[3] = 0x0B300017
		jps[4] = 0x0B400017
		jps[5] = "rwtx.wdf"
	elseif jp== "玄天姬" then
		jps[1] = 0x0B100051
		jps[2] = 0x0B200051
		jps[3] = 0x0B300053
		jps[4] = 0x0B400052
		jps[5] = "rwtx.wdf"
	elseif jp== "霓裳仙" then
		jps[1] = 0x0B100049
		jps[2] = 0x0B200058
		jps[3] = 0x0B300048
		jps[4] = 0x0B400055
		jps[5] = "rwtx.wdf"
	elseif jp== "云中君" then
		jps[1] = 0x0B400086--40*40
		jps[2] = 0x0B400088--60*80
		jps[3] = 0x0B400089--183*220
		jps[4] = 0x0B400087--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "神天兵" then
		jps[1] = 0x0B100013
		jps[2] = 0x0B200013
		jps[3] = 0x0B300013
		jps[4] = 0x0B400013
		jps[5] = "rwtx.wdf"
	elseif jp== "龙战将" then
		jps[1] = 0x0B100014
		jps[2] = 0x0B200015
		jps[3] = 0x0B300014
		jps[4] = 0x0B400014
		jps[5] = "rwtx.wdf"
	elseif jp== "智圣仙" then
		jps[1] = 0x0B100015
		jps[2] = 0x0B200014
		jps[3] = 0x0B300015
		jps[4] = 0x0B400015
		jps[5] = "rwtx.wdf"
	elseif jp== "武尊神" then
		jps[1] = 0x0B100058
		jps[2] = 0x0B200052
		jps[3] = 0x0B300057
		jps[4] = 0x0B400057
		jps[5] = "rwtx.wdf"
	elseif jp== "紫薇神" then
		jps[1] = 0x0B100050
		jps[2] = 0x0B200057
		jps[3] = 0x0B300052
		jps[4] = 0x0B400054
		jps[5] = "rwtx.wdf"
	elseif jp== "青阳使" then
		jps[1] = 0x0B400078--40*40
		jps[2] = 0x0B400077--60*80
		jps[3] = 0x0B400075--183*220
		jps[4] = 0x0B400076--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "夜溪灵" then
		jps[1] = 0x0B100022
		jps[2] = 0x0B200022
		jps[3] = 0x0B300022
		jps[4] = 0x0B400022
		jps[5] = "rwtx.wdf"
	elseif jp== "幽梦影" then
		jps[1] = 0x0B100023
		jps[2] = 0x0B200023
		jps[3] = 0x0B300023
		jps[4] = 0x0B400023
		jps[5] = "rwtx.wdf"
	elseif jp== "墨衣行" then
		jps[1] = 0x0B100024
		jps[2] = 0x0B200024
		jps[3] = 0x0B300024
		jps[4] = 0x0B400024
		jps[5] = "rwtx.wdf"
	elseif jp== "镜花影" then
		jps[1] = 0x0B400059--40*40
		jps[2] = 0x0B400062--60*80
		jps[3] = 0x0B400061--183*220
		jps[4] = 0x0B400060--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "猎魂引" then
		jps[1] = 0x0B100019
		jps[2] = 0x0B200019
		jps[3] = 0x0B300019
		jps[4] = 0x0B400019
		jps[5] = "rwtx.wdf"
	elseif jp== "无涯子" then
		jps[1] = 0x0B100020
		jps[2] = 0x0B200020
		jps[3] = 0x0B300020
		jps[4] = 0x0B400020
		jps[5] = "rwtx.wdf"
	elseif jp== "祭剑魂" then
		jps[1] = 0x0B100021
		jps[2] = 0x0B200021
		jps[3] = 0x0B300021
		jps[4] = 0x0B400021
		jps[5] = "rwtx.wdf"
	elseif jp== "南冠客" then
		jps[1] = 0x0B400072--40*40
		jps[2] = 0x0B400074--60*80
		jps[3] = 0x0B400071--183*220
		jps[4] = 0x0B400073--75*100
		jps[5] = "cestup.wdf"
	elseif jp== "木兰行" then
		jps[1] = 0x0B100028
		jps[2] = 0x0B200028
		jps[3] = 0x0B300028
		jps[4] = 0x0B400028
		jps[5] = "rwtx.wdf"
	elseif jp== "莫解语" then
		jps[1] = 0x0B100029
		jps[2] = 0x0B200029
		jps[3] = 0x0B300029
		jps[4] = 0x0B400029
		jps[5] = "rwtx.wdf"
	elseif jp== "骊珠儿" then
		jps[1] = 0x0B100030
		jps[2] = 0x0B200030
		jps[3] = 0x0B300030
		jps[4] = 0x0B400030
		jps[5] = "rwtx.wdf"
	elseif jp== "沧浪君" then
		jps[1] = 0x0B100025
		jps[2] = 0x0B200025
		jps[3] = 0x0B300025
		jps[4] = 0x0B400025
		jps[5] = "rwtx.wdf"
	elseif jp== "龙渊客" then
		jps[1] = 0x0B100026
		jps[2] = 0x0B200026
		jps[3] = 0x0B300026
		jps[4] = 0x0B400026
		jps[5] = "rwtx.wdf"
	elseif jp== "忘忧子" then
		jps[1] = 0x0B100027
		jps[2] = 0x0B200027
		jps[3] = 0x0B300027
		jps[4] = 0x0B400027
		jps[5] = "rwtx.wdf"
	elseif jp== "男管理员" then
		jps[1] = 0x0B100026
		jps[2] = 0x0B200026
		jps[3] = 0x0B300026
		jps[4] = 0x0B400026
		jps[5] = "rwtx.wdf"
	elseif jp== "女管理员" then
		jps[1] = 0x0B100030
		jps[2] = 0x0B200030
		jps[3] = 0x0B300030
		jps[4] = 0x0B400030
		jps[5] = "rwtx.wdf"




-------------飞升后角色------------------
	-- elseif jp== "镜花影" then
	-- 	jps[1] = 0x00000001
	-- 	jps[2] = 0x00000001
	-- 	jps[3] = 0x00000001
	-- 	jps[4] = 0x00000001
	-- 	jps[5] = "rwtx.wdf"
	-- elseif jp== "南冠客" then
	-- 	jps[1] = 0x00000001
	-- 	jps[2] = 0x00000001
	-- 	jps[3] = 0x00000001
	-- 	jps[4] = 0x00000001
	-- 	jps[5] = "rwtx.wdf"
------------------------------------------




--召唤兽头像

--35*35规格
    elseif jp== "极·运海招潮" then
		jps[1] = 0x00000049
		jps[5] = "xbbtx.wdf"
	elseif jp== "极·炽火灼心" then
		jps[1] = 0x00000048
		jps[5] = "xbbtx.wdf"
	elseif jp== "极·金波玉液" then
		jps[1] = 0x00000047
		jps[5] = "xbbtx.wdf"
	elseif jp== "极·凌风出尘" then
		jps[1] = 0x00000051
		jps[5] = "xbbtx.wdf"
	elseif jp== "极·玉鳞青锋" then
		jps[1] = 0x00000050
		jps[5] = "xbbtx.wdf"
    elseif jp== "神·剑精灵" then
		jps[1] = 0x00000099
		jps[5] = "zhstx.wdf"
    elseif jp== "神·冥灵妃子" then
		jps[1] = 0x00000101
		jps[5] = "zhstx.wdf"
	elseif jp== "心猿绿" then
		jps[1] = 0x00000067
		jps[5] = "xinbaobao.wdf"
    elseif jp== "新猴精" then
		jps[1] = 0x00000082
		jps[5] = "zhstx.wdf"
    elseif jp== "兔小厨" then
		jps[1] = 0x00000080
		jps[5] = "xinbaobao.wdf"
	elseif jp== "小狮子" then
		jps[1] = 0x00000070
		jps[5] = "xinbaobao.wdf"
	elseif jp== "心猿" then
		jps[1] = 0x00000067
		jps[5] = "xinbaobao.wdf"
	elseif jp== "素衣仙子" then
		jps[1] = 0x00000072
		jps[5] = "xinbaobao.wdf"
	elseif jp== "幻方" then
		jps[1] = 0x00000068
		jps[5] = "xinbaobao.wdf"
	elseif jp== "小年" then
		jps[1] = 0x00000001
		jps[5] = "zhstx.wdf"
	elseif jp== "飞鱼" then
		jps[1] = 0x00000002
		jps[5] = "zhstx.wdf"
	elseif jp== "蟾蜍" then
		jps[1] = 0x00000003
		jps[5] = "zhstx.wdf"
	elseif jp== "蜘蛛" then
		jps[1] = 0x00000004
		jps[5] = "zhstx.wdf"
	elseif jp== "毒蛇" then
		jps[1] = 0x00000005
		jps[5] = "zhstx.wdf"
	elseif jp== "蝙蝠" then
		jps[1] = 0x00000006
		jps[5] = "zhstx.wdf"
	elseif jp== "海龟" then
		jps[1] = 0x00000007
		jps[5] = "zhstx.wdf"
	elseif jp== "银狐" then
		jps[1] = 0x00000008
		jps[5] = "zhstx.wdf"
	elseif jp== "稻草人" then
		jps[1] = 0x00000009
		jps[5] = "zhstx.wdf"
	elseif jp== "猴毛" then
		jps[1] = 0x00000010
		jps[5] = "zhstx.wdf"
	elseif jp== "兔妖" then
		jps[1] = 0x00000011
		jps[5] = "zhstx.wdf"
	elseif jp== "羊头怪" then
		jps[1] = 0x00000012
		jps[5] = "zhstx.wdf"
	elseif jp== "猪怪" then
		jps[1] = 0x00000013
		jps[5] = "zhstx.wdf"
	elseif jp== "夜叉" then
		jps[1] = 0x00000014
		jps[5] = "zhstx.wdf"
	elseif jp== "家丁" then
		jps[1] = 0x00000015
		jps[5] = "zhstx.wdf"
	elseif jp== "小妖" then
		jps[1] = 0x00000016
		jps[5] = "zhstx.wdf"
	elseif jp== "牛妖" then
		jps[1] = 0x00000017
		jps[5] = "zhstx.wdf"
	elseif jp== "野狗" then
		jps[1] = 0x00000018
		jps[5] = "zhstx.wdf"
	elseif jp== "武士" then
		jps[1] = 0x00000019
		jps[5] = "zhstx.wdf"
	elseif jp== "流氓" then
		jps[1] = 0x00000020
		jps[5] = "zhstx.wdf"
	elseif jp== "鱼怪" then
		jps[1] = 0x00000021
		jps[5] = "zhstx.wdf"
	elseif jp== "花妖" then
		jps[1] = 0x00000022
		jps[5] = "zhstx.wdf"
	elseif jp== "士兵" then
		jps[1] = 0x00000023
		jps[5] = "zhstx.wdf"
	elseif jp== "衙役" then
		jps[1] = 0x00000024
		jps[5] = "zhstx.wdf"
	elseif jp== "女贼" then
		jps[1] = 0x00000025
		jps[5] = "zhstx.wdf"
	elseif jp== "狐狸精" then
		jps[1] = 0x00000026
		jps[5] = "zhstx.wdf"
	elseif jp== "毒蜂" then
		jps[1] = 0x00000027
		jps[5] = "zhstx.wdf"
	elseif jp== "女妖" then
		jps[1] = 0x00000028
		jps[5] = "zhstx.wdf"
	elseif jp== "山贼" then
		jps[1] = 0x00000029
		jps[5] = "zhstx.wdf"
	elseif jp== "小龙女" then
		jps[1] = 0x00000030
		jps[5] = "zhstx.wdf"
	elseif jp== "骷髅怪" then
		jps[1] = 0x00000031
		jps[5] = "zhstx.wdf"
	elseif jp== "鸡精" then
		jps[1] = 0x00000032
		jps[5] = "zhstx.wdf"
	elseif jp== "千年老妖" then
		jps[1] = 0x00000033
		jps[5] = "zhstx.wdf"
	elseif jp== "战神女娲" then
		jps[1] = 0x00000034
		jps[5] = "zhstx.wdf"
	elseif jp== "鳄鱼" then
		jps[1] = 0x00000035
		jps[5] = "zhstx.wdf"
	elseif jp== "狮子" then
		jps[1] = 0x00000036
		jps[5] = "zhstx.wdf"
	elseif jp== "大象" then
		jps[1] = 0x00000037
		jps[5] = "zhstx.wdf"
	elseif jp== "大鹏" then
		jps[1] = 0x00000038
		jps[5] = "zhstx.wdf"
	elseif jp== "老虎" then
		jps[1] = 0x00000039
		jps[5] = "zhstx.wdf"
	elseif jp== "强盗" then
		jps[1] = 0x00000040
		jps[5] = "zhstx.wdf"
	elseif jp== "黑熊" then
		jps[1] = 0x00000041
		jps[5] = "zhstx.wdf"
	elseif jp== "树妖" then
		jps[1] = 0x00000042
		jps[5] = "zhstx.wdf"
	elseif jp== "蛤蟆精" then
		jps[1] = 0x00000043
		jps[5] = "zhstx.wdf"
	elseif jp== "虾兵" then
		jps[1] = 0x00000044
		jps[5] = "zhstx.wdf"
	elseif jp== "蟹将" then
		jps[1] = 0x00000045
		jps[5] = "zhstx.wdf"
	elseif jp== "打手" then
		jps[1] = 0x00000046
		jps[5] = "zhstx.wdf"
	elseif jp== "龟丞相" then
		jps[1] = 0x00000047
		jps[5] = "zhstx.wdf"
	elseif jp== "黑熊精" then
		jps[1] = 0x00000048
		jps[5] = "zhstx.wdf"
	elseif jp== "水妖" then
		jps[1] = 0x00000049
		jps[5] = "zhstx.wdf"
	elseif jp== "复活女娲" then
		jps[1] = 0x00000050
		jps[5] = "zhstx.wdf"
	elseif jp== "无头鬼" then
		jps[1] = 0x00000051
		jps[5] = "zhstx.wdf"
	elseif jp== "无身鬼" then
		jps[1] = 0x00000052
		jps[5] = "zhstx.wdf"
	elseif jp== "吸血鬼" then
		jps[1] = 0x00000053
		jps[5] = "zhstx.wdf"
	elseif jp== "野鬼" then
		jps[1] = 0x00000054
		jps[5] = "zhstx.wdf"
	elseif jp== "冤魂" then
		jps[1] = 0x00000055
		jps[5] = "zhstx.wdf"
	elseif jp== "孤魂" then
		jps[1] = 0x00000056
		jps[5] = "zhstx.wdf"
	elseif jp== "幽灵" then
		jps[1] = 0x00000057
		jps[5] = "zhstx.wdf"
	elseif jp== "修罗" then
		jps[1] = 0x00000058
		jps[5] = "zhstx.wdf"
	elseif jp== "符咒女娲" then
		jps[1] = 0x00000059
		jps[5] = "zhstx.wdf"
	elseif jp== "冰熊" then
		jps[1] = 0x00000060
		jps[5] = "zhstx.wdf"
	elseif jp== "白虎" then
		jps[1] = 0x00000061
		jps[5] = "zhstx.wdf"
	elseif jp== "两角怪" then
		jps[1] = 0x00000062
		jps[5] = "zhstx.wdf"
	elseif jp== "三尾怪" then
		jps[1] = 0x00000063
		jps[5] = "zhstx.wdf"
	elseif jp== "蜘蛛精" then
		jps[1] = 0x00000064
		jps[5] = "zhstx.wdf"
	elseif jp== "冲冲虫" then
		jps[1] = 0x00000065
		jps[5] = "zhstx.wdf"
	elseif jp== "鸟嘴兽" then
		jps[1] = 0x00000066
		jps[5] = "zhstx.wdf"
	elseif jp== "精怪" then
		jps[1] = 0x00000067
		jps[5] = "zhstx.wdf"
	elseif jp== "山妖" then
		jps[1] = 0x00000068
		jps[5] = "zhstx.wdf"
	elseif jp== "蝴蝶仙子" then
		jps[1] = 0x00000069
		jps[5] = "zhstx.wdf"
	elseif jp== "古代瑞兽" then
		jps[1] = 0x00000070
		jps[5] = "zhstx.wdf"
	elseif jp== "鼠怪" then
		jps[1] = 0x00000071
		jps[5] = "zhstx.wdf"
	elseif jp== "雷鸟人" then
		jps[1] = 0x00000072
		jps[5] = "zhstx.wdf"
	elseif jp== "寒钢怪" then
		jps[1] = 0x00000073
		jps[5] = "zhstx.wdf"
	elseif jp== "独眼巨人" then
		jps[1] = 0x00000074
		jps[5] = "zhstx.wdf"
	elseif jp== "死灵" then
		jps[1] = 0x00000075
		jps[5] = "zhstx.wdf"
	elseif jp== "野蛮王" then
		jps[1] = 0x00000076
		jps[5] = "zhstx.wdf"
	elseif jp== "火神女娲" then
		jps[1] = 0x00000077
		jps[5] = "zhstx.wdf"
	elseif jp== "地狱战神" then
		jps[1] = 0x00000078
		jps[5] = "zhstx.wdf"
	elseif jp== "蛟龙" then
		jps[1] = 0x00000079
		jps[5] = "zhstx.wdf"
	elseif jp== "凤凰" then
		jps[1] = 0x00000080
		jps[5] = "zhstx.wdf"
	elseif jp== "神兵" then
		jps[1] = 0x00000081
		jps[5] = "zhstx.wdf"
	elseif jp== "猴精" then
		jps[1] = 0x00000082
		jps[5] = "zhstx.wdf"
	elseif jp== "舍生女娲" then
		jps[1] = 0x00000083
		jps[5] = "zhstx.wdf"
	elseif jp== "神灵" then
		jps[1] = 0x00000084
		jps[5] = "zhstx.wdf"
	elseif jp== "桃树精" then
		jps[1] = 0x00000085
		jps[5] = "zhstx.wdf"
	elseif jp== "桃花仙" then
		jps[1] = 0x00000086
		jps[5] = "zhstx.wdf"
	elseif jp== "金刚仙" then
		jps[1] = 0x00000087
		jps[5] = "zhstx.wdf"
	elseif jp== "食土兽" then
		jps[1] = 0x00000088
		jps[5] = "zhstx.wdf"
	elseif jp== "黄金兽" then
		jps[1] = 0x00000089
		jps[5] = "zhstx.wdf"
	elseif jp== "水灵仙" then
		jps[1] = 0x00000090
		jps[5] = "zhstx.wdf"
	elseif jp== "泥石怪" then
		jps[1] = 0x00000091
		jps[5] = "zhstx.wdf"
	elseif jp== "喷火牛" then
		jps[1] = 0x00000092
		jps[5] = "zhstx.wdf"
	elseif jp== "麒麟兽" then
		jps[1] = 0x00000093
		jps[5] = "zhstx.wdf"
	elseif jp== "冰雪魔" then
		jps[1] = 0x00000094
		jps[5] = "zhstx.wdf"
	elseif jp== "赤焰妖" then
		jps[1] = 0x00000095
		jps[5] = "zhstx.wdf"
	elseif jp== "狮蝎" then
		jps[1] = 0x00000096
		jps[5] = "zhstx.wdf"
	elseif jp== "罗刹鬼姬" then
		jps[1] = 0x00000097
		jps[5] = "zhstx.wdf"
	elseif jp== "雷兽" then
		jps[1] = 0x00000098
		jps[5] = "zhstx.wdf"
	elseif jp== "剑精灵" then
		jps[1] = 0x00000099
		jps[5] = "zhstx.wdf"
	elseif jp== "哥俩好" then
		jps[1] = 0x00000100
		jps[5] = "zhstx.wdf"
	elseif jp== "冥灵妃子" then
		jps[1] = 0x00000101
		jps[5] = "zhstx.wdf"
	elseif jp== "迦楼罗王" then
		jps[1] = 0x00000102
		jps[5] = "zhstx.wdf"
	elseif jp== "精卫" then
		jps[1] = 0x00000103
		jps[5] = "zhstx.wdf"
	elseif jp== "北冥龙君" then
		jps[1] = 0x00000104
		jps[5] = "zhstx.wdf"
	elseif jp== "神·北冥龙君" then
		jps[1] = 0x00000104
		jps[5] = "zhstx.wdf"
	elseif jp== "天神·北冥龙君" then
		jps[1] = 0x00000053
		jps[5] = "xbbtx.wdf"
	elseif jp== "拨浪鼓" then
		jps[1] = 0x00000105
		jps[5] = "zhstx.wdf"
	elseif jp== "苍凛" then
		jps[1] = 0x00000106
		jps[5] = "zhstx.wdf"
	elseif jp== "当康" then
		jps[1] = 0x00000107
		jps[5] = "zhstx.wdf"
	elseif jp== "飞轩" then---------新神兽
		jps[1] = 0x00000108
		jps[5] = "zhstx.wdf"
	elseif jp== "灵听" then---------新神兽
		jps[1] = 0x00000109
		jps[5] = "zhstx.wdf"
	elseif jp== "葫芦娃娃" then
		jps[1] = 0x00000110
		jps[5] = "zhstx.wdf"
	elseif jp== "狐小妖" then
		jps[1] = 0x00000111
		jps[5] = "zhstx.wdf"
	elseif jp== "画皮娘子" then
		jps[1] = 0x00000112
		jps[5] = "zhstx.wdf"
	elseif jp== "吉祥果" then
		jps[1] = 0x00000113
		jps[5] = "zhstx.wdf"
	elseif jp== "神·吉祥果" then
		jps[1] = 0x00000113
		jps[5] = "zhstx.wdf"
	elseif jp== "天神·吉祥果" then
		jps[1] = 0x00000052
		jps[5] = "xbbtx.wdf"
	elseif jp== "金不换" then
		jps[1] = 0x00000114
		jps[5] = "zhstx.wdf"
	elseif jp== "九戒" then
		jps[1] = 0x00000115
		jps[5] = "zhstx.wdf"
	elseif jp== "孔雀明王" then
		jps[1] = 0x00000116
		jps[5] = "zhstx.wdf"
	elseif jp== "龙马" then
		jps[1] = 0x00000117
		jps[5] = "zhstx.wdf"
	elseif jp== "神·龙马" then
		jps[1] = 0x00000117
		jps[5] = "zhstx.wdf"
	elseif jp== "天神·龙马" then
		jps[1] = 0x00000054
		jps[5] = "xbbtx.wdf"
	elseif jp== "天神·念" then
		jps[1] = 0x00000055
		jps[5] = "xbbtx.wdf"
	elseif jp== "GM专属" then
		jps[1] = 0x00000038
		jps[5] = "xbbtx.wdf"
	elseif jp== "龙兔" then
		jps[1] = 0x00000118
		jps[5] = "zhstx.wdf"
	elseif jp== "孟极" then
		jps[1] = 0x00000119
		jps[5] = "zhstx.wdf"
	elseif jp== "妙音鸾女" then
		jps[1] = 0x00000120
		jps[5] = "zhstx.wdf"
	elseif jp== "念" then
		jps[1] = 0x00000121
		jps[5] = "zhstx.wdf"
	elseif jp== "神·念" then
		jps[1] = 0x00000121
		jps[5] = "zhstx.wdf"
	elseif jp== "俏魁娘" then
		jps[1] = 0x00000122
		jps[5] = "zhstx.wdf"
	elseif jp== "去疾" then
		jps[1] = 0x00000123
		jps[5] = "zhstx.wdf"
	elseif jp== "去疾大" then
		jps[1] = 0x00000123
		jps[5] = "zhstx.wdf"
	elseif jp== "如意娃娃" then
		jps[1] = 0x00000124
		jps[5] = "zhstx.wdf"
	elseif jp== "狮虎兽" then
		jps[1] = 0x00000125
		jps[5] = "zhstx.wdf"
	elseif jp== "水月镜花" then
		jps[1] = 0x00000126
		jps[5] = "zhstx.wdf"
	elseif jp== "松鼠" then
		jps[1] = 0x00000127
		jps[5] = "zhstx.wdf"
	elseif jp== "天龙女" then
		jps[1] = 0x00000128
		jps[5] = "zhstx.wdf"
	elseif jp== "铁扇公主" then
		jps[1] = 0x00000129
		jps[5] = "zhstx.wdf"
	elseif jp== "小牛魔王" then
		jps[1] = 0x00000130
		jps[5] = "zhstx.wdf"
	elseif jp== "至尊小宝" then
		jps[1] = 0x00000131
		jps[5] = "zhstx.wdf"
	elseif jp== "白泽" then
		jps[1] = 0x00000132
		jps[5] = "zhstx.wdf"
	elseif jp== "春三十娘" then
		jps[1] = 0x00000133
		jps[5] = "zhstx.wdf"
	elseif jp== "垂云叟" then
		jps[1] = 0x00000134
		jps[5] = "zhstx.wdf"
	elseif jp== "范式之魂" then
		jps[1] = 0x00000135
		jps[5] = "zhstx.wdf"
	elseif jp== "画中仙" then
		jps[1] = 0x00000136
		jps[5] = "zhstx.wdf"
	elseif jp== "浪淘沙" then
		jps[1] = 0x00000137
		jps[5] = "zhstx.wdf"
	elseif jp== "年" then
		jps[1] = 0x00000138
		jps[5] = "zhstx.wdf"
	elseif jp== "超级年兽" then
		jps[1] = 0x00000138
		jps[5] = "zhstx.wdf"
	elseif jp== "牛魔王" then
		jps[1] = 0x00000139
		jps[5] = "zhstx.wdf"
	elseif jp== "五叶" then
		jps[1] = 0x00000140
		jps[5] = "zhstx.wdf"
	elseif jp== "紫霞仙子" then
		jps[1] = 0x00000141
		jps[5] = "zhstx.wdf"
	elseif jp== "青霞仙子" then
		jps[1] = 0x00000142
		jps[5] = "zhstx.wdf"
	elseif jp== "泾河龙王" then
		jps[1] = 0x00000143
		jps[5] = "zhstx.wdf"
	elseif jp== "颜如玉" then
		jps[1] = 0x00000144
		jps[5] = "zhstx.wdf"
	elseif jp== "白晶晶" then
		jps[1] = 0x00000145
		jps[5] = "zhstx.wdf"
	elseif jp== "赭炎" then
		jps[1] = 0x00000146
		jps[5] = "zhstx.wdf"
	elseif jp== "武圣之魂" then
		jps[1] = 0x00000147
		jps[5] = "zhstx.wdf"
	elseif jp== "棕小仙" then
		jps[1] = 0x00000148
		jps[5] = "zhstx.wdf"
	elseif jp== "精细大鬼" then
		jps[1] = 0x00000149
		jps[5] = "zhstx.wdf"
	elseif jp== "伶俐小虫" then
		jps[1] = 0x00000150
		jps[5] = "zhstx.wdf"
	elseif jp== "冥雷" then
		jps[1] = 0x00000151
		jps[5] = "zhstx.wdf"
	elseif jp== "木甲人" then
		jps[1] = 0x00000152
		jps[5] = "zhstx.wdf"
	elseif jp== "蜃影" then
		jps[1] = 0x00000153
		jps[5] = "zhstx.wdf"
	elseif jp== "西域响马" then
		jps[1] = 0x00000154
		jps[5] = "zhstx.wdf"
	elseif jp== "妖火狼" then
		jps[1] = 0x00000155
		jps[5] = "zhstx.wdf"
	elseif jp== "碧水精魄" then
		jps[1] = 0x00000156
		jps[5] = "zhstx.wdf"
	elseif jp== "超级飞鱼" then
		jps[1] = 0x00000002
		jps[5] = "zhstx.wdf"
	elseif jp== "超级蟾蜍" then
		jps[1] = 0x00000003
		jps[5] = "zhstx.wdf"
	elseif jp== "超级蜘蛛" then
		jps[1] = 0x00000004
		jps[5] = "zhstx.wdf"
	elseif jp== "超级毒蛇" then
		jps[1] = 0x00000005
		jps[5] = "zhstx.wdf"
	elseif jp== "超级蝙蝠" then
		jps[1] = 0x00000006
		jps[5] = "zhstx.wdf"
	elseif jp== "超级海龟" then
		jps[1] = 0x00000007
		jps[5] = "zhstx.wdf"
	elseif jp== "黄金力士" then
		jps[1] = 0x00000046
		jps[5] = "zhstx.wdf"
	elseif jp== "金身罗汉" then
		jps[1] = 0x00000087
		jps[5] = "zhstx.wdf"
	elseif jp== "净盘使者" then
		jps[1] = 0x00000013
		jps[5] = "zhstx.wdf"
	elseif jp== "巡海夜叉" then
		jps[1] = 0x00000014
		jps[5] = "zhstx.wdf"
	elseif jp== "女贼之灵" then
		jps[1] = 0x00000025
		jps[5] = "zhstx.wdf"
	elseif jp== "龙门水将" then
		jps[1] = 0x00000049
		jps[5] = "zhstx.wdf"
	elseif jp== "小熊" then
		jps[1] = 0x00000157
		jps[5] = "zhstx.wdf"
	elseif jp== "小黄金兽" then
		jps[1] = 0x00000089
		jps[5] = "zhstx.wdf"
	elseif jp== "佳音小使" then
		jps[1] = 0x00000158
		jps[5] = "zhstx.wdf"
	elseif jp== "龙太子" then
		jps[1] = 0x00000159
		jps[5] = "zhstx.wdf"
	elseif jp== "超级飞鱼" then
		jps[1] = 0x00000002
		jps[5] = "zhstx.wdf"
	elseif jp== "超级蟾蜍" then
		jps[1] = 0x00000003
		jps[5] = "zhstx.wdf"
	elseif jp== "超级蜘蛛" then
		jps[1] = 0x00000004
		jps[5] = "zhstx.wdf"
	elseif jp== "超级毒蛇" then
		jps[1] = 0x00000005
		jps[5] = "zhstx.wdf"
	elseif jp== "超级蝙蝠" then
		jps[1] = 0x00000006
		jps[5] = "zhstx.wdf"
	elseif jp== "超级海龟" then
		jps[1] = 0x00000007
		jps[5] = "zhstx.wdf"
	elseif jp== "惜红衣" then
		jps[1] = 0x00000079
		jps[5] = "mj.wdf"

	elseif jp== "兰亭" then
		jps[1] = 0x00000178
		jps[5] = "mj.wdf"
	elseif jp== "莲生" then
		jps[1] = 0x00000160
		jps[5] = "zhstx.wdf"









--NPC头像
    elseif jp== "李冰冰" then
		jps[3] = 0x00000127
		jps[5] = "npctx.wdf"
    elseif jp== "新嫦娥" then
		jps[3] = 0x00000083
		jps[5] = "npctx.wdf"
	elseif jp== "渔夫" then
		jps[3] = 0x00000001
		jps[5] = "npctx.wdf"
	elseif jp== "200环使者" then
		jps[3] = 0x00000005
		jps[5] = "xnpctx.wdf"
	elseif jp== "新齐天大圣1" then
		jps[3] = 0x00000022
		jps[5] = "xnpctx.wdf"
	elseif jp== "齐天大圣" then
		jps[3] = 0x00000022
		jps[5] = "xnpctx.wdf"
	elseif jp== "婵娟npc" then
		jps[3] = 0x00000027
		jps[5] = "xnpctx.wdf"
	elseif jp== "新长安传送" then
		jps[3] = 0x00000039
		jps[5] = "xnpctx.wdf"
	elseif jp== "风里铃" then
		jps[3] = 0x00000039
		jps[5] = "xnpctx.wdf"
	elseif jp== "狄仁杰" then
		jps[3] = 0x00000069
		jps[5] = "xnpctx.wdf"
	elseif jp== "武媚娘" then
		jps[3] = 0x00000070
	 	jps[5] = "xnpctx.wdf"
	elseif jp== "哭泣的女子" then
		jps[3] = 0x00000081
		jps[5] = "xnpctx.wdf"
	elseif jp== "玫瑰仙子" then
		jps[3] = 0x00000079
		jps[5] = "xnpctx.wdf"
    elseif jp== "牡丹仙子" then
		jps[3] = 0x00000079
		jps[5] = "xnpctx.wdf"
    elseif jp== "受困女子" then
		jps[3] = 0x00000070
	 	jps[5] = "xnpctx.wdf"

	elseif jp== "累充奖励领取人" then
		jps[3] = 0x00000026
		jps[5] = "xnpctx.wdf"
	elseif jp== "领双使者" then
		jps[3] = 0x00000042
		jps[5] = "xnpctx.wdf"
	elseif jp== "托儿所老师" then
		jps[3] = 0x00000040
		jps[5] = "xnpctx.wdf"
	elseif jp== "副本挑战发放官" then
		jps[3] = 0x00000046
		jps[5] = "xnpctx.wdf"
	elseif jp== "御马监小仙女" then
		jps[3] = 0x00000011
		jps[5] = "xnpctx.wdf"
	elseif jp== "杀镖任务领取人" then
		jps[3] = 0x0B300049
		jps[5] = "rwtx.wdf"
	elseif jp== "日用百货" then
		jps[3] = 0x00000034
		jps[5] = "xnpctx.wdf"
	elseif jp== "科举报名官员" then
		jps[3] = 0x00000042
		jps[5] = "xnpctx.wdf"
	elseif jp== "元旦使者" then
		jps[3] = 0x00000007
		jps[5] = "xnpctx.wdf"
	elseif jp== "物品回收" then
		jps[3] = 0x00000047
		jps[5] = "xnpctx.wdf"
	elseif jp== "遇难的路人" then
		jps[3] = 0x00000026
		jps[5] = "xnpctx.wdf"
	elseif jp== "矿石商人" then
		jps[3] = 0x00000010
		jps[5] = "xnpctx.wdf"
	elseif jp== "仙器打造大师" then
		jps[3] = 0x00000042
		jps[5] = "xnpctx.wdf"
	elseif jp== "神兵打造大师" then
		jps[3] = 0x00000042
		jps[5] = "xnpctx.wdf"

	elseif jp== "乞丐" then
		jps[3] = 0x00000002
		jps[5] = "npctx.wdf"
	elseif jp== "何大雷" then
		jps[3] = 0x00000003
		jps[5] = "npctx.wdf"
	elseif jp== "药店老板" then
		jps[3] = 0x00000004
		jps[5] = "npctx.wdf"
	elseif jp== "乐坊老板" then
		jps[3] = 0x00000005
		jps[5] = "npctx.wdf"
	elseif jp== "老头" then
		jps[3] = 0x00000006
		jps[5] = "npctx.wdf"
	elseif jp== "驿站老板" then
		jps[3] = 0x00000007
		jps[5] = "npctx.wdf"
	elseif jp== "杂货店老板" then
		jps[3] = 0x00000008
		jps[5] = "npctx.wdf"
	elseif jp== "一品侍卫" then
		jps[3] = 0x00000009
		jps[5] = "npctx.wdf"
	elseif jp== "帮派主管" then
		jps[3] = 0x00000010
		jps[5] = "npctx.wdf"
	elseif jp== "钟馗" then
		jps[3] = 0x00000011
		jps[5] = "npctx.wdf"
	elseif jp== "钱庄老板" then
		jps[3] = 0x00000012
		jps[5] = "npctx.wdf"
	elseif jp== "当铺老板" then
		jps[3] = 0x00000013
		jps[5] = "npctx.wdf"
	elseif jp== "五庄观道姑" then
		jps[3] = 0x00000015
		jps[5] = "npctx.wdf"
	elseif jp== "天寿老人" then
		jps[3] = 0x00000016
		jps[5] = "npctx.wdf"
	elseif jp== "商人" then
		jps[3] = 0x00000017
		jps[5] = "npctx.wdf"
	elseif jp== "慈恩寺方丈" then
		jps[3] = 0x00000018
		jps[5] = "npctx.wdf"
	elseif jp== "仙子" then
		jps[3] = 0x00000019
		jps[5] = "npctx.wdf"
	elseif jp== "天将" then
		jps[3] = 0x00000020
		jps[5] = "npctx.wdf"
	elseif jp== "玉皇大帝" then
		jps[3] = 0x00000021
		jps[5] = "npctx.wdf"
	elseif jp== "王母娘娘" then
		jps[3] = 0x00000022
		jps[5] = "npctx.wdf"
	elseif jp== "哪吒" then
		jps[3] = 0x00000023
		jps[5] = "npctx.wdf"
	elseif jp== "二郎神" then
		jps[3] = 0x00000024
		jps[5] = "npctx.wdf"
	elseif jp== "杨戬" then
		jps[3] = 0x00000068
		jps[5] = "xnpctx.wdf"
	elseif jp== "酒店伙计" then
		jps[3] = 0x00000025
		jps[5] = "npctx.wdf"
	elseif jp== "王秀才" then
		jps[3] = 0x00000026
		jps[5] = "npctx.wdf"
	elseif jp== "二大王" then
		jps[3] = 0x00000027
		jps[5] = "npctx.wdf"
	elseif jp== "袁天罡" then
		jps[3] = 0x00000028
		jps[5] = "npctx.wdf"
	elseif jp== "大婶" then
		jps[3] = 0x00000029
		jps[5] = "npctx.wdf"
	elseif jp== "观音" then
		jps[3] = 0x00000030
		jps[5] = "npctx.wdf"
	elseif jp== "唐僧" then
		jps[3] = 0x00000031
		jps[5] = "npctx.wdf"
	elseif jp== "崔判官" then
		jps[3] = 0x00000032
		jps[5] = "npctx.wdf"
	elseif jp== "地藏王" then
		jps[3] = 0x00000033
		jps[5] = "npctx.wdf"
	elseif jp== "阎罗王蓝" then
		jps[3] = 0x00000034
		jps[5] = "npctx.wdf"
	elseif jp== "洛阳车夫" then
		jps[3] = 0x00000035
		jps[5] = "npctx.wdf"
	elseif jp== "牛头" then
		jps[3] = 0x00000036
		jps[5] = "npctx.wdf"
	elseif jp== "女儿国太师" then
		jps[3] = 0x00000037
		jps[5] = "npctx.wdf"
	elseif jp== "渡河船夫" then
		jps[3] = 0x00000038
		jps[5] = "npctx.wdf"
	elseif jp== "何老财" then
		jps[3] = 0x00000039
		jps[5] = "npctx.wdf"
	elseif jp== "凤姑娘" then
		jps[3] = 0x00000040
		jps[5] = "npctx.wdf"
	elseif jp== "胡大力" then
		jps[3] = 0x00000041
		jps[5] = "npctx.wdf"
	elseif jp== "马面" then
		jps[3] = 0x00000042
		jps[5] = "npctx.wdf"
	elseif jp== "夕阳武士" then
		jps[3] = 0x00000043
		jps[5] = "npctx.wdf"
	elseif jp== "九头精怪" then
		jps[3] = 0x00000044
		jps[5] = "npctx.wdf"
	elseif jp== "小二" then
		jps[3] = 0x00000045
		jps[5] = "npctx.wdf"
	elseif jp== "镖师" then
		jps[3] = 0x00000046
		jps[5] = "npctx.wdf"
	elseif jp== "魏征" then
		jps[3] = 0x00000047
		jps[5] = "npctx.wdf"
	elseif jp== "李世民" then
		jps[3] = 0x00000048
		jps[5] = "npctx.wdf"
	elseif jp== "科举答题官" then
		jps[3] = 0x00000049
		jps[5] = "npctx.wdf"
	elseif jp== "波斯人" then
		jps[3] = 0x00000050
		jps[5] = "npctx.wdf"
	elseif jp== "波斯人商人" then
		jps[3] = 0x00000051
		jps[5] = "npctx.wdf"
	elseif jp== "惠静师太" then
		jps[3] = 0x00000052
		jps[5] = "npctx.wdf"
	elseif jp== "方丈" then
		jps[3] = 0x00000053
		jps[5] = "npctx.wdf"
	elseif jp== "黑无常" then
		jps[3] = 0x00000054
		jps[5] = "npctx.wdf"
	elseif jp== "孟婆" then
		jps[3] = 0x00000055
		jps[5] = "npctx.wdf"
	elseif jp== "慈恩寺监院" then
		jps[3] = 0x00000056
		jps[5] = "npctx.wdf"
	elseif jp== "镖头" then
		jps[3] = 0x00000057
		jps[5] = "npctx.wdf"
	elseif jp== "服装店老板" then
		jps[3] = 0x00000058
		jps[5] = "npctx.wdf"
	elseif jp== "黄大仙" then
		jps[3] = 0x00000059
		jps[5] = "npctx.wdf"
	elseif jp== "灵兽仙" then
		jps[3] = 0x00000060
		jps[5] = "npctx.wdf"
	elseif jp== "萧举人" then
		jps[3] = 0x00000061
		jps[5] = "npctx.wdf"
	elseif jp== "小兵" then
		jps[3] = 0x00000062
		jps[5] = "npctx.wdf"
	elseif jp== "牛头2" then
		jps[3] = 0x00000063
		jps[5] = "npctx.wdf"
	elseif jp== "老妖" then
		jps[3] = 0x00000064
		jps[5] = "npctx.wdf"
	elseif jp== "虾兵" then
		jps[3] = 0x00000065
		jps[5] = "npctx.wdf"
	elseif jp== "蟹将" then
		jps[3] = 0x00000066
		jps[5] = "npctx.wdf"
	elseif jp== "黑熊" then
		jps[3] = 0x00000067
		jps[5] = "npctx.wdf"
	elseif jp== "雷鸟怪" then
		jps[3] = 0x00000068
		jps[5] = "npctx.wdf"
	elseif jp== "蓝色妖王" then
		jps[3] = 0x00000069
		jps[5] = "npctx.wdf"
	elseif jp== "山妖怪" then
		jps[3] = 0x00000070
		jps[5] = "npctx.wdf"
	elseif jp== "王方平" then
		jps[3] = 0x00000071
		jps[5] = "npctx.wdf"
	elseif jp== "罗王" then
		jps[3] = 0x00000072
		jps[5] = "npctx.wdf"
	elseif jp== "域外使者" then
		jps[3] = 0x00000073
		jps[5] = "npctx.wdf"
	elseif jp== "小松鼠" then
		jps[3] = 0x00000074
		jps[5] = "npctx.wdf"
	elseif jp== "李靖" then
		jps[3] = 0x00000075
		jps[5] = "npctx.wdf"
	elseif jp== "惠岸行者" then
		jps[3] = 0x00000076
		jps[5] = "npctx.wdf"
	elseif jp== "小妖" then
		jps[3] = 0x00000077
		jps[5] = "npctx.wdf"
	elseif jp== "三界妖王" then
		jps[3] = 0x00000078
		jps[5] = "npctx.wdf"
	elseif jp== "大话精灵" then
		jps[3] = 0x00000079
		jps[5] = "npctx.wdf"
	elseif jp== "狐小妖" then
		jps[3] = 0x00000080
		jps[5] = "npctx.wdf"
	elseif jp== "灵兽仙" then
		jps[3] = 0x00000081
		jps[5] = "npctx.wdf"
	elseif jp== "月老" then
		jps[3] = 0x00000082
		jps[5] = "npctx.wdf"
	elseif jp== "嫦娥" then
		jps[3] = 0x00000083
		jps[5] = "npctx.wdf"
	elseif jp== "钱庄老板" then
		jps[3] = 0x00000084
		jps[5] = "npctx.wdf"
	elseif jp== "小猴子" then
		jps[3] = 0x00000085
		jps[5] = "npctx.wdf"
	elseif jp== "大儒" then
		jps[3] = 0x00000086
		jps[5] = "npctx.wdf"
	elseif jp== "长安铁匠" then
		jps[3] = 0x00000087
		jps[5] = "npctx.wdf"
	elseif jp== "白衣仙子" then
		jps[3] = 0x00000088
		jps[5] = "npctx.wdf"
	elseif jp== "武器店老板" then
		jps[3] = 0x00000089
		jps[5] = "npctx.wdf"
	elseif jp== "兵部尚书" then
		jps[3] = 0x00000090
		jps[5] = "npctx.wdf"
	elseif jp== "南极仙翁" then
		jps[3] = 0x00000091
		jps[5] = "npctx.wdf"
	elseif jp== "酒店老板" then
		jps[3] = 0x00000092
		jps[5] = "npctx.wdf"
	elseif jp== "海太公" then
		jps[3] = 0x00000093
		jps[5] = "npctx.wdf"
	elseif jp== "三大王" then
		jps[3] = 0x00000094
		jps[5] = "npctx.wdf"
	elseif jp== "崂三" then
		jps[3] = 0x00000095
		jps[5] = "npctx.wdf"
	elseif jp== "夫人" then
		jps[3] = 0x00000096
		jps[5] = "npctx.wdf"
	elseif jp== "清风" then
		jps[3] = 0x00000097
		jps[5] = "npctx.wdf"
	elseif jp== "明月" then
		jps[3] = 0x00000098
		jps[5] = "npctx.wdf"
	elseif jp== "土地" then
		jps[3] = 0x00000099
		jps[5] = "npctx.wdf"
	elseif jp== "巨灵神" then
		jps[3] = 0x00000100
		jps[5] = "npctx.wdf"
	elseif jp== "新蜘蛛精" then
		jps[3] = 0x00000101
		jps[5] = "npctx.wdf"
	elseif jp== "孙悟空" then
		jps[3] = 0x00000102
		jps[5] = "npctx.wdf"
	elseif jp== "逍遥生" then
		jps[3] = 0x00000103
		jps[5] = "npctx.wdf"
	elseif jp== "镇元大仙" then
		jps[3] = 0x00000104
		jps[5] = "npctx.wdf"
	elseif jp== "江湖百晓生" then
		jps[3] = 0x00000105
		jps[5] = "npctx.wdf"
	elseif jp== "福寿店老板" then
		jps[3] = 0x00000106
		jps[5] = "npctx.wdf"
	elseif jp== "老夕阳武士" then
		jps[3] = 0x00000107
		jps[5] = "npctx.wdf"
	elseif jp== "无名侠女" then
		jps[3] = 0x00000108
		jps[5] = "npctx.wdf"
	elseif jp== "青楼老板" then
		jps[3] = 0x00000109
		jps[5] = "npctx.wdf"
	elseif jp== "李霸天" then
		jps[3] = 0x00000110
		jps[5] = "npctx.wdf"
	elseif jp== "大香玉" then
		jps[3] = 0x00000111
		jps[5] = "npctx.wdf"
	elseif jp== "小香玉" then
		jps[3] = 0x00000112
		jps[5] = "npctx.wdf"
	elseif jp== "云紫仙" then
		jps[3] = 0x00000113
		jps[5] = "npctx.wdf"
	elseif jp== "小孩" then
		jps[3] = 0x00000114
		jps[5] = "npctx.wdf"
	elseif jp== "丹青生" then
		jps[3] = 0x00000115
		jps[5] = "npctx.wdf"
	elseif jp== "游客" then
		jps[3] = 0x00000116
		jps[5] = "npctx.wdf"
	elseif jp== "信使" then
		jps[3] = 0x00000117
		jps[5] = "npctx.wdf"
	elseif jp== "樵夫" then
		jps[3] = 0x00000237
		jps[5] = "npctx.wdf"
	elseif jp== "山贼" then
		jps[3] = 0x00000119
		jps[5] = "npctx.wdf"
	elseif jp== "王元宝" then
		jps[3] = 0x00000120
		jps[5] = "npctx.wdf"
	elseif jp== "驯兽翁" then
		jps[3] = 0x00000121
		jps[5] = "npctx.wdf"
	elseif jp== "神兵" then
		jps[3] = 0x00000122
		jps[5] = "npctx.wdf"
	elseif jp== "黑熊精" then
		jps[3] = 0x00000123
		jps[5] = "npctx.wdf"
	elseif jp== "猪八戒" then
		jps[3] = 0x00000124
		jps[5] = "npctx.wdf"
	elseif jp== "沙和尚" then
		jps[3] = 0x00000125
		jps[5] = "npctx.wdf"
	elseif jp== "崔无眠" then
		jps[3] = 0x00000126
		jps[5] = "npctx.wdf"
	elseif jp== "李冰冰" then
		jps[3] = 0x00000127
		jps[5] = "npctx.wdf"
	elseif jp== "新白晶晶" then
		jps[3] = 0x00000128
		jps[5] = "npctx.wdf"
	elseif jp== "白无常" then
		jps[3] = 0x00000129
		jps[5] = "npctx.wdf"
	elseif jp== "碧水精魄" then
		jps[3] = 0x00000130
		jps[5] = "npctx.wdf"
	elseif jp== "拨浪鼓" then
		jps[3] = 0x00000131
		jps[5] = "npctx.wdf"
	elseif jp== "新财神" then
		jps[3] = 0x00000132
		jps[5] = "npctx.wdf"
	elseif jp== "苍凛" then
		jps[3] = 0x00000133
		jps[5] = "npctx.wdf"
	elseif jp== "垂云叟" then
		jps[3] = 0x00000134
		jps[5] = "npctx.wdf"
	elseif jp== "新慈恩寺方丈" then
		jps[3] = 0x00000135
		jps[5] = "npctx.wdf"
	elseif jp== "大吕" then
		jps[3] = 0x00000136
		jps[5] = "npctx.wdf"
	elseif jp== "大鹏精" then
		jps[3] = 0x00000137
		jps[5] = "npctx.wdf"
	elseif jp== "蓝衣大婶" then
		jps[3] = 0x00000138
		jps[5] = "npctx.wdf"
	elseif jp== "绿衣大婶" then
		jps[3] = 0x00000139
		jps[5] = "npctx.wdf"
	elseif jp== "当康" then
		jps[3] = 0x00000140
		jps[5] = "npctx.wdf"
	elseif jp== "红毛道士" then
		jps[3] = 0x00000141
		jps[5] = "npctx.wdf"
	elseif jp== "地藏王黄" then
		jps[3] = 0x00000142
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王" then
		jps[3] = 0x00000143
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王2" then
		jps[3] = 0x00000144
		jps[5] = "npctx.wdf"
	elseif jp== "新独眼巨人" then
		jps[3] = 0x00000145
		jps[5] = "npctx.wdf"
	elseif jp== "新野鬼" then
		jps[3] = 0x00000146
		jps[5] = "npctx.wdf"
	elseif jp== "多闻天王" then
		jps[3] = 0x00000147
		jps[5] = "npctx.wdf"
	elseif jp== "新鳄鱼" then
		jps[3] = 0x00000148
		jps[5] = "npctx.wdf"
	elseif jp== "杨戬" then
		jps[3] = 0x00000149
		jps[5] = "npctx.wdf"
	elseif jp== "范式之魂" then
		jps[3] = 0x00000150
		jps[5] = "npctx.wdf"
	elseif jp== "飞升女魔" then
		jps[3] = 0x00000151
		jps[5] = "npctx.wdf"
	elseif jp== "老大婶" then
		jps[3] = 0x00000152
		jps[5] = "npctx.wdf"
	elseif jp== "浅蓝色戴帽老人" then
		jps[3] = 0x00000153
		jps[5] = "npctx.wdf"
	elseif jp== "红花头饰女性" then
		jps[3] = 0x00000154
		jps[5] = "npctx.wdf"
	elseif jp== "新孤魂" then
		jps[3] = 0x00000155
		jps[5] = "npctx.wdf"
	elseif jp== "狮子兽" then
		jps[3] = 0x00000156
		jps[5] = "npctx.wdf"
	elseif jp== "猴妖" then
		jps[3] = 0x00000157
		jps[5] = "npctx.wdf"
	elseif jp== "龟丞相" then
		jps[3] = 0x00000158
		jps[5] = "npctx.wdf"
	elseif jp== "鬼王" then
		jps[3] = 0x00000159
		jps[5] = "npctx.wdf"
	elseif jp== "新蛤蟆精" then
		jps[3] = 0x00000160
		jps[5] = "npctx.wdf"
	elseif jp== "蛤蟆精" then
		jps[3] = 0x00000161
		jps[5] = "npctx.wdf"
	elseif jp== "海豚" then
		jps[3] = 0x00000162
		jps[5] = "npctx.wdf"
	elseif jp== "黑无常" then
		jps[3] = 0x00000163
		jps[5] = "npctx.wdf"
	elseif jp== "畜牧黑熊" then
		jps[3] = 0x00000164
		jps[5] = "npctx.wdf"
	elseif jp== "红孩儿" then
		jps[3] = 0x00000165
		jps[5] = "npctx.wdf"
	elseif jp== "戴帽老猴" then
		jps[3] = 0x00000166
		jps[5] = "npctx.wdf"
	elseif jp== "猴毛" then
		jps[3] = 0x00000167
		jps[5] = "npctx.wdf"
	elseif jp== "狐狸精" then
		jps[3] = 0x00000168
		jps[5] = "npctx.wdf"
	elseif jp== "老蝴蝶仙子" then
		jps[3] = 0x00000169
		jps[5] = "npctx.wdf"
	elseif jp== "画皮娘子" then
		jps[3] = 0x00000170
		jps[5] = "npctx.wdf"
	elseif jp== "画师" then
		jps[3] = 0x00000171
		jps[5] = "npctx.wdf"
	elseif jp== "火德星君" then
		jps[3] = 0x00000172
		jps[5] = "npctx.wdf"
	elseif jp== "赭炎" then
		jps[3] = 0x00000173
		jps[5] = "npctx.wdf"
	elseif jp== "鸡驴大神" then
		jps[3] = 0x00000174
		jps[5] = "npctx.wdf"
	elseif jp== "吉祥果" then
		jps[3] = 0x00000175
		jps[5] = "npctx.wdf"
	elseif jp== "金角大王" then
		jps[3] = 0x00000176
		jps[5] = "npctx.wdf"
	elseif jp== "狮子怪" then
		jps[3] = 0x00000177
		jps[5] = "npctx.wdf"
	elseif jp== "泾河龙王" then
		jps[3] = 0x00000178
		jps[5] = "npctx.wdf"
	elseif jp== "精卫" then
		jps[3] = 0x00000179
		jps[5] = "npctx.wdf"
	elseif jp== "鸠摩智" then
		jps[3] = 0x00000180
		jps[5] = "npctx.wdf"
	elseif jp== "开山怪" then
		jps[3] = 0x00000181
		jps[5] = "npctx.wdf"
	elseif jp== "兰亭" then
		jps[3] = 0x00000182
		jps[5] = "npctx.wdf"
	elseif jp== "蓝衣服大婶" then
		jps[3] = 0x00000183
		jps[5] = "npctx.wdf"
	elseif jp== "二郎神" then
		jps[3] = 0x00000184
		jps[5] = "npctx.wdf"
	elseif jp== "侧面观音" then
		jps[3] = 0x00000185
		jps[5] = "npctx.wdf"
	elseif jp== "土猴子" then
		jps[3] = 0x00000186
		jps[5] = "npctx.wdf"
	elseif jp== "老一品侍卫" then
		jps[3] = 0x00000187
		jps[5] = "npctx.wdf"
	elseif jp== "胡子老人" then
		jps[3] = 0x00000188
		jps[5] = "npctx.wdf"
	elseif jp== "才子" then
		jps[3] = 0x00000189
		jps[5] = "npctx.wdf"
	elseif jp== "游客" then
		jps[3] = 0x00000190
		jps[5] = "npctx.wdf"
	elseif jp== "李白" then
		jps[3] = 0x00000191
		jps[5] = "npctx.wdf"
	elseif jp== "大闹李靖" then
		jps[3] = 0x00000192
		jps[5] = "npctx.wdf"
	elseif jp== "老李世民" then
		jps[3] = 0x00000193
		jps[5] = "npctx.wdf"
	elseif jp== "莲生" then
		jps[3] = 0x00000194
		jps[5] = "npctx.wdf"
	elseif jp== "戴莲花冠男性" then
		jps[3] = 0x00000195
		jps[5] = "npctx.wdf"
	elseif jp== "精细小虫" then
		jps[3] = 0x00000196
		jps[5] = "npctx.wdf"
	elseif jp== "女儿国太师" then
		jps[3] = 0x00000197
		jps[5] = "npctx.wdf"
	elseif jp== "斗笠男性" then
		jps[3] = 0x00000198
		jps[5] = "npctx.wdf"
	elseif jp== "六耳灵猴" then
		jps[3] = 0x00000199
		jps[5] = "npctx.wdf"
	elseif jp== "龙君" then
		jps[3] = 0x00000200
		jps[5] = "npctx.wdf"
	elseif jp== "龙女" then
		jps[3] = 0x00000201
		jps[5] = "npctx.wdf"
	elseif jp== "龙马" then
		jps[3] = 0x00000202
		jps[5] = "npctx.wdf"
	elseif jp== "黄衣大婶" then
		jps[3] = 0x00000203
		jps[5] = "npctx.wdf"
	elseif jp== "骆驼" then
		jps[3] = 0x00000204
		jps[5] = "npctx.wdf"
	elseif jp== "绿衣女性" then
		jps[3] = 0x00000205
		jps[5] = "npctx.wdf"
	elseif jp== "新马面" then
		jps[3] = 0x00000206
		jps[5] = "npctx.wdf"
	elseif jp== "买买提" then
		jps[3] = 0x00000207
		jps[5] = "npctx.wdf"
	elseif jp== "玫瑰" then
		jps[3] = 0x00000208
		jps[5] = "npctx.wdf"
	elseif jp== "黑衣大婶" then
		jps[3] = 0x00000209
		jps[5] = "npctx.wdf"
	elseif jp== "孟婆新" then
		jps[3] = 0x00000210
		jps[5] = "npctx.wdf"
	elseif jp== "冥雷" then
		jps[3] = 0x00000211
		jps[5] = "npctx.wdf"
	elseif jp== "冥灵妃子" then
		jps[3] = 0x00000212
		jps[5] = "npctx.wdf"
	elseif jp== "冥顽" then
		jps[3] = 0x00000213
		jps[5] = "npctx.wdf"
	elseif jp== "木甲人" then
		jps[3] = 0x00000214
		jps[5] = "npctx.wdf"
	elseif jp== "大闹哪吒" then
		jps[3] = 0x00000215
		jps[5] = "npctx.wdf"
	elseif jp== "红衣男性" then
		jps[3] = 0x00000216
		jps[5] = "npctx.wdf"
	elseif jp== "念" then
		jps[3] = 0x00000217
		jps[5] = "npctx.wdf"
	elseif jp== "聂小倩" then
		jps[3] = 0x00000218
		jps[5] = "npctx.wdf"
	elseif jp== "新牛头" then
		jps[3] = 0x00000219
		jps[5] = "npctx.wdf"
	elseif jp== "鼻环牛魔王" then
		jps[3] = 0x00000220
		jps[5] = "npctx.wdf"
	elseif jp== "牛魔王幻影" then
		jps[3] = 0x00000221
		jps[5] = "npctx.wdf"
	elseif jp== "摄魂修罗" then
		jps[3] = 0x00000222
		jps[5] = "npctx.wdf"
	elseif jp== "牛头" then
		jps[3] = 0x00000223
		jps[5] = "npctx.wdf"
	elseif jp== "拿花女性" then
		jps[3] = 0x00000224
		jps[5] = "npctx.wdf"
	elseif jp== "戴花女性" then
		jps[3] = 0x00000225
		jps[5] = "npctx.wdf"
	elseif jp== "绿衣服女生" then
		jps[3] = 0x00000226
		jps[5] = "npctx.wdf"
	elseif jp== "红发女性" then
		jps[3] = 0x00000227
		jps[5] = "npctx.wdf"
	elseif jp== "新蜘蛛精" then
		jps[3] = 0x00000228
		jps[5] = "npctx.wdf"
	elseif jp== "新女贼" then
		jps[3] = 0x00000229
		jps[5] = "npctx.wdf"
	elseif jp== "红衣白晶晶" then
		jps[3] = 0x00000230
		jps[5] = "npctx.wdf"
	elseif jp== "胖妖" then
		jps[3] = 0x00000231
		jps[5] = "npctx.wdf"
	elseif jp== "新乞丐" then
		jps[3] = 0x00000232
		jps[5] = "npctx.wdf"
	elseif jp== "千年乌龟" then
		jps[3] = 0x00000233
		jps[5] = "npctx.wdf"
	elseif jp== "黄衣商人" then
		jps[3] = 0x00000234
		jps[5] = "npctx.wdf"
	elseif jp== "咖衣商人" then
		jps[3] = 0x00000235
		jps[5] = "npctx.wdf"
	elseif jp== "毛领商人" then
		jps[3] = 0x00000236
		jps[5] = "npctx.wdf"
	elseif jp== "新樵夫" then
		jps[3] = 0x00000237
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王蓝" then
		jps[3] = 0x00000238
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王红" then
		jps[3] = 0x00000239
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王本色" then
		jps[3] = 0x00000240
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王绿" then
		jps[3] = 0x00000241
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王红" then
		jps[3] = 0x00000242
		jps[5] = "npctx.wdf"
	elseif jp== "秦始皇" then
		jps[3] = 0x00000243
		jps[5] = "npctx.wdf"
	elseif jp== "情花仙子" then
		jps[3] = 0x00000244
		jps[5] = "npctx.wdf"
	elseif jp== "女性二" then
		jps[3] = 0x00000245
		jps[5] = "npctx.wdf"
	elseif jp== "囚犯" then
		jps[3] = 0x00000246
		jps[5] = "npctx.wdf"
	elseif jp== "如来佛祖" then
		jps[3] = 0x00000247
		jps[5] = "npctx.wdf"
	elseif jp== "督监神将" then
		jps[3] = 0x00000248
		jps[5] = "npctx.wdf"
	elseif jp== "李道宗" then
		jps[3] = 0x00000250
		jps[5] = "npctx.wdf"
	elseif jp== "胡子小二" then
		jps[3] = 0x00000251
		jps[5] = "npctx.wdf"
	elseif jp== "戴帽小二" then
		jps[3] = 0x00000252
		jps[5] = "npctx.wdf"
	elseif jp== "戴帕胖子" then
		jps[3] = 0x00000253
		jps[5] = "npctx.wdf"
	elseif jp== "天将" then
		jps[3] = 0x00000254
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王侧面" then
		jps[3] = 0x00000255
		jps[5] = "npctx.wdf"
	elseif jp== "蜃影" then
		jps[3] = 0x00000256
		jps[5] = "npctx.wdf"
	elseif jp== "圣诞老人" then
		jps[3] = 0x00000257
		jps[5] = "npctx.wdf"
	elseif jp== "魔王窟狮子" then
		jps[3] = 0x00000258
		jps[5] = "npctx.wdf"
	elseif jp== "大闹天兵" then
		jps[3] = 0x00000259
		jps[5] = "npctx.wdf"
	elseif jp== "将军倒下" then
		jps[3] = 0x00000260
		jps[5] = "npctx.wdf"
	elseif jp== "木魅" then
		jps[3] = 0x00000261
		jps[5] = "npctx.wdf"
	elseif jp== "落雷之妖" then
		jps[3] = 0x00000262
		jps[5] = "npctx.wdf"
	elseif jp== "水妖" then
		jps[3] = 0x00000263
		jps[5] = "npctx.wdf"
	elseif jp== "小男孩" then
		jps[3] = 0x00000264
		jps[5] = "npctx.wdf"
	elseif jp== "美猴王" then
		jps[3] = 0x00000265
		jps[5] = "npctx.wdf"
	elseif jp== "天龙女" then
		jps[3] = 0x00000266
		jps[5] = "npctx.wdf"
	elseif jp== "木匠" then
		jps[3] = 0x00000267
		jps[5] = "npctx.wdf"
	elseif jp== "铁扇公主" then
		jps[3] = 0x00000268
		jps[5] = "npctx.wdf"
	elseif jp== "兔妖" then
		jps[3] = 0x00000269
		jps[5] = "npctx.wdf"
	elseif jp== "兔耳朵" then
		jps[3] = 0x00000270
		jps[5] = "npctx.wdf"
	elseif jp== "王元宝闺女" then
		jps[3] = 0x00000271
		jps[5] = "npctx.wdf"
	elseif jp== "倭寇" then
		jps[3] = 0x00000272
		jps[5] = "npctx.wdf"
	elseif jp== "海龟" then
		jps[3] = 0x00000273
		jps[5] = "npctx.wdf"
	elseif jp== "胡子小二" then
		jps[3] = 0x00000274
		jps[5] = "npctx.wdf"
	elseif jp== "戴帽胡子" then
		jps[3] = 0x00000275
		jps[5] = "npctx.wdf"
	elseif jp== "异域商人" then
		jps[3] = 0x00000276
		jps[5] = "npctx.wdf"
	elseif jp== "新娘" then
		jps[3] = 0x00000277
		jps[5] = "npctx.wdf"
	elseif jp== "小二" then
		jps[3] = 0x00000278
		jps[5] = "npctx.wdf"
	elseif jp== "箭猴" then
		jps[3] = 0x00000279
		jps[5] = "npctx.wdf"
	elseif jp== "花仙子" then
		jps[3] = 0x00000280
		jps[5] = "npctx.wdf"
	elseif jp== "小男孩" then
		jps[3] = 0x00000281
		jps[5] = "npctx.wdf"
	elseif jp== "小牛魔王" then
		jps[3] = 0x00000282
		jps[5] = "npctx.wdf"
	elseif jp== "小女孩" then
		jps[3] = 0x00000283
		jps[5] = "npctx.wdf"
	elseif jp== "芽" then
		jps[3] = 0x00000284
		jps[5] = "npctx.wdf"
	elseif jp== "成年小熊" then
		jps[3] = 0x00000285
		jps[5] = "npctx.wdf"
	elseif jp== "张嘴小熊" then
		jps[3] = 0x00000286
		jps[5] = "npctx.wdf"
	elseif jp== "小熊" then
		jps[3] = 0x00000287
		jps[5] = "npctx.wdf"
	elseif jp== "新蝴蝶仙子" then
		jps[3] = 0x00000288
		jps[5] = "npctx.wdf"
	elseif jp== "斗笠女性" then
		jps[3] = 0x00000289
		jps[5] = "npctx.wdf"
	elseif jp== "水妖" then
		jps[3] = 0x00000290
		jps[5] = "npctx.wdf"
	elseif jp== "蓝衣青年" then
		jps[3] = 0x00000291
		jps[5] = "npctx.wdf"
	elseif jp== "帕子胖子" then
		jps[3] = 0x00000292
		jps[5] = "npctx.wdf"
	elseif jp== "灰色头像" then
		jps[3] = 0x00000293
		jps[5] = "npctx.wdf"
	elseif jp== "鹿角人身" then
		jps[3] = 0x00000294
		jps[5] = "npctx.wdf"
	elseif jp== "狮子兽" then
		jps[3] = 0x00000295
		jps[5] = "npctx.wdf"
	elseif jp== "斗笠男" then
		jps[3] = 0x00000296
		jps[5] = "npctx.wdf"
	elseif jp== "绿衣女性1" then
		jps[3] = 0x00000297
		jps[5] = "npctx.wdf"
	elseif jp== "白发老头" then
		jps[3] = 0x00000298
		jps[5] = "npctx.wdf"
	elseif jp== "秦广王黄" then
		jps[3] = 0x00000299
		jps[5] = "npctx.wdf"
	elseif jp== "颜如玉" then
		jps[3] = 0x00000300
		jps[5] = "npctx.wdf"
	elseif jp== "翅膀" then
		jps[3] = 0x00000301
		jps[5] = "npctx.wdf"
	elseif jp== "妖火狼" then
		jps[3] = 0x00000302
		jps[5] = "npctx.wdf"
	elseif jp== "鬼" then
		jps[3] = 0x00000303
		jps[5] = "npctx.wdf"
	elseif jp== "新吸血鬼" then
		jps[3] = 0x00000304
		jps[5] = "npctx.wdf"
	elseif jp== "新老妖" then
		jps[3] = 0x00000305
		jps[5] = "npctx.wdf"
	elseif jp== "银角大王" then
		jps[3] = 0x00000306
		jps[5] = "npctx.wdf"
	elseif jp== "印度阿三" then
		jps[3] = 0x00000307
		jps[5] = "npctx.wdf"
	elseif jp== "胖鱼怪" then
		jps[3] = 0x00000308
		jps[5] = "npctx.wdf"
	elseif jp== "遇难路人" then
		jps[3] = 0x00000309
		jps[5] = "npctx.wdf"
	elseif jp== "拂尘老头" then
		jps[3] = 0x00000310
		jps[5] = "npctx.wdf"
	elseif jp== "青楼老板" then
		jps[3] = 0x00000311
		jps[5] = "npctx.wdf"
	elseif jp== "新智圣仙" then
		jps[3] = 0x00000312
		jps[5] = "npctx.wdf"
	elseif jp== "九点和尚" then
		jps[3] = 0x00000313
		jps[5] = "npctx.wdf"













--否则为空时的显示
	--else
		-- jps[1] = 0x00000009 --召唤兽默认头像
		-- jps[2] = 0x0B200001
		-- jps[3] = 0x0B300001
		-- jps[4] = 0x0B400001
		-- jps[5] = "zhstx.wdf"
	end

	return jps
end
function 引擎.取特殊头像(jp)
	local jps = {}
	if jp == "逍遥生" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001002
		jps[12] = 0X00010020
		jps[13] = 0X00000001
	elseif jp == "剑侠客" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001003
		jps[12] = 0X00010030
		jps[13] = 0X00000002
	elseif jp == "猛壮士" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001004
		jps[12] = 0X00010040
		jps[13] = 0X00000003
	elseif jp == "飞剑侠" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001005
		jps[12] = 0X00010050
		jps[13] = 0X00000004
	elseif jp == "纯阳子" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001006
		jps[12] = 0X00010060
		jps[13] = 0X00000005
	elseif jp == "神秀生" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001007
		jps[12] = 0X00010070
		jps[13] = 0X00000006
	elseif jp == "飞燕女" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001008
		jps[12] = 0X00010080
		jps[13] = 0X00000008
	elseif jp == "俏千金" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001009
		jps[12] = 0X00010090
		jps[13] = 0X00000007
	elseif jp == "英女侠" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001010
		jps[12] = 0X00010100
		jps[13] = 0X00000009
	elseif jp == "燕山雪" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001011
		jps[12] = 0X00010110
		jps[13] = 0X00000010
	elseif jp == "红拂女" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001012
		jps[12] = 0X00010120
		jps[13] = 0X00000011
	elseif jp == "玲珑女" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001013
		jps[12] = 0X00010130
		jps[13] = 0X00000012
	elseif jp == "夺命妖" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001014
		jps[12] = 0X00010140
		jps[13] = 0X00000014
	elseif jp == "虎头怪" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001015
		jps[12] = 0X00010150
		jps[13] = 0X00000015
	elseif jp == "巨魔王" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001016
		jps[12] = 0X00010160
		jps[13] = 0X00000013
	elseif jp == "逆天魔" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001017
		jps[12] = 0X00010170
		jps[13] = 0X00000017
	elseif jp == "混天魔" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001018
		jps[12] = 0X00010180
		jps[13] = 0X00000016
	elseif jp == "绝影魔" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001019
		jps[12] = 0X00010190
		jps[13] = 0X00000018
	elseif jp == "狐美人" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001020
		jps[12] = 0X00010200
		jps[13] = 0X00000019
	elseif jp == "小蛮妖" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001021
		jps[12] = 0X00010210
		jps[13] = 0X00000021
	elseif jp == "骨精灵" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001022
		jps[12] = 0X00010220
		jps[13] = 0X00000020
	elseif jp == "媚灵狐" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001023
		jps[12] = 0X00010230
		jps[13] = 0X00000022
	elseif jp == "九尾狐" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001024
		jps[12] = 0X00010240
		jps[13] = 0X00000023
	elseif jp == "霜月灵" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001025
		jps[12] = 0X00010250
		jps[13] = 0X00000024
	elseif jp == "神天兵" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001026
		jps[12] = 0X00010260
		jps[13] = 0X00000025
	elseif jp == "龙战将" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001027
		jps[12] = 0X00010270
		jps[13] = 0X00000026
	elseif jp == "智圣仙" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001028
		jps[12] = 0X00010280
		jps[13] = 0X00000027
	elseif jp == "武尊神" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001029
		jps[12] = 0X00010290
		jps[13] = 0X00000028
	elseif jp == "紫薇神" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001030
		jps[12] = 0X00010300
		jps[13] = 0X00000029
	elseif jp == "青阳使" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001031
		jps[12] = 0X00010310
		jps[13] = 0X00000030
	elseif jp == "舞天姬" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001032
		jps[12] = 0X00010320
		jps[13] = 0X00000031
	elseif jp == "精灵仙" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001033
		jps[12] = 0X00010330
		jps[13] = 0X00000033
	elseif jp == "玄剑娥" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001034
		jps[12] = 0X00010340
		jps[13] = 0X00000032
	elseif jp == "玄天姬" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001035
		jps[12] = 0X00010350
		jps[13] = 0X00000034
	elseif jp == "霓裳仙" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001036
		jps[12] = 0X00010360
		jps[13] = 0X00000035
	elseif jp == "云中君" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001037
		jps[12] = 0X00010370
		jps[13] = 0X00000036
	elseif jp == "猎魂引" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001038
		jps[12] = 0X00010380
		jps[13] = 0X00000037
	elseif jp == "祭剑魂" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001039
		jps[12] = 0X00010390
		jps[13] = 0X00000039
	elseif jp == "无涯子" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001040
		jps[12] = 0X00010400
		jps[13] = 0X00000038
	elseif jp == "南冠客" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001041
		jps[12] = 0X00010410
		jps[13] = 0X00000040
	elseif jp == "夜溪灵" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001042
		jps[12] = 0X00010420
		jps[13] = 0X00000041
	elseif jp == "幽梦影" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001043
		jps[12] = 0X00010430
		jps[13] = 0X00000042
	elseif jp == "墨衣行" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001044
		jps[12] = 0X00010440
		jps[13] = 0X00000043
	elseif jp == "镜花影" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001045
		jps[12] = 0X00010450
		jps[13] = 0X00000044
	elseif jp == "沧浪君" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001046
		jps[12] = 0X00010460
	elseif jp == "忘忧子" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001047
		jps[12] = 0X00010470
	elseif jp == "龙渊客" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001048
		jps[12] = 0X00010480
	elseif jp == "游无极" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001049
		jps[12] = 0X00010490
	elseif jp == "木兰行" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001050
		jps[12] = 0X00010500
	elseif jp == "骊珠儿" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001051
		jps[12] = 0X00010510
	elseif jp == "莫解语" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001052
		jps[12] = 0X00010520
	elseif jp == "临九渊" then
		jps[10] = "Interface.wdf"
		jps[11] = 0X00001053
		jps[12] = 0X00010530
	end
	return jps
end