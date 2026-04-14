--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-12-15 13:44:51
--======================================================================--
function 引擎.特效库(tx)
	local txs = {}


--人 混乱
	if tx == "反间之计" then
		txs[1] = 0x00000001
		txs[2] = "rwfsdh.wdf"
	elseif tx == "情真意切" then
		txs[1] = 0x00000002
		txs[2] = "rwfsdh.wdf"
	elseif tx == "馋言相加" then
		txs[1] = 0x00000003
		txs[2] = "rwfsdh.wdf"
	elseif tx == "借刀杀人" then
		txs[1] = 0x00000004
		txs[2] = "rwfsdh.wdf"
	elseif tx == "失心狂乱" then
		txs[1] = 0x00000005
		txs[2] = "rwfsdh.wdf"


--混乱状态

	elseif
		tx == "状态_反间之计" or
		tx == "状态_情真意切" or
		tx == "状态_馋言相加" or
		tx == "状态_借刀杀人" or
		tx == "状态_失心狂乱" then
		txs[1] = 0x10000001
		txs[2] = "rwfsdh.wdf"


--人 封印

	elseif tx == "作茧自缚" then
		txs[1] = 0x00000006
		txs[2] = "rwfsdh.wdf"
	elseif tx == "金蛇缠丝" then
		txs[1] = 0x00000007
		txs[2] = "rwfsdh.wdf"
	elseif tx == "天罗地网" then
		txs[1] = 0x00000008
		txs[2] = "rwfsdh.wdf"
	elseif tx == "作壁上观" then
		txs[1] = 0x00000009
		txs[2] = "rwfsdh.wdf"
	elseif tx == "四面楚歌" then
		txs[1] = 0x00000010
		txs[2] = "rwfsdh.wdf"


--封印状态

	elseif
		tx == "状态_作茧自缚" or
		tx == "状态_金蛇缠丝" or
		tx == "状态_天罗地网" or
		tx == "状态_作壁上观" or
		tx == "状态_四面楚歌" then
		txs[1] = 0x10000002
		txs[2] = "rwfsdh.wdf"


--人 昏睡

	elseif tx == "催眠咒" then
		txs[1] = 0x00000011
		txs[2] = "rwfsdh.wdf"
	elseif tx == "瞌睡咒" then
		txs[1] = 0x00000012
		txs[2] = "rwfsdh.wdf"
	elseif tx == "离魂咒" then
		txs[1] = 0x00000013
		txs[2] = "rwfsdh.wdf"
	elseif tx == "迷魂醉" then
		txs[1] = 0x00000014
		txs[2] = "rwfsdh.wdf"
	elseif tx == "百日眠" then
		txs[1] = 0x00000015
		txs[2] = "rwfsdh.wdf"




--昏睡状态

	elseif
		tx == "状态_催眠咒" or
		tx == "状态_瞌睡咒" or
		tx == "状态_离魂咒" or
		tx == "状态_迷魂醉" or
		tx == "状态_百日眠" then
		txs[1] = 0x10000003
		txs[2] = "rwfsdh.wdf"



--人 毒法

	elseif tx == "蛇蝎美人" then
		txs[1] = 0x00000016
		txs[2] = "rwfsdh.wdf"
	elseif tx == "追魂迷香" then
		txs[1] = 0x00000017
		txs[2] = "rwfsdh.wdf"
	elseif tx == "断肠烈散" then
		txs[1] = 0x00000018
		txs[2] = "rwfsdh.wdf"
	elseif tx == "鹤顶红粉" then
		txs[1] = 0x00000019
		txs[2] = "rwfsdh.wdf"
	elseif tx == "万毒攻心" then
		txs[1] = 0x00000020
		txs[2] = "rwfsdh.wdf"





--中毒状态

	elseif
		tx == "状态_蛇蝎美人" or
		tx == "状态_追魂迷香" or
		tx == "状态_断肠烈散" or
		tx == "状态_鹤顶红粉" or
		tx == "状态_万毒攻心" then
		txs[1] = 0x10000004
		txs[2] = "rwfsdh.wdf"





--魔 震慑

	elseif tx == "夺命勾魂" then
		txs[1] = 0x00000021
		txs[2] = "rwfsdh.wdf"
	elseif tx == "追神摄魄" then
		txs[1] = 0x00000022
		txs[2] = "rwfsdh.wdf"
	elseif tx == "魔音摄心" then
		txs[1] = 0x00000023
		txs[2] = "rwfsdh.wdf"
	elseif tx == "销魂蚀骨" then
		txs[1] = 0x00000024
		txs[2] = "rwfsdh.wdf"
	elseif tx == "阎罗追命" then
		txs[1] = 0x00000025
		txs[2] = "rwfsdh.wdf"


--魔 牛法

	elseif tx == "妖之魔力" then
		txs[1] = 0x00000026
		txs[2] = "rwfsdh.wdf"
	elseif tx == "力神复苏" then
		txs[1] = 0x00000027
		txs[2] = "rwfsdh.wdf"
	elseif tx == "狮王之怒" then
		txs[1] = 0x00000028
		txs[2] = "rwfsdh.wdf"
	elseif tx == "兽王神力"or tx == "如鱼得水"  then
		txs[1] = 0x00000029
		txs[2] = "rwfsdh.wdf"
	elseif tx == "魔神附身" then
		txs[1] = 0x00000030
		txs[2] = "rwfsdh.wdf"
    elseif tx == "亢龙加攻" then
        txs[1] = 0x5C258A91
		txs[2] = "rwfsdh.wdf"
    elseif tx == "状态_亢龙加攻" then
    	txs[1] = 0xA26FD870
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_花魂灼烧" then
    	txs[1] = 0x9A2B88C3
    	txs[2] = "rwfsdh.wdf"
