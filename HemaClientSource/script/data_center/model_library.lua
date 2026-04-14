
--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-04-07 13:00:27
--======================================================================--

function 引擎.取大话模型(ch,wq,gx,zq)--模型_武器类型_光效_坐骑
	local chs = {}
	if ch=="龙战将" then
	    if 老版龙王==1 then
	       ch="龙战将老"
	    end
	end
	if ch=="男宝宝" or  ch=="女宝宝" then
	    if wq~=nil then
	        ch=ch.."_"..wq
	    end
	end
	if wq == nil or wq == "" then
		wq = "普通"
	end

	if gx==nil or gx==0 or gx=="" then
	   gx = "普通"
	end

    if ch == "俏千金" then
    	wq = "普通"
    elseif ch == "英女侠" then
    	wq = "普通"
    elseif ch == "飞燕女" then
    	wq = "普通"
    elseif ch == "燕山雪" then
    	wq = "普通"
    elseif ch == "红拂女" then
    	wq = "普通"
    elseif ch == "玲珑女" then
    	wq = "普通"
    elseif ch == "猛壮士" then
    	wq = "普通"
    elseif ch == "逍遥生" then
    	wq = "普通"
    elseif ch == "剑侠客" then
    	wq = "普通"
    elseif ch == "飞剑侠" then
    	wq = "普通"
    elseif ch == "纯阳子" then
    	wq = "扇"
    elseif ch == "神秀生" then
    	wq = "普通"
    elseif ch == "狐美人" then
    	wq = "普通"
    elseif ch == "骨精灵" then
    	wq = "普通"
    elseif ch == "小蛮妖" then
    	wq = "普通"
    elseif ch == "媚灵狐" then
    	wq = "普通"
    elseif ch == "九尾狐" then
    	wq = "普通"
    elseif ch == "霜月灵" then
    	wq = "普通"
    elseif ch == "夺命妖" then
    	wq = "普通"
    elseif ch == "巨魔王" then
    	wq = "普通"
    elseif ch == "虎头怪" then
    	wq = "普通"
    elseif ch == "逆天魔" then
    	wq = "普通"
    elseif ch == "混天魔" then
    	wq = "普通"
    elseif ch == "绝影魔" then
    	wq = "普通"
    elseif ch == "舞天姬" then
    	wq = "普通"
    elseif ch == "玄剑娥" then
    	wq = "普通"
    elseif ch == "精灵仙" then
    	wq = "普通"
    elseif ch == "玄天姬" then
    	wq = "飘"
    elseif ch == "霓裳仙" then
    	wq = "飘"
    elseif ch == "云中君" then
    	wq = "普通"
    elseif ch == "神天兵" then
    	wq = "普通"
    elseif ch == "龙战将" then
    	wq = "普通"
    elseif ch == "智圣仙" then
    	wq = "普通"
    elseif ch == "武尊神" then
    	wq = "普通"
    elseif ch == "紫薇神" then
    	wq = "普通"
    elseif ch == "青阳使" then
    	wq = "普通"
    elseif ch == "夜溪灵" then
    	wq = "灯"
    elseif ch == "幽梦影" then
    	wq = "飘"
    elseif ch == "墨衣行" then
    	wq = "勾"
    elseif ch == "镜花影" then
    	wq = "普通"
    elseif ch == "猎魂引" then
    	wq = "枪"
    elseif ch == "无涯子" then
    	wq = "书"
    elseif ch == "祭剑魂" then
    	wq = "刀"
    elseif ch == "南冠客" then
    	wq = "普通"
    elseif ch == "木兰行" and wq == "普通" then
    	wq = "弓"
    elseif ch == "莫解语" and wq == "普通" then
    	wq = "剑"
    elseif ch == "骊珠儿" and wq == "普通" then
    	wq = "锤"
    elseif ch == "沧浪君" and wq == "普通" then
    	wq = "剑"
    elseif ch == "龙渊客" and wq == "普通" then
    	wq = "枪"
    elseif ch == "忘忧子" and wq == "普通" then
    	wq = "弓"
    elseif ch == "龙战将老" then
    	wq = "普通"
    	gx = "普通"
    end

	if zq==nil or zq=="" then
	   zq = "普通"
	else
		wq = "普通"
	    gx = "普通"
	end

	if ch == nil then
		return
	end


	if ch=="俏千金" or ch=="英女侠" or ch=="飞燕女" or ch=="燕山雪" or ch=="红拂女" or ch=="玲珑女" or ch=="猛壮士" or ch=="逍遥生" or ch=="剑侠客" or ch=="纯阳子" or ch=="神秀生"
	or ch=="狐美人" or ch=="骨精灵" or ch=="小蛮妖" or ch=="媚灵狐" or ch=="九尾狐" or ch=="霜月灵" or ch=="夺命妖" or ch=="巨魔王" or ch=="虎头怪" or ch=="逆天魔"
	or ch=="混天魔" or ch=="绝影魔" or ch=="舞天姬" or ch=="玄剑娥" or ch=="精灵仙" or ch=="玄天姬" or ch=="霓裳仙" or ch=="云中君" or ch=="神天兵" or ch=="龙战将" or ch=="智圣仙"
	or ch=="武尊神" or ch=="紫薇神" or ch=="青阳使" or ch=="夜溪灵" or ch=="幽梦影" or ch=="墨衣行" or ch=="镜花影" or ch=="猎魂引" or ch=="无涯子" or ch=="祭剑魂" or ch=="南冠客"
	or ch=="木兰行" or ch=="莫解语" or ch=="骊珠儿" or ch=="沧浪君" or ch=="龙渊客" or ch=="忘忧子" or ch=="飞剑侠"or ch=="龙战将老"  then
		ch = ch.."_"..wq.."_"..gx.."_"..zq
	else
		ch = ch
	end




-- attack       攻击
-- attackrun    攻击跑
-- defend       防御
-- die          死亡
-- guard        等待
-- hit          击中
-- magic        施法

-- run          跑
-- stand        站立
-- walk         走路

if  ch=="龙战将老_普通_普通_普通"  then
	chs[1] = 0x00227001--站立
	chs[2] = 0x00227002--走路
	chs[3] = 0x00227003--跑路
	chs[5] = "zhsmx.wdf"
elseif ch == "龙战将老_普通_普通_一坐骑" then
	chs[1] = 0x00077018--站立
	chs[2] = 0x00077019--走路
	chs[3] = 0x00077019--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将老_普通_普通_二坐骑" then
	chs[1] = 0x00077020--站立
	chs[2] = 0x00077021--走路
	chs[3] = 0x00077021--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将老_普通_普通_三坐骑" then
	chs[1] = 0x00077022--站立
	chs[2] = 0x00077023--走路
	chs[3] = 0x00077023--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将老_普通_普通_四坐骑" then
	chs[1] = 0x00077024--站立
	chs[2] = 0x00077025--走路
	chs[3] = 0x00077025--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将老_普通_普通_五坐骑" then
	chs[1] = 0x00077026--站立
	chs[2] = 0x00077027--走路
	chs[3] = 0x00077027--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将老_普通_普通_六坐骑" then
	chs[1] = 0x00077028--站立
	chs[2] = 0x00077029--走路
	chs[3] = 0x00077029--跑路
	chs[5] = "rwmx.wdf"--文件名字





elseif ch == "俏千金_普通_普通_普通" then
	chs[1] = 0x00001111--站立
	chs[2] = 0x00001112--走路
	chs[3] = 0x00001113--跑路
	chs[5] = "rwmx.wdf"--文件名字
	-- chs[1] = 0x00000120--站立
	-- chs[2] = 0x00000121--走路
	-- chs[3] = 0x00000121--跑路
	-- chs[5] = "mj.wdf"--文件名字
elseif ch == "俏千金_刀_普通_普通" then
	chs[1] = 0x00001121--站立
	chs[2] = 0x00001122--走路
	chs[3] = 0x00001123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_枪_普通_普通" then
	chs[1] = 0x00001131--站立
	chs[2] = 0x00001132--走路
	chs[3] = 0x00001133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_刀_光武_普通" then
	chs[1] = 0x00001141--站立
	chs[2] = 0x00001142--走路
	chs[3] = 0x00001143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_枪_光武_普通" then
	chs[1] = 0x00001151--站立
	chs[2] = 0x00001152--走路
	chs[3] = 0x00001153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_一坐骑" then
	chs[1] = 0x00001161--站立
	chs[2] = 0x00001162--走路
	chs[3] = 0x00001163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_二坐骑" then
	chs[1] = 0x00001171--站立
	chs[2] = 0x00001172--走路
	chs[3] = 0x00001173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_三坐骑" then
	chs[1] = 0x00001181--站立
	chs[2] = 0x00001182--走路
	chs[3] = 0x00001183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_四坐骑" then
	chs[1] = 0x00001191--站立
	chs[2] = 0x00001192--走路
	chs[3] = 0x00001193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_五坐骑" then
	chs[1] = 0x00001201--站立
	chs[2] = 0x00001202--走路
	chs[3] = 0x00001203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_六坐骑" then
	chs[1] = 0x00001211--站立
	chs[2] = 0x00001212--走路
	chs[3] = 0x00001213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "俏千金_普通_普通_七坐骑" then
	chs[1] = 0x00001221--站立
	chs[2] = 0x00001222--走路
	chs[3] = 0x00001223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_普通" then
	chs[1] = 0x00002111--站立
	chs[2] = 0x00002112--走路
	chs[3] = 0x00002113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_刀_普通_普通" then
	chs[1] = 0x00002121--站立
	chs[2] = 0x00002122--走路
	chs[3] = 0x00002123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_棒_普通_普通" then
	chs[1] = 0x00002131--站立
	chs[2] = 0x00002132--走路
	chs[3] = 0x00002133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_刀_光武_普通" then
	chs[1] = 0x00002141--站立
	chs[2] = 0x00002142--走路
	chs[3] = 0x00002143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_棒_光武_普通" then
	chs[1] = 0x00002151--站立
	chs[2] = 0x00002152--走路
	chs[3] = 0x00002153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_一坐骑" then
	chs[1] = 0x00002161--站立
	chs[2] = 0x00002162--走路
	chs[3] = 0x00002163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_二坐骑" then
	chs[1] = 0x00002171--站立
	chs[2] = 0x00002172--走路
	chs[3] = 0x00002173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_三坐骑" then
	chs[1] = 0x00002181--站立
	chs[2] = 0x00002182--走路
	chs[3] = 0x00002183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_四坐骑" then
	chs[1] = 0x00002191--站立
	chs[2] = 0x00002192--走路
	chs[3] = 0x00002193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_五坐骑" then
	chs[1] = 0x00002201--站立
	chs[2] = 0x00002202--走路
	chs[3] = 0x00002203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_六坐骑" then
	chs[1] = 0x00002211--站立
	chs[2] = 0x00002212--走路
	chs[3] = 0x00002213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "英女侠_普通_普通_七坐骑" then
	chs[1] = 0x00002221--站立
	chs[2] = 0x00002222--走路
	chs[3] = 0x00002223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_普通" then
	chs[1] = 0x00003111--站立
	chs[2] = 0x00003112--走路
	chs[3] = 0x00003113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_钩_普通_普通" then
	chs[1] = 0x00003121--站立
	chs[2] = 0x00003122--走路
	chs[3] = 0x00003123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_鞭_普通_普通" then
	chs[1] = 0x00003131--站立
	chs[2] = 0x00003132--走路
	chs[3] = 0x00003133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_钩_光武_普通" then
	chs[1] = 0x00003141--站立
	chs[2] = 0x00003142--走路
	chs[3] = 0x00003143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_鞭_光武_普通" then
	chs[1] = 0x00003151--站立
	chs[2] = 0x00003152--走路
	chs[3] = 0x00003153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_一坐骑" then
	chs[1] = 0x00003161--站立
	chs[2] = 0x00003162--走路
	chs[3] = 0x00003163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_二坐骑" then
	chs[1] = 0x00003171--站立
	chs[2] = 0x00003172--走路
	chs[3] = 0x00003173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_三坐骑" then
	chs[1] = 0x00003181--站立
	chs[2] = 0x00003182--走路
	chs[3] = 0x00003183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_四坐骑" then
	chs[1] = 0x00003191--站立
	chs[2] = 0x00003192--走路
	chs[3] = 0x00003193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_五坐骑" then
	chs[1] = 0x00003201--站立
	chs[2] = 0x00003202--走路
	chs[3] = 0x00003203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_六坐骑" then
	chs[1] = 0x00003211--站立
	chs[2] = 0x00003212--走路
	chs[3] = 0x00003213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞燕女_普通_普通_七坐骑" then
	chs[1] = 0x00003221--站立
	chs[2] = 0x00003222--走路
	chs[3] = 0x00003223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_普通" then
	chs[1] = 0x00004111--站立
	chs[2] = 0x00004112--走路
	chs[3] = 0x00004113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_剑_普通_普通" then
	chs[1] = 0x00004121--站立
	chs[2] = 0x00004122--走路
	chs[3] = 0x00004123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_刀_普通_普通" then
	chs[1] = 0x00004131--站立
	chs[2] = 0x00004132--走路
	chs[3] = 0x00004133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_剑_光武_普通" then
	chs[1] = 0x00004141--站立
	chs[2] = 0x00004142--走路
	chs[3] = 0x00004143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_刀_光武_普通" then
	chs[1] = 0x00004151--站立
	chs[2] = 0x00004152--走路
	chs[3] = 0x00004153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_一坐骑" then
	chs[1] = 0x00004161--站立
	chs[2] = 0x00004162--走路
	chs[3] = 0x00004163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_二坐骑" then
	chs[1] = 0x00004171--站立
	chs[2] = 0x00004172--走路
	chs[3] = 0x00004173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_三坐骑" then
	chs[1] = 0x00004181--站立
	chs[2] = 0x00004182--走路
	chs[3] = 0x00004183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_四坐骑" then
	chs[1] = 0x00004191--站立
	chs[2] = 0x00004192--走路
	chs[3] = 0x00004193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_五坐骑" then
	chs[1] = 0x00004201--站立
	chs[2] = 0x00004202--走路
	chs[3] = 0x00004203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_六坐骑" then
	chs[1] = 0x00004211--站立
	chs[2] = 0x00004212--走路
	chs[3] = 0x00004213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "燕山雪_普通_普通_七坐骑" then
	chs[1] = 0x00004221--站立
	chs[2] = 0x00004222--走路
	chs[3] = 0x00004223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_普通" then
	chs[1] = 0x00005111--站立
	chs[2] = 0x00005112--走路
	chs[3] = 0x00005113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_剑_普通_普通" then
	chs[1] = 0x00005121--站立
	chs[2] = 0x00005122--走路
	chs[3] = 0x00005123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_鞭_普通_普通" then
	chs[1] = 0x00005131--站立
	chs[2] = 0x00005132--走路
	chs[3] = 0x00005133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_剑_光武_普通" then
	chs[1] = 0x00005141--站立
	chs[2] = 0x00005142--走路
	chs[3] = 0x00005143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_鞭_光武_普通" then
	chs[1] = 0x00005151--站立
	chs[2] = 0x00005152--走路
	chs[3] = 0x00005153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_一坐骑" then
	chs[1] = 0x00005161--站立
	chs[2] = 0x00005162--走路
	chs[3] = 0x00005163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_二坐骑" then
	chs[1] = 0x00005171--站立
	chs[2] = 0x00005172--走路
	chs[3] = 0x00005173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_三坐骑" then
	chs[1] = 0x00005181--站立
	chs[2] = 0x00005182--走路
	chs[3] = 0x00005183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_四坐骑" then
	chs[1] = 0x00005191--站立
	chs[2] = 0x00005192--走路
	chs[3] = 0x00005193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_五坐骑" then
	chs[1] = 0x00005201--站立
	chs[2] = 0x00005202--走路
	chs[3] = 0x00005203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_六坐骑" then
	chs[1] = 0x00005211--站立
	chs[2] = 0x00005212--走路
	chs[3] = 0x00005213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "红拂女_普通_普通_七坐骑" then
	chs[1] = 0x00005221--站立
	chs[2] = 0x00005222--走路
	chs[3] = 0x00005223--跑路
	chs[5] = "rwmx.wdf"--文件名字



elseif ch == "玲珑女_普通_普通_普通" then
	chs[1] = 0x00000059--站立
	chs[2] = 0x00000060--走路
	chs[3] = 0x00000058--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_刀_普通_普通" then
	chs[1] = 0x00000059--站立
	chs[2] = 0x00000060--走路
	chs[3] = 0x00000058--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_一坐骑" then
	chs[1] = 0x00000068--站立
	chs[2] = 0x00000061--走路
	chs[3] = 0x00000070--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_二坐骑" then
	chs[1] = 0x00000072--站立
	chs[2] = 0x00000066--走路
	chs[3] = 0x00000063--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_三坐骑" then
	chs[1] = 0x00000082--站立
	chs[2] = 0x00000065--走路
	chs[3] = 0x00000081--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_四坐骑" then
	chs[1] = 0x00000064--站立
	chs[2] = 0x00000067--走路
	chs[3] = 0x00000073--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_五坐骑" then
	chs[1] = 0x00000056--站立
	chs[2] = 0x00000057--走路
	chs[3] = 0x00000055--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_六坐骑" then
	chs[1] = 0x00000071--站立
	chs[2] = 0x00000062--走路
	chs[3] = 0x00000069--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "玲珑女_普通_普通_七坐骑" then
	chs[1] = 0x00005221--站立
	chs[2] = 0x00005222--走路
	chs[3] = 0x00005223--跑路
	chs[5] = "rwmx.wdf"--文件名字



elseif ch == "猛壮士_普通_普通_普通" then
	chs[1] = 0x00006111--站立
	chs[2] = 0x00006112--走路
	chs[3] = 0x00006113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_斧_普通_普通" then
	chs[1] = 0x00006121--站立
	chs[2] = 0x00006122--走路
	chs[3] = 0x00006123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_拳_普通_普通" then
	chs[1] = 0x00006131--站立
	chs[2] = 0x00006132--走路
	chs[3] = 0x00006133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_斧_光武_普通" then
	chs[1] = 0x00006141--站立
	chs[2] = 0x00006142--走路
	chs[3] = 0x00006143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_拳_光武_普通" then
	chs[1] = 0x00006151--站立
	chs[2] = 0x00006152--走路
	chs[3] = 0x00006153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_一坐骑" then
	chs[1] = 0x00006161--站立
	chs[2] = 0x00006162--走路
	chs[3] = 0x00006163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_二坐骑" then
	chs[1] = 0x00006171--站立
	chs[2] = 0x00006172--走路
	chs[3] = 0x00006173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_三坐骑" then
	chs[1] = 0x00006181--站立
	chs[2] = 0x00006182--走路
	chs[3] = 0x00006183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_四坐骑" then
	chs[1] = 0x00006191--站立
	chs[2] = 0x00006192--走路
	chs[3] = 0x00006193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_五坐骑" then
	chs[1] = 0x00006201--站立
	chs[2] = 0x00006202--走路
	chs[3] = 0x00006203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_六坐骑" then
	chs[1] = 0x00006211--站立
	chs[2] = 0x00006212--走路
	chs[3] = 0x00006213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猛壮士_普通_普通_七坐骑" then
	chs[1] = 0x00006221--站立
	chs[2] = 0x00006222--走路
	chs[3] = 0x00006223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_普通" then
	chs[1] = 0x00007111--站立
	chs[2] = 0x00007112--走路
	chs[3] = 0x00007113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_扇_普通_普通" then
	chs[1] = 0x00007121--站立
	chs[2] = 0x00007122--走路
	chs[3] = 0x00007123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_剑_普通_普通" then
	chs[1] = 0x00007131--站立
	chs[2] = 0x00007132--走路
	chs[3] = 0x00007133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_扇_光武_普通" then
	chs[1] = 0x00007141--站立
	chs[2] = 0x00007142--走路
	chs[3] = 0x00007143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_剑_光武_普通" then
	chs[1] = 0x00007151--站立
	chs[2] = 0x00007152--走路
	chs[3] = 0x00007153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_一坐骑" then
	chs[1] = 0x00007161--站立
	chs[2] = 0x00007162--走路
	chs[3] = 0x00007163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_二坐骑" then
	chs[1] = 0x00007171--站立
	chs[2] = 0x00007172--走路
	chs[3] = 0x00007173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_三坐骑" then
	chs[1] = 0x00007181--站立
	chs[2] = 0x00007182--走路
	chs[3] = 0x00007183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_四坐骑" then
	chs[1] = 0x00007191--站立
	chs[2] = 0x00007192--走路
	chs[3] = 0x00007193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_五坐骑" then
	chs[1] = 0x00007201--站立
	chs[2] = 0x00007202--走路
	chs[3] = 0x00007203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_六坐骑" then
	chs[1] = 0x00007211--站立
	chs[2] = 0x00007212--走路
	chs[3] = 0x00007213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逍遥生_普通_普通_七坐骑" then
	chs[1] = 0x00007221--站立
	chs[2] = 0x00007222--走路
	chs[3] = 0x00007223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_普通" then
	chs[1] = 0x00008111--站立
	chs[2] = 0x00008112--走路
	chs[3] = 0x00008113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_剑_普通_普通" then
	chs[1] = 0x00008121--站立
	chs[2] = 0x00008122--走路
	chs[3] = 0x00008123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_锤_普通_普通" then
	chs[1] = 0x00008131--站立
	chs[2] = 0x00008132--走路
	chs[3] = 0x00008133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_剑_光武_普通" then
	chs[1] = 0x00008141--站立
	chs[2] = 0x00008142--走路
	chs[3] = 0x00008143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_锤_光武_普通" then
	chs[1] = 0x00008151--站立
	chs[2] = 0x00008152--走路
	chs[3] = 0x00008153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_一坐骑" then
	chs[1] = 0x00008161--站立
	chs[2] = 0x00008162--走路
	chs[3] = 0x00008163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_二坐骑" then
	chs[1] = 0x00008171--站立
	chs[2] = 0x00008172--走路
	chs[3] = 0x00008173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_三坐骑" then
	chs[1] = 0x00008181--站立
	chs[2] = 0x00008182--走路
	chs[3] = 0x00008183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_四坐骑" then
	chs[1] = 0x00008191--站立
	chs[2] = 0x00008192--走路
	chs[3] = 0x00008193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_五坐骑" then
	chs[1] = 0x00008201--站立
	chs[2] = 0x00008202--走路
	chs[3] = 0x00008203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_六坐骑" then
	chs[1] = 0x00008211--站立
	chs[2] = 0x00008212--走路
	chs[3] = 0x00008213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "剑侠客_普通_普通_七坐骑" then
	chs[1] = 0x00008221--站立
	chs[2] = 0x00008222--走路
	chs[3] = 0x00008223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_普通" then
	chs[1] = 0x00009111--站立
	chs[2] = 0x00009112--走路
	chs[3] = 0x00009113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_拳_普通_普通" then
	chs[1] = 0x00009121--站立
	chs[2] = 0x00009122--走路
	chs[3] = 0x00009123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_剑_普通_普通" then
	chs[1] = 0x00009131--站立
	chs[2] = 0x00009132--走路
	chs[3] = 0x00009133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_拳_光武_普通" then
	chs[1] = 0x00009141--站立
	chs[2] = 0x00009142--走路
	chs[3] = 0x00009143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_剑_光武_普通" then
	chs[1] = 0x00009151--站立
	chs[2] = 0x00009152--走路
	chs[3] = 0x00009153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_一坐骑" then
	chs[1] = 0x00009161--站立
	chs[2] = 0x00009162--走路
	chs[3] = 0x00009163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_二坐骑" then
	chs[1] = 0x00009171--站立
	chs[2] = 0x00009172--走路
	chs[3] = 0x00009173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_三坐骑" then
	chs[1] = 0x00009181--站立
	chs[2] = 0x00009182--走路
	chs[3] = 0x00009183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_四坐骑" then
	chs[1] = 0x00009191--站立
	chs[2] = 0x00009192--走路
	chs[3] = 0x00009193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_五坐骑" then
	chs[1] = 0x00009201--站立
	chs[2] = 0x00009202--走路
	chs[3] = 0x00009203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_六坐骑" then
	chs[1] = 0x00009211--站立
	chs[2] = 0x00009212--走路
	chs[3] = 0x00009213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "飞剑侠_普通_普通_七坐骑" then
	chs[1] = 0x00009221--站立
	chs[2] = 0x00009222--走路
	chs[3] = 0x00009223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_普通" then
	chs[1] = 0x00010111--站立
	chs[2] = 0x00010112--走路
	chs[3] = 0x00010113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_扇_普通_普通" then
	chs[1] = 0x00010121--站立
	chs[2] = 0x00010122--走路
	chs[3] = 0x00010123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_书_普通_普通" then
	chs[1] = 0x00010131--站立
	chs[2] = 0x00010132--走路
	chs[3] = 0x00010133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_扇_光武_普通" then
	chs[1] = 0x00010141--站立
	chs[2] = 0x00010142--走路
	chs[3] = 0x00010143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_书_光武_普通" then
	chs[1] = 0x00010151--站立
	chs[2] = 0x00010152--走路
	chs[3] = 0x00010153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_一坐骑" then
	chs[1] = 0x00010161--站立
	chs[2] = 0x00010162--走路
	chs[3] = 0x00010163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_二坐骑" then
	chs[1] = 0x00010171--站立
	chs[2] = 0x00010172--走路
	chs[3] = 0x00010173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_三坐骑" then
	chs[1] = 0x00010181--站立
	chs[2] = 0x00010182--走路
	chs[3] = 0x00010183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_四坐骑" then
	chs[1] = 0x00010191--站立
	chs[2] = 0x00010192--走路
	chs[3] = 0x00010193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_五坐骑" then
	chs[1] = 0x00010201--站立
	chs[2] = 0x00010202--走路
	chs[3] = 0x00010203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_六坐骑" then
	chs[1] = 0x00010211--站立
	chs[2] = 0x00010212--走路
	chs[3] = 0x00010213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "纯阳子_普通_普通_七坐骑" then
	chs[1] = 0x00010221--站立
	chs[2] = 0x00010222--走路
	chs[3] = 0x00010223--跑路
	chs[5] = "rwmx.wdf"--文件名字