--牛状态

	elseif
		tx == "状态_妖之魔力" or
		tx == "状态_力神复苏" or
		tx == "状态_狮王之怒" or
		tx == "状态_兽王神力" or
		tx == "状态_魔神附身" or tx == "状态_如鱼得水"  then
		txs[1] = 0x10000005
		txs[2] = "rwfsdh.wdf"





--魔 盘法

	elseif tx == "红袖添香" then
		txs[1] = 0x00000031
		txs[2] = "rwfsdh.wdf"
	elseif tx == "莲步轻舞" then
		txs[1] = 0x00000032
		txs[2] = "rwfsdh.wdf"
	elseif tx == "楚楚可怜" then
		txs[1] = 0x00000033
		txs[2] = "rwfsdh.wdf"
	elseif tx == "魔神护体" then
		txs[1] = 0x00000034
		txs[2] = "rwfsdh.wdf"
	elseif tx == "含情脉脉" then
		txs[1] = 0x00000035
		txs[2] = "rwfsdh.wdf"


--盘状态

	elseif
		tx == "状态_红袖添香" or
		tx == "状态_莲步轻舞" or
		tx == "状态_楚楚可怜" or
		tx == "状态_魔神护体" or
		tx == "状态_含情脉脉" then
		txs[1] = 0x10000006
		txs[2] = "rwfsdh.wdf"







--魔 速法

	elseif tx == "魔之飞步" then
		txs[1] = 0x00000036
		txs[2] = "rwfsdh.wdf"
	elseif tx == "急速之魔" then
		txs[1] = 0x00000037
		txs[2] = "rwfsdh.wdf"
	elseif tx == "魔神飞舞" then
		txs[1] = 0x00000038
		txs[2] = "rwfsdh.wdf"
	elseif tx == "天外飞魔" then
		txs[1] = 0x00000039
		txs[2] = "rwfsdh.wdf"
	elseif tx == "乾坤借速" then
		txs[1] = 0x00000040
		txs[2] = "rwfsdh.wdf"



--速状态

	elseif
		tx == "状态_魔之飞步" or
		tx == "状态_急速之魔" or
		tx == "状态_魔神飞舞" or
		tx == "状态_天外飞魔" or
		tx == "状态_乾坤借速" then
		txs[1] = 0x10000007
		txs[2] = "rwfsdh.wdf"










--仙 风法

	elseif tx == "飞砂走石" then
		txs[1] = 0x00000041
		txs[2] = "rwfsdh.wdf"
	elseif tx == "乘风破浪" then
		txs[1] = 0x00000042
		txs[2] = "rwfsdh.wdf"
	elseif tx == "太乙生风"  or tx == "竹扫帚" then
		txs[1] = 0x00000043
		txs[2] = "rwfsdh.wdf"
	elseif tx == "风雷涌动" then
		txs[1] = 0x00000044
		txs[2] = "rwfsdh.wdf"
	elseif tx == "袖里乾坤" then--45
		txs[1] = 0x00000045
		txs[2] = "rwfsdh.wdf"



--仙 雷法

	elseif tx == "雷霆霹雳" then
		txs[1] = 0x00000046
		txs[2] = "rwfsdh.wdf"
	elseif tx == "日照光华" then
		txs[1] = 0x00000047
		txs[2] = "rwfsdh.wdf"
	elseif tx == "雷神怒击" then
		txs[1] = 0x00000048
		txs[2] = "rwfsdh.wdf"
	elseif tx == "电闪雷鸣" then
		txs[1] = 0x00000049
		txs[2] = "rwfsdh.wdf"
	elseif tx == "天诛地灭" then
		txs[1] = 0x00000050
		txs[2] = "rwfsdh.wdf"




--仙 水法

	elseif tx == "龙卷雨击" then
		txs[1] = 0x00000051
		txs[2] = "rwfsdh.wdf"
	elseif tx == "龙腾水溅" then
		txs[1] = 0x00000052
		txs[2] = "rwfsdh.wdf"
	elseif tx == "龙啸九天" then
		txs[1] = 0x00000053
		txs[2] = "rwfsdh.wdf"
	elseif tx == "蛟龙出海" then
		txs[1] = 0x00000054
		txs[2] = "rwfsdh.wdf"
	elseif tx == "九龙冰封" then
		txs[1] = 0x00000055
		txs[2] = "rwfsdh.wdf"




--仙 火法

	elseif tx == "地狱烈火" then
		txs[1] = 0x00000056
		txs[2] = "rwfsdh.wdf"
	elseif tx == "天雷怒火" then
		txs[1] = 0x00000057
		txs[2] = "rwfsdh.wdf"
	elseif tx == "三味真火" then
		txs[1] = 0x00000058
		txs[2] = "rwfsdh.wdf"
	elseif tx == "烈火骄阳" then
		txs[1] = 0x00000059
		txs[2] = "rwfsdh.wdf"
	elseif tx == "九阴纯火" then
		txs[1] = 0x00000060
		txs[2] = "rwfsdh.wdf"




--鬼 鬼火


	elseif tx == "幽冥鬼火" then
		txs[1] = 0x00000061
		txs[2] = "rwfsdh.wdf"
	elseif tx == "火影迷踪" then
		txs[1] = 0x00000062
		txs[2] = "rwfsdh.wdf"
	elseif tx == "冥烟销骨" then
		txs[1] = 0x00000063
		txs[2] = "rwfsdh.wdf"
	elseif tx == "落日熔金" then
		txs[1] = 0x00000064
		txs[2] = "rwfsdh.wdf"
	elseif tx == "血海深仇" then
		txs[1] = 0x00000065
		txs[2] = "rwfsdh.wdf"




--鬼 三尸虫


	elseif tx == "吸血水蛭" then
		txs[1] = 0x00000066
		txs[2] = "rwfsdh.wdf"
	elseif tx == "六翅毒蝉" then
		txs[1] = 0x00000067
		txs[2] = "rwfsdh.wdf"
	elseif tx == "啮骨抽髓" then
		txs[1] = 0x00000068
		txs[2] = "rwfsdh.wdf"
	elseif tx == "血煞之蛊" then
		txs[1] = 0x00000069
		txs[2] = "rwfsdh.wdf"
	elseif tx == "吸星大法" then
		txs[1] = 0x00000070
		txs[2] = "rwfsdh.wdf"




--鬼 遗忘


	elseif tx == "麻沸散" then
		txs[1] = 0x00000071
		txs[2] = "rwfsdh.wdf"
	elseif tx == "鬼失惊" then
		txs[1] = 0x00000072
		txs[2] = "rwfsdh.wdf"
	elseif tx == "乱魂钉" then
		txs[1] = 0x00000073
		txs[2] = "rwfsdh.wdf"
	elseif tx == "失心疯" then
		txs[1] = 0x00000074
		txs[2] = "rwfsdh.wdf"
	elseif tx == "孟婆汤" then
		txs[1] = 0x00000075
		txs[2] = "rwfsdh.wdf"




--遗忘状态

	elseif
		tx == "状态_麻沸散" or
		tx == "状态_鬼失惊" or
		tx == "状态_乱魂钉" or
		tx == "状态_失心疯" or
		tx == "状态_孟婆汤" then
		txs[1] = 0x10000008
		txs[2] = "rwfsdh.wdf"




--鬼 魅惑


	elseif tx == "幽怜魅影" or tx == "幽怜魅影我" or tx == "幽怜魅影敌"  then
		txs[1] = 0x00000076
		txs[2] = "rwfsdh.wdf"
	elseif tx == "醉生梦死"or tx == "醉生梦死我" or tx == "醉生梦死敌"  then
		txs[1] = 0x00000077
		txs[2] = "rwfsdh.wdf"
	elseif tx == "一曲销魂" or tx == "一曲销魂我" or tx == "一曲销魂敌" then
		txs[1] = 0x00000078
		txs[2] = "rwfsdh.wdf"
	elseif tx == "秦丝冰雾" or tx == "秦丝冰雾我" or tx == "秦丝冰雾敌" then
		txs[1] = 0x00000079
		txs[2] = "rwfsdh.wdf"
	elseif tx == "倩女幽魂" or tx == "倩女幽魂我" or tx == "倩女幽魂敌" then
		txs[1] = 0x00000080
		txs[2] = "rwfsdh.wdf"



--魅惑状态

	elseif
		tx == "状态_幽怜魅影" or tx == "状态_幽怜魅影我" or tx == "状态_幽怜魅影敌" or
		tx == "状态_醉生梦死" or tx == "状态_醉生梦死我" or tx == "状态_醉生梦死敌" or
		tx == "状态_一曲销魂" or tx == "状态_一曲销魂我" or tx == "状态_一曲销魂敌" or
		tx == "状态_秦丝冰雾" or tx == "状态_秦丝冰雾我" or tx == "状态_秦丝冰雾敌" or
		tx == "状态_倩女幽魂" or tx == "状态_倩女幽魂我" or tx == "状态_倩女幽魂敌" then
		txs[1] = 0x10000013
		txs[2] = "rwfsdh.wdf"






--龙 霹雳


	elseif tx == "平地生雷" then
		txs[1] = 0x00000076
		txs[2] = "rwfsdh.wdf"
	elseif tx == "惊霆贯顶" then
		txs[1] = 0x00000077
		txs[2] = "rwfsdh.wdf"
	elseif tx == "列缺霹雳" then
		txs[1] = 0x00000078
		txs[2] = "rwfsdh.wdf"
	elseif tx == "风雷万钧" then
		txs[1] = 0x00000079
		txs[2] = "rwfsdh.wdf"
	elseif tx == "震天动地" then
		txs[1] = 0x00000080
		txs[2] = "rwfsdh.wdf"