elseif ch == "神秀生_普通_普通_普通" then
	chs[1] = 0x00000166--站立
	chs[2] = 0x00000158--走路
	chs[3] = 0x00000157--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_剑_普通_普通" then
	chs[1] = 0x00000166--站立
	chs[2] = 0x00000158--走路
	chs[3] = 0x00000157--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_一坐骑" then
	chs[1] = 0x00000150--站立
	chs[2] = 0x00000142--走路
	chs[3] = 0x00000149--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_二坐骑" then
	chs[1] = 0x00000148--站立
	chs[2] = 0x00000144--走路
	chs[3] = 0x00000151--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_三坐骑" then
	chs[1] = 0x00000139--站立
	chs[2] = 0x00000140--走路
	chs[3] = 0x00000141--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_四坐骑" then
	chs[1] = 0x00000152--站立
	chs[2] = 0x00000153--走路
	chs[3] = 0x00000145--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_五坐骑" then
	chs[1] = 0x00000155--站立
	chs[2] = 0x00000156--走路
	chs[3] = 0x00000154--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_六坐骑" then
	chs[1] = 0x00000147--站立
	chs[2] = 0x00000146--走路
	chs[3] = 0x00000143--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "神秀生_普通_普通_七坐骑" then
	chs[1] = 0x00007221--站立
	chs[2] = 0x00007222--走路
	chs[3] = 0x00007223--跑路
	chs[5] = "rwmx.wdf"--文件名字


elseif ch == "狐美人_普通_普通_普通" then
	chs[1] = 0x00011111--站立
	chs[2] = 0x00011112--走路
	chs[3] = 0x00011113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_爪_普通_普通" then
	chs[1] = 0x00011121--站立
	chs[2] = 0x00011122--走路
	chs[3] = 0x00011123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_鞭_普通_普通" then
	chs[1] = 0x00011131--站立
	chs[2] = 0x00011132--走路
	chs[3] = 0x00011133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_爪_光武_普通" then
	chs[1] = 0x00011141--站立
	chs[2] = 0x00011142--走路
	chs[3] = 0x00011143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_鞭_光武_普通" then
	chs[1] = 0x00011151--站立
	chs[2] = 0x00011152--走路
	chs[3] = 0x00011153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_一坐骑" then
	chs[1] = 0x00011161--站立
	chs[2] = 0x00011162--走路
	chs[3] = 0x00011163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_二坐骑" then
	chs[1] = 0x00011171--站立
	chs[2] = 0x00011172--走路
	chs[3] = 0x00011173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_三坐骑" then
	chs[1] = 0x00011181--站立
	chs[2] = 0x00011182--走路
	chs[3] = 0x00011183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_四坐骑" then
	chs[1] = 0x00011191--站立
	chs[2] = 0x00011192--走路
	chs[3] = 0x00011193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_五坐骑" then
	chs[1] = 0x00011201--站立
	chs[2] = 0x00011202--走路
	chs[3] = 0x00011203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_六坐骑" then
	chs[1] = 0x00011211--站立
	chs[2] = 0x00011212--走路
	chs[3] = 0x00011213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "狐美人_普通_普通_七坐骑" then
	chs[1] = 0x00011221--站立
	chs[2] = 0x00011222--走路
	chs[3] = 0x00011223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_普通" then
	chs[1] = 0x00012111--站立
	chs[2] = 0x00012112--走路
	chs[3] = 0x00012113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_棒_普通_普通" then
	chs[1] = 0x00012121--站立
	chs[2] = 0x00012122--走路
	chs[3] = 0x00012123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_剑_普通_普通" then
	chs[1] = 0x00012131--站立
	chs[2] = 0x00012132--走路
	chs[3] = 0x00012133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_棒_光武_普通" then
	chs[1] = 0x00012141--站立
	chs[2] = 0x00012142--走路
	chs[3] = 0x00012143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_剑_光武_普通" then
	chs[1] = 0x00012151--站立
	chs[2] = 0x00012152--走路
	chs[3] = 0x00012153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_一坐骑" then
	chs[1] = 0x00012161--站立
	chs[2] = 0x00012162--走路
	chs[3] = 0x00012163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_二坐骑" then
	chs[1] = 0x00012171--站立
	chs[2] = 0x00012172--走路
	chs[3] = 0x00012173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_三坐骑" then
	chs[1] = 0x00012181--站立
	chs[2] = 0x00012182--走路
	chs[3] = 0x00012183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_四坐骑" then
	chs[1] = 0x00012191--站立
	chs[2] = 0x00012192--走路
	chs[3] = 0x00012193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_五坐骑" then
	chs[1] = 0x00012201--站立
	chs[2] = 0x00012202--走路
	chs[3] = 0x00012203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_六坐骑" then
	chs[1] = 0x00012211--站立
	chs[2] = 0x00012212--走路
	chs[3] = 0x00012213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骨精灵_普通_普通_七坐骑" then
	chs[1] = 0x00012221--站立
	chs[2] = 0x00012222--走路
	chs[3] = 0x00012223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_普通" then
	chs[1] = 0x00013111--站立
	chs[2] = 0x00013112--走路
	chs[3] = 0x00013113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_钩_普通_普通" then
	chs[1] = 0x00013121--站立
	chs[2] = 0x00013122--走路
	chs[3] = 0x00013123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_刀_普通_普通" then
	chs[1] = 0x00013131--站立
	chs[2] = 0x00013132--走路
	chs[3] = 0x00013133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_钩_光武_普通" then
	chs[1] = 0x00013141--站立
	chs[2] = 0x00013142--走路
	chs[3] = 0x00013143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_刀_光武_普通" then
	chs[1] = 0x00013151--站立
	chs[2] = 0x00013152--走路
	chs[3] = 0x00013153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_一坐骑" then
	chs[1] = 0x00013161--站立
	chs[2] = 0x00013162--走路
	chs[3] = 0x00013163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_二坐骑" then
	chs[1] = 0x00013171--站立
	chs[2] = 0x00013172--走路
	chs[3] = 0x00013173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_三坐骑" then
	chs[1] = 0x00013181--站立
	chs[2] = 0x00013182--走路
	chs[3] = 0x00013183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_四坐骑" then
	chs[1] = 0x00013191--站立
	chs[2] = 0x00013192--走路
	chs[3] = 0x00013193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_五坐骑" then
	chs[1] = 0x00013201--站立
	chs[2] = 0x00013202--走路
	chs[3] = 0x00013203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_六坐骑" then
	chs[1] = 0x00013211--站立
	chs[2] = 0x00013212--走路
	chs[3] = 0x00013213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "小蛮妖_普通_普通_七坐骑" then
	chs[1] = 0x00013221--站立
	chs[2] = 0x00013222--走路
	chs[3] = 0x00013223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_普通" then
	chs[1] = 0x00014111--站立
	chs[2] = 0x00014112--走路
	chs[3] = 0x00014113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_刀_普通_普通" then
	chs[1] = 0x00014121--站立
	chs[2] = 0x00014122--走路
	chs[3] = 0x00014123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_环_普通_普通" then
	chs[1] = 0x00014131--站立
	chs[2] = 0x00014132--走路
	chs[3] = 0x00014133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_刀_光武_普通" then
	chs[1] = 0x00014141--站立
	chs[2] = 0x00014142--走路
	chs[3] = 0x00014143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_环_光武_普通" then
	chs[1] = 0x00014151--站立
	chs[2] = 0x00014152--走路
	chs[3] = 0x00014153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_一坐骑" then
	chs[1] = 0x00014161--站立
	chs[2] = 0x00014162--走路
	chs[3] = 0x00014163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_二坐骑" then
	chs[1] = 0x00014171--站立
	chs[2] = 0x00014172--走路
	chs[3] = 0x00014173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_三坐骑" then
	chs[1] = 0x00014181--站立
	chs[2] = 0x00014182--走路
	chs[3] = 0x00014183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_四坐骑" then
	chs[1] = 0x00014191--站立
	chs[2] = 0x00014192--走路
	chs[3] = 0x00014193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_五坐骑" then
	chs[1] = 0x00014201--站立
	chs[2] = 0x00014202--走路
	chs[3] = 0x00014203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_六坐骑" then
	chs[1] = 0x00014211--站立
	chs[2] = 0x00014212--走路
	chs[3] = 0x00014213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "媚灵狐_普通_普通_七坐骑" then
	chs[1] = 0x00014221--站立
	chs[2] = 0x00014222--走路
	chs[3] = 0x00014223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_普通" then
	chs[1] = 0x00015111--站立
	chs[2] = 0x00015112--走路
	chs[3] = 0x00015113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_爪_普通_普通" then
	chs[1] = 0x00015121--站立
	chs[2] = 0x00015122--走路
	chs[3] = 0x00015123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_钩_普通_普通" then
	chs[1] = 0x00015131--站立
	chs[2] = 0x00015132--走路
	chs[3] = 0x00015133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_爪_光武_普通" then
	chs[1] = 0x00015141--站立
	chs[2] = 0x00015142--走路
	chs[3] = 0x00015143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_钩_光武_普通" then
	chs[1] = 0x00015151--站立
	chs[2] = 0x00015152--走路
	chs[3] = 0x00015153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_一坐骑" then
	chs[1] = 0x00015161--站立
	chs[2] = 0x00015162--走路
	chs[3] = 0x00015163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_二坐骑" then
	chs[1] = 0x00015171--站立
	chs[2] = 0x00015172--走路
	chs[3] = 0x00015173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_三坐骑" then
	chs[1] = 0x00015181--站立
	chs[2] = 0x00015182--走路
	chs[3] = 0x00015183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_四坐骑" then
	chs[1] = 0x00015191--站立
	chs[2] = 0x00015192--走路
	chs[3] = 0x00015193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_五坐骑" then
	chs[1] = 0x00015201--站立
	chs[2] = 0x00015202--走路
	chs[3] = 0x00015203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_六坐骑" then
	chs[1] = 0x00015211--站立
	chs[2] = 0x00015212--走路
	chs[3] = 0x00015213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "九尾狐_普通_普通_七坐骑" then
	chs[1] = 0x00015221--站立
	chs[2] = 0x00015222--走路
	chs[3] = 0x00015223--跑路
	chs[5] = "rwmx.wdf"--文件名字



elseif ch == "霜月灵_普通_普通_普通" then
	chs[1] = 0x00000193--站立
	chs[2] = 0x00000194--走路
	chs[3] = 0x00000192--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_刀_普通_普通" then
	chs[1] = 0x00000193--站立
	chs[2] = 0x00000194--走路
	chs[3] = 0x00000192--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_一坐骑" then
	chs[1] = 0x00000176--站立
	chs[2] = 0x00000173--走路
	chs[3] = 0x00000180--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_二坐骑" then
	chs[1] = 0x00000172--站立
	chs[2] = 0x00000175--走路
	chs[3] = 0x00000179--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_三坐骑" then
	chs[1] = 0x00000183--站立
	chs[2] = 0x00000184--走路
	chs[3] = 0x00000174--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_四坐骑" then
	chs[1] = 0x00000182--站立
	chs[2] = 0x00000177--走路
	chs[3] = 0x00000181--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_五坐骑" then
	chs[1] = 0x00000168--站立
	chs[2] = 0x00000171--走路
	chs[3] = 0x00000167--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_六坐骑" then
	chs[1] = 0x00000170--站立
	chs[2] = 0x00000178--走路
	chs[3] = 0x00000169--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "霜月灵_普通_普通_七坐骑" then
	chs[1] = 0x00014221--站立
	chs[2] = 0x00014222--走路
	chs[3] = 0x00014223--跑路
	chs[5] = "rwmx.wdf"--文件名字









elseif ch == "夺命妖_普通_普通_普通" then
	chs[1] = 0x00016111--站立
	chs[2] = 0x00016112--走路
	chs[3] = 0x00016113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_幡_普通_普通" then
	chs[1] = 0x00016121--站立
	chs[2] = 0x00016122--走路
	chs[3] = 0x00016123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_刀_普通_普通" then
	chs[1] = 0x00016131--站立
	chs[2] = 0x00016132--走路
	chs[3] = 0x00016133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_幡_光武_普通" then
	chs[1] = 0x00016141--站立
	chs[2] = 0x00016142--走路
	chs[3] = 0x00016143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_刀_光武_普通" then
	chs[1] = 0x00016151--站立
	chs[2] = 0x00016152--走路
	chs[3] = 0x00016153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_一坐骑" then
	chs[1] = 0x00016161--站立
	chs[2] = 0x00016162--走路
	chs[3] = 0x00016163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_二坐骑" then
	chs[1] = 0x00016171--站立
	chs[2] = 0x00016172--走路
	chs[3] = 0x00016173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_三坐骑" then
	chs[1] = 0x00016181--站立
	chs[2] = 0x00016182--走路
	chs[3] = 0x00016183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_四坐骑" then
	chs[1] = 0x00016191--站立
	chs[2] = 0x00016192--走路
	chs[3] = 0x00016193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_五坐骑" then
	chs[1] = 0x00016201--站立
	chs[2] = 0x00016202--走路
	chs[3] = 0x00016203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_六坐骑" then
	chs[1] = 0x00016211--站立
	chs[2] = 0x00016212--走路
	chs[3] = 0x00016213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夺命妖_普通_普通_七坐骑" then
	chs[1] = 0x00016221--站立
	chs[2] = 0x00016222--走路
	chs[3] = 0x00016223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_普通" then
	chs[1] = 0x00017111--站立
	chs[2] = 0x00017112--走路
	chs[3] = 0x00017113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_枪_普通_普通" then
	chs[1] = 0x00017121--站立
	chs[2] = 0x00017122--走路
	chs[3] = 0x00017123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_刀_普通_普通" then
	chs[1] = 0x00017131--站立
	chs[2] = 0x00017132--走路
	chs[3] = 0x00017133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_枪_光武_普通" then
	chs[1] = 0x00017141--站立
	chs[2] = 0x00017142--走路
	chs[3] = 0x00017143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_刀_光武_普通" then
	chs[1] = 0x00017151--站立
	chs[2] = 0x00017152--走路
	chs[3] = 0x00017153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_一坐骑" then
	chs[1] = 0x00017161--站立
	chs[2] = 0x00017162--走路
	chs[3] = 0x00017163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_二坐骑" then
	chs[1] = 0x00017171--站立
	chs[2] = 0x00017172--走路
	chs[3] = 0x00017173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_三坐骑" then
	chs[1] = 0x00017181--站立
	chs[2] = 0x00017182--走路
	chs[3] = 0x00017183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_四坐骑" then
	chs[1] = 0x00017191--站立
	chs[2] = 0x00017192--走路
	chs[3] = 0x00017193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_五坐骑" then
	chs[1] = 0x00017201--站立
	chs[2] = 0x00017202--走路
	chs[3] = 0x00017203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_六坐骑" then
	chs[1] = 0x00017211--站立
	chs[2] = 0x00017212--走路
	chs[3] = 0x00017213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "巨魔王_普通_普通_七坐骑" then
	chs[1] = 0x00017221--站立
	chs[2] = 0x00017222--走路
	chs[3] = 0x00017223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_普通" then
	chs[1] = 0x00018111--站立
	chs[2] = 0x00018112--走路
	chs[3] = 0x00018113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_棒_普通_普通" then
	chs[1] = 0x00018121--站立
	chs[2] = 0x00018122--走路
	chs[3] = 0x00018123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_枪_普通_普通" then
	chs[1] = 0x00018131--站立
	chs[2] = 0x00018132--走路
	chs[3] = 0x00018133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_棒_光武_普通" then
	chs[1] = 0x00018141--站立
	chs[2] = 0x00018142--走路
	chs[3] = 0x00018143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_枪_光武_普通" then
	chs[1] = 0x00018151--站立
	chs[2] = 0x00018152--走路
	chs[3] = 0x00018153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_一坐骑" then
	chs[1] = 0x00018161--站立
	chs[2] = 0x00018162--走路
	chs[3] = 0x00018163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_二坐骑" then
	chs[1] = 0x00018171--站立
	chs[2] = 0x00018172--走路
	chs[3] = 0x00018173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_三坐骑" then
	chs[1] = 0x00018181--站立
	chs[2] = 0x00018182--走路
	chs[3] = 0x00018183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_四坐骑" then
	chs[1] = 0x00018191--站立
	chs[2] = 0x00018192--走路
	chs[3] = 0x00018193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_五坐骑" then
	chs[1] = 0x00018201--站立
	chs[2] = 0x00018202--走路
	chs[3] = 0x00018203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_六坐骑" then
	chs[1] = 0x00018211--站立
	chs[2] = 0x00018212--走路
	chs[3] = 0x00018213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "虎头怪_普通_普通_七坐骑" then
	chs[1] = 0x00018221--站立
	chs[2] = 0x00018222--走路
	chs[3] = 0x00018223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_普通" then
	chs[1] = 0x00019111--站立
	chs[2] = 0x00019112--走路
	chs[3] = 0x00019113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_斧_普通_普通" then
	chs[1] = 0x00019121--站立
	chs[2] = 0x00019122--走路
	chs[3] = 0x00019123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_枪_普通_普通" then
	chs[1] = 0x00019131--站立
	chs[2] = 0x00019132--走路
	chs[3] = 0x00019133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_斧_光武_普通" then
	chs[1] = 0x00019141--站立
	chs[2] = 0x00019142--走路
	chs[3] = 0x00019143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_枪_光武_普通" then
	chs[1] = 0x00019151--站立
	chs[2] = 0x00019152--走路
	chs[3] = 0x00019153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_一坐骑" then
	chs[1] = 0x00019161--站立
	chs[2] = 0x00019162--走路
	chs[3] = 0x00019163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_二坐骑" then
	chs[1] = 0x00019171--站立
	chs[2] = 0x00019172--走路
	chs[3] = 0x00019173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_三坐骑" then
	chs[1] = 0x00019181--站立
	chs[2] = 0x00019182--走路
	chs[3] = 0x00019183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_四坐骑" then
	chs[1] = 0x00019191--站立
	chs[2] = 0x00019192--走路
	chs[3] = 0x00019193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_五坐骑" then
	chs[1] = 0x00019201--站立
	chs[2] = 0x00019202--走路
	chs[3] = 0x00019203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_六坐骑" then
	chs[1] = 0x00019211--站立
	chs[2] = 0x00019212--走路
	chs[3] = 0x00019213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "逆天魔_普通_普通_七坐骑" then
	chs[1] = 0x00019221--站立
	chs[2] = 0x00019222--走路
	chs[3] = 0x00019223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_普通" then
	chs[1] = 0x00020111--站立
	chs[2] = 0x00020112--走路
	chs[3] = 0x00020113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_刀_普通_普通" then
	chs[1] = 0x00020121--站立
	chs[2] = 0x00020122--走路
	chs[3] = 0x00020123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_斧_普通_普通" then
	chs[1] = 0x00020131--站立
	chs[2] = 0x00020132--走路
	chs[3] = 0x00020133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_刀_光武_普通" then
	chs[1] = 0x00020141--站立
	chs[2] = 0x00020142--走路
	chs[3] = 0x00020143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_斧_光武_普通" then
	chs[1] = 0x00020151--站立
	chs[2] = 0x00020152--走路
	chs[3] = 0x00020153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_一坐骑" then
	chs[1] = 0x00020161--站立
	chs[2] = 0x00020162--走路
	chs[3] = 0x00020163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_二坐骑" then
	chs[1] = 0x00020171--站立
	chs[2] = 0x00020172--走路
	chs[3] = 0x00020173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_三坐骑" then
	chs[1] = 0x00020181--站立
	chs[2] = 0x00020182--走路
	chs[3] = 0x00020183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_四坐骑" then
	chs[1] = 0x00020191--站立
	chs[2] = 0x00020192--走路
	chs[3] = 0x00020193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_五坐骑" then
	chs[1] = 0x00020201--站立
	chs[2] = 0x00020202--走路
	chs[3] = 0x00020203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_六坐骑" then
	chs[1] = 0x00020211--站立
	chs[2] = 0x00020212--走路
	chs[3] = 0x00020213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "混天魔_普通_普通_七坐骑" then
	chs[1] = 0x00020221--站立
	chs[2] = 0x00020222--走路
	chs[3] = 0x00020223--跑路
	chs[5] = "rwmx.wdf"--文件名字


elseif ch == "绝影魔_普通_普通_普通" then
	chs[1] = 0x00000044--站立
	chs[2] = 0x00000043--走路
	chs[3] = 0x00000042--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_枪_普通_普通" then
	chs[1] = 0x00000044--站立
	chs[2] = 0x00000043--走路
	chs[3] = 0x00000042--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_一坐骑" then
	chs[1] = 0x00000034--站立
	chs[2] = 0x00000035--走路
	chs[3] = 0x00000033--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_二坐骑" then
	chs[1] = 0x00000031--站立
	chs[2] = 0x00000032--走路
	chs[3] = 0x00000030--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_三坐骑" then
	chs[1] = 0x00000037--站立
	chs[2] = 0x00000041--走路
	chs[3] = 0x00000040--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_四坐骑" then
	chs[1] = 0x00000038--站立
	chs[2] = 0x00000039--走路
	chs[3] = 0x00000036--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_五坐骑" then
	chs[1] = 0x00000028--站立
	chs[2] = 0x00000054--走路
	chs[3] = 0x00000052--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_六坐骑" then
	chs[1] = 0x00000053--站立
	chs[2] = 0x00000029--走路
	chs[3] = 0x00000027--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "绝影魔_普通_普通_七坐骑" then
	chs[1] = 0x00019221--站立
	chs[2] = 0x00019222--走路
	chs[3] = 0x00019223--跑路
	chs[5] = "rwmx.wdf"--文件名字