--龙 沧波


	elseif tx == "碧海潮生" then
		txs[1] = 0x00000076
		txs[2] = "rwfsdh.wdf"
	elseif tx == "怒涛拍岸" then
		txs[1] = 0x00000077
		txs[2] = "rwfsdh.wdf"
	elseif tx == "洪波涌起" then
		txs[1] = 0x00000078
		txs[2] = "rwfsdh.wdf"
	elseif tx == "白浪滔天" then
		txs[1] = 0x00000079
		txs[2] = "rwfsdh.wdf"
	elseif tx == "沧海横流" then
		txs[1] = 0x00000080
		txs[2] = "rwfsdh.wdf"



--沧波状态

	elseif
		tx == "状态_碧海潮生" or
		tx == "状态_怒涛拍岸" or
		tx == "状态_洪波涌起" or
		tx == "状态_白浪滔天" or
		tx == "状态_沧海横流" then
		txs[1] = 0x10000010
		txs[2] = "rwfsdh.wdf"







--龙 甘霖


	elseif tx == "久旱初雨" then
		txs[1] = 0x00000076
		txs[2] = "rwfsdh.wdf"
	elseif tx == "兴云致雨" then
		txs[1] = 0x00000077
		txs[2] = "rwfsdh.wdf"
	elseif tx == "润物无声" then
		txs[1] = 0x00000078
		txs[2] = "rwfsdh.wdf"
	elseif tx == "沛然莫御" then
		txs[1] = 0x00000079
		txs[2] = "rwfsdh.wdf"
	elseif tx == "泽被万物" then
		txs[1] = 0x00000080
		txs[2] = "rwfsdh.wdf"




--甘霖状态

	elseif
		tx == "状态_久旱初雨" or
		tx == "状态_兴云致雨" or
		tx == "状态_润物无声" or
		tx == "状态_沛然莫御" or
		tx == "状态_泽被万物" then
		txs[1] = 0x10000011
		txs[2] = "rwfsdh.wdf"









--龙 扶摇


	elseif tx == "激浊扬清" then
		txs[1] = 0x00000076
		txs[2] = "rwfsdh.wdf"
	elseif tx == "狂飙怒号" then
		txs[1] = 0x00000077
		txs[2] = "rwfsdh.wdf"
	elseif tx == "扶摇而上" then
		txs[1] = 0x00000078
		txs[2] = "rwfsdh.wdf"
	elseif tx == "凌虚御风" then
		txs[1] = 0x00000079
		txs[2] = "rwfsdh.wdf"
	elseif tx == "飞举九天" then
		txs[1] = 0x00000080
		txs[2] = "rwfsdh.wdf"