elseif ch == "舞天姬_普通_普通_普通" then
	chs[1] = 0x00021111--站立
	chs[2] = 0x00021112--走路
	chs[3] = 0x00021113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_飘_普通_普通" then
	chs[1] = 0x00021121--站立
	chs[2] = 0x00021122--走路
	chs[3] = 0x00021123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_棒_普通_普通" then
	chs[1] = 0x00021131--站立
	chs[2] = 0x00021132--走路
	chs[3] = 0x00021133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_飘_光武_普通" then
	chs[1] = 0x00021141--站立
	chs[2] = 0x00021142--走路
	chs[3] = 0x00021143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_棒_光武_普通" then
	chs[1] = 0x00021151--站立
	chs[2] = 0x00021152--走路
	chs[3] = 0x00021153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_一坐骑" then
	chs[1] = 0x00021161--站立
	chs[2] = 0x00021162--走路
	chs[3] = 0x00021163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_二坐骑" then
	chs[1] = 0x00021171--站立
	chs[2] = 0x00021172--走路
	chs[3] = 0x00021173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_三坐骑" then
	chs[1] = 0x00021181--站立
	chs[2] = 0x00021182--走路
	chs[3] = 0x00021183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_四坐骑" then
	chs[1] = 0x00021191--站立
	chs[2] = 0x00021192--走路
	chs[3] = 0x00021193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_五坐骑" then
	chs[1] = 0x00021201--站立
	chs[2] = 0x00021202--走路
	chs[3] = 0x00021203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_六坐骑" then
	chs[1] = 0x00021211--站立
	chs[2] = 0x00021212--走路
	chs[3] = 0x00021213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "舞天姬_普通_普通_七坐骑" then
	chs[1] = 0x00021221--站立
	chs[2] = 0x00021222--走路
	chs[3] = 0x00021223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_普通" then
	chs[1] = 0x00022111--站立
	chs[2] = 0x00022112--走路
	chs[3] = 0x00022113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_剑_普通_普通" then
	chs[1] = 0x00022121--站立
	chs[2] = 0x00022122--走路
	chs[3] = 0x00022123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_枪_普通_普通" then
	chs[1] = 0x00022131--站立
	chs[2] = 0x00022132--走路
	chs[3] = 0x00022133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_剑_光武_普通" then
	chs[1] = 0x00022141--站立
	chs[2] = 0x00022142--走路
	chs[3] = 0x00022143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_枪_光武_普通" then
	chs[1] = 0x00022151--站立
	chs[2] = 0x00022152--走路
	chs[3] = 0x00022153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_一坐骑" then
	chs[1] = 0x00022161--站立
	chs[2] = 0x00022162--走路
	chs[3] = 0x00022163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_二坐骑" then
	chs[1] = 0x00022171--站立
	chs[2] = 0x00022172--走路
	chs[3] = 0x00022173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_三坐骑" then
	chs[1] = 0x00022181--站立
	chs[2] = 0x00022182--走路
	chs[3] = 0x00022183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_四坐骑" then
	chs[1] = 0x00022191--站立
	chs[2] = 0x00022192--走路
	chs[3] = 0x00022193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_五坐骑" then
	chs[1] = 0x00022201--站立
	chs[2] = 0x00022202--走路
	chs[3] = 0x00022203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_六坐骑" then
	chs[1] = 0x00022211--站立
	chs[2] = 0x00022212--走路
	chs[3] = 0x00022213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄剑娥_普通_普通_七坐骑" then
	chs[1] = 0x00022221--站立
	chs[2] = 0x00022222--走路
	chs[3] = 0x00022223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_普通" then
	chs[1] = 0x00023111--站立
	chs[2] = 0x00023112--走路
	chs[3] = 0x00023113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_拳_普通_普通" then
	chs[1] = 0x00023121--站立
	chs[2] = 0x00023122--走路
	chs[3] = 0x00023123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_环_普通_普通" then
	chs[1] = 0x00023131--站立
	chs[2] = 0x00023132--走路
	chs[3] = 0x00023133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_拳_光武_普通" then
	chs[1] = 0x00023141--站立
	chs[2] = 0x00023142--走路
	chs[3] = 0x00023143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_环_光武_普通" then
	chs[1] = 0x00023151--站立
	chs[2] = 0x00023152--走路
	chs[3] = 0x00023153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_一坐骑" then
	chs[1] = 0x00023161--站立
	chs[2] = 0x00023162--走路
	chs[3] = 0x00023163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_二坐骑" then
	chs[1] = 0x00023171--站立
	chs[2] = 0x00023172--走路
	chs[3] = 0x00023173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_三坐骑" then
	chs[1] = 0x00023181--站立
	chs[2] = 0x00023182--走路
	chs[3] = 0x00023183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_四坐骑" then
	chs[1] = 0x00023191--站立
	chs[2] = 0x00023192--走路
	chs[3] = 0x00023193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_五坐骑" then
	chs[1] = 0x00023201--站立
	chs[2] = 0x00023202--走路
	chs[3] = 0x00023203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_六坐骑" then
	chs[1] = 0x00023211--站立
	chs[2] = 0x00023212--走路
	chs[3] = 0x00023213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "精灵仙_普通_普通_七坐骑" then
	chs[1] = 0x00023221--站立
	chs[2] = 0x00023222--走路
	chs[3] = 0x00023223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_普通" then
	chs[1] = 0x00024111--站立
	chs[2] = 0x00024112--走路
	chs[3] = 0x00024113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_环_普通_普通" then
	chs[1] = 0x00024121--站立
	chs[2] = 0x00024122--走路
	chs[3] = 0x00024123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_飘_普通_普通" then
	chs[1] = 0x00024131--站立
	chs[2] = 0x00024132--走路
	chs[3] = 0x00024133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_环_光武_普通" then
	chs[1] = 0x00024141--站立
	chs[2] = 0x00024142--走路
	chs[3] = 0x00024143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_飘_光武_普通" then
	chs[1] = 0x00024151--站立
	chs[2] = 0x00024152--走路
	chs[3] = 0x00024153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_一坐骑" then
	chs[1] = 0x00024161--站立
	chs[2] = 0x00024162--走路
	chs[3] = 0x00024163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_二坐骑" then
	chs[1] = 0x00024171--站立
	chs[2] = 0x00024172--走路
	chs[3] = 0x00024173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_三坐骑" then
	chs[1] = 0x00024181--站立
	chs[2] = 0x00024182--走路
	chs[3] = 0x00024183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_四坐骑" then
	chs[1] = 0x00024191--站立
	chs[2] = 0x00024192--走路
	chs[3] = 0x00024193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_五坐骑" then
	chs[1] = 0x00024201--站立
	chs[2] = 0x00024202--走路
	chs[3] = 0x00024203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_六坐骑" then
	chs[1] = 0x00024211--站立
	chs[2] = 0x00024212--走路
	chs[3] = 0x00024213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "玄天姬_普通_普通_七坐骑" then
	chs[1] = 0x00024221--站立
	chs[2] = 0x00024222--走路
	chs[3] = 0x00024223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_普通" then
	chs[1] = 0x00025111--站立
	chs[2] = 0x00025112--走路
	chs[3] = 0x00025113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_灯_普通_普通" then
	chs[1] = 0x00025121--站立
	chs[2] = 0x00025122--走路
	chs[3] = 0x00025123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_飘_普通_普通" then
	chs[1] = 0x00025131--站立
	chs[2] = 0x00025132--走路
	chs[3] = 0x00025133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_灯_光武_普通" then
	chs[1] = 0x00025141--站立
	chs[2] = 0x00025142--走路
	chs[3] = 0x00025143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_飘_光武_普通" then
	chs[1] = 0x00025151--站立
	chs[2] = 0x00025152--走路
	chs[3] = 0x00025153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_一坐骑" then
	chs[1] = 0x00025161--站立
	chs[2] = 0x00025162--走路
	chs[3] = 0x00025163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_二坐骑" then
	chs[1] = 0x00025171--站立
	chs[2] = 0x00025172--走路
	chs[3] = 0x00025173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_三坐骑" then
	chs[1] = 0x00025181--站立
	chs[2] = 0x00025182--走路
	chs[3] = 0x00025183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_四坐骑" then
	chs[1] = 0x00025191--站立
	chs[2] = 0x00025192--走路
	chs[3] = 0x00025193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_五坐骑" then
	chs[1] = 0x00025201--站立
	chs[2] = 0x00025202--走路
	chs[3] = 0x00025203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_六坐骑" then
	chs[1] = 0x00025211--站立
	chs[2] = 0x00025212--走路
	chs[3] = 0x00025213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "霓裳仙_普通_普通_七坐骑" then
	chs[1] = 0x00025221--站立
	chs[2] = 0x00025222--走路
	chs[3] = 0x00025223--跑路
	chs[5] = "rwmx.wdf"--文件名字


elseif ch == "云中君_普通_普通_普通" then
	chs[1] = 0x00000222--站立
	chs[2] = 0x00000217--走路
	chs[3] = 0x00000216--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_飘_普通_普通" then
	chs[1] = 0x00000222--站立
	chs[2] = 0x00000217--走路
	chs[3] = 0x00000216--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_一坐骑" then
	chs[1] = 0x00000218--站立
	chs[2] = 0x00000219--走路
	chs[3] = 0x00000207--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_二坐骑" then
	chs[1] = 0x00000201--站立
	chs[2] = 0x00000205--走路
	chs[3] = 0x00000199--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_三坐骑" then
	chs[1] = 0x00000197--站立
	chs[2] = 0x00000198--走路
	chs[3] = 0x00000196--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_四坐骑" then
	chs[1] = 0x00000221--站立
	chs[2] = 0x00000195--走路
	chs[3] = 0x00000220--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_五坐骑" then
	chs[1] = 0x00000202--站立
	chs[2] = 0x00000203--走路
	chs[3] = 0x00000208--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_六坐骑" then
	chs[1] = 0x00000200--站立
	chs[2] = 0x00000204--走路
	chs[3] = 0x00000206--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "云中君_普通_普通_七坐骑" then
	chs[1] = 0x00025221--站立
	chs[2] = 0x00025222--走路
	chs[3] = 0x00025223--跑路
	chs[5] = "rwmx.wdf"--文件名字








elseif ch == "神天兵_普通_普通_普通" then
	chs[1] = 0x00026111--站立
	chs[2] = 0x00026112--走路
	chs[3] = 0x00026113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_枪_普通_普通" then
	chs[1] = 0x00026121--站立
	chs[2] = 0x00026122--走路
	chs[3] = 0x00026123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_锤_普通_普通" then
	chs[1] = 0x00026131--站立
	chs[2] = 0x00026132--走路
	chs[3] = 0x00026133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_枪_光武_普通" then
	chs[1] = 0x00026141--站立
	chs[2] = 0x00026142--走路
	chs[3] = 0x00026143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_锤_光武_普通" then
	chs[1] = 0x00026151--站立
	chs[2] = 0x00026152--走路
	chs[3] = 0x00026153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_一坐骑" then
	chs[1] = 0x00026161--站立
	chs[2] = 0x00026162--走路
	chs[3] = 0x00026163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_二坐骑" then
	chs[1] = 0x00026171--站立
	chs[2] = 0x00026172--走路
	chs[3] = 0x00026173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_三坐骑" then
	chs[1] = 0x00026181--站立
	chs[2] = 0x00026182--走路
	chs[3] = 0x00026183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_四坐骑" then
	chs[1] = 0x00026191--站立
	chs[2] = 0x00026192--走路
	chs[3] = 0x00026193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_五坐骑" then
	chs[1] = 0x00026201--站立
	chs[2] = 0x00026202--走路
	chs[3] = 0x00026203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_六坐骑" then
	chs[1] = 0x00026211--站立
	chs[2] = 0x00026212--走路
	chs[3] = 0x00026213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "神天兵_普通_普通_七坐骑" then
	chs[1] = 0x00026221--站立
	chs[2] = 0x00026222--走路
	chs[3] = 0x00026223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_普通" then
	chs[1] = 0x00027111--站立
	chs[2] = 0x00027112--走路
	chs[3] = 0x00027113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_爪_普通_普通" then
	chs[1] = 0x00027121--站立
	chs[2] = 0x00027122--走路
	chs[3] = 0x00027123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_棒_普通_普通" then
	chs[1] = 0x00027131--站立
	chs[2] = 0x00027132--走路
	chs[3] = 0x00027133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_爪_光武_普通" then
	chs[1] = 0x00027141--站立
	chs[2] = 0x00027142--走路
	chs[3] = 0x00027143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_棒_光武_普通" then
	chs[1] = 0x00027151--站立
	chs[2] = 0x00027152--走路
	chs[3] = 0x00027153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_一坐骑" then
	chs[1] = 0x00027161--站立
	chs[2] = 0x00027162--走路
	chs[3] = 0x00027163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_二坐骑" then
	chs[1] = 0x00027171--站立
	chs[2] = 0x00027172--走路
	chs[3] = 0x00027173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_三坐骑" then
	chs[1] = 0x00027181--站立
	chs[2] = 0x00027182--走路
	chs[3] = 0x00027183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_四坐骑" then
	chs[1] = 0x00027191--站立
	chs[2] = 0x00027192--走路
	chs[3] = 0x00027193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_五坐骑" then
	chs[1] = 0x00027201--站立
	chs[2] = 0x00027202--走路
	chs[3] = 0x00027203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_六坐骑" then
	chs[1] = 0x00027211--站立
	chs[2] = 0x00027212--走路
	chs[3] = 0x00027213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙战将_普通_普通_七坐骑" then
	chs[1] = 0x00027221--站立
	chs[2] = 0x00027222--走路
	chs[3] = 0x00027223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_普通" then
	chs[1] = 0x00028111--站立
	chs[2] = 0x00028112--走路
	chs[3] = 0x00028113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_浮_普通_普通" then
	chs[1] = 0x00028121--站立
	chs[2] = 0x00028122--走路
	chs[3] = 0x00028123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_剑_普通_普通" then
	chs[1] = 0x00028131--站立
	chs[2] = 0x00028132--走路
	chs[3] = 0x00028133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_浮_光武_普通" then
	chs[1] = 0x00028141--站立
	chs[2] = 0x00028142--走路
	chs[3] = 0x00028143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_剑_光武_普通" then
	chs[1] = 0x00028151--站立
	chs[2] = 0x00028152--走路
	chs[3] = 0x00028153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_一坐骑" then
	chs[1] = 0x00028161--站立
	chs[2] = 0x00028162--走路
	chs[3] = 0x00028163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_二坐骑" then
	chs[1] = 0x00028171--站立
	chs[2] = 0x00028172--走路
	chs[3] = 0x00028173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_三坐骑" then
	chs[1] = 0x00028181--站立
	chs[2] = 0x00028182--走路
	chs[3] = 0x00028183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_四坐骑" then
	chs[1] = 0x00028191--站立
	chs[2] = 0x00028192--走路
	chs[3] = 0x00028193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_五坐骑" then
	chs[1] = 0x00028201--站立
	chs[2] = 0x00028202--走路
	chs[3] = 0x00028203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_六坐骑" then
	chs[1] = 0x00028211--站立
	chs[2] = 0x00028212--走路
	chs[3] = 0x00028213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "智圣仙_普通_普通_七坐骑" then
	chs[1] = 0x00028221--站立
	chs[2] = 0x00028222--走路
	chs[3] = 0x00028223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_普通" then
	chs[1] = 0x00029111--站立
	chs[2] = 0x00029112--走路
	chs[3] = 0x00029113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_枪_普通_普通" then
	chs[1] = 0x00029121--站立
	chs[2] = 0x00029122--走路
	chs[3] = 0x00029123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_爪_普通_普通" then
	chs[1] = 0x00029131--站立
	chs[2] = 0x00029132--走路
	chs[3] = 0x00029133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_枪_光武_普通" then
	chs[1] = 0x00029141--站立
	chs[2] = 0x00029142--走路
	chs[3] = 0x00029143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_爪_光武_普通" then
	chs[1] = 0x00029151--站立
	chs[2] = 0x00029152--走路
	chs[3] = 0x00029153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_一坐骑" then
	chs[1] = 0x00029161--站立
	chs[2] = 0x00029162--走路
	chs[3] = 0x00029163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_二坐骑" then
	chs[1] = 0x00029171--站立
	chs[2] = 0x00029172--走路
	chs[3] = 0x00029173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_三坐骑" then
	chs[1] = 0x00029181--站立
	chs[2] = 0x00029182--走路
	chs[3] = 0x00029183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_四坐骑" then
	chs[1] = 0x00029191--站立
	chs[2] = 0x00029192--走路
	chs[3] = 0x00029193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_五坐骑" then
	chs[1] = 0x00029201--站立
	chs[2] = 0x00029202--走路
	chs[3] = 0x00029203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_六坐骑" then
	chs[1] = 0x00029211--站立
	chs[2] = 0x00029212--走路
	chs[3] = 0x00029213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "武尊神_普通_普通_七坐骑" then
	chs[1] = 0x00029221--站立
	chs[2] = 0x00029222--走路
	chs[3] = 0x00029223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_普通" then
	chs[1] = 0x00030111--站立
	chs[2] = 0x00030112--走路
	chs[3] = 0x00030113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_剑_普通_普通" then
	chs[1] = 0x00030121--站立
	chs[2] = 0x00030122--走路
	chs[3] = 0x00030123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_幡_普通_普通" then
	chs[1] = 0x00030131--站立
	chs[2] = 0x00030132--走路
	chs[3] = 0x00030133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_剑_光武_普通" then
	chs[1] = 0x00030141--站立
	chs[2] = 0x00030142--走路
	chs[3] = 0x00030143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_幡_光武_普通" then
	chs[1] = 0x00030151--站立
	chs[2] = 0x00030152--走路
	chs[3] = 0x00030153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_一坐骑" then
	chs[1] = 0x00030161--站立
	chs[2] = 0x00030162--走路
	chs[3] = 0x00030163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_二坐骑" then
	chs[1] = 0x00030171--站立
	chs[2] = 0x00030172--走路
	chs[3] = 0x00030173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_三坐骑" then
	chs[1] = 0x00030181--站立
	chs[2] = 0x00030182--走路
	chs[3] = 0x00030183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_四坐骑" then
	chs[1] = 0x00030191--站立
	chs[2] = 0x00030192--走路
	chs[3] = 0x00030193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_五坐骑" then
	chs[1] = 0x00030201--站立
	chs[2] = 0x00030202--走路
	chs[3] = 0x00030203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_六坐骑" then
	chs[1] = 0x00030211--站立
	chs[2] = 0x00030212--走路
	chs[3] = 0x00030213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "紫薇神_普通_普通_七坐骑" then
	chs[1] = 0x00030221--站立
	chs[2] = 0x00030222--走路
	chs[3] = 0x00030223--跑路
	chs[5] = "rwmx.wdf"--文件名字




elseif ch == "青阳使_普通_普通_普通" then
	chs[1] = 0x00000138--站立
	chs[2] = 0x00000136--走路
	chs[3] = 0x00000137--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_枪_普通_普通" then
	chs[1] = 0x00000138--站立
	chs[2] = 0x00000136--走路
	chs[3] = 0x00000137--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_一坐骑" then
	chs[1] = 0x00000133--站立
	chs[2] = 0x00000134--走路
	chs[3] = 0x00000130--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_二坐骑" then
	chs[1] = 0x00000120--站立
	chs[2] = 0x00000117--走路
	chs[3] = 0x00000116--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_三坐骑" then
	chs[1] = 0x00000114--站立
	chs[2] = 0x00000115--走路
	chs[3] = 0x00000113--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_四坐骑" then
	chs[1] = 0x00000111--站立
	chs[2] = 0x00000112--走路
	chs[3] = 0x00000135--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_五坐骑" then
	chs[1] = 0x00000121--站立
	chs[2] = 0x00000118--走路
	chs[3] = 0x00000119--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_六坐骑" then
	chs[1] = 0x00000129--站立
	chs[2] = 0x00000132--走路
	chs[3] = 0x00000131--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "青阳使_普通_普通_七坐骑" then
	chs[1] = 0x00026221--站立
	chs[2] = 0x00026222--走路
	chs[3] = 0x00026223--跑路
	chs[5] = "rwmx.wdf"--文件名字













elseif ch == "夜溪灵_普通_普通_普通" then
	chs[1] = 0x00031111--站立
	chs[2] = 0x00031112--走路
	chs[3] = 0x00031113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_灯_普通_普通" then
	chs[1] = 0x00031121--站立
	chs[2] = 0x00031122--走路
	chs[3] = 0x00031123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_环_普通_普通" then
	chs[1] = 0x00031131--站立
	chs[2] = 0x00031132--走路
	chs[3] = 0x00031133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_灯_光武_普通" then
	chs[1] = 0x00031141--站立
	chs[2] = 0x00031142--走路
	chs[3] = 0x00031143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_环_光武_普通" then
	chs[1] = 0x00031151--站立
	chs[2] = 0x00031152--走路
	chs[3] = 0x00031153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_一坐骑" then
	chs[1] = 0x00031161--站立
	chs[2] = 0x00031162--走路
	chs[3] = 0x00031163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_二坐骑" then
	chs[1] = 0x00031171--站立
	chs[2] = 0x00031172--走路
	chs[3] = 0x00031173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_三坐骑" then
	chs[1] = 0x00031181--站立
	chs[2] = 0x00031182--走路
	chs[3] = 0x00031183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_四坐骑" then
	chs[1] = 0x00031191--站立
	chs[2] = 0x00031192--走路
	chs[3] = 0x00031193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_五坐骑" then
	chs[1] = 0x00031201--站立
	chs[2] = 0x00031202--走路
	chs[3] = 0x00031203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_六坐骑" then
	chs[1] = 0x00031211--站立
	chs[2] = 0x00031212--走路
	chs[3] = 0x00031213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "夜溪灵_普通_普通_七坐骑" then
	chs[1] = 0x00031221--站立
	chs[2] = 0x00031222--走路
	chs[3] = 0x00031223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_普通" then
	chs[1] = 0x00032111--站立
	chs[2] = 0x00032112--走路
	chs[3] = 0x00032113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_环_普通_普通" then
	chs[1] = 0x00032121--站立
	chs[2] = 0x00032122--走路
	chs[3] = 0x00032123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_飘_普通_普通" then
	chs[1] = 0x00032131--站立
	chs[2] = 0x00032132--走路
	chs[3] = 0x00032133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_环_光武_普通" then
	chs[1] = 0x00032141--站立
	chs[2] = 0x00032142--走路
	chs[3] = 0x00032143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_飘_光武_普通" then
	chs[1] = 0x00032151--站立
	chs[2] = 0x00032152--走路
	chs[3] = 0x00032153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_一坐骑" then
	chs[1] = 0x00032161--站立
	chs[2] = 0x00032162--走路
	chs[3] = 0x00032163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_二坐骑" then
	chs[1] = 0x00032171--站立
	chs[2] = 0x00032172--走路
	chs[3] = 0x00032173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_三坐骑" then
	chs[1] = 0x00032181--站立
	chs[2] = 0x00032182--走路
	chs[3] = 0x00032183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_四坐骑" then
	chs[1] = 0x00032191--站立
	chs[2] = 0x00032192--走路
	chs[3] = 0x00032193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_五坐骑" then
	chs[1] = 0x00032201--站立
	chs[2] = 0x00032202--走路
	chs[3] = 0x00032203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_六坐骑" then
	chs[1] = 0x00032211--站立
	chs[2] = 0x00032212--走路
	chs[3] = 0x00032213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "幽梦影_普通_普通_七坐骑" then
	chs[1] = 0x00032221--站立
	chs[2] = 0x00032222--走路
	chs[3] = 0x00032223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_普通" then
	chs[1] = 0x00033111--站立
	chs[2] = 0x00033112--走路
	chs[3] = 0x00033113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_勾_普通_普通" then
	chs[1] = 0x00033121--站立
	chs[2] = 0x00033122--走路
	chs[3] = 0x00033123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_鞭_普通_普通" then
	chs[1] = 0x00033131--站立
	chs[2] = 0x00033132--走路
	chs[3] = 0x00033133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_勾_光武_普通" then
	chs[1] = 0x00033141--站立
	chs[2] = 0x00033142--走路
	chs[3] = 0x00033143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_鞭_光武_普通" then
	chs[1] = 0x00033151--站立
	chs[2] = 0x00033152--走路
	chs[3] = 0x00033153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_一坐骑" then
	chs[1] = 0x00033161--站立
	chs[2] = 0x00033162--走路
	chs[3] = 0x00033163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_二坐骑" then
	chs[1] = 0x00033171--站立
	chs[2] = 0x00033172--走路
	chs[3] = 0x00033173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_三坐骑" then
	chs[1] = 0x00033181--站立
	chs[2] = 0x00033182--走路
	chs[3] = 0x00033183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_四坐骑" then
	chs[1] = 0x00033191--站立
	chs[2] = 0x00033192--走路
	chs[3] = 0x00033193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_五坐骑" then
	chs[1] = 0x00033201--站立
	chs[2] = 0x00033202--走路
	chs[3] = 0x00033203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_六坐骑" then
	chs[1] = 0x00033211--站立
	chs[2] = 0x00033212--走路
	chs[3] = 0x00033213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "墨衣行_普通_普通_七坐骑" then
	chs[1] = 0x00033221--站立
	chs[2] = 0x00033222--走路
	chs[3] = 0x00033223--跑路
	chs[5] = "rwmx.wdf"--文件名字



elseif ch == "镜花影_普通_普通_普通" then
	chs[1] = 0x00000026--站立
	chs[2] = 0x00000025--走路
	chs[3] = 0x00000024--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_剑_普通_普通" then
	chs[1] = 0x00000026--站立
	chs[2] = 0x00000025--走路
	chs[3] = 0x00000024--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_一坐骑" then
	chs[1] = 0x00000012--站立
	chs[2] = 0x00000010--走路
	chs[3] = 0x00000009--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_二坐骑" then
	chs[1] = 0x00000000--站立
	chs[2] = 0x00000021--走路
	chs[3] = 0x00000023--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_三坐骑" then
	chs[1] = 0x00000013--站立
	chs[2] = 0x00000014--走路
	chs[3] = 0x00000011--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_四坐骑" then
	chs[1] = 0x00000001--站立
	chs[2] = 0x00000002--走路
	chs[3] = 0x00000022--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_五坐骑" then
	chs[1] = 0x00000007--站立
	chs[2] = 0x00000008--走路
	chs[3] = 0x00000006--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_六坐骑" then
	chs[1] = 0x00000003--站立
	chs[2] = 0x00000004--走路
	chs[3] = 0x00000005--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "镜花影_普通_普通_七坐骑" then
	chs[1] = 0x00033221--站立
	chs[2] = 0x00033222--走路
	chs[3] = 0x00033223--跑路
	chs[5] = "rwmx.wdf"--文件名字





elseif ch == "猎魂引_普通_普通_普通" then
	chs[1] = 0x00034111--站立
	chs[2] = 0x00034112--走路
	chs[3] = 0x00034113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_拳_普通_普通" then
	chs[1] = 0x00034121--站立
	chs[2] = 0x00034122--走路
	chs[3] = 0x00034123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_枪_普通_普通" then
	chs[1] = 0x00034131--站立
	chs[2] = 0x00034132--走路
	chs[3] = 0x00034133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_拳_光武_普通" then
	chs[1] = 0x00034141--站立
	chs[2] = 0x00034142--走路
	chs[3] = 0x00034143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_枪_光武_普通" then
	chs[1] = 0x00034151--站立
	chs[2] = 0x00034152--走路
	chs[3] = 0x00034153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_一坐骑" then
	chs[1] = 0x00034161--站立
	chs[2] = 0x00034162--走路
	chs[3] = 0x00034163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_二坐骑" then
	chs[1] = 0x00034171--站立
	chs[2] = 0x00034172--走路
	chs[3] = 0x00034173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_三坐骑" then
	chs[1] = 0x00034181--站立
	chs[2] = 0x00034182--走路
	chs[3] = 0x00034183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_四坐骑" then
	chs[1] = 0x00034191--站立
	chs[2] = 0x00034192--走路
	chs[3] = 0x00034193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_五坐骑" then
	chs[1] = 0x00034201--站立
	chs[2] = 0x00034202--走路
	chs[3] = 0x00034203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_六坐骑" then
	chs[1] = 0x00034211--站立
	chs[2] = 0x00034212--走路
	chs[3] = 0x00034213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "猎魂引_普通_普通_七坐骑" then
	chs[1] = 0x00034221--站立
	chs[2] = 0x00034222--走路
	chs[3] = 0x00034223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_普通" then
	chs[1] = 0x00035111--站立
	chs[2] = 0x00035112--走路
	chs[3] = 0x00035113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_书_普通_普通" then
	chs[1] = 0x00035121--站立
	chs[2] = 0x00035122--走路
	chs[3] = 0x00035123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_幡_普通_普通" then
	chs[1] = 0x00035131--站立
	chs[2] = 0x00035132--走路
	chs[3] = 0x00035133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_书_光武_普通" then
	chs[1] = 0x00035141--站立
	chs[2] = 0x00035142--走路
	chs[3] = 0x00035143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_幡_光武_普通" then
	chs[1] = 0x00035151--站立
	chs[2] = 0x00035152--走路
	chs[3] = 0x00035153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_一坐骑" then
	chs[1] = 0x00035161--站立
	chs[2] = 0x00035162--走路
	chs[3] = 0x00035163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_二坐骑" then
	chs[1] = 0x00035171--站立
	chs[2] = 0x00035172--走路
	chs[3] = 0x00035173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_三坐骑" then
	chs[1] = 0x00035181--站立
	chs[2] = 0x00035182--走路
	chs[3] = 0x00035183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_四坐骑" then
	chs[1] = 0x00035191--站立
	chs[2] = 0x00035192--走路
	chs[3] = 0x00035193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_五坐骑" then
	chs[1] = 0x00035201--站立
	chs[2] = 0x00035202--走路
	chs[3] = 0x00035203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_六坐骑" then
	chs[1] = 0x00035211--站立
	chs[2] = 0x00035212--走路
	chs[3] = 0x00035213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "无涯子_普通_普通_七坐骑" then
	chs[1] = 0x00035221--站立
	chs[2] = 0x00035222--走路
	chs[3] = 0x00035223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_普通" then
	chs[1] = 0x00036111--站立
	chs[2] = 0x00036112--走路
	chs[3] = 0x00036113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_剑_普通_普通" then
	chs[1] = 0x00036121--站立
	chs[2] = 0x00036122--走路
	chs[3] = 0x00036123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_刀_普通_普通" then
	chs[1] = 0x00036131--站立
	chs[2] = 0x00036132--走路
	chs[3] = 0x00036133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_剑_光武_普通" then
	chs[1] = 0x00036141--站立
	chs[2] = 0x00036142--走路
	chs[3] = 0x00036143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_刀_光武_普通" then
	chs[1] = 0x00036151--站立
	chs[2] = 0x00036152--走路
	chs[3] = 0x00036153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_一坐骑" then
	chs[1] = 0x00036161--站立
	chs[2] = 0x00036162--走路
	chs[3] = 0x00036163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_二坐骑" then
	chs[1] = 0x00036171--站立
	chs[2] = 0x00036172--走路
	chs[3] = 0x00036173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_三坐骑" then
	chs[1] = 0x00036181--站立
	chs[2] = 0x00036182--走路
	chs[3] = 0x00036183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_四坐骑" then
	chs[1] = 0x00036191--站立
	chs[2] = 0x00036192--走路
	chs[3] = 0x00036193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_五坐骑" then
	chs[1] = 0x00036201--站立
	chs[2] = 0x00036202--走路
	chs[3] = 0x00036203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_六坐骑" then
	chs[1] = 0x00036211--站立
	chs[2] = 0x00036212--走路
	chs[3] = 0x00036213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "祭剑魂_普通_普通_七坐骑" then
	chs[1] = 0x00036221--站立
	chs[2] = 0x00036222--走路
	chs[3] = 0x00036223--跑路
	chs[5] = "rwmx.wdf"--文件名字





elseif ch == "南冠客_普通_普通_普通" then
	chs[1] = 0x00000109--站立
	chs[2] = 0x00000110--走路
	chs[3] = 0x00000083--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_剑_普通_普通" then
	chs[1] = 0x00000109--站立
	chs[2] = 0x00000110--走路
	chs[3] = 0x00000083--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_一坐骑" then
	chs[1] = 0x00000092--站立
	chs[2] = 0x00000093--走路
	chs[3] = 0x00000091--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_二坐骑" then
	chs[1] = 0x00000095--站立
	chs[2] = 0x00000098--走路
	chs[3] = 0x00000101--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_三坐骑" then
	chs[1] = 0x00000084--站立
	chs[2] = 0x00000085--走路
	chs[3] = 0x00000094--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_四坐骑" then
	chs[1] = 0x00000096--站立
	chs[2] = 0x00000097--走路
	chs[3] = 0x00000100--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_五坐骑" then
	chs[1] = 0x00000089--站立
	chs[2] = 0x00000090--走路
	chs[3] = 0x00000088--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_六坐骑" then
	chs[1] = 0x00000099--站立
	chs[2] = 0x00000086--走路
	chs[3] = 0x00000087--跑路
	chs[5] = "rwmxf.wdf"--文件名字
elseif ch == "南冠客_普通_普通_七坐骑" then
	chs[1] = 0x00036221--站立
	chs[2] = 0x00036222--走路
	chs[3] = 0x00036223--跑路
	chs[5] = "rwmx.wdf"--文件名字






elseif ch == "木兰行_普通_普通_普通" then
	chs[1] = 0x00037111--站立
	chs[2] = 0x00037112--走路
	chs[3] = 0x00037113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_弓_普通_普通" then
	chs[1] = 0x00037121--站立
	chs[2] = 0x00037122--走路
	chs[3] = 0x00037123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_枪_普通_普通" then
	chs[1] = 0x00037131--站立
	chs[2] = 0x00037132--走路
	chs[3] = 0x00037133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_弓_光武_普通" then
	chs[1] = 0x00037141--站立
	chs[2] = 0x00037142--走路
	chs[3] = 0x00037143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_枪_光武_普通" then
	chs[1] = 0x00037151--站立
	chs[2] = 0x00037152--走路
	chs[3] = 0x00037153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_一坐骑" then
	chs[1] = 0x00037161--站立
	chs[2] = 0x00037162--走路
	chs[3] = 0x00037163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_二坐骑" then
	chs[1] = 0x00037171--站立
	chs[2] = 0x00037172--走路
	chs[3] = 0x00037173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_三坐骑" then
	chs[1] = 0x00037181--站立
	chs[2] = 0x00037182--走路
	chs[3] = 0x00037183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_四坐骑" then
	chs[1] = 0x00037191--站立
	chs[2] = 0x00037192--走路
	chs[3] = 0x00037193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_五坐骑" then
	chs[1] = 0x00037201--站立
	chs[2] = 0x00037202--走路
	chs[3] = 0x00037203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_六坐骑" then
	chs[1] = 0x00037211--站立
	chs[2] = 0x00037212--走路
	chs[3] = 0x00037213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "木兰行_普通_普通_七坐骑" then
	chs[1] = 0x00037221--站立
	chs[2] = 0x00037222--走路
	chs[3] = 0x00037223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_普通" then
	chs[1] = 0x00038111--站立
	chs[2] = 0x00038112--走路
	chs[3] = 0x00038113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_剑_普通_普通" then
	chs[1] = 0x00038121--站立
	chs[2] = 0x00038122--走路
	chs[3] = 0x00038123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_灯_普通_普通" then
	chs[1] = 0x00038131--站立
	chs[2] = 0x00038132--走路
	chs[3] = 0x00038133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_剑_光武_普通" then
	chs[1] = 0x00038141--站立
	chs[2] = 0x00038142--走路
	chs[3] = 0x00038143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_灯_光武_普通" then
	chs[1] = 0x00038151--站立
	chs[2] = 0x00038152--走路
	chs[3] = 0x00038153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_一坐骑" then
	chs[1] = 0x00038161--站立
	chs[2] = 0x00038162--走路
	chs[3] = 0x00038163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_二坐骑" then
	chs[1] = 0x00038171--站立
	chs[2] = 0x00038172--走路
	chs[3] = 0x00038173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_三坐骑" then
	chs[1] = 0x00038181--站立
	chs[2] = 0x00038182--走路
	chs[3] = 0x00038183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_四坐骑" then
	chs[1] = 0x00038191--站立
	chs[2] = 0x00038192--走路
	chs[3] = 0x00038193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_五坐骑" then
	chs[1] = 0x00038201--站立
	chs[2] = 0x00038202--走路
	chs[3] = 0x00038203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_六坐骑" then
	chs[1] = 0x00038211--站立
	chs[2] = 0x00038212--走路
	chs[3] = 0x00038213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "莫解语_普通_普通_七坐骑" then
	chs[1] = 0x00038221--站立
	chs[2] = 0x00038222--走路
	chs[3] = 0x00038223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_普通" then
	chs[1] = 0x00039111--站立
	chs[2] = 0x00039112--走路
	chs[3] = 0x00039113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_锤_普通_普通" then
	chs[1] = 0x00039121--站立
	chs[2] = 0x00039122--走路
	chs[3] = 0x00039123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_勾_普通_普通" then
	chs[1] = 0x00039131--站立
	chs[2] = 0x00039132--走路
	chs[3] = 0x00039133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_锤_光武_普通" then
	chs[1] = 0x00039141--站立
	chs[2] = 0x00039142--走路
	chs[3] = 0x00039143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_勾_光武_普通" then
	chs[1] = 0x00039151--站立
	chs[2] = 0x00039152--走路
	chs[3] = 0x00039153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_一坐骑" then
	chs[1] = 0x00039161--站立
	chs[2] = 0x00039162--走路
	chs[3] = 0x00039163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_二坐骑" then
	chs[1] = 0x00039171--站立
	chs[2] = 0x00039172--走路
	chs[3] = 0x00039173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_三坐骑" then
	chs[1] = 0x00039181--站立
	chs[2] = 0x00039182--走路
	chs[3] = 0x00039183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_四坐骑" then
	chs[1] = 0x00039191--站立
	chs[2] = 0x00039192--走路
	chs[3] = 0x00039193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_五坐骑" then
	chs[1] = 0x00039201--站立
	chs[2] = 0x00039202--走路
	chs[3] = 0x00039203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_六坐骑" then
	chs[1] = 0x00039211--站立
	chs[2] = 0x00039212--走路
	chs[3] = 0x00039213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "骊珠儿_普通_普通_七坐骑" then
	chs[1] = 0x00039221--站立
	chs[2] = 0x00039222--走路
	chs[3] = 0x00039223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_普通" then
	chs[1] = 0x00040111--站立
	chs[2] = 0x00040112--走路
	chs[3] = 0x00040113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_剑_普通_普通" then
	chs[1] = 0x00040121--站立
	chs[2] = 0x00040122--走路
	chs[3] = 0x00040123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_书_普通_普通" then
	chs[1] = 0x00040131--站立
	chs[2] = 0x00040132--走路
	chs[3] = 0x00040133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_剑_光武_普通" then
	chs[1] = 0x00040141--站立
	chs[2] = 0x00040142--走路
	chs[3] = 0x00040143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_书_光武_普通" then
	chs[1] = 0x00040151--站立
	chs[2] = 0x00040152--走路
	chs[3] = 0x00040153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_一坐骑" then
	chs[1] = 0x00040161--站立
	chs[2] = 0x00040162--走路
	chs[3] = 0x00040163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_二坐骑" then
	chs[1] = 0x00040171--站立
	chs[2] = 0x00040172--走路
	chs[3] = 0x00040173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_三坐骑" then
	chs[1] = 0x00040181--站立
	chs[2] = 0x00040182--走路
	chs[3] = 0x00040183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_四坐骑" then
	chs[1] = 0x00040191--站立
	chs[2] = 0x00040192--走路
	chs[3] = 0x00040193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_五坐骑" then
	chs[1] = 0x00040201--站立
	chs[2] = 0x00040202--走路
	chs[3] = 0x00040203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_六坐骑" then
	chs[1] = 0x00040211--站立
	chs[2] = 0x00040212--走路
	chs[3] = 0x00040213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "沧浪君_普通_普通_七坐骑" then
	chs[1] = 0x00040221--站立
	chs[2] = 0x00040222--走路
	chs[3] = 0x00040223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_普通" then
	chs[1] = 0x00041111--站立
	chs[2] = 0x00041112--走路
	chs[3] = 0x00041113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_枪_普通_普通" then
	chs[1] = 0x00041121--站立
	chs[2] = 0x00041122--走路
	chs[3] = 0x00041123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_刀_普通_普通" then
	chs[1] = 0x00041131--站立
	chs[2] = 0x00041132--走路
	chs[3] = 0x00041133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_枪_光武_普通" then
	chs[1] = 0x00041141--站立
	chs[2] = 0x00041142--走路
	chs[3] = 0x00041143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_刀_光武_普通" then
	chs[1] = 0x00041151--站立
	chs[2] = 0x00041152--走路
	chs[3] = 0x00041153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_一坐骑" then
	chs[1] = 0x00041161--站立
	chs[2] = 0x00041162--走路
	chs[3] = 0x00041163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_二坐骑" then
	chs[1] = 0x00041171--站立
	chs[2] = 0x00041172--走路
	chs[3] = 0x00041173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_三坐骑" then
	chs[1] = 0x00041181--站立
	chs[2] = 0x00041182--走路
	chs[3] = 0x00041183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_四坐骑" then
	chs[1] = 0x00041191--站立
	chs[2] = 0x00041192--走路
	chs[3] = 0x00041193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_五坐骑" then
	chs[1] = 0x00041201--站立
	chs[2] = 0x00041202--走路
	chs[3] = 0x00041203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_六坐骑" then
	chs[1] = 0x00041211--站立
	chs[2] = 0x00041212--走路
	chs[3] = 0x00041213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "龙渊客_普通_普通_七坐骑" then
	chs[1] = 0x00041221--站立
	chs[2] = 0x00041222--走路
	chs[3] = 0x00041223--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_普通" then
	chs[1] = 0x00042111--站立
	chs[2] = 0x00042112--走路
	chs[3] = 0x00042113--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_弓_普通_普通" then
	chs[1] = 0x00042121--站立
	chs[2] = 0x00042122--走路
	chs[3] = 0x00042123--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_环_普通_普通" then
	chs[1] = 0x00042131--站立
	chs[2] = 0x00042132--走路
	chs[3] = 0x00042133--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_弓_光武_普通" then
	chs[1] = 0x00042141--站立
	chs[2] = 0x00042142--走路
	chs[3] = 0x00042143--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_环_光武_普通" then
	chs[1] = 0x00042151--站立
	chs[2] = 0x00042152--走路
	chs[3] = 0x00042153--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_一坐骑" then
	chs[1] = 0x00042161--站立
	chs[2] = 0x00042162--走路
	chs[3] = 0x00042163--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_二坐骑" then
	chs[1] = 0x00042171--站立
	chs[2] = 0x00042172--走路
	chs[3] = 0x00042173--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_三坐骑" then
	chs[1] = 0x00042181--站立
	chs[2] = 0x00042182--走路
	chs[3] = 0x00042183--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_四坐骑" then
	chs[1] = 0x00042191--站立
	chs[2] = 0x00042192--走路
	chs[3] = 0x00042193--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_五坐骑" then
	chs[1] = 0x00042201--站立
	chs[2] = 0x00042202--走路
	chs[3] = 0x00042203--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_六坐骑" then
	chs[1] = 0x00042211--站立
	chs[2] = 0x00042212--走路
	chs[3] = 0x00042213--跑路
	chs[5] = "rwmx.wdf"--文件名字
elseif ch == "忘忧子_普通_普通_七坐骑" then
	chs[1] = 0x00042221--站立
	chs[2] = 0x00042222--走路
	chs[3] = 0x00042223--跑路
	chs[5] = "rwmx.wdf"--文件名字














--npc