--扶摇状态

	elseif
		tx == "状态_激浊扬清" or
		tx == "状态_狂飙怒号" or
		tx == "状态_扶摇而上" or
		tx == "状态_凌虚御风" or
		tx == "状态_飞举九天" then
		txs[1] = 0x10000012
		txs[2] = "rwfsdh.wdf"




    elseif tx == "孤竹特效" then
		txs[1] = 0x00000216
		txs[2] = "xinbaobao.wdf"
    elseif tx == "雷劫特效" then
		txs[1] = 0x00000015
		txs[2] = "cestup.wdf"
	elseif tx == "隐身" then
		txs[1] = 0x00000038
		txs[2] = "mj.wdf"
	elseif tx == "防御" then
		txs[1] = 0x00000319
		txs[2] = "dhdh.wdf"
    elseif tx=="青龙阵" then
	    txs[1] = 0x00000001
		txs[2] = "effect.wd2"
	elseif tx=="白虎阵" then
		txs[1] = 0x00000002
		txs[2] = "effect.wd2"
	elseif tx=="火猿阵" then
		txs[1] = 0x00000003
		txs[2] = "effect.wd2"
	elseif tx=="苍狼阵" then
		txs[1] = 0x00000004
		txs[2] = "effect.wd2"
	elseif tx=="金牛阵" then
		txs[1] = 0x00000005
		txs[2] = "effect.wd2"
	elseif tx=="赤马阵" then
		txs[1] = 0x00000006
		txs[2] = "effect.wd2"
	elseif tx=="玄武阵" then
		txs[1] = 0x00000007
		txs[2] = "effect.wd2"
	elseif tx=="朱雀阵" then
		txs[1] = 0x00000008
		txs[2] = "effect.wd2"
	elseif tx=="黄鹤阵" then
		txs[1] = 0x00000009
		txs[2] = "effect.wd2"
	elseif tx == "心猿攻击" then
		txs[1] = 0x00000052
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击1" then
		txs[1] = 0x00000047
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击2" then
		txs[1] = 0x00000051
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击3" then
		txs[1] = 0x00000051
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击4" then
		txs[1] = 0x00000049
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击5" then
		txs[1] = 0x00000049
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击7" then
		txs[1] = 0x00000049
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿攻击8" then
		txs[1] = 0x00000049--
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿撤回" then
		txs[1] = 0x00000051
		txs[2] = "xinbaobao.wdf"
	elseif tx == "心猿待机" then
		txs[1] = 0x00000057
		txs[2] = "xinbaobao.wdf"
    elseif tx == "猛击攻击1" then
		txs[1] = 0x00000001
		txs[2] = "mj.wdf"
	elseif tx == "猛击攻击2" then
		txs[1] = 0x00000009
		txs[2] = "mj.wdf"
	elseif tx == "猛击攻击3" then
		txs[1] = 0x00000014
		txs[2] = "mj.wdf"
	elseif tx == "猛击攻击4" then
		txs[1] = 0x00000002
		txs[2] = "mj.wdf"
	elseif tx == "猛击攻击5" then
		txs[1] = 0x00000005
		txs[2] = "mj.wdf"
	elseif tx == "猛击攻击6" then
		txs[1] = 0x00000006
		txs[2] = "mj.wdf"
	elseif tx == "猛击攻击7" then
		txs[1] = 0x00000007--
		txs[2] = "mj.wdf"
	elseif tx == "孟极撤回" then
		txs[1] = 0x00000020
		txs[2] = "mj.wdf"
	elseif tx == "龙兔起跳" then
		txs[1] = 0x00000024
		txs[2] = "mj.wdf"
	elseif tx == "配饰龙兔起跳" then
		txs[1] = 0x00000152
		txs[2] = "mj.wdf"
	elseif tx == "龙兔起跳2" then
		txs[1] = 0x00000023
		txs[2] = "mj.wdf"
	elseif tx == "配饰龙兔起跳2" then
		txs[1] =0x00000153
		txs[2] = "mj.wdf"
	elseif tx == "龙兔起跳3" then
		txs[1] = 0x00000022
		txs[2] = "mj.wdf"
	elseif tx == "配饰龙兔起跳3" then
		txs[1] = 0x00000022
		txs[2] = "mj.wdf"
	elseif tx == "升级" then
		txs[1] = 0xCCB8436A
		txs[2] = "mj.wdf"
	elseif tx == "悟1" then
		txs[1] = 0x00000064
		txs[2] = "mj.wdf"
	elseif tx == "悟2" then
		txs[1] = 0x00000067
		txs[2] = "mj.wdf"
	elseif tx == "元旦" then
		txs[1] = 0x00000167
		txs[2] = "mj.wdf"
	elseif tx == "加血" then
		txs[1] = 0x00000013
		txs[2] = "dhdh.wdf"
	elseif tx == "加蓝" then
		txs[1] = 0x00000012
		txs[2] = "dhdh.wdf"
	elseif tx == "双加" then
		txs[1] = 0x00000017
		txs[2] = "dhdh.wdf"
	elseif tx == "失败" then
		txs[1] = 0x00000018
		txs[2] = "dhdh.wdf"
	elseif tx == "成功" then
		txs[1] = 0x00000343
		txs[2] = "dhdh.wdf"
	elseif tx == "剑荡四方" then
		txs[1] = 0x10261001
		txs[2] = "zhsmx.wdf"
	elseif tx == "剑意" then
		txs[1] = 0x00000085
		txs[2] = "mj.wdf"
	elseif tx == "水中探月" or  tx == "水中探月2" then
		txs[1] = 0x10126002
		txs[2] = "zhsmx.wdf"
	elseif tx == "配饰水中探月" or  tx == "配饰水中探月2" then
		txs[1] = 0x00000155
		txs[2] = "mj.wdf"


	elseif tx == "水中探月3" then
		txs[1] = 0x00000021
		txs[2] = "mj.wdf"
	elseif tx == "水中探月4" then
		txs[1] = 0x00000031
		txs[2] = "mj.wdf"
	elseif tx == "水中探月5" then
		txs[1] = 0x00000032
		txs[2] = "mj.wdf"
	elseif tx == "配饰水中探月3" then
		txs[1] = 0x00000160
		txs[2] = "mj.wdf"
	elseif tx == "配饰水中探月4" then
		txs[1] = 0x00000160
		txs[2] = "mj.wdf"
	elseif tx == "配饰水中探月5" then
		txs[1] = 0x00000160
		txs[2] = "mj.wdf"







	elseif tx == "状态_震荡" then
		txs[1] = 0x00000027
		txs[2] = "mj.wdf"
	elseif tx == "抓捕" then
		txs[1] = 0x00000070
		txs[2] = "mj.wdf"