--召唤兽
    elseif ch== "GM专属" then
		chs[1] = 0x00000776--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "天神·念" then
		chs[1] = 0x00000841--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "天神·龙马" then
		chs[1] = 0x00000772--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "天神·吉祥果" then
		chs[1] = 0x00000756--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "天神·北冥龙君" then
		chs[1] = 0x00000765--站立
		chs[5] = "xinbaobao.wdf"

    elseif ch== "极·运海招潮" then
		chs[1] = 0x00000734--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "极·炽火灼心" then
		chs[1] = 0x00000724--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "极·金波玉液" then
		chs[1] = 0x00000719--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "极·凌风出尘" then
		chs[1] = 0x00000706--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "极·玉鳞青锋" then
		chs[1] = 0x00000737--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "杨戬大" then
		chs[1] = 0x00000090--站立
		chs[5] = "xnpc.wdf"
    elseif ch== "神·剑精灵" then
		chs[1] = 0x00000660--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "神·冥灵妃子" then
		chs[1] = 0x00000653--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "配饰心猿" then
		chs[1] = 0x00000057--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "配饰去疾大" then
		chs[1] = 0x00000640--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "配饰去疾" then
		chs[1] = 0x00000538--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "心猿" then
		chs[1] = 0x00000057--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "心猿绿" then
		chs[1] = 0x00000043--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "新猴精" then
		chs[1] = 0x00000157--站立
		chs[5] = "xinbaobao.wdf"
    elseif ch== "兔小厨" then
		chs[1] = 0x00000013--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "小狮子" then
		chs[1] = 0x00000023--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "心猿黄" then
		chs[1] = 0x00000057--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "素衣仙子" then
		chs[1] = 0x00000062--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "幻方" then
		chs[1] = 0x00000074--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "小年" then
		chs[1] = 0x10001005--站立
		chs[2] = 0x00001002--走路
		chs[3] = 0x00001003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "飞鱼" then
		chs[1] = 0x10002005--站立
		chs[2] = 0x00002002--走路
		chs[3] = 0x00002003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蟾蜍" or ch== "超级蟾蜍"  then
		chs[1] = 0x10003005--站立
		chs[2] = 0x00003002--走路
		chs[3] = 0x00003003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蜘蛛" then
		chs[1] = 0x10004005--站立
		chs[2] = 0x00004002--走路
		chs[3] = 0x00004003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "毒蛇" then
		chs[1] = 0x10005005--站立
		chs[2] = 0x00005002--走路
		chs[3] = 0x00005003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蝙蝠" then
		chs[1] = 0x10006005--站立
		chs[2] = 0x00006002--走路
		chs[3] = 0x00006003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "海龟" then
		chs[1] = 0x10007005--站立
		chs[2] = 0x00007002--走路
		chs[3] = 0x00007003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "银狐" then
		chs[1] = 0x10008005--站立
		chs[2] = 0x00008002--走路
		chs[3] = 0x00008003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "稻草人" then
		chs[1] = 0x10009005--站立
		chs[2] = 0x00009002--走路
		chs[3] = 0x00009003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "猴毛" then
		chs[1] = 0x10010005--站立
		chs[2] = 0x00010002--走路
		chs[3] = 0x00010003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "兔妖" then
		chs[1] = 0x10011005--站立
		chs[2] = 0x00011002--走路
		chs[3] = 0x00011003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "羊头怪" then
		chs[1] = 0x10012005--站立
		chs[2] = 0x00012002--走路
		chs[3] = 0x00012003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "猪怪" then
		chs[1] = 0x10013005--站立
		chs[2] = 0x00013002--走路
		chs[3] = 0x00013003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "夜叉" then
		chs[1] = 0x10014005--站立
		chs[2] = 0x00014002--走路
		chs[3] = 0x00014003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "家丁" then
		chs[1] = 0x10015005--站立
		chs[2] = 0x00015002--走路
		chs[3] = 0x00015003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小妖" then
		chs[1] = 0x10016005--站立
		chs[2] = 0x00016002--走路
		chs[3] = 0x00016003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "牛妖" then
		chs[1] = 0x10017005--站立
		chs[2] = 0x00017002--走路
		chs[3] = 0x00017003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "野狗" then
		chs[1] = 0x10018005--站立
		chs[2] = 0x00018002--走路
		chs[3] = 0x00018003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "武士" then
		chs[1] = 0x10019005--站立
		chs[2] = 0x00019002--走路
		chs[3] = 0x00019003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "流氓" then
		chs[1] = 0x10020005--站立
		chs[2] = 0x00020002--走路
		chs[3] = 0x00020003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鱼怪" then
		chs[1] = 0x10021005--站立
		chs[2] = 0x00021002--走路
		chs[3] = 0x00021003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "花妖" then-----------------分辨率
		chs[1] = 0x10022005--站立
		chs[2] = 0x00022002--走路
		chs[3] = 0x00022003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "士兵" then
		chs[1] = 0x10023005--站立
		chs[2] = 0x00023002--走路
		chs[3] = 0x00023003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "衙役" then
		chs[1] = 0x10024005--站立
		chs[2] = 0x00024002--走路
		chs[3] = 0x00024003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女贼" then
		chs[1] = 0x10025005--站立
		chs[2] = 0x00025002--走路
		chs[3] = 0x00025003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "狐狸精" then
		chs[1] = 0x10026005--站立
		chs[2] = 0x00026002--走路
		chs[3] = 0x00026003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "毒蜂" then
		chs[1] = 0x10027005--站立
		chs[2] = 0x00027002--走路
		chs[3] = 0x00027003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女妖" then
		chs[1] = 0x10028005--站立
		chs[2] = 0x00028002--走路
		chs[3] = 0x00028003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "山贼" then
		chs[1] = 0x10029005--站立
		chs[2] = 0x00029002--走路
		chs[3] = 0x00029003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小龙女" then
		chs[1] = 0x10030005--站立
		chs[2] = 0x00030002--走路
		chs[3] = 0x00030003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "骷髅怪" then
		chs[1] = 0x10031005--站立
		chs[2] = 0x00031002--走路
		chs[3] = 0x00031003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鸡精" then
		chs[1] = 0x10032005--站立
		chs[2] = 0x00032002--走路
		chs[3] = 0x00032003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "千年老妖" then
		chs[1] = 0x10033005--站立
		chs[2] = 0x00033002--走路
		chs[3] = 0x00033003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "战神女娲" then
		chs[1] = 0x10034005--站立
		chs[2] = 0x00034002--走路
		chs[3] = 0x00034003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鳄鱼" then
		chs[1] = 0x10035005--站立
		chs[2] = 0x00035002--走路
		chs[3] = 0x00035003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "狮子" then
		chs[1] = 0x10036005--站立
		chs[2] = 0x00036002--走路
		chs[3] = 0x00036003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "大象" then
		chs[1] = 0x10037005--站立
		chs[2] = 0x00037002--走路
		chs[3] = 0x00037003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "大鹏" then
		chs[1] = 0x10038005--站立
		chs[2] = 0x00038002--走路
		chs[3] = 0x00038003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "老虎" then
		chs[1] = 0x10039005--站立
		chs[2] = 0x00039002--走路
		chs[3] = 0x00039003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "强盗" then
		chs[1] = 0x10040005--站立
		chs[2] = 0x00040002--走路
		chs[3] = 0x00040003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "黑熊" then
		chs[1] = 0x10041005--站立
		chs[2] = 0x00041002--走路
		chs[3] = 0x00041003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "树妖" then
		chs[1] = 0x10042005--站立
		chs[2] = 0x00042002--走路
		chs[3] = 0x00042003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蛤蟆精" then
		chs[1] = 0x10043005--站立
		chs[2] = 0x00043002--走路
		chs[3] = 0x00043003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "虾兵" then
		chs[1] = 0x10044005--站立
		chs[2] = 0x00044002--走路
		chs[3] = 0x00044003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蟹将" then
		chs[1] = 0x10045005--站立
		chs[2] = 0x00045002--走路
		chs[3] = 0x00045003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "打手" then
		chs[1] = 0x10046005--站立
		chs[2] = 0x00046002--走路
		chs[3] = 0x00046003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "龟丞相" then
		chs[1] = 0x10047005--站立
		chs[2] = 0x00047002--走路
		chs[3] = 0x00047003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "黑熊精" then
		chs[1] = 0x10048005--站立
		chs[2] = 0x00048002--走路
		chs[3] = 0x00048003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "水妖" then
		chs[1] = 0x10049005--站立
		chs[2] = 0x00049002--走路
		chs[3] = 0x00049003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "复活女娲" then
		chs[1] = 0x10050005--站立
		chs[2] = 0x00050002--走路
		chs[3] = 0x00050003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "无头鬼" then
		chs[1] = 0x10051005--站立
		chs[2] = 0x00051002--走路
		chs[3] = 0x00051003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "无身鬼" then
		chs[1] = 0x10052005--站立
		chs[2] = 0x00052002--走路
		chs[3] = 0x00052003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "吸血鬼" then
		chs[1] = 0x10053005--站立
		chs[2] = 0x00053002--走路
		chs[3] = 0x00053003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "野鬼" then
		chs[1] = 0x10054005--站立
		chs[2] = 0x00054002--走路
		chs[3] = 0x00054003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冤魂" then
		chs[1] = 0x10055005--站立
		chs[2] = 0x00055002--走路
		chs[3] = 0x00055003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孤魂" then
		chs[1] = 0x10056005--站立
		chs[2] = 0x00056002--走路
		chs[3] = 0x00056003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "幽灵" then
		chs[1] = 0x10057005--站立
		chs[2] = 0x00057002--走路
		chs[3] = 0x00057003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "修罗" then
		chs[1] = 0x10058005--站立
		chs[2] = 0x00058002--走路
		chs[3] = 0x00058003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "符咒女娲" then
		chs[1] = 0x10059005--站立
		chs[2] = 0x00059002--走路
		chs[3] = 0x00059003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冰熊" then
		chs[1] = 0x10060005--站立
		chs[2] = 0x00060002--走路
		chs[3] = 0x00060003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "熊魂" then
		chs[1] = 0x00000786--站立
		chs[2] = 0x00000790--走路
		chs[3] = 0x00000789--跑路
		chs[5] = "xinbaobao.wdf"
	elseif ch== "白虎" then
		chs[1] = 0x10061005--站立
		chs[2] = 0x00061002--走路
		chs[3] = 0x00061003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "两角怪" then
		chs[1] = 0x10062005--站立
		chs[2] = 0x00062002--走路
		chs[3] = 0x00062003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "三尾怪" then
		chs[1] = 0x10063005--站立
		chs[2] = 0x00063002--走路
		chs[3] = 0x00063003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蜘蛛精" then
		chs[1] = 0x10064005--站立
		chs[2] = 0x00064002--走路
		chs[3] = 0x00064003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冲冲虫" then
		chs[1] = 0x10065005--站立
		chs[2] = 0x00065002--走路
		chs[3] = 0x00065003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鸟嘴兽" then
		chs[1] = 0x10066005--站立
		chs[2] = 0x00066002--走路
		chs[3] = 0x00066003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "精怪" then
		chs[1] = 0x10067005--站立
		chs[2] = 0x00067002--走路
		chs[3] = 0x00067003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "山妖" then
		chs[1] = 0x10068005--站立
		chs[2] = 0x00068002--走路
		chs[3] = 0x00068003--跑路
		chs[5] = "zhsmx.wdf"

	elseif ch== "蝴蝶仙子" then
		chs[1] = 0x10069005--站立
		chs[2] = 0x00069002--走路
		chs[3] = 0x00069003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "古代瑞兽" then
		chs[1] = 0x10070005--站立
		chs[2] = 0x00070002--走路
		chs[3] = 0x00070003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鼠怪" then
		chs[1] = 0x10071005--站立
		chs[2] = 0x00071002--走路
		chs[3] = 0x00071003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "雷鸟人" then
		chs[1] = 0x10072005--站立
		chs[2] = 0x00072002--走路
		chs[3] = 0x00072003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "寒钢怪" then
		chs[1] = 0x10073005--站立
		chs[2] = 0x00073002--走路
		chs[3] = 0x00073003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "独眼巨人" then
		chs[1] = 0x10074005--站立
		chs[2] = 0x00074002--走路
		chs[3] = 0x00074003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "死灵" then
		chs[1] = 0x10075005--站立
		chs[2] = 0x00075002--走路
		chs[3] = 0x00075003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "野蛮王" then
		chs[1] = 0x10076005--站立
		chs[2] = 0x00076002--走路
		chs[3] = 0x00076003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "火神女娲" then
		chs[1] = 0x10077005--站立
		chs[2] = 0x00077002--走路
		chs[3] = 0x00077003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "地狱战神" then
		chs[1] = 0x10078005--站立
		chs[2] = 0x00078002--走路
		chs[3] = 0x00078003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蛟龙" then
		chs[1] = 0x10079005--站立
		chs[2] = 0x00079002--走路
		chs[3] = 0x00079003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "凤凰" then
		chs[1] = 0x10080005--站立
		chs[2] = 0x00080002--走路
		chs[3] = 0x00080003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "神兵" then
		chs[1] = 0x10081005--站立
		chs[2] = 0x00081002--走路
		chs[3] = 0x00081003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "猴精" then
		chs[1] = 0x10082005--站立
		chs[2] = 0x00082002--走路
		chs[3] = 0x00082003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "舍生女娲" then
		chs[1] = 0x10083005--站立
		chs[2] = 0x00083002--走路
		chs[3] = 0x00083003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "神灵" then
		chs[1] = 0x10084005--站立
		chs[2] = 0x00084002--走路
		chs[3] = 0x00084003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "桃树精" then
		chs[1] = 0x10085005--站立
		chs[2] = 0x00085002--走路
		chs[3] = 0x00085003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "桃花仙" then
		chs[1] = 0x10086005--站立
		chs[2] = 0x00086002--走路
		chs[3] = 0x00086003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "金刚仙" then
		chs[1] = 0x10087005--站立
		chs[2] = 0x00087002--走路
		chs[3] = 0x00087003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "食土兽" then
		chs[1] = 0x10088005--站立
		chs[2] = 0x00088002--走路
		chs[3] = 0x00088003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "黄金兽" then
		chs[1] = 0x10089005--站立
		chs[2] = 0x00089002--走路
		chs[3] = 0x00089003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "水灵仙" then
		chs[1] = 0x10090005--站立
		chs[2] = 0x00090002--走路
		chs[3] = 0x00090003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "泥石怪" then
		chs[1] = 0x10091005--站立
		chs[2] = 0x00091002--走路
		chs[3] = 0x00091003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "喷火牛" then
		chs[1] = 0x10092005--站立
		chs[2] = 0x00092002--走路
		chs[3] = 0x00092003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "麒麟兽" then
		chs[1] = 0x10093005--站立
		chs[2] = 0x00093002--走路
		chs[3] = 0x00093003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冰雪魔" then
		chs[1] = 0x10094005--站立
		chs[2] = 0x00094002--走路
		chs[3] = 0x00094003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "赤焰妖" then
		chs[1] = 0x10095005--站立
		chs[2] = 0x00095002--走路
		chs[3] = 0x00095003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "狮蝎" then
		chs[1] = 0x10096005--站立
		chs[2] = 0x00096002--走路
		chs[3] = 0x00096003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "罗刹鬼姬" then
		chs[1] = 0x10097005--站立
		chs[2] = 0x00097002--走路
		chs[3] = 0x00097003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "雷兽" then
		chs[1] = 0x10098005--站立
		chs[2] = 0x00098002--走路
		chs[3] = 0x00098003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "剑精灵" then
		chs[1] = 0x10099005--站立
		chs[2] = 0x00099002--走路
		chs[3] = 0x00099003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "哥俩好" then
		chs[1] = 0x10100005--站立
		chs[2] = 0x00100002--走路
		chs[3] = 0x00100003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冥灵妃子" then
		chs[1] = 0x10101005--站立
		chs[2] = 0x00101002--走路
		chs[3] = 0x00101003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "迦楼罗王" then
		chs[1] = 0x10102005--站立
		chs[2] = 0x00102002--走路
		chs[3] = 0x00102003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "精卫" then
		chs[1] = 0x10103005--站立
		chs[2] = 0x00103002--走路
		chs[3] = 0x00103003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "北冥龙君" then
		chs[1] = 0x10104005--站立
		chs[2] = 0x00104002--走路
		chs[3] = 0x00104003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "神·北冥龙君" then
		chs[1] = 0x10104005--站立
		chs[2] = 0x00104002--走路
		chs[3] = 0x00104003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "拨浪鼓" then
		chs[1] = 0x10105005--站立
		chs[2] = 0x00105002--走路
		chs[3] = 0x00105003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "苍凛" then
		chs[1] = 0x10106005--站立
		chs[2] = 0x00106002--走路
		chs[3] = 0x00106003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "当康" then
		chs[1] = 0x10107005--站立
		chs[2] = 0x00107002--走路
		chs[3] = 0x00107003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "飞轩" then
		chs[1] = 0x10108005--站立
		chs[2] = 0x00108002--走路
		chs[3] = 0x00108003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "灵听" then
		chs[1] = 0x10109005--站立
		chs[2] = 0x00109002--走路
		chs[3] = 0x00109003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "葫芦娃娃" then
		chs[1] = 0x10110005--站立
		chs[2] = 0x00110002--走路
		chs[3] = 0x00110003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "狐小妖" then
		chs[1] = 0x10111005--站立
		chs[2] = 0x00111002--走路
		chs[3] = 0x00111003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小狐妖" then
		chs[1] = 0x10111005--站立
		chs[2] = 0x00111002--走路
		chs[3] = 0x00111003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "巨型怪" then
		chs[1] = 0x10224005--站立
		chs[2] = 0x00224002--走路
		chs[3] = 0x00224003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "画皮娘子" then
		chs[1] = 0x10112005--站立
		chs[2] = 0x00224002--走路
		chs[3] = 0x00224003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "吉祥果" then
		chs[1] = 0x10113005--站立
		chs[2] = 0x00113002--走路
		chs[3] = 0x00113003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "神·吉祥果" then
		chs[1] = 0x10113005--站立
		chs[2] = 0x00113002--走路
		chs[3] = 0x00113003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "金不换" then
		chs[1] = 0x10114005--站立
		chs[2] = 0x00114002--走路
		chs[3] = 0x00114003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "九戒" then
		chs[1] = 0x10115005--站立
		chs[2] = 0x00115002--走路
		chs[3] = 0x00115003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孔雀明王" then
		chs[1] = 0x10116005--站立
		chs[2] = 0x00116002--走路
		chs[3] = 0x00116003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "龙马" then
		chs[1] = 0x10117005--站立
		chs[2] = 0x00117002--走路
		chs[3] = 0x00117003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "神·龙马" then
		chs[1] = 0x10117005--站立
		chs[2] = 0x00117002--走路
		chs[3] = 0x00117003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "龙兔" then
		chs[1] = 0x10118005--站立
		chs[2] = 0x00118002--走路
		chs[3] = 0x00118003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孟极" then
		chs[1] = 0x10119005--站立
		chs[2] = 0x00119002--走路
		chs[3] = 0x00119003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "妙音鸾女" then
		chs[1] = 0x10120005--站立
		chs[2] = 0x00120002--走路
		chs[3] = 0x00120003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "念" then
		chs[1] = 0x10121005--站立
		chs[2] = 0x00121002--走路
		chs[3] = 0x00121003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "俏魁娘" then
		chs[1] = 0x10122005--站立
		chs[2] = 0x00122002--走路
		chs[3] = 0x00122003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "去疾" then
		chs[1] = 0x10123005--站立
		chs[2] = 0x00123002--走路
		chs[3] = 0x00123003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "如意娃娃" then
		chs[1] = 0x10124005--站立
		chs[2] = 0x00124002--走路
		chs[3] = 0x00124003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "狮虎兽" then
		chs[1] = 0x10125005--站立
		chs[2] = 0x00125002--走路
		chs[3] = 0x00125003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "水月镜花" then
		chs[1] = 0x10126005--站立
		chs[2] = 0x00126002--走路
		chs[3] = 0x00126003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "松鼠" then
		chs[1] = 0x10127005--站立
		chs[2] = 0x00127002--走路
		chs[3] = 0x00127003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "天龙女" then
		chs[1] = 0x10128005--站立
		chs[2] = 0x00128002--走路
		chs[3] = 0x00128003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小牛魔王" then
		chs[1] = 0x10130005--站立
		chs[2] = 0x00130002--走路
		chs[3] = 0x00130003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "至尊宝" then
		chs[1] = 0x10131005--站立
		chs[2] = 0x00131002--走路
		chs[3] = 0x00131003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "白泽" then
		chs[1] = 0x10132005--站立
		chs[2] = 0x00132002--走路
		chs[3] = 0x00132003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "春三十娘" then
		chs[1] = 0x10133005--站立
		chs[2] = 0x00133002--走路
		chs[3] = 0x00133003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "垂云叟" then
		chs[1] = 0x10134005--站立
		chs[2] = 0x00134002--走路
		chs[3] = 0x00134003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "范式之魂" then
		chs[1] = 0x10135005--站立
		chs[2] = 0x00135002--走路
		chs[3] = 0x00135003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "画中仙" then
		chs[1] = 0x10136005--站立
		chs[2] = 0x00136002--走路
		chs[3] = 0x00136003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "浪淘沙" then
		chs[1] = 0x10137005--站立
		chs[2] = 0x00137002--走路
		chs[3] = 0x00137003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "年" or ch== "烛九阴" or ch== "年兽" then
		chs[1] = 0x10138005--站立
		chs[2] = 0x00138002--走路
		chs[3] = 0x00138003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "牛魔王" then
		chs[1] = 0x10139005--站立
		chs[2] = 0x00139002--走路
		chs[3] = 0x00139003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "五叶" then
		chs[1] = 0x10140005--站立
		chs[2] = 0x00140002--走路
		chs[3] = 0x00140003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "紫霞仙子" then
		chs[1] = 0x10141005--站立
		chs[2] = 0x00141002--走路
		chs[3] = 0x00141003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "青霞仙子" then
		chs[1] = 0x10142005--站立
		chs[2] = 0x00142002--走路
		chs[3] = 0x00142003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "泾河龙王" then
		chs[1] = 0x10143005--站立
		chs[2] = 0x00143002--走路
		chs[3] = 0x00143003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "颜如玉" then
		chs[1] = 0x10144005--站立
		chs[2] = 0x00144002--走路
		chs[3] = 0x00144003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "白骨精" then
		chs[1] = 0x10145005--站立
		chs[2] = 0x00145002--走路
		chs[3] = 0x00145003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "赭炎" then
		chs[1] = 0x10146005--站立
		chs[2] = 0x00146001--走路
		chs[3] = 0x00146001--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "武圣之魂" then
		chs[1] = 0x10147005--站立
		chs[2] = 0x00147002--走路
		chs[3] = 0x00147003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "棕小仙" then
		chs[1] = 0x10148005--站立
		chs[2] = 0x00148002--走路
		chs[3] = 0x00148003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "精细大鬼" then
		chs[1] = 0x10149005--站立
		chs[2] = 0x00149002--走路
		chs[3] = 0x00149003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "伶俐小虫" then
		chs[1] = 0x10150005--站立
		chs[2] = 0x00150002--走路
		chs[3] = 0x00150003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冥雷" then
		chs[1] = 0x10151005--站立
		chs[2] = 0x00151002--走路
		chs[3] = 0x00151003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "机甲人" then
		chs[1] = 0x10152005--站立
		chs[2] = 0x00152002--走路
		chs[3] = 0x00152003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蜃影" then
		chs[1] = 0x10153005--站立
		chs[2] = 0x00153001--走路
		chs[3] = 0x00153001--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "西域响马" then
		chs[1] = 0x10154005--站立
		chs[2] = 0x00154002--走路
		chs[3] = 0x00154003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "妖火狼" then
		chs[1] = 0x10155005--站立
		chs[2] = 0x00155002--走路
		chs[3] = 0x00155003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "碧水精魄" then
		chs[1] = 0x10156005--站立
		chs[2] = 0x00156002--走路
		chs[3] = 0x00156003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金垂云叟" then
		chs[1] = 0x10157005--站立
		chs[2] = 0x00157002--走路
		chs[3] = 0x00157003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金范式之魂" then
		chs[1] = 0x10158005--站立
		chs[2] = 0x00158002--走路
		chs[3] = 0x00158003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金浪淘沙" then
		chs[1] = 0x10159005--站立
		chs[2] = 0x00159002--走路
		chs[3] = 0x00159003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金五叶" then
		chs[1] = 0x10160005--站立
		chs[2] = 0x00160002--走路
		chs[3] = 0x00160003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金颜如玉" then
		chs[1] = 0x10161005--站立
		chs[2] = 0x00161002--走路
		chs[3] = 0x00161003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金年" then
		chs[1] = 0x10162005--站立
		chs[2] = 0x00162002--走路
		chs[3] = 0x00162003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金画中仙" then
		chs[1] = 0x10163005--站立
		chs[2] = 0x00163002--走路
		chs[3] = 0x00163003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "龙太子" then
		chs[1] = 0x10164005--站立
		chs[2] = 0x00164002--走路
		chs[3] = 0x00164003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级飞鱼" then
		chs[1] = 0x10002005--站立
		chs[2] = 0x00002002--走路
		chs[3] = 0x00002003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级蛤蟆" then
		chs[1] = 0x10003005--站立
		chs[2] = 0x00003002--走路
		chs[3] = 0x00003003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级蜘蛛" then
		chs[1] = 0x10004005--站立
		chs[2] = 0x00004002--走路
		chs[3] = 0x00004003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级毒蛇" then
		chs[1] = 0x10005005--站立
		chs[2] = 0x00005002--走路
		chs[3] = 0x00005003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级蝙蝠" then
		chs[1] = 0x10006005--站立
		chs[2] = 0x00006002--走路
		chs[3] = 0x00006003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级乌龟" then
		chs[1] = 0x10007005--站立
		chs[2] = 0x00007002--走路
		chs[3] = 0x00007003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "蚌精" then
		chs[1] = 0x10165005--站立
		chs[2] = 0x00165002--走路
		chs[3] = 0x00165003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "镖师" then
		chs[1] = 0x10166005--站立
		chs[2] = 0x00166002--走路
		chs[3] = 0x00166003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "广寒宫侍女" then
		chs[1] = 0x10167005--站立
		chs[2] = 0x00167002--走路
		chs[3] = 0x00167003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "红财神" then
		chs[1] = 0x10168005--站立
		chs[2] = 0x00168002--走路
		chs[3] = 0x00168003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "黄财神" then
		chs[1] = 0x10169005--站立
		chs[2] = 0x00169002--走路
		chs[3] = 0x00169003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "九头魔" or ch== "奢比尸" then--
		chs[1] = 0x10170005--站立
		chs[2] = 0x00170002--走路
		chs[3] = 0x00170003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "巨灵神" then
		chs[1] = 0x10171005--站立
		chs[2] = 0x00171002--走路
		chs[3] = 0x00171003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "李白" then
		chs[1] = 0x00172001--站立
		chs[2] = 0x00172002--走路
		chs[3] = 0x00172003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "男孩" then
		chs[1] = 0x00173001--站立
		chs[2] = 0x00173002--走路
		chs[3] = 0x00173003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女孩" then
		chs[1] = 0x00174001--站立
		chs[2] = 0x00174002--走路
		chs[3] = 0x00174003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小男孩" then
		chs[1] = 0x00175001--站立
		chs[2] = 0x00175002--走路
		chs[3] = 0x00175003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小女孩" then
		chs[1] = 0x00176001--站立
		chs[2] = 0x00176002--走路
		chs[3] = 0x00176003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新鱼怪" then
		chs[1] = 0x00177001--站立
		chs[2] = 0x00177002--走路
		chs[3] = 0x00177003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "双子熊猫" then
		chs[1] = 0x00178001--站立
		chs[2] = 0x00178002--走路
		chs[3] = 0x00178003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "天官" then
		chs[1] = 0x00179001--站立
		chs[2] = 0x00179002--走路
		chs[3] = 0x00179003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "王方平" then
		chs[1] = 0x00180001--站立
		chs[2] = 0x00180002--走路
		chs[3] = 0x00180003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "巫志祁" then
		chs[1] = 0x00181001--站立
		chs[2] = 0x00181002--走路
		chs[3] = 0x00181003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小黄金兽" then
		chs[1] = 0x10182005--站立
		chs[2] = 0x00182002--走路
		chs[3] = 0x00182003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小熊" then
		chs[1] = 0x10183005--站立
		chs[2] = 0x00183002--走路
		chs[3] = 0x00183003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "元宝小孩" then
		chs[1] = 0x00185001--站立
		chs[2] = 0x00185002--走路
		chs[3] = 0x00185003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "至尊小宝" then
		chs[1] = 0x10186005--站立
		chs[2] = 0x00186002--走路
		chs[3] = 0x00186003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧鹿" then
		chs[1] = 0x10187005--站立
		chs[2] = 0x00187002--走路
		chs[3] = 0x00187003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧双角鹿" then
		chs[1] = 0x00188005--站立
		chs[2] = 0x00188002--走路
		chs[3] = 0x00188003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧梅花鹿" then
		chs[1] = 0x00189005--站立
		chs[2] = 0x00189002--走路
		chs[3] = 0x00189003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧鹤" then
		chs[1] = 0x00190005--站立
		chs[2] = 0x00190002--走路
		chs[3] = 0x00190003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧孔雀" then
		chs[1] = 0x00191005--站立
		chs[2] = 0x00191002--走路
		chs[3] = 0x00191003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "狮驼王" then
		chs[1] = 0x00192001--站立
		chs[2] = 0x00192002--走路
		chs[3] = 0x00192003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "白象精" then
		chs[1] = 0x00193001--站立
		chs[2] = 0x00193002--走路
		chs[3] = 0x00193003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "大鹏精" then
		chs[1] = 0x00194001--站立
		chs[2] = 0x00194002--走路
		chs[3] = 0x00194003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "罗汉" then
		chs[1] = 0x00195001--站立
		chs[2] = 0x00195002--走路
		chs[3] = 0x00195003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鬼王" then
		chs[1] = 0x00196001--站立
		chs[2] = 0x00196002--走路
		chs[3] = 0x00196003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "金鲤鱼" then
		chs[1] = 0x00197001--站立
		chs[2] = 0x00197002--走路
		chs[3] = 0x00197003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "人参娃娃" then
		chs[1] = 0x00198001--站立
		chs[2] = 0x00198002--走路
		chs[3] = 0x00198003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "信使" then
		chs[1] = 0x00199001--站立
		chs[2] = 0x00199002--走路
		chs[3] = 0x00199003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "猪八戒" then
		chs[1] = 0x00200001--站立
		chs[2] = 0x00200002--走路
		chs[3] = 0x00200003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "三界妖王" then
		chs[1] = 0x00201001--站立
		chs[2] = 0x00201002--走路
		chs[3] = 0x00201003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "山神" then
		chs[1] = 0x00202001--站立
		chs[2] = 0x00202002--走路
		chs[3] = 0x00202003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "程咬金" then
		chs[1] = 0x00203001--站立
		chs[2] = 0x00203002--走路
		chs[3] = 0x00203003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "双锤怪" then
		chs[1] = 0x00204001--站立
		chs[2] = 0x00204002--走路
		chs[3] = 0x00204003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "天蓬元帅" then
		chs[1] = 0x00205001--站立
		chs[2] = 0x00205002--走路
		chs[3] = 0x00205003--跑路
        chs[5] = "zhsmx.wdf"
	elseif ch== "沙和尚" then
		chs[1] = 0x00206001--站立
		chs[2] = 0x00206002--走路
		chs[3] = 0x00206003--跑路
		chs[5] = "zhsmx.wdf"


	elseif ch== "火柴人" then
		chs[1] = 0x00207001--站立
		chs[2] = 0x00207002--走路
		chs[3] = 0x00207003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "聂小倩" then
		chs[1] = 0x00208001--站立
		chs[2] = 0x00208002--走路
		chs[3] = 0x00208003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "倭寇" then
		chs[1] = 0x00209001--站立
		chs[2] = 0x00209002--走路
		chs[3] = 0x00209003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "灶神" then
		chs[1] = 0x00210001--站立
		chs[2] = 0x00210002--走路
		chs[3] = 0x00210003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "大话精灵" then
		chs[1] = 0x00211001--站立
		chs[2] = 0x00211002--走路
		chs[3] = 0x00211003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "冥顽" then
		chs[1] = 0x00212001--站立
		chs[2] = 0x00212002--走路
		chs[3] = 0x00212003--跑路
	elseif ch== "畜牧黑熊" then
		chs[1] = 0x00213001--站立
		chs[2] = 0x00213002--走路
		chs[3] = 0x00213003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧羊驼" then
		chs[1] = 0x00214001--站立
		chs[2] = 0x00214002--走路
		chs[3] = 0x00214003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧牛" then
		chs[1] = 0x00215001--站立
		chs[2] = 0x00215002--走路
		chs[3] = 0x00215003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "畜牧兔" then
		chs[1] = 0x00216001--站立
		chs[2] = 0x00216002--走路
		chs[3] = 0x00216003--跑路
		chs[5] = "zhsmx.wdf"

	elseif ch== "多闻天王" then
		chs[1] = 0x00217001--站立
		chs[2] = 0x00217002--走路
		chs[3] = 0x00217003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "李靖" then
		chs[1] = 0x00218001--站立
		chs[2] = 0x00218002--走路
		chs[3] = 0x00218003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "美猴王" then
		chs[1] = 0x00219001--站立
		chs[2] = 0x00219002--走路
		chs[3] = 0x00219003--跑路
        chs[5] = "zhsmx.wdf"
	elseif ch== "哪吒" then
		chs[1] = 0x00220001--站立
		chs[2] = 0x00220002--走路
		chs[3] = 0x00220003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "乐师" then
		chs[1] = 0x00221001--站立
		chs[2] = 0x00221002--走路
		chs[3] = 0x00221003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "摄魂修罗" then
		chs[1] = 0x00222001--站立
		chs[2] = 0x00222002--走路
		chs[3] = 0x00222003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "铁骨" then
		chs[1] = 0x00223001--站立
		chs[2] = 0x00223002--走路
		chs[3] = 0x00223003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "开山怪" then
		chs[1] = 0x00224001--站立
		chs[2] = 0x00224002--走路
		chs[3] = 0x00224003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "金甲天兵" then
		chs[1] = 0x00225001--站立
		chs[2] = 0x00225002--走路
		chs[3] = 0x00225003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "西域商旅" then
		chs[1] = 0x00226001--站立
		chs[2] = 0x00226002--走路
		chs[3] = 0x00226003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "老龙王" or ch== "龙战将老" then
		chs[1] = 0x00227001--站立
		chs[2] = 0x00227002--走路
		chs[3] = 0x00227003--跑路
		chs[5] = "zhsmx.wdf"

	elseif ch== "白骨精" then
		chs[1] = 0x00228001--站立
		chs[2] = 0x00228002--走路
		chs[3] = 0x00228003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "白衣和尚" then
		chs[1] = 0x00229001--站立
		chs[2] = 0x00229002--走路
		chs[3] = 0x00229003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "嫦娥" then
		chs[1] = 0x00230001--站立
		chs[2] = 0x00230002--走路
		chs[3] = 0x00230003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "超级管家" then
		chs[1] = 0x00231001--站立
		chs[2] = 0x00231002--走路
		chs[3] = 0x00231003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "大野蛮王" then
		chs[1] = 0x00232001--站立
		chs[2] = 0x00232002--走路
		chs[3] = 0x00232003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "道士" then
		chs[1] = 0x00233001--站立
		chs[2] = 0x00233002--走路
		chs[3] = 0x00233003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "短戟猴" then
		chs[1] = 0x00234001--站立
		chs[2] = 0x00234002--走路
		chs[3] = 0x00234003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "飞轩" then
		chs[1] = 0x00235001--站立
		chs[2] = 0x00235002--走路
		chs[3] = 0x00235003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "飞轩黄" then
		chs[1] = 0x00236001--站立
		chs[2] = 0x00236002--走路
		chs[3] = 0x00236003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "黑道士" then
		chs[1] = 0x00237001--站立
		chs[2] = 0x00237002--走路
		chs[3] = 0x00237003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "猴小兵" then
		chs[1] = 0x00238001--站立
		chs[2] = 0x00238002--走路
		chs[3] = 0x00238003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "猴子" then
		chs[1] = 0x00239001--站立
		chs[2] = 0x00239002--走路
		chs[3] = 0x00239003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "惠岸使者" then
		chs[1] = 0x00240001--站立
		chs[2] = 0x00240002--走路
		chs[3] = 0x00240003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "机甲人" then
		chs[1] = 0x00241001--站立
		chs[2] = 0x00241002--走路
		chs[3] = 0x00241003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "箭猴" then
		chs[1] = 0x00242001--站立
		chs[2] = 0x00242002--走路
		chs[3] = 0x00242003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "金角大王" then
		chs[1] = 0x00243001--站立
		chs[2] = 0x00243002--走路
		chs[3] = 0x00243003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "李冰冰" then
		chs[1] = 0x00244001--站立
		chs[2] = 0x00244002--走路
		chs[3] = 0x00244003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "莲生" then
		chs[1] = 0x00245001--站立
		chs[2] = 0x00245002--走路
		chs[3] = 0x00245003--跑路
		chs[5] = "zhsmx.wdf"

	elseif ch== "莲生黄" then
		chs[1] = 0x00246001--站立
		chs[2] = 0x00246002--走路
		chs[3] = 0x00246003--跑路
		chs[5] = "zhsmx.wdf"

	elseif ch== "土豪金莲生" then
		chs[1] = 0x00246001--站立
		chs[2] = 0x00246002--走路
		chs[3] = 0x00246003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "灵听" then
		chs[1] = 0x00247001--站立
		chs[2] = 0x00247002--走路
		chs[3] = 0x00247003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "灵听黄" then
		chs[1] = 0x00248001--站立
		chs[2] = 0x00248002--走路
		chs[3] = 0x00248003--跑路
		chs[5] = "zhsmx.wdf"

	elseif ch== "男管理员" then
		chs[1] = 0x00250001--站立
		chs[2] = 0x00250002--走路
		chs[3] = 0x10250002--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鸟人" then
		chs[1] = 0x00251001--站立
		chs[2] = 0x00251002--走路
		chs[3] = 0x00251003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "魔王窟牛魔王" then
		chs[1] = 0x00252001--站立
		chs[2] = 0x00252002--走路
		chs[3] = 0x00252003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女兵" then
		chs[1] = 0x00253001--站立
		chs[2] = 0x00253002--走路
		chs[3] = 0x00253003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女管理员" then
		chs[1] = 0x00254001--站立
		chs[2] = 0x00254002--走路
		chs[3] = 0x00254003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女鱼怪" then
		chs[1] = 0x00255001--站立
		chs[2] = 0x00255002--走路
		chs[3] = 0x00255003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "樵夫" then
		chs[1] = 0x00256001--站立
		chs[2] = 0x00256002--走路
		chs[3] = 0x00256003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "去疾大" then
		chs[1] = 0x00257001--站立
		chs[2] = 0x00257002--走路
		chs[3] = 0x00257003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "水怪" then
		chs[1] = 0x00258001--站立
		chs[2] = 0x00258002--走路
		chs[3] = 0x00258003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "太白金星新" then
		chs[1] = 0x00259001--站立
		chs[2] = 0x00259002--走路
		chs[3] = 0x00259003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "夕阳武士" then
		chs[1] = 0x00260001--站立
		chs[2] = 0x00260002--走路
		chs[3] = 0x00260003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "惜红衣" then
		chs[1] = 0x00261001--站立
		chs[2] = 0x00261002--走路
		chs[3] = 0x00261003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小道士" then
		chs[1] = 0x00262001--站立
		chs[2] = 0x00262002--走路
		chs[3] = 0x00262003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "小和尚" then
		chs[1] = 0x00263001--站立
		chs[2] = 0x00263002--走路
		chs[3] = 0x00263003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新白无常" then
		chs[1] = 0x00264001--站立
		chs[2] = 0x00264002--走路
		chs[3] = 0x00264003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新黑无常" then
		chs[1] = 0x00265001--站立
		chs[2] = 0x00265002--走路
		chs[3] = 0x00265003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新黑熊精" then
		chs[1] = 0x00266001--站立
		chs[2] = 0x00266002--走路
		chs[3] = 0x00266003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新马面" then
		chs[1] = 0x00267001--站立
		chs[2] = 0x00267002--走路
		chs[3] = 0x00267003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新牛魔王" then
		chs[1] = 0x00268001--站立
		chs[2] = 0x00268002--走路
		chs[3] = 0x00268003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新牛头" then
		chs[1] = 0x00269001--站立
		chs[2] = 0x00269002--走路
		chs[3] = 0x00269003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新狮子" then
		chs[1] = 0x00270001--站立
		chs[2] = 0x00270002--走路
		chs[3] = 0x00270003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "新蜘蛛精" or ch== "妖蝎"then
		chs[1] = 0x00271001--站立
		chs[2] = 0x00271002--走路
		chs[3] = 0x00271003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗" then
		chs[1] = 0x00272001--站立
		chs[2] = 0x00272002--走路
		chs[3] = 0x00272003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗红" then
		chs[1] = 0x00273001--站立
		chs[2] = 0x00273002--走路
		chs[3] = 0x00273003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗黄" then
		chs[1] = 0x00274001--站立
		chs[2] = 0x00274002--走路
		chs[3] = 0x00274003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗玫红" then
		chs[1] = 0x00275001--站立
		chs[2] = 0x00275002--走路
		chs[3] = 0x00275003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗墨绿" then
		chs[1] = 0x00276001--站立
		chs[2] = 0x00276002--走路
		chs[3] = 0x00276003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗浅绿" then
		chs[1] = 0x00277001--站立
		chs[2] = 0x00277002--走路
		chs[3] = 0x00277003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗深蓝" then
		chs[1] = 0x00278001--站立
		chs[2] = 0x00278002--走路
		chs[3] = 0x00278003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗深绿" then
		chs[1] = 0x00279001--站立
		chs[2] = 0x00279002--走路
		chs[3] = 0x00279003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗紫" then
		chs[1] = 0x00280001--站立
		chs[2] = 0x00280002--走路
		chs[3] = 0x00280003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗紫红" then
		chs[1] = 0x00281001--站立
		chs[2] = 0x00281002--走路
		chs[3] = 0x00281003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "阎罗紫蓝" then
		chs[1] = 0x00282001--站立
		chs[2] = 0x00282002--走路
		chs[3] = 0x00282003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "银角大王" then
		chs[1] = 0x00283001--站立
		chs[2] = 0x00283002--走路
		chs[3] = 0x00283003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "鱼精" then
		chs[1] = 0x00284001--站立
		chs[2] = 0x00284002--走路
		chs[3] = 0x00284003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "镇元大仙" then
		chs[1] = 0x00285001--站立
		chs[2] = 0x00285002--走路
		chs[3] = 0x00285003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "至尊包" then
		chs[1] = 0x00286001--站立
		chs[2] = 0x00286002--走路
		chs[3] = 0x00286003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "祝融" then
		chs[1] = 0x00287001--站立
		chs[2] = 0x00287002--走路
		chs[3] = 0x00287003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "程咬金" then
		chs[1] = 0x00288001--站立
		chs[2] = 0x00288002--走路
		chs[3] = 0x00288003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "颜归田" then
		chs[1] = 0x00289001--站立
		chs[2] = 0x00289002--走路
		chs[3] = 0x00289003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "女童" then
		chs[1] = 0x00290001--站立
		chs[2] = 0x00290002--走路
		chs[3] = 0x00290003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "男童" then
		chs[1] = 0x00291001--站立
		chs[2] = 0x00291002--走路
		chs[3] = 0x00291003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "生肖鼠" then
		chs[1] = 0x00000039--站立
		chs[2] = 0x00000040--走路
		chs[3] = 0x00000040--跑路
		chs[5] = "mj.wdf"
	elseif ch== "生肖牛" then
		chs[1] = 0x00000041--站立
		chs[2] = 0x00000042--走路
		chs[3] = 0x00000042--跑路
		chs[5] = "mj.wdf"
	elseif ch== "生肖虎" then
		chs[1] = 0x00000043--站立
		chs[2] = 0x00000044--走路
		chs[3] = 0x00000044--跑路
		chs[5] = "mj.wdf"
	elseif ch== "生肖兔" then
		chs[1] = 0x00000045--站立
		chs[2] = 0x00000046--走路
		chs[3] = 0x00000046--跑路
		chs[5] = "mj.wdf"
	elseif ch== "生肖龙" then
		chs[1] = 0x00000047--站立
		chs[2] = 0x00000048--走路
		chs[3] = 0x00000048--跑路
		chs[5] = "mj.wdf"
	elseif ch== "魔王窟雕像" then
		chs[1] = 0x00000088--站立
		chs[2] = 0x00000088--走路
		chs[3] = 0x00000088--跑路
		chs[5] = "mj.wdf"
	elseif ch== "法阵" then
		chs[1] = 0x00000087--站立
		chs[2] = 0x00000087--走路
		chs[3] = 0x00000087--跑路
		chs[5] = "mj.wdf"
	elseif ch== "白眉神" then
		chs[1] = 0x00299001--站立
		chs[2] = 0x00299002--走路
		chs[3] = 0x00299003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "婢女" then
		chs[1] = 0x00300001--站立
		chs[2] = 0x00300002--走路
		chs[3] = 0x00300003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孤竹丹青生" then
		chs[1] = 0x00301001--站立
		chs[2] = 0x00301002--走路
		chs[3] = 0x00301003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "芙蓉" then
		chs[1] = 0x00302001--站立
		chs[2] = 0x00302002--走路
		chs[3] = 0x00302003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "贵妇" then
		chs[1] = 0x00303001--站立
		chs[2] = 0x00303002--走路
		chs[3] = 0x00303003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "花窈娘" then
		chs[1] = 0x00304001--站立
		chs[2] = 0x00304002--走路
		chs[3] = 0x00304003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "画师" then
		chs[1] = 0x00305001--站立
		chs[2] = 0x00305002--走路
		chs[3] = 0x00305003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "混乱之妖" then
		chs[1] = 0x00306001--站立
		chs[2] = 0x00306002--走路
		chs[3] = 0x00306003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "佳人" then
		chs[1] = 0x00307001--站立
		chs[2] = 0x00307002--走路
		chs[3] = 0x00307003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "灵猴" then
		chs[1] = 0x00308001--站立
		chs[2] = 0x00308002--走路
		chs[3] = 0x00308003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孤竹城乞丐" then
		chs[1] = 0x00309001--站立
		chs[2] = 0x00309002--走路
		chs[3] = 0x00309003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "穷奇" then
		chs[1] = 0x00310001--站立
		chs[2] = 0x00310002--走路
		chs[3] = 0x00310003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "神婆" then
		chs[1] = 0x00311001--站立
		chs[2] = 0x00311002--走路
		chs[3] = 0x00311003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "送子观音" then
		chs[1] = 0x00312001--站立
		chs[2] = 0x00312002--走路
		chs[3] = 0x00312003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孙月娘" then
		chs[1] = 0x00313001--站立
		chs[2] = 0x00313002--走路
		chs[3] = 0x00313003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "国王" then
		chs[1] = 0x00314001--站立
		chs[2] = 0x00314002--走路
		chs[3] = 0x00314003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "牺牲" then
		chs[1] = 0x00315001--站立
		chs[2] = 0x00315002--走路
		chs[3] = 0x00315003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孤竹城拿刀" then
		chs[1] = 0x00316001--站立
		chs[2] = 0x00316002--走路
		chs[3] = 0x00316003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "稚童" then
		chs[1] = 0x00317001--站立
		chs[2] = 0x00317002--走路
		chs[3] = 0x00317003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "红孩儿" then
		chs[1] = 0x00318001--站立
		chs[2] = 0x00318002--走路
		chs[3] = 0x00318003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "混沌小妖" then
		chs[1] = 0x00319001--站立
		chs[2] = 0x00319002--走路
		chs[3] = 0x00319003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "孟婆" then
		chs[1] = 0x00320001--站立
		chs[2] = 0x00320002--走路
		chs[3] = 0x00320003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "白晶晶" then
		chs[1] = 0x10145005--等待
		chs[2] = 0x10145002--攻击跑
		chs[3] = 0x10145002--攻击跑
		chs[5] = "zhsmx.wdf"
	elseif ch== "二郎神" then
		chs[1] = 0x00321001--站立
		chs[2] = 0x00321002--走路
		chs[3] = 0x00321003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰年" then
		chs[1] = 0x00322001--站立
		chs[2] = 0x00322002--走路
		chs[3] = 0x00322003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰颜如玉" then
		chs[1] = 0x00323001--站立
		chs[2] = 0x00323002--走路
		chs[3] = 0x00323003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰五叶" then
		chs[1] = 0x00324001--站立
		chs[2] = 0x00324002--走路
		chs[3] = 0x00324003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰垂云叟" then
		chs[1] = 0x00325001--站立
		chs[2] = 0x00325002--走路
		chs[3] = 0x00325003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰范式之魂" then
		chs[1] = 0x00326001--站立
		chs[2] = 0x00326002--走路
		chs[3] = 0x00326003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰浪淘沙" then
		chs[1] = 0x00327001--站立
		chs[2] = 0x00327002--走路
		chs[3] = 0x00327003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "大吕" then
		chs[1] = 0x00328001--站立
		chs[2] = 0x00328002--走路
		chs[3] = 0x00328003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金白泽" then
		chs[1] = 0x00329001--站立
		chs[2] = 0x00329002--走路
		chs[3] = 0x00329003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰北冥龙君" then
		chs[1] = 0x00330001--站立
		chs[2] = 0x00330002--走路
		chs[3] = 0x00330003--跑路
		chs[5] = "zhsmx.wdf"


	elseif ch== "配饰哥俩好" then
		chs[1] = 0x00331001--站立
		chs[2] = 0x00331002--走路
		chs[3] = 0x00331003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰吉祥果" then
		chs[1] = 0x00332001--站立
		chs[2] = 0x00332002--走路
		chs[3] = 0x00332003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰泥石怪" then
		chs[1] = 0x00333001--站立
		chs[2] = 0x00333002--走路
		chs[3] = 0x00333003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰天龙女" then
		chs[1] = 0x00334001--站立
		chs[2] = 0x00334002--走路
		chs[3] = 0x00334003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰冰雪魔" then
		chs[1] = 0x00335001--站立
		chs[2] = 0x00335002--走路
		chs[3] = 0x00335003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰画皮娘子" then
		chs[1] = 0x00336001--站立
		chs[2] = 0x00336002--走路
		chs[3] = 0x00336003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰剑精灵" then
		chs[1] = 0x00337001--站立
		chs[2] = 0x00337002--走路
		chs[3] = 0x00337003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰拨浪鼓" then
		chs[1] = 0x00338001--站立
		chs[2] = 0x00338002--走路
		chs[3] = 0x00338003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰海螺姑娘" then
		chs[1] = 0x00339001--站立
		chs[2] = 0x00339002--走路
		chs[3] = 0x00339003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰冲冲虫" then
		chs[1] = 0x00340001--站立
		chs[2] = 0x00340002--走路
		chs[3] = 0x00340003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰猴精" then
		chs[1] = 0x00341001--站立
		chs[2] = 0x00341002--走路
		chs[3] = 0x00341003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰孔雀明王" then
		chs[1] = 0x00342001--站立
		chs[2] = 0x00342002--走路
		chs[3] = 0x00342003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰俏魁娘" then
		chs[1] = 0x00343001--站立
		chs[2] = 0x00343002--走路
		chs[3] = 0x00343003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰符咒女娲" then
		chs[1] = 0x00344001--站立
		chs[2] = 0x00344002--走路
		chs[3] = 0x00344003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰蝴蝶仙子" then
		chs[1] = 0x00345001--站立
		chs[2] = 0x00345002--走路
		chs[3] = 0x00345003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰龙马" then
		chs[1] = 0x00346001--站立
		chs[2] = 0x00346002--走路
		chs[3] = 0x00346003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰赭炎" then
		chs[1] = 0x00347001--站立
		chs[2] = 0x00347002--走路
		chs[3] = 0x00347003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰猪怪" then
		chs[1] = 0x00348001--站立
		chs[2] = 0x00348002--走路
		chs[3] = 0x00348003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰金不换" then
		chs[1] = 0x00349001--站立
		chs[2] = 0x00349002--走路
		chs[3] = 0x00349003--跑路
		chs[5] = "zhsmx.wdf"
	-- elseif ch== "配饰孟极" then
	-- 	chs[1] = 0x00350001--站立
	-- 	chs[2] = 0x00350002--走路
	-- 	chs[3] = 0x00350003--跑路
	-- 	chs[5] = "zhsmx.wdf"
	elseif ch== "配饰孟极" then
		chs[1] = 0x00249001--站立
		chs[2] = 0x00249002--走路
		chs[3] = 0x00249003--跑路
		chs[5] = "zhsmx.wdf"


	elseif ch== "配饰狮虎兽" then
		chs[1] = 0x00351001--站立
		chs[2] = 0x00351002--走路
		chs[3] = 0x00351003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰冥灵妃子" then
		chs[1] = 0x00352001--站立
		chs[2] = 0x00352002--走路
		chs[3] = 0x00352003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰黄金兽" then
		chs[1] = 0x00353001--站立
		chs[2] = 0x00353002--走路
		chs[3] = 0x00353003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰水晶蚌" then
		chs[1] = 0x00354001--站立
		chs[2] = 0x00354002--走路
		chs[3] = 0x00354003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰冥雷" then
		chs[1] = 0x00355001--站立
		chs[2] = 0x00355002--走路
		chs[3] = 0x00355003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰凤凰" then
		chs[1] = 0x00356001--站立
		chs[2] = 0x00356002--走路
		chs[3] = 0x00356003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "配饰龙兔" then
		chs[1] = 0x00000147--站立
		chs[2] = 0x00000144--走路
		chs[3] = 0x00000144--跑路
		chs[5] = "mj.wdf"
	elseif ch== "配饰水月镜花" then
		chs[1] = 0x00000162--站立
		chs[2] = 0x00000161--走路
		chs[3] = 0x00000161--跑路
		chs[5] = "mj.wdf"
	elseif ch== "配饰西域响马" then
		chs[1] = 0x00357001--站立
		chs[2] = 0x00357002--走路
		chs[3] = 0x00357003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "斧头天将" then
		chs[1] = 0x00358001--站立
		chs[2] = 0x00358002--走路
		chs[3] = 0x00358003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "兰亭" then
		chs[1] = 0x00359001--站立
		chs[2] = 0x00359002--走路
		chs[3] = 0x00359003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "土豪金兰亭" then
		chs[1] = 0x00359001--站立
		chs[2] = 0x00359002--走路
		chs[3] = 0x00359003--跑路
		chs[5] = "zhsmx.wdf"


	elseif ch== "造型名称" then
		chs[1] = 0x00360001--站立
		chs[2] = 0x00360002--走路
		chs[3] = 0x00360003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00361001--站立
		chs[2] = 0x00361002--走路
		chs[3] = 0x00361003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00362001--站立
		chs[2] = 0x00362002--走路
		chs[3] = 0x00362003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00363001--站立
		chs[2] = 0x00363002--走路
		chs[3] = 0x00363003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00364001--站立
		chs[2] = 0x00364002--走路
		chs[3] = 0x00364003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00365001--站立
		chs[2] = 0x00365002--走路
		chs[3] = 0x00365003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00366001--站立
		chs[2] = 0x00366002--走路
		chs[3] = 0x00366003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00367001--站立
		chs[2] = 0x00367002--走路
		chs[3] = 0x00367003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00368001--站立
		chs[2] = 0x00368002--走路
		chs[3] = 0x00368003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00369001--站立
		chs[2] = 0x00369002--走路
		chs[3] = 0x00369003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00370001--站立
		chs[2] = 0x00370002--走路
		chs[3] = 0x00370003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00371001--站立
		chs[2] = 0x00371002--走路
		chs[3] = 0x00371003--跑路
		chs[5] = "zhsmx.wdf"
	elseif ch== "造型名称" then
		chs[1] = 0x00372001--站立
		chs[2] = 0x00372002--走路
		chs[3] = 0x00372003--跑路
		chs[5] = "zhsmx.wdf"
















--怪物
------------------秦陵地宫----------------
    elseif ch== "秦陵入口" then
		chs[1] = 0x00000013--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦始皇" then
		chs[1] = 0x00000078--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵壁灯" then
		chs[1] = 0x00000077--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵虎符" then
		chs[1] = 0x00000090--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵棺椁" then
		chs[1] = 0x00000021--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵机关柱" then
		chs[1] = 0x00000070--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵大门" then
		chs[1] = 0x00000142--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵龙头" then
		chs[1] = 0x00000086--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵狮子像" then
		chs[1] = 0x00000086--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵流水石台" then
		chs[1] = 0x00000038--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵石台" then
		chs[1] = 0x00000075--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵满鼎" then
		chs[1] = 0x00000000--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵空鼎" then
		chs[1] = 0x00000000--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵火把" then
		chs[1] = 0x00000007--站立
		chs[5] = "qinling.wdf"
    elseif ch== "秦陵熄灭的火把" then
		chs[1] = 0x00000024--站立
		chs[5] = "qinling.wdf"
	elseif ch== "兵马俑长枪" then
		chs[1] = 0x00000040--站立
		chs[5] = "qinling.wdf"
	elseif ch== "兵马俑弓箭" then
		chs[1] = 0x00000004--站立
		chs[5] = "qinling.wdf"
	elseif ch== "秦陵机关兽" then
		chs[1] = 0x00000356--站立
		chs[5] = "xinbaobao.wdf"
	elseif ch== "兵马俑文员" then
		chs[1] = 0x00000025--站立
		chs[5] = "qinling.wdf"
	elseif ch== "兵马俑武将" then
		chs[1] = 0x00000051--站立
		chs[5] = "qinling.wdf"