--召唤法术动画
	elseif tx == "春回大地"  then
		txs[1] = 0x00000119
		txs[2] = "rwfsdh.wdf"
	elseif tx == "夺魂索命"  then
		txs[1] = 0x00000159
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_夺魂"  then
		txs[1] = 0x00000120
		txs[2] = "rwfsdh.wdf"
	elseif tx == "舍生取义"  then
		txs[1] = 0x00000129
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_舍生取义"  then
		txs[1] = 0x00000130
		txs[2] = "rwfsdh.wdf"
	elseif tx == "如虎添翼"  then
		txs[1] = 0x00000123
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_如虎添翼"  then
		txs[1] = 0x00000124
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_开山裂石"  then
		txs[1] = 0x00000109
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_戟指怒目"  then
		txs[1] = 0x00000109
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_气贯长虹"  then
		txs[1] = 0x00000109
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_恭行天罚"  then
		txs[1] = 0x00000109
		txs[2] = "rwfsdh.wdf"
	elseif tx == "濯后涤尘"  then
		txs[1] = 0x00000110
		txs[2] = "rwfsdh.wdf"
	elseif tx == "洞若观火"  then
		txs[1] = 0x00000110
		txs[2] = "rwfsdh.wdf"
	elseif tx == "慧眼菩提"  then
		txs[1] = 0x00000111
		txs[2] = "rwfsdh.wdf"
	elseif tx == "醍醐灌顶"  then
		txs[1] = 0x00000111
		txs[2] = "rwfsdh.wdf"
	elseif tx=="高级醍醐"  then
        txs[1] = 0xFF424F37
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_高级醍醐" then
	    txs[1] = 0x0149DDEE
		txs[2] = "rwfsdh.wdf"
	elseif tx=="余音袅袅"  then
        txs[1] = 0x00000207
		txs[2] = "rwfsdh.wdf"
    elseif tx=="状态_余音袅袅"  then
        txs[1] = 0x00000206
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_濯后涤尘" or tx == "状态_洞若观火" or tx == "状态_慧眼菩提" or tx == "状态_醍醐灌顶"   then
		txs[1] = 0x00000112
		txs[2] = "rwfsdh.wdf"
	elseif tx == "拖泥带水"  then
		txs[1] = 0x00000107
		txs[2] = "rwfsdh.wdf"
	elseif tx == "迟徊不决"  then
		txs[1] = 0x00000107
		txs[2] = "rwfsdh.wdf"
	elseif tx == "神迟魂钝"  then
		txs[1] = 0x00000107
		txs[2] = "rwfsdh.wdf"
	elseif tx == "泥足巨人"  then
		txs[1] = 0x00000107
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_拖泥带水" or tx == "状态_迟徊不决" or tx == "状态_神迟魂钝" or tx == "状态_泥足巨人"  then
		txs[1] = 0x00000108
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_千松扫尾" or tx == "状态_雪上加霜"  then
		txs[1] = 0x00000167
		txs[2] = "rwfsdh.wdf"
	elseif tx == "如来神掌1"  then
		txs[1] = 0x00000101
		txs[2] = "rwfsdh.wdf"
	elseif tx == "如来神掌2"  then
		txs[1] = 0x00000102
		txs[2] = "rwfsdh.wdf"
	elseif tx == "如来神掌3"  then
		txs[1] = 0x00000103
		txs[2] = "rwfsdh.wdf"
	elseif tx == "柔若无骨"  then
		txs[1] = 0x00000105
		txs[2] = "rwfsdh.wdf"
	elseif tx == "烟行媚视"  then
		txs[1] = 0x00000105
		txs[2] = "rwfsdh.wdf"
	elseif tx == "红衰翠减"  then
		txs[1] = 0x00000104
		txs[2] = "rwfsdh.wdf"
	elseif tx == "此恨绵绵"  then
		txs[1] = 0x00000105
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_柔若无骨" or tx == "状态_烟行媚视" or tx == "状态_红衰翠减" or tx == "状态_此恨绵绵"  then
		txs[1] = 0x00000106
		txs[2] = "rwfsdh.wdf"

	elseif tx == "状态_雾里看花"  then
		txs[1] = 0x0000030
		txs[2] = "mj.wdf"
	elseif tx == "雾里看花碎"  then
		txs[1] = 0x00000029
		txs[2] = "mj.wdf"


	elseif tx == "绝境逢生"  then
		txs[1] = 0x00000113
		txs[2] = "rwfsdh.wdf"
	elseif tx == "化无"  then
		txs[1] = 0x00000114
		txs[2] = "rwfsdh.wdf"
	elseif tx == "化无消耗"  then
		txs[1] = 0x00000115
		txs[2] = "rwfsdh.wdf"
	elseif tx == "将死"  then
		txs[1] = 0x00000116
		txs[2] = "rwfsdh.wdf"
	elseif tx == "将死2"  then
		txs[1] = 0x00000116
		txs[2] = "rwfsdh.wdf"
	elseif tx == "当头棒喝"  then
		txs[1] = 0x00000116
		txs[2] = "rwfsdh.wdf"
	elseif tx == "明察秋毫"  then
		txs[1] = 0x00000153
		txs[2] = "rwfsdh.wdf"
	elseif tx == "双管齐下"  then
		txs[1] = 0x00000118
		txs[2] = "rwfsdh.wdf"
	elseif tx == "作鸟兽散"  then
		txs[1] = 0x00000113
		txs[2] = "rwfsdh.wdf"
	elseif tx == "扶伤"  then
		txs[1] = 0x00000198
		txs[2] = "rwfsdh.wdf"

	elseif tx == "强化悬刃"  then
		txs[1] = 0x00000197
		txs[2] = "rwfsdh.wdf"
	elseif tx == "强化遗患"  then
		txs[1] = 0x00000122
		txs[2] = "rwfsdh.wdf"

	elseif tx == "涅槃"  then
		txs[1] = 0x00000125
		txs[2] = "rwfsdh.wdf"
	elseif tx == "分花拂柳"  then
		txs[1] = 0x00000126
		txs[2] = "rwfsdh.wdf"
	elseif tx == "吉人天相"  then
		txs[1] = 0x00000127
		txs[2] = "rwfsdh.wdf"
	elseif tx == "春风拂面"  then
		txs[1] = 0x00000116
		txs[2] = "rwfsdh.wdf"
	elseif tx == "视死如归"  then
		txs[1] = 0x00000116
		txs[2] = "rwfsdh.wdf"
	elseif tx == "妙手回春"  then
		txs[1] = 0x00000113
		txs[2] = "rwfsdh.wdf"
	elseif tx == "春意盎然"  then
		txs[1] = 0x00000119
		txs[2] = "rwfsdh.wdf"
	elseif tx == "天地同寿"  then
		txs[1] = 0x00000128
		txs[2] = "rwfsdh.wdf"

	elseif tx == "遗患"  then
		txs[1] = 0x00000131
		txs[2] = "rwfsdh.wdf"
	elseif tx == "悬刃"  then
		txs[1] = 0x00000121
		txs[2] = "rwfsdh.wdf"
	elseif tx == "高级清明术"  then
		txs[1] = 0x00000132
		txs[2] = "rwfsdh.wdf"
	elseif tx == "高级脱困术"  then
		txs[1] = 0x00000133
		txs[2] = "rwfsdh.wdf"
	elseif tx == "高级强心术"  then
		txs[1] = 0x00000134
		txs[2] = "rwfsdh.wdf"
	elseif tx == "高级分裂攻击"  then
		txs[1] = 0x00000135
		txs[2] = "rwfsdh.wdf"
	elseif tx == "高级慈鸟反哺"  then
		txs[1] = 0x00000136
		txs[2] = "rwfsdh.wdf"
	elseif tx == "高级反哺之私"  then
		txs[1] = 0x00000137
		txs[2] = "rwfsdh.wdf"
	elseif tx == "讨命"  then
		txs[1] = 0x00000138
		txs[2] = "rwfsdh.wdf"
	elseif tx == "报复"  then
		txs[1] = 0x00000139
		txs[2] = "rwfsdh.wdf"

	elseif tx == "慈乌反哺"  then
		txs[1] = 0x00000136
		txs[2] = "rwfsdh.wdf"
	elseif tx == "反哺之私"  then
		txs[1] = 0x00000137
		txs[2] = "rwfsdh.wdf"
	elseif tx == "仙风道骨"  then
		txs[1] = 0x00000141
		txs[2] = "rwfsdh.wdf"
	elseif tx == "妙手仁心"  then
		txs[1] = 0x00000142
		txs[2] = "rwfsdh.wdf"
	elseif tx == "忠诚"  then
		txs[1] = 0x00000143
		txs[2] = "rwfsdh.wdf"
	elseif tx == "大义"  then
		txs[1] = 0x00000168
		txs[2] = "rwfsdh.wdf"
	elseif tx == "自医"  then
		txs[1] = 0x00000145
		txs[2] = "rwfsdh.wdf"
	elseif tx == "遗产" or tx == "惊天雷"  then
		txs[1] = 0x00000144
		txs[2] = "rwfsdh.wdf"
	elseif tx == "清明术"  then
		txs[1] = 0x00000132
		txs[2] = "rwfsdh.wdf"
	elseif tx == "脱困术"  then
		txs[1] = 0x00000133
		txs[2] = "rwfsdh.wdf"
	elseif tx == "强心术"  then
		txs[1] = 0x00000134
		txs[2] = "rwfsdh.wdf"
	elseif tx == "取之有道"  then
		txs[1] = 0x00000146
		txs[2] = "rwfsdh.wdf"
	elseif tx == "闪现"  then
		txs[1] = 0x00000147
		txs[2] = "rwfsdh.wdf"
	elseif tx == "分裂攻击"  then
		txs[1] = 0x00000148
		txs[2] = "rwfsdh.wdf"
	elseif tx == "回源"  then
		txs[1] = 0x00000168
		txs[2] = "rwfsdh.wdf"
	elseif tx == "浩然正气"  then
		txs[1] = 0x00000170
		txs[2] = "rwfsdh.wdf"
	elseif tx == "赤胆忠魂"  then
		txs[1] = 0x00000768
		txs[2] = "xinbaobao.wdf"
	elseif tx == "隔山打牛"  then
		txs[1] = 0x00000045
		txs[2] = "cestup.wdf"
	elseif tx == "火眼特效"  then
		txs[1] = 0x00000046
		txs[2] = "cestup.wdf"
	elseif tx == "天魔解体"  then
		txs[1] = 0x00000171
		txs[2] = "rwfsdh.wdf"
	elseif tx == "分光化影"  then
		txs[1] = 0x00000172
		txs[2] = "rwfsdh.wdf"
	elseif tx == "青面獠牙"  then
		txs[1] = 0x00000173
		txs[2] = "rwfsdh.wdf"
	elseif tx == "小楼夜哭"  then
		txs[1] = 0x00000174
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_万籁俱寂"  then
		txs[1] = 0x00000140
		txs[2] = "rwfsdh.wdf"
	elseif tx == "万籁俱寂"  then
		txs[1] = 0x00000169
		txs[2] = "rwfsdh.wdf"

	elseif tx == "射"  then
		txs[1] = 0x10245013
		txs[2] = "zhsmx.wdf"


	elseif tx == "状态_万古同悲"  then--
		txs[1] = 0x010B7A9B
		txs[2] ="effect.wd1"
		-- txs[1] = 0x00000093
		-- txs[2] = "mj.wdf"
	elseif tx == "状态_生生不息"then
		txs[1] = 0xE13CE72F
		txs[2] = "effect.wd1"
	elseif tx == "状态_回头是岸"then
		txs[1] = 0x4A8D8274
		txs[2] = "effect.wd1"
	elseif tx == "回头是岸"then
		txs[1] = 0x4A8D8274
		txs[2] = "rwfsdh.wdf"
	elseif tx == "回头是岸"then
		txs[1] = 0x4A8D8274
		txs[2] = "rwfsdh.wdf"
	elseif tx == "炊金镶玉"  then
		txs[1] = 0x00000202
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_炊金镶玉2"  then
		txs[1] = 0x00000192
		txs[2] = "rwfsdh.wdf"
	elseif tx == "枯木逢春"  then
		txs[1] = 0x00000200
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_枯木逢春2"  then
		txs[1] = 0x00000193
		txs[2] = "rwfsdh.wdf"
	elseif tx == "如人饮水"  then
		txs[1] = 0x00000201
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_如人饮水2"  then
		txs[1] = 0x00000194
		txs[2] = "rwfsdh.wdf"
	elseif tx == "烽火燎原"  then
		txs[1] = 0x00099999
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_烽火燎原2"  then
		txs[1] = 0x00000195
		txs[2] = "rwfsdh.wdf"
	elseif tx == "西天净土"  then
		txs[1] = 0x00000199
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_西天净土2"  then
		txs[1] = 0x00000196
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_回光返照"  then
		txs[1] = 0x72888A1B
		txs[2] = "effect.wd1"
	elseif tx == "如有神助"  then
		txs[1] = 0x1478AA92
		txs[2] = "rwfsdh.wdf"
	elseif tx == "玄妙神通"  then
		txs[1] = 0x2D210EE2
		txs[2] = "rwfsdh.wdf"
	elseif tx == "鸿渐于陆"  then
		txs[1] = 0x617C5B44
		txs[2] = "rwfsdh.wdf"
	elseif tx == "见龙在田"  then
		txs[1] = 0x05646EAC
		txs[2] = "rwfsdh.wdf"
	elseif tx == "以诗会友" then
		txs[1] = 0x3163D198
		txs[2] = "rwfsdh.wdf"
	elseif tx == "一视同仁" then
		txs[1] = 0x093DA500
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_以戈止戈" then
		txs[1] = 0x8A872EC8
		txs[2] = "effect.wd1"
	elseif tx == "状态_狂战斧" then
		txs[1] = 0x00961991
		txs[2] = "effect.wd1"
	elseif tx == "冰刃术" then
		txs[1] = 0xD85781FF
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_明心见性" then
		txs[1] = 0xE01D2DFE
		txs[2] = "effect.wd1"
	elseif tx == "明心见性" then
		txs[1] = 0xE01D2DFE
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_饮鸩止渴" then
		txs[1] = 0xB07A81A3
		txs[2] = "effect.wd1"
	elseif tx == "饮鸩止渴" then
		txs[1] = 0xB07A81A3
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_夕阳箫鼓" then
		txs[1] = 0xF956CD9F
		txs[2] = "effect.wd1"
	elseif tx == "状态_寸步难行" then
		txs[1] = 0x46A8FAE1
		txs[2] = "effect.wd1"
	elseif tx == "迷神醉影" then
		txs[1] = 0x147CEDFB
		txs[2] = "rwfsdh.wdf"
	elseif tx == "状态_迷神" then
		txs[1] = 0x147CEDFB
		txs[2] = "effect.wd1"


	elseif tx == "宝莲灯" then
		txs[1] = 0x00000121
		txs[2] = "mj.wdf"
	elseif tx == "番天印" then
		txs[1] = 0x00000124
		txs[2] = "mj.wdf"
	elseif tx == "状态_幽冥鬼手" then
		txs[1] = 0x0D800FE2
		txs[2] = "effect.wd1"
	elseif tx == "状态_黑龙珠" then
		txs[1] = 0xB2C9BE49
		txs[2] = "effect.wd1"
	elseif tx == "化蝶" then
		txs[1] = 0x00000125
		txs[2] = "mj.wdf"
	elseif tx == "状态_将军令" then
		txs[1] = 0x570FA8C6
		txs[2] = "effect.wd1"
	elseif tx == "金箍儿" then
		txs[1] = 0x00000123
		txs[2] = "mj.wdf"
	elseif tx == "状态_金箍儿" then
		txs[1] = 0xF2C65A89
		txs[2] = "effect.wd1"
	elseif tx == "状态_七宝玲珑塔" then
		txs[1] = 0x98CA647D
		txs[2] = "effect.wd1"
	elseif tx == "状态_情网" then
		txs[1] = 0x9B094F31
		txs[2] = "effect.wd1"
	elseif tx == "银索金铃"  then
		txs[1] = 0x00000126
		txs[2] = "mj.wdf"
	elseif tx == "状态_银索金铃"then
		txs[1] = 0x00C411DA
		txs[2] = "effect.wd1"
	elseif tx == "状态_锦斓袈裟" then
		txs[1] = 0x8D1E02AE
		txs[2] = "effect.wd1"
	elseif tx == "状态_绝情鞭" then
		txs[1] = 0xADBD6C7B
		txs[2] = "effect.wd1"

	elseif tx == "状态_大势锤" then
		txs[1] = 0x93B41B59
		txs[2] = "effect.wd1"
	elseif tx == "大手印" then
		txs[1] = 0x00000120
		txs[2] = "mj.wdf"
	elseif tx == "状态_白骨爪" then
		txs[1] = 0x00000122
		txs[2] = "mj.wdf"

	else
		txs[1] = 0x00000080
		txs[2] = "rwfsdh.wdf"
	end
--table.print(txs)
	return txs

end