------------------npc-------------------
    elseif ch== "聚义厅后" then
		chs[1] = 0x00000011
		chs[5] = "maptx.wdf"
    elseif ch== "聚义厅" then
		chs[1] = 0x00000024
		chs[5] = "maptx.wdf"
	elseif ch== "科技坊" then
		chs[1] = 0x00000017
		chs[5] = "maptx.wdf"
    elseif ch== "仓库" then
		chs[1] = 0x00000026
		chs[5] = "maptx.wdf"
	elseif ch== "锻造场" then
		chs[1] = 0x00000020
		chs[5] = "maptx.wdf"
    elseif ch== "纺织场" then
		chs[1] = 0x00000029
		chs[5] = "maptx.wdf"
	elseif ch== "商店" then
		chs[1] = 0x00000031
		chs[5] = "maptx.wdf"
    elseif ch== "聚义厅白虎" then
		chs[1] = 0x00000021
		chs[5] = "maptx.wdf"
	elseif ch== "聚义厅青龙" then
		chs[1] = 0x00000019
		chs[5] = "maptx.wdf"
    elseif ch== "帮派守护神白虎" then
		chs[1] = 0x00000049
		chs[5] = "maptx.wdf"
    elseif ch== "帮派守护神朱雀" then
		chs[1] = 0x00000048
		chs[5] = "maptx.wdf"
    elseif ch== "帮派守护神青龙" then
		chs[1] = 0x00000053
		chs[5] = "maptx.wdf"
    elseif ch== "帮派守护神玄武" then
		chs[1] = 0x00000055
		chs[5] = "maptx.wdf"

    elseif ch== "帮派守护神" then
		chs[1] = 0x00000056
		chs[5] = "maptx.wdf"

    elseif ch== "初江王1" then
		chs[1] = 0x00000045
		chs[5] = "maptx.wdf"
	elseif ch== "杵官王1" then
		chs[1] = 0x00000036
		chs[5] = "maptx.wdf"
	elseif ch== "平等王1" then
		chs[1] = 0x00000064
		chs[5] = "maptx.wdf"
	elseif ch== "都市王1" then
		chs[1] = 0x00000044
		chs[5] = "maptx.wdf"
	elseif ch== "转轮王1" then
		chs[1] = 0x00000040
		chs[5] = "maptx.wdf"
    elseif ch== "卞城王1" then
		chs[1] = 0x00000038
		chs[5] = "maptx.wdf"
    elseif ch== "泰山王1" then
		chs[1] = 0x00000046
		chs[5] = "maptx.wdf"
    elseif ch== "阎罗王1" then
		chs[1] = 0x00000042
		chs[5] = "maptx.wdf"
    elseif ch== "宋帝王1" then
		chs[1] = 0x00000043
		chs[5] = "maptx.wdf"
	elseif ch== "秦广王1" then
		chs[1] = 0x00000039
		chs[5] = "maptx.wdf"
    elseif ch== "人族英灵" then
		chs[1] = 0x00000032
		chs[5] = "xgwmx.wdf"
    elseif ch== "魔族英灵" then
		chs[1] = 0x00000046
		chs[5] = "xgwmx.wdf"
    elseif ch== "鬼族英灵" then
		chs[1] = 0x00000040
		chs[5] = "xgwmx.wdf"
	elseif ch== "仙族英灵" then
		chs[1] = 0x00000070
		chs[5] = "xgwmx.wdf"
	elseif ch== "龙族英灵" then
		chs[1] = 0x00000075
		chs[5] = "xgwmx.wdf"
    elseif ch== "无面罗喉" then
		chs[1] = 0x00000444
		chs[5] = "xinbaobao.wdf"
    elseif ch== "狄仁杰" then
		chs[1] = 0x00000033
		chs[5] = "xnpc.wdf"
	elseif ch== "风里铃" then
		chs[1] = 0x00000291
		chs[5] = "xinbaobao.wdf"
	elseif ch== "哭泣的女子" then
		chs[1] = 0x00000035
		chs[5] = "xnpc.wdf"
	elseif ch== "女子1" then
		chs[1] = 0x00000035
		chs[5] = "xnpc.wdf"
	elseif ch== "女子2" then
		chs[1] = 0x00000078
		chs[5] = "xnpc.wdf"
	elseif ch== "受困女子" then
		chs[1] = 0x00000036
		chs[5] = "xnpc.wdf"
	elseif ch== "花灵" then
		chs[1] = 0x00000001
		chs[5] = "xgwmx.wdf"
	elseif ch== "武媚娘" then
		chs[1] = 0x00000034
		chs[5] = "xnpc.wdf"
	elseif ch== "洛水魔蛟" then
		chs[1] = 0x00000367
		chs[5] = "xinbaobao.wdf"
    elseif ch== "房子" then
		chs[1] = 0x00000005--站立
		chs[5] = "maptx.wdf"
    elseif ch== "雷劫" then
		chs[1] = 0x00000015--站立
		chs[5] = "cestup.wdf"
    elseif ch== "齐天大圣" then
    	chs[1] = 0x00000106--站立
		chs[2] = 0x00000099--走路
		chs[3] = 0x00000099--跑路
		chs[5] = "xgwmx.wdf"
    elseif ch== "超级年兽" then
		chs[1] = 0x00000002
		chs[5] = "xinbaobao.wdf"
    elseif ch== "200环使者" then
		chs[1] = 0x00000029
		chs[5] = "xnpc.wdf"
	elseif ch== "婵娟npc" then
		chs[1] = 0x00000007
		chs[5] = "xnpc.wdf"
	elseif ch== "新长安传送" then
		chs[1] = 0x00000032
		chs[5] = "xnpc.wdf"
	elseif ch== "累充奖励领取人" then
		chs[1] = 0x00000018
		chs[5] = "xnpc.wdf"
	elseif ch== "寻芳冰冻" then
		chs[1] = 0x00000044
		chs[5] = "cestup.wdf"
	elseif ch== "领双使者" then
		chs[1] = 0x00000057
		chs[5] = "xinbaobao.wdf"
	elseif ch== "托儿所老师" then
		chs[1] = 0x00000023
		chs[5] = "xnpc.wdf"
	elseif ch== "副本挑战发放官" then
		chs[1] = 0x00000025
		chs[5] = "xnpc.wdf"
	elseif ch== "御马监小仙女" then
		chs[1] = 0x00000028
		chs[5] = "xnpc.wdf"
	elseif ch== "杀镖任务领取人" then
		chs[1] = 0x00000026
		chs[5] = "xnpc.wdf"
	elseif ch== "日用百货" then
		chs[1] = 0x00000031
		chs[5] = "xnpc.wdf"
	elseif ch== "科举报名官员" then
		chs[1] = 0x00000057
		chs[5] = "xinbaobao.wdf"
	elseif ch== "元旦使者" then
		chs[1] = 0x00000021
		chs[5] = "xnpc.wdf"
	elseif ch== "物品回收" then
		chs[1] = 0x00000006
		chs[5] = "xnpc.wdf"
	elseif ch== "遇难的路人" then
		chs[1] = 0x00000018
		chs[5] = "xnpc.wdf"
	elseif ch== "矿石商人" then
		chs[1] = 0x00000062
		chs[5] = "xinbaobao.wdf"
    elseif ch== "孤竹漩涡" then
		chs[1] = 0x00000116
		chs[5] = "mj.wdf"
	elseif ch== "爱苦石像" then
		chs[1] = 0x00000100
		chs[5] = "mj.wdf"
	elseif ch== "长安卫生院" then
		chs[1] = 0x00000023
		chs[5] = "xinbaobao.wdf"
	elseif ch== "仙器打造大师" then
		chs[1] = 0x00000043
		chs[5] = "xinbaobao.wdf"
	elseif ch== "神兵打造大师" then
		chs[1] = 0x00000043
		chs[5] = "xinbaobao.wdf"
    elseif ch== "粉宝盒" then
		chs[1] = 0x00000746
		chs[5] = "xinbaobao.wdf"
	elseif ch== "红宝盒" then
		chs[1] = 0x00000745
		chs[5] = "xinbaobao.wdf"
	elseif ch== "蓝宝盒" then
		chs[1] = 0x00000744
		chs[5] = "xinbaobao.wdf"
    elseif ch== "李冰冰" then
		chs[1] = 0x00000085
		chs[5] = "npcmx.wdf"
    elseif ch == "东君" then
		chs[1] = 0x00010121
		chs[5] = "rwmx.wdf"
    elseif ch== "孤竹城土地" then
		chs[1] = 0x00000111
		chs[5] = "npcmx.wdf"
    elseif ch== "马车" then
		chs[1] = 0x00000007
		chs[5] = "maptx.wdf"
	elseif ch== "渔夫" then
		chs[1] = 0x00000001
		chs[5] = "npcmx.wdf"
	elseif ch== "乞丐" then
		chs[1] = 0x00000002
		chs[5] = "npcmx.wdf"
	elseif ch== "长安铁匠" then
		chs[1] = 0x00000003
		chs[5] = "npcmx.wdf"
	elseif ch== "白虎" then
		chs[1] = 0x00000004
		chs[5] = "npcmx.wdf"
	elseif ch== "白无常" then
		chs[1] = 0x00000005
		chs[5] = "npcmx.wdf"
	elseif ch== "帮派守护" then
		chs[1] = 0x00000006
		chs[5] = "npcmx.wdf"
	elseif ch== "帮派主管" then
		chs[1] = 0x00000007
		chs[5] = "npcmx.wdf"
	elseif ch== "宝象国国王" then
		chs[1] = 0x00000008
		chs[5] = "npcmx.wdf"
	elseif ch== "情花嫦娥" then
		chs[1] = 0x00000009
		chs[5] = "npcmx.wdf"
	elseif ch== "超级管家" then
		chs[1] = 0x00000010
		chs[5] = "npcmx.wdf"
	elseif ch== "超级巫医" then
		chs[1] = 0x00000011
		chs[5] = "npcmx.wdf"
	elseif ch== "车夫" then
		chs[1] = 0x00000012
		chs[5] = "npcmx.wdf"
	elseif ch== "陈夫人" then
		chs[1] = 0x00000013
		chs[5] = "npcmx.wdf"
	elseif ch== "陈老财" then
		chs[1] = 0x00000014
		chs[5] = "npcmx.wdf"
	elseif ch== "程咬金" then
		chs[1] = 0x00000015
		chs[5] = "npcmx.wdf"
	elseif ch== "称谓大使" then
		chs[1] = 0x00000016
		chs[5] = "npcmx.wdf"
	elseif ch== "程小晶" then
		chs[1] = 0x00000017
		chs[5] = "npcmx.wdf"
	elseif ch== "慈恩寺方丈" then
		chs[1] = 0x00000018
		chs[5] = "npcmx.wdf"
	elseif ch== "崔判官" then
		chs[1] = 0x00000019
		chs[5] = "npcmx.wdf"
	elseif ch== "李道宗" then
		chs[1] = 0x00000020
		chs[5] = "npcmx.wdf"
	elseif ch== "大大王" then
		chs[1] = 0x00000021
		chs[5] = "npcmx.wdf"
	elseif ch== "丹青生" then
		chs[1] = 0x00000022
		chs[5] = "npcmx.wdf"
	elseif ch== "酒店老板" then
		chs[1] = 0x00000023
		chs[5] = "npcmx.wdf"
	elseif ch== "地藏王" then
		chs[1] = 0x00000024
		chs[5] = "npcmx.wdf"
	elseif ch== "小二" then
		chs[1] = 0x00000025
		chs[5] = "npcmx.wdf"
	elseif ch== "顶天柱" then
		chs[1] = 0x00000026
		chs[5] = "npcmx.wdf"
	elseif ch== "东海龙王" then
		chs[1] = 0x00000027
		chs[5] = "npcmx.wdf"
	elseif ch== "兜率宫弟子" then
		chs[1] = 0x00000028
		chs[5] = "npcmx.wdf"
	elseif ch== "兜率宫二弟子" then
		chs[1] = 0x00000029
		chs[5] = "npcmx.wdf"
	elseif ch== "独角兽" then
		chs[1] = 0x00000030
		chs[5] = "npcmx.wdf"
	elseif ch== "二大王" then
		chs[1] = 0x00000031
		chs[5] = "npcmx.wdf"
	elseif ch== "神兵" then
		chs[1] = 0x00082001
		chs[5] = "zhsmx.wdf"
	elseif ch== "观音姐姐" then
		chs[1] = 0x00000032
		chs[5] = "npcmx.wdf"
	elseif ch== "胡大力" then
		chs[1] = 0x00000033
		chs[5] = "npcmx.wdf"
	elseif ch== "胡巧儿" then
		chs[1] = 0x00000034
		chs[5] = "npcmx.wdf"
	elseif ch== "虎栖堂" then
		chs[1] = 0x00000035
		chs[5] = "npcmx.wdf"
	elseif ch== "黄大大" then
		chs[1] = 0x00000036
		chs[5] = "npcmx.wdf"
	elseif ch== "黄大仙" then
		chs[1] = 0x00000037
		chs[5] = "npcmx.wdf"
	elseif ch== "黄火牛" then
		chs[1] = 0x00000038
		chs[5] = "npcmx.wdf"
	elseif ch== "惠静师太" then
		chs[1] = 0x00000039
		chs[5] = "npcmx.wdf"
	elseif ch== "金角大王" then
		chs[1] = 0x00000040
		chs[5] = "npcmx.wdf"
	elseif ch== "老贾" then
		chs[1] = 0x00000041
		chs[5] = "npcmx.wdf"
	elseif ch== "老李靖" then
		chs[1] = 0x00000042
		chs[5] = "npcmx.wdf"
	elseif ch== "李世民" then
		chs[1] = 0x00000043
		chs[5] = "npcmx.wdf"
	elseif ch== "宝盒" then
		chs[1] = 0x00000164
		chs[5] = "mj.wdf"
	elseif ch== "灵兽仙" then
		chs[1] = 0x00000044
		chs[5] = "npcmx.wdf"
	elseif ch== "龙战堂" then
		chs[1] = 0x00000045
		chs[5] = "npcmx.wdf"
	elseif ch== "满堂春" then
		chs[1] = 0x00000046
		chs[5] = "npcmx.wdf"
	elseif ch== "长安衙役" then
		chs[1] = 0x00000047
		chs[5] = "npcmx.wdf"
	elseif ch== "孟婆" then
		chs[1] = 0x00000048
		chs[5] = "npcmx.wdf"
	elseif ch== "魔王窟传送门" then
		chs[1] = 0x00000049
		chs[5] = "npcmx.wdf"
	elseif ch== "哪吒" then
		chs[1] = 0x00000050
		chs[5] = "npcmx.wdf"
	elseif ch== "南极仙翁" then
		chs[1] = 0x00000051
		chs[5] = "npcmx.wdf"
	elseif ch== "牛头" then
		chs[1] = 0x00000052
		chs[5] = "npcmx.wdf"
	elseif ch== "女儿国太师" then
		chs[1] = 0x00000053
		chs[5] = "npcmx.wdf"
	elseif ch== "蟠桃" then
		chs[1] = 0x00000054
		chs[5] = "npcmx.wdf"
	elseif ch== "蟠桃园土地" then
		chs[1] = 0x00000055
		chs[5] = "npcmx.wdf"
	elseif ch== "庞夫人" then
		chs[1] = 0x00000056
		chs[5] = "npcmx.wdf"
	elseif ch== "菩提祖师" then
		chs[1] = 0x00000057
		chs[5] = "npcmx.wdf"
	elseif ch== "钱庄老板" then
		chs[1] = 0x00000058
		chs[5] = "npcmx.wdf"
	elseif ch== "秦琼" then
		chs[1] = 0x00000059
		chs[5] = "npcmx.wdf"
	elseif ch== "青龙" then
		chs[1] = 0x00000060
		chs[5] = "npcmx.wdf"
	elseif ch== "游方术士" then
		chs[1] = 0x00000061
		chs[5] = "npcmx.wdf"
	elseif ch== "情花仙子" then
		chs[1] = 0x00000062
		chs[5] = "npcmx.wdf"
	elseif ch== "孟婆" then
		chs[1] = 0x00000063
		chs[5] = "npcmx.wdf"
	elseif ch== "如意真仙" then
		chs[1] = 0x00000064
		chs[5] = "npcmx.wdf"
	elseif ch== "三大王" then
		chs[1] = 0x00000065
		chs[5] = "npcmx.wdf"
	elseif ch== "沙和尚" then
		chs[1] = 0x00000066
		chs[5] = "npcmx.wdf"
	elseif ch== "山神" then
		chs[1] = 0x00000067
		chs[5] = "npcmx.wdf"
	elseif ch== "黄哥" then
		chs[1] = 0x00000068
		chs[5] = "npcmx.wdf"
	elseif ch== "石破烂" then
		chs[1] = 0x00000069
		chs[5] = "npcmx.wdf"
	elseif ch== "饰品店老板" then
		chs[1] = 0x00000070
		chs[5] = "npcmx.wdf"
	elseif ch== "水陆大会使者" then
		chs[1] = 0x00000071
		chs[5] = "npcmx.wdf"
	elseif ch== "饲马小仙" then
		chs[1] = 0x00000072
		chs[5] = "npcmx.wdf"
	elseif ch== "孙婆婆" then
		chs[1] = 0x00000073
		chs[5] = "npcmx.wdf"
	elseif ch== "太上老君" then
		chs[1] = 0x00000074
		chs[5] = "npcmx.wdf"
	elseif ch== "天灯老人" then
		chs[1] = 0x00000075
		chs[5] = "npcmx.wdf"
	elseif ch== "天将" then
		chs[1] = 0x00000076
		chs[5] = "npcmx.wdf"
	elseif ch== "天寿老人" then
		chs[1] = 0x00000077
		chs[5] = "npcmx.wdf"
	elseif ch== "天赎星君" then
		chs[1] = 0x00000078
		chs[5] = "npcmx.wdf"
	elseif ch== "推广大使" then
		chs[1] = 0x00000079
		chs[5] = "npcmx.wdf"
	elseif ch== "王方平" then
		chs[1] = 0x00000080
		chs[5] = "npcmx.wdf"
	elseif ch== "王母娘娘" then
		chs[1] = 0x00000081
		chs[5] = "npcmx.wdf"
	elseif ch== "王秀才" then
		chs[1] = 0x00000082
		chs[2] = 0x00000250
		chs[3] = 0x00000250
		chs[5] = "npcmx.wdf"
	elseif ch== "魏征" then
		chs[1] = 0x00000071
		chs[5] = "npcmx.wdf"
	elseif ch== "舞女" then
		chs[1] = 0x00000084
		chs[2] = 0x00000084
		chs[3] = 0x00000084
		chs[5] = "npcmx.wdf"
	elseif ch== "仙女姐姐" then
		chs[1] = 0x00000085
		chs[5] = "npcmx.wdf"
	elseif ch== "小黑" then
		chs[1] = 0x00000086
		chs[5] = "npcmx.wdf"
	elseif ch== "小花仙" then
		chs[1] = 0x00000087
		chs[5] = "npcmx.wdf"
	elseif ch== "小马仙" then
		chs[1] = 0x00000088
		chs[5] = "npcmx.wdf"
	elseif ch== "校场监军" then
		chs[1] = 0x00000089
		chs[5] = "npcmx.wdf"
	elseif ch== "玄武" then
		chs[1] = 0x00000090
		chs[5] = "npcmx.wdf"
	elseif ch== "玄奘" then
		chs[1] = 0x00000091
		chs[5] = "npcmx.wdf"
	elseif ch== "驯兽翁" then
		chs[1] = 0x00000092
		chs[5] = "npcmx.wdf"
	elseif ch== "阎罗王" then
		chs[1] = 0x00000093
		chs[5] = "npcmx.wdf"
	elseif ch== "杨戬" then
		chs[1] = 0x00000094
		chs[5] = "npcmx.wdf"
	elseif ch== "药店老板" then
		chs[1] = 0x00000095
		chs[5] = "npcmx.wdf"
	elseif ch== "驿站老板" then
		chs[1] = 0x00000096
		chs[5] = "npcmx.wdf"
	elseif ch== "银角大王" then
		chs[1] = 0x00000097
		chs[5] = "npcmx.wdf"
	elseif ch== "游方术士" then
		chs[1] = 0x00000098
		chs[5] = "npcmx.wdf"
	elseif ch== "游客" then
		chs[1] = 0x00000099
		chs[5] = "npcmx.wdf"
	elseif ch== "教书先生" then
		chs[1] = 0x00000100
		chs[5] = "npcmx.wdf"
	elseif ch== "玉皇大帝" then
		chs[1] = 0x00000101
		chs[5] = "npcmx.wdf"
	elseif ch== "遇难路人" then
		chs[1] = 0x00000033
		chs[5] = "npcmx.wdf"
	elseif ch== "元气蛋" then
		chs[1] = 0x00000103
		chs[5] = "npcmx.wdf"
	elseif ch== "袁天罡" then
		chs[1] = 0x00000104
		chs[5] = "npcmx.wdf"
	elseif ch== "月老" then
		chs[1] = 0x00000105
		chs[5] = "npcmx.wdf"
	elseif ch== "云游僧" then
		chs[1] = 0x00000106
		chs[5] = "npcmx.wdf"
	elseif ch== "杂货店老板" then
		chs[1] = 0x00000107
		chs[5] = "npcmx.wdf"
	elseif ch== "张老九" then
		chs[1] = 0x00000108
		chs[5] = "npcmx.wdf"
	elseif ch== "张媒婆" then
		chs[1] = 0x00000109
		chs[5] = "npcmx.wdf"
	elseif ch== "张三" then
		chs[1] = 0x00000110
		chs[5] = "npcmx.wdf"
	elseif ch== "长安西土地" then
		chs[1] = 0x00000111
		chs[5] = "npcmx.wdf"
	elseif ch== "乐坊老板" then
		chs[1] = 0x00000070
		chs[5] = "npcmx.wdf"
	elseif ch== "镇元大仙" then
		chs[1] = 0x00000159
		chs[5] = "npcmx.wdf"
	elseif ch== "钟馗" then
		chs[1] = 0x00000113
		chs[5] = "npcmx.wdf"
	elseif ch== "朱雀" then
		chs[1] = 0x00000114
		chs[5] = "npcmx.wdf"
	elseif ch== "作坊老板" then
		chs[1] = 0x00000070
		chs[5] = "npcmx.wdf"
	elseif ch== "冯铁匠" then
		chs[1] = 0x00000003
		chs[5] = "npcmx.wdf"
	elseif ch== "老妇人" then
		chs[1] = 0x00000053
		chs[5] = "npcmx.wdf"
	elseif ch== "服装店老板" then
		chs[1] = 0x00000115
		chs[5] = "npcmx.wdf"
	elseif ch== "白骨精" then
		chs[1] = 0x00000116
		chs[5] = "npcmx.wdf"
	elseif ch== "白象精" then
		chs[1] = 0x00000117
		chs[5] = "npcmx.wdf"
	elseif ch== "白衣和尚" then
		chs[1] = 0x00000118
		chs[5] = "npcmx.wdf"
	elseif ch== "镖师" then
		chs[1] = 0x00000119
		chs[5] = "npcmx.wdf"
	elseif ch== "新嫦娥" then
		chs[1] = 0x00000120
		chs[5] = "npcmx.wdf"
	elseif ch== "鬼王" then
		chs[1] = 0x00000121
		chs[5] = "npcmx.wdf"
	elseif ch== "红孩儿" then
		chs[1] = 0x00000122
		chs[5] = "npcmx.wdf"
	elseif ch== "新月老" then
		chs[1] = 0x00000123
		chs[5] = "npcmx.wdf"
	elseif ch== "九头精怪" then
		chs[1] = 0x00000124
		chs[5] = "npcmx.wdf"
	elseif ch== "巨灵神" then
		chs[1] = 0x00000125
		chs[5] = "npcmx.wdf"
	elseif ch== "新李世民" then
		chs[1] = 0x00000126
		chs[5] = "npcmx.wdf"
	elseif ch== "站立观音" then
		chs[1] = 0x00000127
		chs[5] = "npcmx.wdf"
	elseif ch== "罗汉" then
		chs[1] = 0x00000128
		chs[5] = "npcmx.wdf"
	elseif ch== "马面" then
		chs[1] = 0x00000129
		chs[5] = "npcmx.wdf"
	elseif ch== "少年" then
		chs[1] = 0x00000130
		chs[5] = "npcmx.wdf"
	elseif ch== "少女" then
		chs[1] = 0x00000131
		chs[5] = "npcmx.wdf"
	elseif ch== "白头鸟人" then
		chs[1] = 0x00000132
		chs[5] = "npcmx.wdf"
	elseif ch== "聂小倩" then
		chs[1] = 0x00000133
		chs[5] = "npcmx.wdf"
	elseif ch== "女儿国国王" then
		chs[1] = 0x00000134
		chs[5] = "npcmx.wdf"
    elseif ch== "女儿国侍卫" then
		chs[1] = 0x00000135
		chs[5] = "npcmx.wdf"
	elseif ch== "女鱼怪" then
		chs[1] = 0x00000136
		chs[5] = "npcmx.wdf"
	elseif ch== "胖鱼怪" then
		chs[1] = 0x00000137
		chs[5] = "npcmx.wdf"
	elseif ch== "樵夫" then
		chs[1] = 0x00256001
		chs[5] = "zhsmx.wdf"
	elseif ch== "人参娃娃" then
		chs[1] = 0x00000139
		chs[5] = "npcmx.wdf"
	elseif ch== "狮驼王" then
		chs[1] = 0x00000140
		chs[5] = "npcmx.wdf"
	elseif ch== "双锤鱼怪" then
		chs[1] = 0x00000141
		chs[5] = "npcmx.wdf"
	elseif ch== "覆海水怪" then
		chs[1] = 0x00000142
		chs[5] = "npcmx.wdf"
	elseif ch== "唐僧" then
		chs[1] = 0x00000143
		chs[5] = "npcmx.wdf"
	elseif ch== "天官" then
		chs[1] = 0x00000144
		chs[5] = "npcmx.wdf"
	elseif ch== "天蓬元帅" then
		chs[1] = 0x00000145
		chs[5] = "npcmx.wdf"
	elseif ch== "新夕阳武士" then
		chs[1] = 0x00000146
		chs[5] = "npcmx.wdf"
	elseif ch== "清风明月" then
		chs[1] = 0x00000147
		chs[5] = "npcmx.wdf"
	elseif ch== "慈恩寺监院" then
		chs[1] = 0x00000148
		chs[5] = "npcmx.wdf"
	elseif ch== "敲锣小猴" then
		chs[1] = 0x00000149
		chs[5] = "npcmx.wdf"
	elseif ch== "小男孩" then
		chs[1] = 0x00000150
		chs[5] = "npcmx.wdf"
	elseif ch== "小女孩" then
		chs[1] = 0x00000151
		chs[5] = "npcmx.wdf"
	elseif ch== "新独眼巨人" then
		chs[1] = 0x00000152
		chs[5] = "npcmx.wdf"
	elseif ch== "新黑熊精" then
		chs[1] = 0x00000153
		chs[5] = "npcmx.wdf"
	elseif ch== "新马面" then
		chs[1] = 0x00000154
		chs[5] = "npcmx.wdf"
	elseif ch== "新牛头" then
		chs[1] = 0x00000155
		chs[5] = "npcmx.wdf"
	elseif ch== "新蜘蛛精" then
		chs[1] = 0x00000156
		chs[5] = "npcmx.wdf"
	elseif ch== "拿棒鱼妖" then
		chs[1] = 0x00000157
		chs[5] = "npcmx.wdf"
	elseif ch== "老渔夫" then
		chs[1] = 0x00000158
		chs[5] = "npcmx.wdf"
	elseif ch== "新镇元大仙" then
		chs[1] = 0x00000159
		chs[5] = "npcmx.wdf"
	elseif ch== "猪八戒" then
		chs[1] = 0x00000160
		chs[5] = "npcmx.wdf"
	elseif ch== "红衣矮官员" then
		chs[1] = 0x00000161
		chs[5] = "npcmx.wdf"
	elseif ch== "老白无常" then
		chs[1] = 0x00000162
		chs[5] = "npcmx.wdf"
	elseif ch== "老嫦娥" then
		chs[1] = 0x00000163
		chs[5] = "npcmx.wdf"
	elseif ch== "当铺老板" then
		chs[1] = 0x00000164
		chs[5] = "npcmx.wdf"
	elseif ch== "杜老板" then
		chs[1] = 0x00000165
		chs[5] = "npcmx.wdf"
	elseif ch== "渡河船夫" then
		chs[1] = 0x00000166
		chs[5] = "npcmx.wdf"
	elseif ch== "老二郎神" then
		chs[1] = 0x00000167
		chs[5] = "npcmx.wdf"
	elseif ch== "中年和尚" then
		chs[1] = 0x00000168
		chs[5] = "npcmx.wdf"
	elseif ch== "老黑无常" then
		chs[1] = 0x00000169
		chs[5] = "npcmx.wdf"
	elseif ch== "龙天兵" then
		chs[1] = 0x00000170
		chs[5] = "npcmx.wdf"
	elseif ch== "法明方丈" then
		chs[1] = 0x00000171
		chs[5] = "npcmx.wdf"
	elseif ch== "新慈恩寺方丈" then
		chs[1] = 0x00000172
		chs[5] = "npcmx.wdf"
	elseif ch== "老猴精" then
		chs[1] = 0x00000173
		chs[5] = "npcmx.wdf"
	elseif ch== "灵猴" then
		chs[1] = 0x00000174
		chs[5] = "npcmx.wdf"
	elseif ch== "鲁大婶" then
		chs[1] = 0x00000175
		chs[5] = "npcmx.wdf"
	elseif ch== "木匠" then
		chs[1] = 0x00000176
		chs[5] = "npcmx.wdf"
	elseif ch== "锄头农夫" then
		chs[1] = 0x00000177
		chs[5] = "npcmx.wdf"
	elseif ch== "骑牛娃" then
		chs[1] = 0x00000178
		chs[5] = "npcmx.wdf"
	elseif ch== "乞丐" then
		chs[1] = 0x00000179
		chs[5] = "npcmx.wdf"
	elseif ch== "小道士" then
		chs[1] = 0x00000180
		chs[5] = "npcmx.wdf"
	elseif ch== "五庄道姑" then
		chs[1] = 0x00000181
		chs[5] = "npcmx.wdf"
	elseif ch== "督监山神" then
		chs[1] = 0x00000182
		chs[5] = "npcmx.wdf"
	elseif ch== "老太白金星" then
		chs[1] = 0x00000183
		chs[5] = "npcmx.wdf"
	elseif ch== "头盔士兵" then
		chs[1] = 0x00000184
		chs[5] = "npcmx.wdf"
	elseif ch== "土地" then
		chs[1] = 0x00000185
		chs[5] = "npcmx.wdf"
	elseif ch== "老夕阳武士" then
		chs[1] = 0x00000146
		chs[5] = "npcmx.wdf"
	elseif ch== "白衣仙子" then
		chs[1] = 0x00000187
		chs[5] = "npcmx.wdf"
	elseif ch== "红衣少年" then
		chs[1] = 0x00000188
		chs[5] = "npcmx.wdf"
	elseif ch== "新版小妖" then
		chs[1] = 0x00000189
		chs[5] = "npcmx.wdf"
	elseif ch== "新版士兵" then
		chs[1] = 0x00000190
		chs[5] = "npcmx.wdf"
	elseif ch== "一品侍卫" then
		chs[1] = 0x00000191
		chs[5] = "npcmx.wdf"
	elseif ch== "驿站驼车" then
		chs[1] = 0x00000192
		chs[5] = "npcmx.wdf"
	elseif ch== "驿站马车" then
		chs[1] = 0x00000193
		chs[5] = "npcmx.wdf"
	elseif ch== "财神" then
		chs[1] = 0x00000194
		chs[5] = "npcmx.wdf"
	elseif ch== "春三十娘" then
		chs[1] = 0x00000195
		chs[5] = "npcmx.wdf"
	elseif ch== "低级柜子" then
		chs[1] = 0x00000196
		chs[5] = "npcmx.wdf"
	elseif ch== "行商" then
		chs[1] = 0x00000197
		chs[5] = "npcmx.wdf"
	elseif ch== "黑衣妖王" then
		chs[1] = 0x00000198
		chs[5] = "npcmx.wdf"
	elseif ch== "老士兵" then
		chs[1] = 0x00000199
		chs[5] = "npcmx.wdf"
	elseif ch== "李霸天" then
		chs[1] = 0x00000200
		chs[5] = "npcmx.wdf"
	elseif ch== "龙女" then
		chs[1] = 0x00000201
		chs[5] = "npcmx.wdf"
	elseif ch== "迦楼罗王" then
		chs[1] = 0x00000202
		chs[5] = "npcmx.wdf"
	elseif ch== "念" then
		chs[1] = 0x00000203
		chs[5] = "npcmx.wdf"
	elseif ch== "女性一" then
		chs[1] = 0x00000204
		chs[5] = "npcmx.wdf"
	elseif ch== "女性二" then
		chs[1] = 0x00000205
		chs[5] = "npcmx.wdf"
	elseif ch== "青楼老板" then
		chs[1] = 0x00000206
		chs[5] = "npcmx.wdf"
	elseif ch== "青霞仙子" then
		chs[1] = 0x00000207
		chs[5] = "npcmx.wdf"
	elseif ch== "山妖" then
		chs[1] = 0x00000208
		chs[5] = "npcmx.wdf"
	elseif ch== "西域商旅" then
		chs[1] = 0x00000209
		chs[5] = "npcmx.wdf"
	elseif ch== "食婴鬼" then
		chs[1] = 0x00000210
		chs[5] = "npcmx.wdf"
	elseif ch== "黄衣财神" then
		chs[1] = 0x00000211
		chs[5] = "npcmx.wdf"
	elseif ch== "鼠怪" then
		chs[1] = 0x00000212
		chs[5] = "npcmx.wdf"
	elseif ch== "倭寇" then
		chs[1] = 0x00000213
		chs[5] = "npcmx.wdf"
	elseif ch== "虾兵" then
		chs[1] = 0x00000214
		chs[5] = "npcmx.wdf"
	elseif ch== "蟹将" then
		chs[1] = 0x00000216
		chs[5] = "npcmx.wdf"
	elseif ch== "新妖王" then
		chs[1] = 0x00000217
		chs[5] = "npcmx.wdf"
	elseif ch== "信使" then
		chs[1] = 0x00000218
		chs[5] = "npcmx.wdf"
	elseif ch== "云紫仙" then
		chs[1] = 0x00000219
		chs[5] = "npcmx.wdf"
	elseif ch== "夜叉" then
		chs[1] = 0x00000220
		chs[5] = "npcmx.wdf"
	elseif ch== "紫霞仙子" then
		chs[1] = 0x00000221
		chs[5] = "npcmx.wdf"
	elseif ch== "崔无眠" then
		chs[1] = 0x00000222
		chs[5] = "npcmx.wdf"
	elseif ch== "大香玉" then
		chs[1] = 0x00000223
		chs[5] = "npcmx.wdf"
    elseif ch== "小香玉" then
		chs[1] = 0x00000224
		chs[5] = "npcmx.wdf"
	elseif ch== "凤姑娘" then
		chs[1] = 0x00000225
		chs[5] = "npcmx.wdf"
	elseif ch== "拐杖老人" then
		chs[1] = 0x00000226
		chs[5] = "npcmx.wdf"
	elseif ch== "胡巧儿杂耍" then
		chs[1] = 0x00000227
		chs[5] = "npcmx.wdf"
	elseif ch== "王元宝" then
		chs[1] = 0x00000228
		chs[5] = "npcmx.wdf"
	elseif ch== "萧举人" then
		chs[1] = 0x00000229
		chs[5] = "npcmx.wdf"
	elseif ch== "新当铺老板" then
		chs[1] = 0x00000260
		chs[5] = "npcmx.wdf"
	elseif ch== "红头山神" then
		chs[1] = 0x00000261
		chs[5] = "npcmx.wdf"
	elseif ch== "大野蛮王" then
		chs[1] = 0x00000262
		chs[5] = "npcmx.wdf"
	elseif ch== "兵部尚书" then
		chs[1] = 0x00000263
		chs[5] = "npcmx.wdf"
	elseif ch== "科举答题官" then
		chs[1] = 0x00000083
		chs[5] = "npcmx.wdf"
	elseif ch== "武器店老板" then
		chs[1] = 0x00000176
		chs[5] = "npcmx.wdf"
	elseif ch== "惠静师太" then
		chs[1] = 0x00000264
		chs[5] = "npcmx.wdf"
	elseif ch== "大鹏精" then
		chs[1] = 0x00000265
		chs[5] = "npcmx.wdf"
	elseif ch== "崂三" then
		chs[1] = 0x00000266
		chs[5] = "npcmx.wdf"
	elseif ch== "阎罗原色" then
		chs[1] = 0x00000267
		chs[5] = "npcmx.wdf"
	elseif ch== "地狱战神" then
		chs[1] = 0x00000268
		chs[5] = "npcmx.wdf"
	elseif ch== "蜘蛛精" then
		chs[1] = 0x00000269
		chs[5] = "npcmx.wdf"
	elseif ch== "孙悟空" then
		chs[1] = 0x00000270
		chs[5] = "npcmx.wdf"
	elseif ch== "凤凰" then
		chs[1] = 0x00000271
		chs[5] = "npcmx.wdf"
	elseif ch== "骷颅怪" then
		chs[1] = 0x00000272
		chs[5] = "npcmx.wdf"
	elseif ch== "白虎" then
		chs[1] = 0x00000273
		chs[5] = "npcmx.wdf"
	elseif ch== "福寿店老板" then
		chs[1] = 0x00000274
		chs[5] = "npcmx.wdf"
	elseif ch== "打手" then
		chs[1] = 0x00000275
		chs[5] = "npcmx.wdf"
	elseif ch== "南天王" then
		chs[1] = 0x00000276
		chs[5] = "npcmx.wdf"
	elseif ch== "黑熊精" then
		chs[1] = 0x00000277
		chs[5] = "npcmx.wdf"
	elseif ch== "千年老妖" then
		chs[1] = 0x00000278
		chs[5] = "npcmx.wdf"
	elseif ch== "死灵" then
		chs[1] = 0x00000279
		chs[5] = "npcmx.wdf"
	elseif ch== "狐狸精" then
		chs[1] = 0x00000280
		chs[5] = "npcmx.wdf"
	elseif ch== "西域响马" then
		chs[1] = 0x00000281
		chs[5] = "npcmx.wdf"
	elseif ch== "孤魂野鬼" then
		chs[1] = 0x00000282
		chs[5] = "npcmx.wdf"
	elseif ch== "情花1" then
		chs[1] = 0x03D27CF0
		chs[5] = "dhdkt.wdf"
	elseif ch== "情花2" then
		chs[1] = 0xB25A61CF
		chs[5] = "dhdkt.wdf"
	elseif ch== "情花3" then
		chs[1] = 0x65D0C53D
		chs[5] = "dhdkt.wdf"
	elseif ch== "情花3" then
		chs[1] = 0x65D0C53D
		chs[5] = "dhdkt.wdf"
	elseif ch== "三角门" then
		chs[1] = 0x00000049
		chs[5] = "npcmx.wdf"
	elseif ch== "惊门" then
		chs[1] = 0x00000098
		chs[5] = "xinbaobao.wdf"
	elseif ch== "伤门" then
		chs[1] = 0x00000128
		chs[5] = "xinbaobao.wdf"
	elseif ch== "休门" then
		chs[1] = 0x00000149
		chs[5] = "xinbaobao.wdf"
	elseif ch== "景门" then
		chs[1] = 0x00000257
		chs[5] = "xinbaobao.wdf"
	elseif ch== "生门" then
		chs[1] = 0x00000314
		chs[5] = "xinbaobao.wdf"
	elseif ch== "杜门" then
		chs[1] = 0x00000089
		chs[5] = "mj.wdf"
	elseif ch== "孤竹城女像" then
		chs[1] = 0x00000089
		chs[5] = "mj.wdf"
	elseif ch== "愿结同心宝箱" then
		chs[1] = 0x00000179
		chs[5] = "mj.wdf"


	elseif ch== "男宝宝" then
		chs[1] = 0x00000121--站立
		chs[2] = 0x00000122--走路
		chs[3] = 0x00000122--跑路
		chs[5] = "dhsz.wdf"

	elseif ch== "男宝宝_木筝" then
		chs[1] = 0x00000135--站立
		chs[2] = 0x00000136--走路
		chs[3] = 0x00000136--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_宝螺筝" then
		chs[1] = 0x00000135--站立
		chs[2] = 0x00000136--走路
		chs[3] = 0x00000136--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_楠木花卉筝" then
		chs[1] = 0x00000152--站立
		chs[2] = 0x00000151--走路
		chs[3] = 0x00000151--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_红木山水画" then
		chs[1] = 0x00000152--站立
		chs[2] = 0x00000151--走路
		chs[3] = 0x00000151--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_骨雕飞天筝" then
		chs[1] = 0x00000133--站立
		chs[2] = 0x00000132--走路
		chs[3] = 0x00000132--跑路
		chs[5] = "dhsz.wdf"


	elseif ch== "男宝宝_庄子" then
		chs[1] = 0x00000149--站立
		chs[2] = 0x00000148--走路
		chs[3] = 0x00000148--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_孟子" then
		chs[1] = 0x00000149--站立
		chs[2] = 0x00000148--走路
		chs[3] = 0x00000148--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_论语" then
		chs[1] = 0x00000142--站立
		chs[2] = 0x00000141--走路
		chs[3] = 0x00000141--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_道德经" then
		chs[1] = 0x00000142--站立
		chs[2] = 0x00000141--走路
		chs[3] = 0x00000141--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_周易" then
		chs[1] = 0x00000146--站立
		chs[2] = 0x00000145--走路
		chs[3] = 0x00000145--跑路
		chs[5] = "dhsz.wdf"



	elseif ch== "男宝宝_翎毛扇" then
		chs[1] = 0x00000130--站立
		chs[2] = 0x00000129--走路
		chs[3] = 0x00000129--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_白羽扇" then
		chs[1] = 0x00000130--站立
		chs[2] = 0x00000129--走路
		chs[3] = 0x00000129--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_鹅毛扇" then
		chs[1] = 0x00000127--站立
		chs[2] = 0x00000126--走路
		chs[3] = 0x00000126--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_鹤羽扇" then
		chs[1] = 0x00000127--站立
		chs[2] = 0x00000126--走路
		chs[3] = 0x00000126--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "男宝宝_麈尾扇" then
		chs[1] = 0x00000139--站立
		chs[2] = 0x00000138--走路
		chs[3] = 0x00000138--跑路
		chs[5] = "dhsz.wdf"


















	elseif ch== "女宝宝" then
		chs[1] = 0x00000154--站立
		chs[2] = 0x00000155--走路
		chs[3] = 0x00000155--跑路
		chs[5] = "dhsz.wdf"

	elseif ch== "女宝宝_木筝" then
		chs[1] = 0x00000163--站立
		chs[2] = 0x00000162--走路
		chs[3] = 0x00000162--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_宝螺筝" then
		chs[1] = 0x00000163--站立
		chs[2] = 0x00000162--走路
		chs[3] = 0x00000162--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_楠木花卉筝" then
		chs[1] = 0x00000184--站立
		chs[2] = 0x00000183--走路
		chs[3] = 0x00000183--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_红木山水画" then
		chs[1] = 0x00000184--站立
		chs[2] = 0x00000183--走路
		chs[3] = 0x00000183--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_骨雕飞天筝" then
		chs[1] = 0x00000160--站立
		chs[2] = 0x00000159--走路
		chs[3] = 0x00000159--跑路
		chs[5] = "dhsz.wdf"


	elseif ch== "女宝宝_庄子" then
		chs[1] = 0x00000181--站立
		chs[2] = 0x00000180--走路
		chs[3] = 0x00000180--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_孟子" then
		chs[1] = 0x00000181--站立
		chs[2] = 0x00000180--走路
		chs[3] = 0x00000180--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_论语" then
		chs[1] = 0x00000175--站立
		chs[2] = 0x00000174--走路
		chs[3] = 0x00000174--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_道德经" then
		chs[1] = 0x00000175--站立
		chs[2] = 0x00000174--走路
		chs[3] = 0x00000174--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_周易" then
		chs[1] = 0x00000178--站立
		chs[2] = 0x00000177--走路
		chs[3] = 0x00000177--跑路
		chs[5] = "dhsz.wdf"

	elseif ch== "女宝宝_木剑" then
		chs[1] = 0x00000169--站立
		chs[2] = 0x00000168--走路
		chs[3] = 0x00000168--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_竹剑" then
		chs[1] = 0x00000169--站立
		chs[2] = 0x00000168--走路
		chs[3] = 0x00000168--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_青铜剑" then
		chs[1] = 0x00000172--站立
		chs[2] = 0x00000171--走路
		chs[3] = 0x00000171--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_越女剑" then
		chs[1] = 0x00000172--站立
		chs[2] = 0x00000171--走路
		chs[3] = 0x00000171--跑路
		chs[5] = "dhsz.wdf"
	elseif ch== "女宝宝_龙泉剑" then
		chs[1] = 0x00000166--站立
		chs[2] = 0x00000165--走路
		chs[3] = 0x00000165--跑路
		chs[5] = "dhsz.wdf"








	-- elseif ch== "马面" then
	-- 	chs[1] = 0x00000116
	-- 	chs[5] = "npcmx.wdf"
	-- elseif ch== "肖举人" then
	-- 	chs[1] = 0x00000117
	-- 	chs[5] = "npcmx.wdf"



	else

		chs[1] = 0x00207001--站立
		chs[2] = 0x00207002--走路
		chs[3] = 0x00207003--跑路
		chs[5] = "zhsmx.wdf"








	end

	return chs
end















function 引擎.取模型(ch,wq)
	local chs = {}

	if ch == nil then
		return
	end



	return chs
end


