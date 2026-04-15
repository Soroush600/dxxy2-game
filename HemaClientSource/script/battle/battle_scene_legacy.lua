--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-12-15 23:37:01
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 战斗类 = class()
local yxs = require("script/resources/FSB")
local zts,战斗文字1
local zts2
local zts3
local js = 0
local ff
local qz=math.floor
local qyx =引擎.临时取音效
local 战斗基准宽度 = 840
local 战斗基准高度 = 620

local function 取战斗可视宽高()
	local 宽度 = tonumber(引擎 ~= nil and 引擎.宽度) or tonumber(全局游戏宽度) or 战斗基准宽度
	local 高度 = tonumber(引擎 ~= nil and 引擎.高度) or tonumber(全局游戏高度) or 战斗基准高度
	return 宽度, 高度
end

local function 取战斗背景宽高(战斗背景)
	local 宽度 = 战斗基准宽度
	local 高度 = 战斗基准高度
	if 战斗背景 ~= nil then
		if type(战斗背景.取宽度) == "function" then
			local 取值 = tonumber(战斗背景:取宽度())
			if 取值 ~= nil and 取值 > 0 then
				宽度 = 取值
			end
		end
		if type(战斗背景.取高度) == "function" then
			local 取值 = tonumber(战斗背景:取高度())
			if 取值 ~= nil and 取值 > 0 then
				高度 = 取值
			end
		end
	end
	return 宽度, 高度
end

local function 取战斗布局参数(战斗背景)
	local 可视宽度, 可视高度 = 取战斗可视宽高()
	local 背景宽度, 背景高度 = 取战斗背景宽高(战斗背景)
	local 缩放x = 可视宽度 / 战斗基准宽度
	local 缩放y = 可视高度 / 战斗基准高度
	return {
		偏移x = 0,
		偏移y = 0,
		缩放x = 缩放x,
		缩放y = 缩放y,
		可视宽度 = 可视宽度,
		可视高度 = 可视高度,
		背景宽度 = 背景宽度,
		背景高度 = 背景高度
	}
end

local function 适配战斗坐标(x, y, 布局)
	布局 = 布局 or 取战斗布局参数()
	local 缩放x = tonumber(布局.缩放x) or 1
	local 缩放y = tonumber(布局.缩放y) or 1
	return qz((x or 0) * 缩放x + 布局.偏移x), qz((y or 0) * 缩放y + 布局.偏移y)
end

local function 适配战斗横坐标(x, 布局)
	布局 = 布局 or 取战斗布局参数()
	local 缩放x = tonumber(布局.缩放x) or 1
	return qz((x or 0) * 缩放x + 布局.偏移x)
end

local function 适配战斗纵坐标(y, 布局)
	布局 = 布局 or 取战斗布局参数()
	local 缩放y = tonumber(布局.缩放y) or 1
	return qz((y or 0) * 缩放y + 布局.偏移y)
end

local function 加载战斗背景资源(资源管理器, 地图编号)
	local 背景资源 = 取场景战斗背景(地图编号) or {}
	if 背景资源[1] ~= nil and 背景资源[5] ~= nil and 资源管理器 ~= nil then
		return 资源管理器:载入(背景资源[5], "网易WDF动画", 背景资源[1])
	end
	return nil
end

local function 写入战斗状态探针(文本)
	local 文件 = io.open("./codex_runtime_probe.txt", "a")
	if 文件 ~= nil then
		文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
		文件:close()
	end
end

function 战斗类:初始化(根)
	local jl = require("script/resources/gge_sprite_class")
	local 资源 = 根.资源
	local 自适应 = 根._dh自适应1
	zts = tp.字体表.普通字体
	zts2 = tp.字体表.战斗回合字体
	zts3 = tp.字体表.提示字体2
	self.战斗背景=加载战斗背景资源(资源, tp.当前地图) or 资源:载入('smap.wdf',"网易WDF动画",0x00000076)
	self.x,self.y = 适配战斗坐标(350,230,取战斗布局参数(self.战斗背景))
	self.阵型位置={}
	self.背景状态 = 0
	self.回合进程="加载"
	self.显示一位=0
	self.回合数=0
	self.操作序号= 0
	self.加载数量=0
	self.战斗单位={}
	self.全场特效={}
	self.星阵特效={}
	self.星阵特效1={}
	self.星阵特效2={}
	self.星阵特效3={}
	self.星阵特效4={}
	self.星阵特效5={}
	self.特殊主动技能={}
	self.特殊主动技能显示=true
	self.全场特效[1]={}
	self.全场特效[2]={}
	self.全屏法术动画={}
	self.观战模式=false
	self.战斗类型=0
	self.敌方排序={5,3,1,2,4,10,8,6,7,9}
	self.我方排序={10,8,6,7,9,5,3,1,2,4}--{4,2,1,3,5,9,7,6,8,10}--
	self.特殊技能框 = 资源:载入('sm.wdf',"网易WDF动画",0x00000019)
	self.观战按钮 = 根._按钮.创建(自适应.创建(12,4,60,25,1,3),0,0,3,true,nil,"退出")
	self.观战按钮:置偏移(3,-3)
	--self.切换阵营 = 根._按钮.创建(根.资源:载入('wzife.wdf',"网易WDF动画",0x86D66B9A),0,0,4,true,nil,"切换对阵")
	self.观战底图 = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000344)
	self.血条背景 = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000014)
	self.血条栏 = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000019)
	self.魔法栏 = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000015)
	self.怨气 = 资源:载入('dhsz.wdf',"网易WDF动画",0x00000107)
	self.怒气 = 资源:载入('dhsz.wdf',"网易WDF动画",0x00000106)
	self.自动栏 = require("script/battle/battle_auto_bar_1").创建(根)
	self.人物界面=require("script/game_battle_legacy/battle_character_panel").创建(根)
	self.人物抗性=require("script/game_battle_legacy/battle_character_resistance").创建(根)
	self.宝宝界面=require("script/game_battle_legacy/summon").创建(根)
	self.宝宝技能=require("script/game_battle_legacy/summon_skill").创建(根)
	self.宝宝抗性=require("script/game_battle_legacy/summon_resistance").创建(根)
	self.战斗指令=战斗指令类1(根)
	self.自动战斗按钮= 根._按钮.创建(自适应.创建(12,4,60,26,1,3),0,0,3,true,nil,"自动")
	self.自动战斗按钮:置偏移(3,-3)

			self.自动战斗按钮={}
	for i=1,5 do
	self.自动战斗按钮[i]= 根._按钮.创建(自适应.创建(12,4,60,26,1,3),0,0,3,true,nil,"自动")
	self.自动战斗按钮[i]:置偏移(3,-3)
	end


	self.进程="等待"
	self.明察秋毫={}
	self.自动开关=false
	self.召唤时间=1
	self.数字图片=tp.战斗文字[5]
	self.请等待=资源:载入('dhdh.wdf',"网易WDF动画",0x00000314)
	local wz = require("gge_text_class")
	self.战斗信息提示={开关=false,内容="",起始时间=0,停止时间=0,字体=wz.创建(nil,16,false,false,false),}
	ff=根._丰富文本
	self.战斗信息提示2=ff(300,20,wz.创建(nil,16,true,false,false))
	self.提示背景=根._dh自适应1.创建(1,1,1,1,3,9)
	self.提示背景:置宽高(320,20)
	self.战斗快捷键法术={}
	self.宠物战斗快捷键法术={}
	self.背景音乐=1
	self.宝石光效={}
	self.测试光效=资源:载入('mj.wdf',"网易WDF动画",0x00000142)
	self.全屏法术={}
end
 local function 是否使用全屏法术(法术名称表,对象法术)
   	for index,value in ipairs(法术名称表) do
   		if value == 对象法术  then
   			return true
   		end
   	end
   	return false
   end
----------------------------------
function 战斗类:更新熟练度(数据)
	self.战斗指令:更新熟练度(数据)
end
----------------------------------
function 战斗类:取宝石特效(名称)
	local jp = {}
	if 名称=="四面楚歌" then
		jp[1]=0x00000127
		jp[2]="mj.wdf"
		jp[3]=375
		jp[4]=360
		jp[5]=0
	elseif 名称=="阎罗追命" then
		jp[1]=0x00000128
		jp[2]="mj.wdf"
		jp[3]=375
		jp[4]=360
		jp[5]=0
	elseif 名称=="万毒攻心" then
		jp[1]=0x00000129
		jp[2]="mj.wdf"
		jp[3]=375
		jp[4]=330
		jp[5]=0
	elseif 名称=="失心狂乱" then
		jp[1]=0x00000132
		jp[2]="mj.wdf"
		jp[3]=400
		jp[4]=355
		jp[5]=0
	elseif 名称=="血海深仇" then
		jp[1]=0x00000131
		jp[2]="mj.wdf"
		jp[3]=435
		jp[4]=187
		jp[5]=0
	elseif 名称=="袖里乾坤" then
		jp[1]=0x00000130
		jp[2]="mj.wdf"
		jp[3]=375
		jp[4]=330
		jp[5]=0
	elseif 名称=="九阴纯火" then
		jp[1]=0x00000133
		jp[2]="mj.wdf"
		jp[3]=380
		jp[4]=345
		jp[5]=0
	elseif 名称=="九龙冰封" then
		jp[1]=0x00000139
		jp[2]="mj.wdf"
		jp[3]=380
		jp[4]=320
		jp[5]=0
	elseif 名称=="天诛地灭" then
		jp[1]=0x00000134
		jp[2]="mj.wdf"
		jp[3]=400
		jp[4]=325
		jp[5]=0
	elseif 名称=="孟婆汤" then
		jp[1]=0x00000142
		jp[2]="mj.wdf"
		jp[3]=390
		jp[4]=350
		jp[5]=0
	elseif 名称=="百日眠" then
		jp[1]=0x00000140
		jp[2]="mj.wdf"
		jp[3]=370
		jp[4]=395
		jp[5]=0
	elseif 名称=="吸星大法" then
		jp[1]=0x00000138
		jp[2]="mj.wdf"
		jp[3]=400
		jp[4]=360
		jp[5]=0
	elseif 名称=="含情脉脉" then
		jp[1]=0x00000137
		jp[2]="mj.wdf"
		jp[3]=375
		jp[4]=315
		jp[5]=0
	elseif 名称=="魔神附身" then
		jp[1]=0x00000136
		jp[2]="mj.wdf"
		jp[3]=475
		jp[4]=210
		jp[5]=0
	elseif 名称=="倩女幽魂" or 名称=="倩女幽魂敌"  or 名称=="倩女幽魂我"   then
		jp[1]=0x00000135
		jp[2]="mj.wdf"
		jp[3]=405
		jp[4]=300
		jp[5]=0
	elseif 名称=="乾坤借速" then
		jp[1]=0x00000141
		jp[2]="mj.wdf"
		jp[3]=375
		jp[4]=315
		jp[5]=0
	end
	return jp

end
function 战斗类:添加宝石特效(名称)
	local zy = self:取宝石特效(名称)
	if zy[1]~=nil then
	   self.宝石光效[#self.宝石光效+1]={}
	   self.宝石光效[#self.宝石光效].动画=tp.资源:载入(zy[2],"网易WDF动画",zy[1])
	   self.宝石光效[#self.宝石光效].x=zy[3]
	   self.宝石光效[#self.宝石光效].y=zy[4]
	   self.宝石光效[#self.宝石光效].加速=zy[5]
	end

end
function 战斗类:取全屏法术(名称)
	local 全屏技能数据 = {}
	if 名称=="反间之计" or 名称=="情真意切"or 名称=="谗言相加"or 名称=="借刀杀人"or 名称=="作茧自缚"or 名称=="金蛇缠丝"or 名称=="天罗地网"or 名称=="作壁上观"or 名称=="催眠咒"or 名称=="瞌睡咒"or 名称=="离魂咒"or 名称=="迷魂醉"or 名称=="蛇蝎美人"or 名称=="追魂迷香"or 名称=="断肠烈散"or 名称=="鹤顶红粉"or 名称=="夺命勾魂"or 名称=="追神摄魄"or 名称=="魔音摄心"or 名称=="销魂蚀骨"or 名称=="妖之魔力"or 名称=="力神复苏"or 名称=="狮王之怒"or 名称=="兽王神力"or 名称=="红袖添香"or 名称=="莲步轻舞"or 名称=="楚楚可怜"or 名称=="魔神护体"or 名称=="魔之飞步"or 名称=="急速之魔"or 名称=="魔神飞舞"or 名称=="天外飞魔"or 名称=="飞沙走石"or 名称=="乘风破浪"or 名称=="太乙生风"or 名称=="风雷涌动"or 名称=="雷霆霹雳"or 名称=="日照光华"or 名称=="雷神怒击"or 名称=="电闪雷鸣"or 名称=="龙卷雨击"or 名称=="龙腾水溅"or 名称=="龙啸九天"or 名称=="蛟龙出海"or 名称=="地狱烈火"or 名称=="天雷怒火"or 名称=="三味真火"or 名称=="烈火骄阳"or 名称=="幽冥鬼火"or 名称=="火影迷踪"or 名称=="冥烟销骨"or 名称=="落日熔金"or 名称=="吸血水蛭"or 名称=="六翅毒蝉"or 名称=="啮骨抽髓"or 名称=="血煞之蛊"or 名称=="麻沸散"or 名称=="鬼失惊"or 名称=="乱魂钉"or 名称=="失心疯"or 名称=="幽怜魅影"or 名称=="醉生梦死"or 名称=="一曲销魂"or 名称=="秦丝冰雾" then--只有分体特效的法术
	  return 1
	elseif 名称=="失心狂乱" or 名称=="四面楚歌"  or 名称=="百日眠"or 名称=="万毒攻心"or 名称=="阎罗追命"or 名称=="魔神附身"or 名称=="含情脉脉"or 名称=="乾坤借速"or 名称=="袖里乾坤"or 名称=="天诛地灭"or 名称=="九龙冰封"or 名称=="九阴纯火"or 名称=="血海深仇"or 名称=="吸星大法"or 名称=="孟婆汤"or 名称=="倩女幽魂" then--有全屏也有分体的法术特效
	  return 2
	elseif 名称=="将死" then
		全屏技能数据.x=180+380+全局游戏x差*0.7
		全屏技能数据.y=295+20+全局游戏y差/5*3
		全屏技能数据.加速=0.01
		return 全屏技能数据
	elseif 名称=="将死2" then
		全屏技能数据.x=275+全局游戏x差/2*0.3
		全屏技能数据.y=335+全局游戏y差/5*3
		全屏技能数据.加速=0.01
		return 全屏技能数据
	elseif 名称=="双管齐下" then
		全屏技能数据.x=全局游戏宽度/2-120
		全屏技能数据.y=全局游戏宽度/2-170
		全屏技能数据.加速=0.01
		return 全屏技能数据
	elseif 名称=="火眼特效" then
		全屏技能数据.x=全局游戏宽度/2-20
		全屏技能数据.y=全局游戏宽度/2-190
		全屏技能数据.加速=0.08
		return 全屏技能数据
	elseif 名称=="抓捕" then
		全屏技能数据.x=全局游戏宽度/2+50
		全屏技能数据.y=全局游戏宽度/2-220
		全屏技能数据.加速=0.01
		return 全屏技能数据
	elseif 是否使用全屏法术(self.全屏法术, 名称) then
    	全屏技能数据.x=全局游戏宽度/2
    	全屏技能数据.y=全局游戏宽度/2-100
    	全屏技能数据.加速=0.01
    	return 全屏技能数据
	elseif 名称=="一视同仁" then
		全屏技能数据.x=350
		全屏技能数据.y=225
		全屏技能数据.加速=0.01
		return 全屏技能数据
	end
	return 0
end
function 战斗类:添加全场特效(内容)
	local zbb = {{55,160},{723,494}}
	self.全场特效[内容.敌我][内容.名称]={}--tp:载入特效(内容.名称)
	self.全场特效[内容.敌我][内容.名称].特效=tp:载入特效(内容.名称)
	if 内容.敌我==1 then
	    self.全场特效[内容.敌我][内容.名称].x=55
	    self.全场特效[内容.敌我][内容.名称].y=160
	    if 内容.名称=="明察秋毫" then
	    self.全场特效[内容.敌我][内容.名称].x=145
	    self.全场特效[内容.敌我][内容.名称].y=120
	    end
	else
	    self.全场特效[内容.敌我][内容.名称].x=723
	    self.全场特效[内容.敌我][内容.名称].y=494
	    if 内容.名称=="明察秋毫" then
	    self.全场特效[内容.敌我][内容.名称].x=765
	    self.全场特效[内容.敌我][内容.名称].y=453
	    end
	end
end
function 战斗类:开启星阵特效(星阵)
	if type(星阵)~="table" then
	    return
	end
	self.星阵特效={}
	self.星阵特效[1]={}
	self.星阵特效[2]={}
	for i=1,#星阵 do
		if self.战斗单位[星阵[i].编号].敌我==1 then
		    self.星阵特效[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效[i].x=全局游戏宽度/2+200
			self.星阵特效[i].y=qz(全局游戏高度/2)--380--每次加100
			self.星阵特效[i].方向=1
		else
			self.星阵特效[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效[i].x=全局游戏宽度/2-200
			self.星阵特效[i].y=qz(全局游戏高度/2)
			self.星阵特效[i].方向=0
		end
	end
	self.星阵计时=os.time()-1
end
function 战斗类:开启星阵特效1(星阵)
	if type(星阵)~="table" then
	    return
	end
	self.星阵特效1={}
	self.星阵特效1[1]={}
	self.星阵特效1[2]={}
	for i=1,#星阵 do
		if self.战斗单位[星阵[i].编号].敌我==1 then
		    self.星阵特效1[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效1[i].x=全局游戏宽度/2+200
			self.星阵特效1[i].y=qz(全局游戏高度/2)--380--每次加100
			self.星阵特效1[i].方向=1
		else
			self.星阵特效1[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效1[i].x=全局游戏宽度/2-200
			self.星阵特效1[i].y=qz(全局游戏高度/2)
			self.星阵特效1[i].方向=0
		end
	end
	self.星阵计时1=os.time()-1
end
function 战斗类:开启星阵特效2(星阵)
	if type(星阵)~="table" then
	    return
	end
	self.星阵特效2={}
	self.星阵特效2[1]={}
	self.星阵特效2[2]={}
	for i=1,#星阵 do
		if self.战斗单位[星阵[i].编号].敌我==1 then
		    self.星阵特效2[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效2[i].x=全局游戏宽度/2+200
			self.星阵特效2[i].y=qz(全局游戏高度/2)--380--每次加100
			self.星阵特效2[i].方向=1
		else
			self.星阵特效2[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效2[i].x=全局游戏宽度/2-200
			self.星阵特效2[i].y=qz(全局游戏高度/2)
			self.星阵特效2[i].方向=0
		end
	end
	self.星阵计时2=os.time()-1
end
function 战斗类:开启星阵特效3(星阵)
	if type(星阵)~="table" then
	    return
	end
	self.星阵特效3={}
	self.星阵特效3[1]={}
	self.星阵特效3[2]={}
	for i=1,#星阵 do
		if self.战斗单位[星阵[i].编号].敌我==1 then
		    self.星阵特效3[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效3[i].x=全局游戏宽度/2+200
			self.星阵特效3[i].y=qz(全局游戏高度/2)--380--每次加100
			self.星阵特效3[i].方向=1
		else
			self.星阵特效3[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效3[i].x=全局游戏宽度/2-200
			self.星阵特效3[i].y=qz(全局游戏高度/2)
			self.星阵特效3[i].方向=0
		end
	end
	self.星阵计时3=os.time()
end
function 战斗类:开启星阵特效4(星阵)
	if type(星阵)~="table" then
	    return
	end
	self.星阵特效4={}
	self.星阵特效4[1]={}
	self.星阵特效4[2]={}
	for i=1,#星阵 do
		if self.战斗单位[星阵[i].编号].敌我==1 then
		    self.星阵特效4[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效4[i].x=全局游戏宽度/2+200
			self.星阵特效4[i].y=qz(全局游戏高度/2)--380--每次加100
			self.星阵特效4[i].方向=1
		else
			self.星阵特效4[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效4[i].x=全局游戏宽度/2-200
			self.星阵特效4[i].y=qz(全局游戏高度/2)
			self.星阵特效4[i].方向=0
		end
	end
	self.星阵计时4=os.time()-1
end
function 战斗类:开启星阵特效5(星阵)
	if type(星阵)~="table" then
	    return
	end
	self.星阵特效5={}
	self.星阵特效5[1]={}
	self.星阵特效5[2]={}
	for i=1,#星阵 do
		if self.战斗单位[星阵[i].编号].敌我==1 then
		    self.星阵特效5[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效5[i].x=全局游戏宽度/2+200
			self.星阵特效5[i].y=qz(全局游戏高度/2)--380--每次加100
			self.星阵特效5[i].方向=1
		else
			self.星阵特效5[i].特效=tp:载入特效(星阵[i].名称)
		    self.星阵特效5[i].x=全局游戏宽度/2-200
			self.星阵特效5[i].y=qz(全局游戏高度/2)
			self.星阵特效5[i].方向=0
		end
	end
	self.星阵计时5=os.time()-1
end
--天演策
function 战斗类:设置特殊技能(内容)
	--	self.特殊主动技能[#self.特殊主动技能+1]={}
	--	self.特殊主动技能[#self.特殊主动技能].名称=内容.名称
	--	self.特殊主动技能[#self.特殊主动技能].等级=内容.等级
	--	self.特殊主动技能[#self.特殊主动技能].冷却回合=内容.冷却时间
	--	self.特殊主动技能[#self.特殊主动技能].冷却结束=0
	--	local 技能数据=取天演策技能(内容.名称,内容.等级)
	--	self.特殊主动技能[#self.特殊主动技能].介绍=技能数据.描述
	--	local 资源包=引擎.取大话技能(内容.名称)
	--	self.特殊主动技能[#self.特殊主动技能].图标=tp.资源:载入(资源包[6],"网易WDF动画",资源包[4])
	end

	function 战斗类:置特殊技能冷却(内容)
	--	if #self.特殊主动技能>=1 then
	--		for i=1,#self.特殊主动技能 do
	--	    	if self.特殊主动技能[i].名称==内容.名称 then
	--				self.特殊主动技能[i].冷却结束=self.回合数+self.特殊主动技能[i].冷却回合
	--	    	end
	--	    end
	--	end
	end
function 战斗类:添加双管齐下特效(内容)
	self.双管齐下特效=tp:载入特效("双管齐下")
end


function 战斗类:设置命令回合(数据)
  self.回合数=self.回合数+1
  self.战斗指令:更新类型(数据)
  self.进程="命令"
  写入战斗状态探针("战斗类1 设置命令回合 回合=" .. tostring(self.回合数) .. " 单位数=" .. tostring(type(数据) == "table" and #数据 or -1) .. " 进程=" .. tostring(self.进程))
 -- print(时间)
 -- if tp.当前地图==1732 then
 --  self.命令数据={计时=时间-60,分=9,秒=0}
 -- else
  self.命令数据={计时=时间,分=6,秒=0}
 --end

end

function 战斗类:是否开启自动()
  for n=1,#self.战斗单位 do
    if self.战斗单位[n].数据.自动战斗 and self.战斗单位[n].数据.类型=="角色" and self.战斗单位[n].数据.id==tp.队伍[1].数字id then
		self.自动开关=true
    end
  end
end
function 战斗类:清空残留数据()
	self.执行流程=0
	self.进程="等待"
	self.显示一位=0
	self.全场特效={}
	self.全场特效[1]={}
	self.全场特效[2]={}
	self.宝石光效={}
	self.全屏法术动画={}
	self.明察秋毫={}
	self.回合数=0
	self.战斗单位={}
	self.观战模式=false
	self.战斗类型=0
	self.特殊主动技能={}
end
function 战斗类:加载单位(数据,观战)
	self.战斗单位[#self.战斗单位+1]=战斗单位类1()
	self.战斗单位[#self.战斗单位]:创建单位(数据,self.队伍id,#self.战斗单位)
	if #self.战斗单位==self.单位总数 then
    if tp ~= nil and tp.资源 ~= nil then
	    self.战斗背景=加载战斗背景资源(tp.资源, tp.当前地图) or self.战斗背景
	end
	local 主角名称 = "少侠"
	if tp ~= nil and tp.队伍 ~= nil and tp.队伍[1] ~= nil and tp.队伍[1].名称 ~= nil then
		主角名称 = tp.队伍[1].名称
	end
	发送数据(5501,{名称=主角名称})
	if 	type(tp.招募信息) == "table" then ------------- 加招募
	for n = 1,#tp.招募信息 do ------------- 加招募
	发送数据(5501,{名称=tp.招募信息[n]}) ------------- 加招募
	end ------------- 加招募
	end ------------- 加招募
	self:是否开启自动()
	self.战斗类型=数据.战斗类型
	end
	if 观战~= nil then
	self.观战模式=true
	end
end

function 战斗类:设置战斗流程(内容)
  self.战斗流程=内容
  ---
  for n=1,#self.战斗流程 do
    if self.战斗流程~=nil and self.战斗流程[n]~=nil then
      self.战斗流程[n].执行=false
      self.战斗流程[n].允许=false
    end
  end
  if #self.战斗流程 > 0 and type(self.战斗流程[1]) == "table" then
    写入战斗状态探针("战斗类1 设置战斗流程 数量=" .. tostring(#self.战斗流程) .. " 首流程=" .. tostring(self.战斗流程[1].流程) .. " 攻击方=" .. tostring(self.战斗流程[1].攻击方) .. " 提示类型=" .. tostring(self.战斗流程[1].提示 ~= nil and self.战斗流程[1].提示.类型 or "nil"))
  else
    写入战斗状态探针("战斗类1 设置战斗流程 数量=" .. tostring(#self.战斗流程))
  end
  --table.print(self.战斗流程)
  if #self.战斗流程==0 then
    self.进程="等待"
    发送数据(5503)
    return
  end
 self.进程="计算"
 if self.战斗流程[1] ~= nil then
   if self.战斗流程[1].提示 == nil or self.战斗流程[1].提示.允许 == false or self.战斗流程[1].可以执行 == nil then
     self.战斗流程[1].可以执行 = true
   end
   local 攻击方单位 = self.战斗单位[self.战斗流程[1].攻击方]
   if self.战斗流程[1].可以执行 and 攻击方单位 ~= nil and 攻击方单位.特技内容开关 == false then
     self.战斗流程[1].允许 = true
     self.执行流程 = self.战斗流程[1].流程
     self.进程 = "执行"
     写入战斗状态探针("战斗类1 设置战斗流程后直接进入执行 流程=" .. tostring(self.执行流程) .. " 攻击方=" .. tostring(self.战斗流程[1].攻击方))
   end
 end
end

function 战斗类:鬼魂复活(内容)
  self.战斗单位[内容.id].停止更新=false
  self.战斗单位[内容.id]:换动作("待战")
  self.战斗单位[内容.id]:设置掉血(内容.气血,2)
end

function 战斗类:取消状态(内容)
  	self.战斗单位[内容.id].状态特效[内容.名称]=nil
  	if  内容.名称=="隐身" then
    	self.战斗单位[内容.id]:取消变相()
	elseif 内容.名称=="如有神助"  then
    	self.战斗单位[内容.id]:恢复模型()
  	end
end

function 战斗类:刷新阵法位置(敌我)
	-- self.敌方位置={
	-- [5]={["x"]=260,["y"]=135+全局游戏y差/5},
	-- [3]={["x"]=220,["y"]=215+全局游戏y差/5*2},
	-- [1]={["x"]=180,["y"]=295+全局游戏y差/5*3},
	-- [2]={["x"]=140,["y"]=375+全局游戏y差/5*4},
	-- [4]={["x"]=100,["y"]=455+全局游戏y差/5*5},
	-- [10]={["x"]=355+全局游戏x差/2*0.3,["y"]=175+全局游戏y差/5},
	-- [8]={["x"]=315+全局游戏x差/2*0.3,["y"]=255+全局游戏y差/5*2},
	-- [6]={["x"]=275+全局游戏x差/2*0.3,["y"]=335+全局游戏y差/5*3},
	-- [7]={["x"]=235+全局游戏x差/2*0.3,["y"]=415+全局游戏y差/5*4},
	-- [9]={["x"]=195+全局游戏x差/2*0.3,["y"]=495+全局游戏y差/5*5},
	-- }
	local 布局 = 取战斗布局参数(self.战斗背景)
	local 敌方基础位置 = {
		[5]={x=245,y=115},
		[3]={x=205,y=205},
		[1]={x=165,y=295},
		[2]={x=125,y=385},
		[4]={x=85,y=475},
		[10]={x=355,y=155},
		[8]={x=315,y=245},
		[6]={x=275,y=335},
		[7]={x=235,y=425},
		[9]={x=195,y=515},
	}
	self.敌方位置={}
	for 编号, 坐标 in pairs(敌方基础位置) do
		local x, y = 适配战斗坐标(坐标.x, 坐标.y, 布局)
		self.敌方位置[编号] = {x = x, y = y}
	end
	-- self.我方位置={
	-- [5]={["x"]=355+380+全局游戏x差,["y"]=175+20+全局游戏y差/5},
	-- [3]={["x"]=315+380+全局游戏x差,["y"]=255+20+全局游戏y差/5*2},
	-- [1]={["x"]=275+380+全局游戏x差,["y"]=335+20+全局游戏y差/5*3},
	-- [2]={["x"]=235+380+全局游戏x差,["y"]=415+20+全局游戏y差/5*4},
	-- [4]={["x"]=195+380+全局游戏x差,["y"]=495+20+全局游戏y差/5*5},
	-- [10]={["x"]=260+380+全局游戏x差*0.7,["y"]=135+20+全局游戏y差/5},
	-- [8]={["x"]=220+380+全局游戏x差*0.7,["y"]=215+20+全局游戏y差/5*2},
	-- [6]={["x"]=180+380+全局游戏x差*0.7,["y"]=295+20+全局游戏y差/5*3},
	-- [7]={["x"]=140+380+全局游戏x差*0.7,["y"]=375+20+全局游戏y差/5*4},
	-- [9]={["x"]=100+380+全局游戏x差*0.7,["y"]=455+20+全局游戏y差/5*5},
	-- }
	local 我方基础位置 = {
		[5]={x=715,y=175},
		[3]={x=675,y=265},
		[1]={x=635,y=355},
		[2]={x=595,y=445},
		[4]={x=555,y=535},
		[10]={x=605,y=135},
		[8]={x=565,y=225},
		[6]={x=525,y=315},
		[7]={x=485,y=405},
		[9]={x=445,y=495},
	}
	self.我方位置={}
	for 编号, 坐标 in pairs(我方基础位置) do
		local x, y = 适配战斗坐标(坐标.x, 坐标.y, 布局)
		self.我方位置[编号] = {x = x, y = y}
	end
	if 敌我 then
	  return self.我方位置
	elseif not 敌我 then
	  return self.敌方位置
	end
end

function 战斗类:更新(dt,x,y)
	self._右键已处理 = false
	if 引擎 ~= nil and 引擎.鼠标弹起 ~= nil and 引擎.鼠标弹起(右键) then
		for n=1,#self.战斗单位 do
			local 单位 = self.战斗单位[n]
			if 单位 ~= nil and 单位.右键补满血法 ~= nil and 单位:右键补满血法(x,y) then
				self._右键已处理 = true
				break
			end
		end
	end
	if self._调试最近进程 ~= self.进程 then
		写入战斗状态探针("战斗类1 更新入口 进程=" .. tostring(self.进程) .. " 流程数=" .. tostring(type(self.战斗流程) == "table" and #self.战斗流程 or -1))
		self._调试最近进程 = self.进程
	end
	for n=#self.战斗单位,1,-1 do
		self.战斗单位[n]:更新(dt)
	end

	if self.进程=="命令" then
		self.战斗指令:更新(dt,x,y)
	end
	if self.进程=="计算" and self.战斗流程~=nil and self.战斗流程[1]~=nil then
		if self.战斗流程[1].允许==false then
			if self.战斗流程[1].提示==nil or self.战斗流程[1].提示.允许==false  then
			self.战斗流程[1].可以执行=true
			elseif self.战斗流程[1].可以执行==nil then
				if self.战斗流程[1].特技名称==nil  then
					-- if self.战斗流程[1].提示.允许 then
					-- self:添加战斗提醒文字(self.战斗流程[1].提示.名称)
					-- end
				end
				self.战斗流程[1].可以执行=true
			end
		end
		if self.战斗流程[1]._探针已记 ~= true then
			local 攻击方单位 = self.战斗单位[self.战斗流程[1].攻击方]
			写入战斗状态探针("战斗类1 计算阶段 首流程=" .. tostring(self.战斗流程[1].流程) .. " 可以执行=" .. tostring(self.战斗流程[1].可以执行) .. " 攻击方存在=" .. tostring(攻击方单位 ~= nil) .. " 特技开关=" .. tostring(攻击方单位 ~= nil and 攻击方单位.特技内容开关 or "nil"))
			self.战斗流程[1]._探针已记 = true
		end
		if self.战斗流程[1].可以执行 and self.战斗单位[self.战斗流程[1].攻击方] ~= nil and self.战斗单位[self.战斗流程[1].攻击方].特技内容开关==false then
		self.战斗流程[1].允许=true
		self.执行流程=self.战斗流程[1].流程
		--self.战斗单位[self.战斗流程[1].攻击方].喊话:写入(self.战斗单位[self.战斗流程[1].攻击方],self.战斗单位[self.战斗流程[1].攻击方].动画.动画,"战斗流程"..self.执行流程)
		self.进程="执行"
		写入战斗状态探针("战斗类1 进入执行 流程=" .. tostring(self.执行流程) .. " 攻击方=" .. tostring(self.战斗流程[1].攻击方))
		end
  elseif self.进程=="执行" then

    self:流程更新()

  end
end

function 战斗类:流程更新()
	if self.战斗流程[1]==nil then
		return
	end

	--print(self.执行流程)
	if self.执行流程==1 then --and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:取状态2() and self.战斗单位[self.战斗流程[1].攻击方]:取状态2()
		if self.战斗单位[self.战斗流程[1].攻击方].模型=="龙兔"  and (self.战斗流程[1].连击==nil or self.战斗流程[1].连击==1) then
			self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("龙兔起跳",0.02,{x=0,y=-13})
			self.战斗单位[self.战斗流程[1].攻击方].水中探月=true
			if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
				self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
			end
			    self.执行流程=1.3
		elseif self.战斗流程[1].连击~=nil and self.战斗流程[1].连击>1 then
			self.执行流程=1.1
		elseif self.战斗流程[1].攻击特效~=nil then
			self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效(self.战斗流程[1].攻击特效)
			if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
				self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
			end
			self.执行流程=1.2
		else
			self.战斗单位[self.战斗流程[1].攻击方].移动开关=true
			if self.战斗流程[1].保护数据~=nil then
			self.战斗单位[self.战斗流程[1].攻击方].移动坐标.x,self.战斗单位[self.战斗流程[1].攻击方].移动坐标.y=self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.x,self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.y
			else
			self.战斗单位[self.战斗流程[1].攻击方].移动坐标.x,self.战斗单位[self.战斗流程[1].攻击方].移动坐标.y=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.x,self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.y
			end
			self.执行流程=2
		end
		self.显示一位=self.战斗流程[1].攻击方
	elseif self.执行流程==1.1  and self.战斗单位[self.战斗流程[1].攻击方].动作~="攻击"then
			self.战斗单位[self.战斗流程[1].攻击方].移动开关=true
			if self.战斗流程[1].保护数据~=nil then
			self.战斗单位[self.战斗流程[1].攻击方].移动坐标.x,self.战斗单位[self.战斗流程[1].攻击方].移动坐标.y=self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.x,self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.y
			else
			self.战斗单位[self.战斗流程[1].攻击方].移动坐标.x,self.战斗单位[self.战斗流程[1].攻击方].移动坐标.y=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.x,self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.y
			end
		self.执行流程=2
	elseif self.执行流程==1.2 then
		js=js+1
		if js>=2 then
		   js=0
			self.执行流程=1.1
			if self.战斗流程[1].心猿~=nil then
				local 心猿=self.战斗流程[1].心猿
				local py组 = {[1]={x=100,y=20},[2]={x=-80,y=-20}}
				for i=1,#心猿 do
				  	local 位置=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].数据.位置
					local fx = self.战斗单位[心猿[i].目标].敌我
					if 位置 == self.战斗单位[心猿[i].目标].数据.位置 - 5 then
						if fx==1 then
							fx=2
						else
							fx=1
						end
					end
					self.战斗单位[心猿[i].目标]:添加攻击特效("闪现",0.014,py组[fx])
				end
			end
		end
	elseif self.执行流程==1.3 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then
		self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
		self.战斗单位[self.战斗流程[1].攻击方].移动开关=false
		self.战斗单位[self.战斗流程[1].攻击方].显示xy.x=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.x+50
		self.战斗单位[self.战斗流程[1].攻击方].显示xy.y=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.y+10
		self.执行流程=2
	elseif self.执行流程==2 and self.战斗单位[self.战斗流程[1].攻击方].移动开关==false then
		if self.战斗流程[1].保护数据==nil then
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("攻击",true,nil,self.战斗流程[1].添加状态,self.战斗流程[1].取消状态,self.战斗流程[1].结尾气血,nil,self.战斗流程[1].连击)
			if self.战斗单位[self.战斗流程[1].攻击方].类型=="bb" then
			self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.05)
			else
			self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.07)
			end
			if self.战斗流程[1].连击~=nil then
				self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.02)
			end
			self.执行流程=3
		else
			self.执行流程=10
		end
	elseif self.执行流程==3 then
		if self.战斗流程[1].躲避 then
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:开启躲避()
			self.执行流程=7
		else
			for n=1,#self.战斗流程[1].挨打方 do
				if self.战斗流程[1].挨打方[n].挨打方~=self.战斗流程[1].攻击方 then
				    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("挨打",nil,true,nil)
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:开启击退(self.战斗流程[1].挨打方[n].死亡)
				else
					if self.战斗流程[1].挨打方[n].死亡~=0 then
						-- if self.战斗流程[1].反震伤害==nil then
							-- self.战斗流程[1].反震伤害=0
							self.战斗流程[1].反震死亡=self.战斗流程[1].挨打方[n].死亡
						-- end
					end
				end
				if n==1 then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加怨气(1)
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害,self.战斗流程[1].挨打方[n].伤害类型,nil,self.战斗流程[1].神掌)
					if self.战斗流程[1].浩然正气~=nil then
						self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("浩然正气")
						self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].浩然伤害,1)
					end
					if self.战斗流程[1].取之有道~=nil then
						self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("六翅毒蝉")
						self.战斗单位[self.战斗流程[1].取之有道.挨打方]:设置掉血(self.战斗流程[1].取之有道.气血,2)
						if self.战斗流程[1].取之有道.复活==true then
							self.战斗单位[self.战斗流程[1].取之有道.挨打方]:复活()
							self.战斗单位[self.战斗流程[1].取之有道.挨打方]:解除异常状态()
						end
					    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].取之有道.伤害,1)
					end
				else
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害,self.战斗流程[1].挨打方[n].伤害类型)
				end
				if type(self.战斗流程[1].挨打方[n].特效)=="table" then
				   for i=1,#self.战斗流程[1].挨打方[n].特效 do
				   	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].特效[i])
				   end
				end

				if self.战斗流程[1].挨打方[n].附仙法攻击~=nil then
				 self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].仙法伤害,self.战斗流程[1].挨打方[n].仙法伤害类型)
				 self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].仙法,0.05)
				end
				if self.战斗流程[1].挨打方[n].庇护~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].庇护.单位]:设置掉血(self.战斗流程[1].挨打方[n].庇护.气血,1,self.战斗流程[1].挨打方[n].庇护.死亡)
				end
				if self.战斗流程[1].挨打方[n].黑龙珠~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].黑龙珠.挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[n].黑龙珠.伤害,1)
				end
				if self.战斗流程[1].挨打方[n].雾里看花~=nil then
				    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态("雾里看花")
				end
				if self.战斗流程[1].挨打方[n].取消状态~=nil then
					for i=1,#self.战斗流程[1].挨打方[n].取消状态 do
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[i]]=nil
					end
				end
				if self.战斗流程[1].挨打方[n].掉篮~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[n].掉篮,1)
					self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].掉篮琉璃塔伤害,1)
				end

				if self.战斗流程[1].挨打方[n].增加状态~=nil then
					for i=1,#self.战斗流程[1].挨打方[n].增加状态 do
						self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].增加状态[i])
						if self.战斗流程[1].挨打方[n].增加状态[i]=="作茧自缚" then
						   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("待战",true)
						end
					end
				end

				if self.战斗流程[1].挨打方[n].附震慑攻击~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].附震慑伤害,1)
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].震慑,0.05)
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[n].附震慑掉篮,1)
					self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].附震慑琉璃塔伤害,1)
			    end
			    if self.战斗流程[1].挨打方[n].赤胆忠魂~=nil then
			    	local py组 = {[1]={x=90,y=20},[2]={x=-80,y=-20}}
			    	local 方向 = {2,nil}
			    	local fx = self.战斗单位[self.战斗流程[1].攻击方].敌我
			    	local 加速 = 0.018
			    	if self.战斗流程[1].连击~=nil then 加速=0.034 end
	            	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加攻击特效("赤胆忠魂",加速,py组[fx],nil,nil,nil,方向[fx])
				end
			    if self.战斗流程[1].挨打方[n].隔山==true then
	            	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("隔山打牛")
				end
				if self.战斗流程[1].挨打方[n].添加状态~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].添加状态)
				end
				if self.战斗流程[1].挨打方[n].强制气血~=nil then
				   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:同步气血魔法(self.战斗流程[1].挨打方[n].强制气血,1)
				end
			end

			if self.战斗流程[1].心猿~=nil then
				local 心猿=self.战斗流程[1].心猿
				local sj = 0.033
				if self.战斗流程[1].连击~=nil then
					sj = 0.082
				end
				for i=1,#心猿 do
				  local 攻击=心猿[i].战斗
				  if #self.战斗单位[心猿[i].目标].大圣特效==0 then
				  	local 位置=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].数据.位置
					local fx = self.战斗单位[心猿[i].目标].敌我
					if 位置 == self.战斗单位[心猿[i].目标].数据.位置 - 5 then
						if fx==1 then
							fx=2
						else
							fx=1
						end
					end
					self.战斗单位[心猿[i].目标]:添加大圣特效(sj,fx)
					self.战斗单位[心猿[i].目标].大圣特效控制={动作=攻击,开始=1}
				  elseif 攻击==2 then
				  	self.战斗单位[心猿[i].目标].大圣特效控制.动作=2
				  	self.战斗单位[心猿[i].目标].大圣特效控制.开始=1
				  end
				end
			end

			if self.战斗流程[1].方向~=nil then--0背后1是向左2是正常3是向右边
				local py组 = {[0]={x=-100,y=-100},[1]={x=100,y=-100},[2]={x=80,y=50},[3]={x=-100,y=100},}
			    self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加攻击特效("剑荡四方",0.008,py组[self.战斗流程[1].方向],nil,nil,nil,self.战斗流程[1].方向)
			    self.战斗单位[self.战斗流程[1].攻击方].水中探月=true
			    if self.战斗流程[1].剑意~=nil then
			    self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("剑意",nil,nil,nil,nil,self.战斗流程[1].方向)
				end
			end

			if self.战斗流程[1].吸血伤害~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("慈乌反哺")
				self.战斗单位[self.战斗流程[1].吸血伤害.挨打方]:设置掉血(self.战斗流程[1].吸血伤害.气血,2)
				if self.战斗流程[1].吸血伤害.复活==true then
					self.战斗单位[self.战斗流程[1].吸血伤害.挨打方]:复活()
					self.战斗单位[self.战斗流程[1].吸血伤害.挨打方]:解除异常状态()
				end
			end
			if self.战斗流程[1].吸蓝伤害~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("反哺之私")
				self.战斗单位[self.战斗流程[1].吸蓝伤害.挨打方]:设置掉蓝(self.战斗流程[1].吸蓝伤害.魔法,2)
			end

			if self.战斗流程[1].碧血丹心~=nil then
			    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].碧血丹心.伤害,1)
			end
			if self.战斗流程[1].反震伤害~=nil then
			    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].反震伤害,1)
			end

			if self.战斗流程[1].偷钱~=nil then
				self.战斗单位[self.战斗流程[1].偷钱.喊话].喊话:写入(self.战斗单位[self.战斗流程[1].偷钱.喊话],self.战斗单位[self.战斗流程[1].偷钱.喊话].动画.动画,self.战斗流程[1].偷钱.内容)
			end

			if self.战斗流程[1].反震死亡==1 or self.战斗流程[1].反震死亡==2 then
			    self.执行流程=3.1
			elseif self.战斗流程[1].反震死亡==false then
				self.执行流程=6
			else
				if self.战斗流程[1].方向~=nil then
					self.执行流程=3.3
				else
					self.执行流程=17
				end
			end
		end
	elseif self.执行流程==3.1 then--and self.战斗单位[self.战斗流程[1].攻击方].动作~="攻击"
		self.战斗单位[self.战斗流程[1].攻击方]:死亡处理1(self.战斗流程[1].反震死亡)
		self.执行流程=3.2
	elseif self.执行流程==3.2 then
		js=js+1
		if js>=30 then
		   js=0
		   if self.战斗流程[1].被攻击释法~=nil then
				self.执行流程=23
				self.战斗流程[1].返回=false
			else
				self.执行流程=6
			end
			if self.战斗流程[1].心猿~=nil then
				local 心猿=self.战斗流程[1].心猿
				for i=1,#心猿 do
					self.战斗单位[心猿[i].目标].大圣特效控制.动作=3
				end
			end
		end
	elseif self.执行流程==3.3 then
		if #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].攻击特效==0 then
		self.执行流程=17
		end
	elseif self.执行流程==3.4  then
		if self.战斗流程[1].改变最大气血~=nil then
			self.战斗单位[self.战斗流程[1].改变最大气血.目标].最大气血=self.战斗流程[1].改变最大气血.最大气血
			self.战斗单位[self.战斗流程[1].改变最大气血.目标]:设置掉血(self.战斗流程[1].改变最大气血.气血,2)
		end
    	self.执行流程=21
	elseif self.执行流程==4  then--and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:取状态2()
		if self.战斗流程[1].返回 then
			self.战斗单位[self.战斗流程[1].攻击方].返回开关=true
			self.战斗单位[self.战斗流程[1].攻击方].移动坐标.x,self.战斗单位[self.战斗流程[1].攻击方].移动坐标.y=self.战斗单位[self.战斗流程[1].攻击方].初始xy.x,self.战斗单位[self.战斗流程[1].攻击方].初始xy.y
			self.执行流程=5
		else
			self.执行流程=6
		end
	elseif self.执行流程==5 and self.战斗单位[self.战斗流程[1].攻击方]:取状态2() then
		self.战斗单位[self.战斗流程[1].攻击方]:换方向(self.战斗单位[self.战斗流程[1].攻击方].初始方向)
		self.执行流程=6
	elseif self.执行流程==6 then
		self.显示一位=0
		for n=1,#self.战斗单位 do
			if #self.战斗流程==1 and self.战斗单位[n]:取状态3()==false then
				return
			end
		end
		table.remove(self.战斗流程,1)
		self.执行流程=0
		self.进程="计算"
		if #self.战斗流程==0 then
		self.进程="等待"
		发送数据(5503)
		end
	elseif self.执行流程==7 and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战"  then
		self.执行流程=4
	elseif self.执行流程==8  then
    	self.战斗单位[self.战斗流程[1].攻击方].喊话:写入(self.战斗单位[self.战斗流程[1].攻击方],self.战斗单位[self.战斗流程[1].攻击方].动画.动画,self.战斗流程[1].喊话)
		self.战斗流程[1].时间=os.time()
		if self.战斗流程[1].跳过==true then
			self.执行流程=6
		else
			self.执行流程=8.1
		end
	elseif self.执行流程==8.1 and os.time()-self.战斗流程[1].时间>0.2 then
		self.执行流程=6
	elseif self.执行流程==9  and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作=="待战" and self.战斗单位[self.战斗流程[1].攻击方].动作~="挨打"  then
			self.战斗流程[1].反击伤害=nil
			self.执行流程=17
	elseif self.执行流程==10 then -- 保护
		self.战斗单位[self.战斗流程[1].保护数据.编号].移动开关=true
		self.战斗单位[self.战斗流程[1].保护数据.编号].移动上限=10
		self.战斗单位[self.战斗流程[1].保护数据.编号].移动坐标.x,self.战斗单位[self.战斗流程[1].保护数据.编号].移动坐标.y=self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.x,self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.y
		--self.战斗单位[self.战斗流程[1].保护数据.编号].显示xy.x,self.战斗单位[self.战斗流程[1].保护数据.编号].显示xy.y=self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.x,self.战斗单位[self.战斗流程[1].保护数据.被保护编号].显示xy.y
		--self.战斗单位[self.战斗流程[1].保护数据.编号]:添加攻击特效("保护")
		--self.战斗流程[1].保护数据=nil

		self.执行流程=11
	elseif self.执行流程==11 then -- 保护
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("攻击",true,nil,self.战斗流程[1].添加状态,self.战斗流程[1].取消状态,self.战斗流程[1].结尾气血,nil,self.战斗流程[1].连击)
		if self.战斗单位[self.战斗流程[1].攻击方].类型=="bb" then
		self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.05)
		else
		self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.07)
		end
		if self.战斗流程[1].连击~=nil then
			self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.02)
		end
		self.执行流程=3
	-- elseif self.执行流程==11 and self.战斗单位[self.战斗流程[1].保护数据.编号].移动开关==false then
	-- 	self.战斗单位[self.战斗流程[1].攻击方]:换动作("攻击",true,nil,nil,self.战斗流程[1].结尾气血)
	-- 	if self.战斗流程[1].挨打方[1].死亡~=nil then
	-- 	self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("攻击",0.11)
	-- 	end
	-- 	self.执行流程=12
	-- elseif self.执行流程==12 then
	-- 	if  self.战斗单位[self.战斗流程[1].攻击方]:取间隔() >= self.战斗单位[self.战斗流程[1].攻击方]:取中间()+self.战斗单位[self.战斗流程[1].攻击方].攻击帧  then
	-- 	self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:换动作(self.战斗流程[1].挨打方[1].动作,nil,true,self.战斗流程[1].挨打方[1].添加状态,self.战斗流程[1].挨打方[1].取消状态)
	-- 	self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:开启击退(self.战斗流程[1].挨打方[1].死亡)
	-- 	self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:设置掉血(self.战斗流程[1].挨打方[1].伤害,self.战斗流程[1].挨打方[1].伤害类型)
	-- 	self.战斗单位[self.战斗流程[1].保护数据.编号]:换动作("挨打",nil,true)
	-- 	self.战斗单位[self.战斗流程[1].保护数据.编号]:开启击退(self.战斗流程[1].保护数据.死亡)
	-- 	self.战斗单位[self.战斗流程[1].保护数据.编号]:设置掉血(self.战斗流程[1].保护数据.伤害,self.战斗流程[1].挨打方[1].伤害类型)
	-- 		for n=1,#self.战斗流程[1].挨打方[1].特效 do
	-- 		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加攻击特效(self.战斗流程[1].挨打方[1].特效[n])
	-- 		end
	-- 		if self.战斗流程[1].吸血伤害~=nil then
	-- 		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].吸血伤害,2)
	-- 		end
	-- 		self.执行流程=13
	-- 	end
	-- elseif self.执行流程==13 and self.战斗单位[self.战斗流程[1].攻击方]:取状态2() and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:取状态2() and self.战斗单位[self.战斗流程[1].保护数据.编号]:取状态2() then
	-- 	if self.战斗流程[1].保护数据.死亡~=nil then
	-- 	self.执行流程=4
	-- 	else
	-- 	self.执行流程=14
	-- 	end
	-- elseif self.执行流程==14 then
	-- 	self.战斗单位[self.战斗流程[1].保护数据.编号].返回开关=true
	-- 	self.战斗单位[self.战斗流程[1].保护数据.编号].移动坐标.x,self.战斗单位[self.战斗流程[1].保护数据.编号].移动坐标.y=self.战斗单位[self.战斗流程[1].保护数据.编号].初始xy.x,self.战斗单位[self.战斗流程[1].保护数据.编号].初始xy.y
	-- 	self.执行流程=15
	-- elseif self.执行流程==15 then
	-- 	self.执行流程=4
	elseif self.执行流程==16 then--技能消耗扣篮
		self.战斗单位[self.战斗流程[1].攻击方].魔法=self.战斗流程[1].魔法
		self.执行流程=6
	elseif self.执行流程==17 and self.战斗单位[self.战斗流程[1].攻击方]:取状态2()and self.战斗单位[self.战斗流程[1].攻击方].动作~="攻击"   then--(or (self.战斗流程[1].连击~=nil and self.战斗单位[self.战斗流程[1].攻击方].连击==nil ))
			if self.战斗流程[1].反击伤害~=nil then
			    self.执行流程=21
			elseif self.战斗流程[1].返回 then
				if self.战斗单位[self.战斗流程[1].攻击方].模型=="龙兔" then
				 	self.战斗单位[self.战斗流程[1].攻击方].水中探月=true
					self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("龙兔起跳",0.02)
					if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
					self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
					end
				 	self.执行流程=2006
				else
					self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
					self.战斗单位[self.战斗流程[1].攻击方].返回开关=true
					self.战斗单位[self.战斗流程[1].攻击方].移动坐标.x,self.战斗单位[self.战斗流程[1].攻击方].移动坐标.y=self.战斗单位[self.战斗流程[1].攻击方].初始xy.x,self.战斗单位[self.战斗流程[1].攻击方].初始xy.y
					self.执行流程=5
				end
				if self.战斗流程[1].保护数据~=nil then
					if self.战斗单位[self.战斗流程[1].保护数据.编号].气血>0 then
						self.战斗单位[self.战斗流程[1].保护数据.编号].返回开关=true
						self.战斗单位[self.战斗流程[1].保护数据.编号].移动上限=90
						self.战斗单位[self.战斗流程[1].保护数据.编号].移动坐标.x,self.战斗单位[self.战斗流程[1].保护数据.编号].移动坐标.y=self.战斗单位[self.战斗流程[1].保护数据.编号].初始xy.x,self.战斗单位[self.战斗流程[1].保护数据.编号].初始xy.y
					end
				end
				if self.战斗流程[1].心猿~=nil then
					local 心猿=self.战斗流程[1].心猿
					for i=1,#心猿 do
						self.战斗单位[心猿[i].目标].大圣特效控制.动作=3
					end
				end
			else
				self.执行流程=6
			end

	elseif self.执行流程==17.1 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0 then
		self.战斗单位[self.战斗流程[1].攻击方].显示xy.x,self.战斗单位[self.战斗流程[1].攻击方].显示xy.y=self.战斗单位[self.战斗流程[1].攻击方].初始xy.x,self.战斗单位[self.战斗流程[1].攻击方].初始xy.y
		self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
		self.执行流程=6
	 elseif self.执行流程==19 then
	 	if #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then
	 		self.战斗流程[1].返回=true
	 	    self.执行流程=17
	 	end
	elseif self.执行流程==20 then
		if self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="攻击" then
		self.执行流程=4
		end
	elseif self.执行流程==21 and  self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="挨打" and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="攻击" then --反击
		local fj = self.战斗流程[1].反击伤害[1]
		if fj~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:换动作("攻击",true)
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动画:置帧率("攻击",0.04)
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("挨打",true)
			self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(fj.反击伤害,fj.伤害类型)
			if fj.反击特效~=nil then
				self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(fj.反击特效,0.05)
			end
			if #self.战斗流程[1].反击伤害==1 then
			    self.战斗单位[self.战斗流程[1].攻击方]:开启击退(self.战斗流程[1].反击死亡)
			end
			table.remove(self.战斗流程[1].反击伤害,1)
		else
			self.执行流程=22
		end
	elseif self.执行流程==22 and  self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="攻击"  then --反击
		if self.战斗流程[1].反击死亡~=0 then
			if self.战斗流程[1].被攻击释法~=nil then
				self.执行流程=23
			else
				self.执行流程=6
			end
			if self.战斗流程[1].心猿~=nil then
				local 心猿=self.战斗流程[1].心猿
				for i=1,#心猿 do
					self.战斗单位[心猿[i].目标].大圣特效控制.动作=3
				end
			end
		elseif self.战斗流程[1].返回==true then
			self.战斗流程[1].反击伤害=nil
			self.执行流程=17
		else
		    if self.战斗流程[1].被攻击释法~=nil then
				self.执行流程=23
			else
				self.执行流程=6
			end
		end
	elseif self.执行流程==23 then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:换动作("施法",true)
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动画:置帧率("施法",0.05)
		for i=1,#self.战斗流程[1].被攻击释法.目标 do
			self.战斗单位[self.战斗流程[1].被攻击释法.目标[i]]:添加法术特效(self.战斗流程[1].被攻击释法.法术)
			self.战斗单位[self.战斗流程[1].被攻击释法.目标[i]]:增加状态(self.战斗流程[1].被攻击释法.法术)
		end
		self.执行流程=23.1
	elseif self.执行流程==23.1 and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="施法"  then
		if self.战斗流程[1].返回==true then
			self.战斗流程[1].被攻击释法=nil
			self.执行流程=17
		else
		    self.执行流程=6
		end
	elseif self.执行流程==50 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil,self.战斗流程[1].挨打方[1].特效[1])
		self.执行流程=50.1
	elseif self.执行流程==50.1 and self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.当前帧> self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.结束帧 *0.75 then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效(self.战斗流程[1].挨打方[1].特效[1])
		if self.战斗流程[1].技能冷却~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:添加技能冷却(self.战斗流程[1].技能冷却.名称,self.战斗流程[1].技能冷却.回合,self.回合数)
		end
		self.执行流程=51
	elseif self.执行流程==51 and #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then
	    if self.战斗流程[1].挨打方[1].取消状态~=nil then
		    for i=1,#self.战斗流程[1].挨打方[1].取消状态 do
    			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].状态特效[self.战斗流程[1].挨打方[1].取消状态[i]]=nil
		    end
	    end
	    if self.战斗流程[1].回头是岸~=nil then
			self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("回头是岸")
			self.战斗单位[self.战斗流程[1].攻击方].回头是岸=true
		end
	    if self.战斗流程[1].挨打方[1].遗忘~=nil then
	    	self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:清除遗忘()
	    	for i=1,#self.战斗流程[1].挨打方[1].遗忘.遗忘 do
		    	self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加技能冷却(self.战斗流程[1].挨打方[1].遗忘.遗忘[i],self.回合数+self.战斗流程[1].挨打方[1].遗忘.回合,self.回合数,1)
	    	end
	    end
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:增加状态(self.战斗流程[1].挨打方[1].添加状态)
		self.执行流程=52
	elseif self.执行流程==52 and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		self.执行流程=6
	elseif self.执行流程==53 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil,self.战斗流程[1].挨打方[1].特效[1])
		if self.战斗流程[1].宝石特效~=nil then
		    self:添加宝石特效(self.战斗流程[1].宝石特效)
		end

		for n=1,#self.战斗流程[1].挨打方 do
			if 是否使用全屏法术(self.全屏法术, self.战斗流程[1].挨打方[n].特效[1]) then
				 self:置全屏特效(self.战斗流程[1].挨打方[n].特效[1])
			else
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].特效[1])
		    end
		end
		self.执行流程=54

	elseif self.执行流程==54 and self.战斗单位[self.战斗流程[1].攻击方].动作~="施法" then--#self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].取消状态~=nil then
			    for i=1,#self.战斗流程[1].挨打方[n].取消状态 do
        			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[i]]=nil
			    end
			end
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].特效[1])
			if self.战斗流程[1].挨打方[n].恢复气血~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].恢复气血,2)
			end
		end
		self.执行流程=55

	elseif self.执行流程==55 and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].掉血开关==false and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战"  then
		self.执行流程=6

	elseif self.执行流程==56 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil,self.战斗流程[1].挨打方[1].特效[1])
		if self.战斗流程[1].宝石特效~=nil then
		    self:添加宝石特效(self.战斗流程[1].宝石特效)
		end
		for n=1,#self.战斗流程[1].挨打方 do
		self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].特效[1])
		end
		if self.战斗流程[1].技能冷却~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:添加技能冷却(self.战斗流程[1].技能冷却.名称,self.战斗流程[1].技能冷却.回合,self.回合数)
		end
		self.执行流程=57

	elseif self.执行流程==57 and #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then
		for n=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].特效[1])
			if self.战斗流程[1].挨打方[n].恢复气血~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].恢复气血,2)
			end
			if self.战斗流程[1].挨打方[n].取消状态~=nil then
			    for i=1,#self.战斗流程[1].挨打方[n].取消状态 do
        			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[i]]=nil
			    end
			end
		end
		self.执行流程=58

	elseif self.执行流程==58 and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:取状态2() then
		self.执行流程=59

	elseif self.执行流程==59 and self.战斗单位[self.战斗流程[1].攻击方]:取状态2() then
		self.执行流程=6

	elseif self.执行流程==60 then
		if self.战斗流程[1].施法动作==nil then
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil,self.战斗流程[1].挨打方[1].特效[1])
		end
		if self.战斗流程[1].扣除怨气~=nil then
			self.战斗单位[self.战斗流程[1].攻击方]:减少怨气(self.战斗流程[1].扣除怨气)
		end
		for n=1,#self.战斗流程[1].挨打方 do
		self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].特效[1])
		end
		if self.战斗流程[1].技能冷却~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:添加技能冷却(self.战斗流程[1].技能冷却.名称,self.战斗流程[1].技能冷却.回合,self.回合数)
		end
		if self.战斗流程[1].解除冷却~=nil then
		   self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:清空技能冷却()
		end

		-- if self.战斗流程[1].解混乱~=nil then
		--    self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:清除混乱()
		-- end
		if self.战斗流程[1].扣除气血~=nil then
		self.执行流程=63
		else
		self.执行流程=61
		end

	elseif self.执行流程==61 and #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].解除控制~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:解除控制状态()
			end
			if self.战斗流程[1].挨打方[n].解遗忘~=nil then
			   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:清除遗忘()
			end
			if self.战斗流程[1].挨打方[n].解混乱~=nil then
			   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:清除混乱()
			end
			if self.战斗流程[1].挨打方[n].解除状态~=nil then
				for i=1,#self.战斗流程[1].挨打方[n].解除状态 do
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].解除状态[i]]=nil
				end
			end
			if self.战斗流程[1].挨打方[n].添加法宝状态~=nil then
			   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法宝状态(self.战斗流程[1].挨打方[n].添加法宝状态,self.战斗流程[1].挨打方[n].法宝参数)
			end



			if self.战斗流程[1].挨打方[n].恢复气血~=nil and self.战斗流程[1].挨打方[n].恢复气血> 0 then
				if self.战斗流程[1].挨打方[n].智能~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血2(self.战斗流程[1].挨打方[n].恢复气血,2)
				else
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].恢复气血,2)
				end

			end
			if self.战斗流程[1].挨打方[n].恢复魔法~=nil  then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].魔法=self.战斗流程[1].挨打方[n].恢复魔法
			end
			if self.战斗流程[1].挨打方[n].复活==true then
				if self.战斗流程[1].挨打方[n].解除异常==true then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:解除异常状态()
				end
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:复活()
			end
			if self.战斗流程[1].挨打方[n].添加状态~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].添加状态)
			end
		end
		self.执行流程=62
	elseif  self.执行流程==62 and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		self.执行流程=6
	elseif  self.执行流程==63 and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].扣除气血,1)
		self.执行流程=64

	elseif self.执行流程==64 and self.战斗单位[self.战斗流程[1].攻击方]:取状态2() then
		self.执行流程=61
	elseif self.执行流程==65 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true)
		self.执行流程=66
	elseif self.执行流程==66 then
		if self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.当前帧> self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.结束帧 *0.75 then
			self.执行流程=67
		end
	elseif self.执行流程==67 then--大隐于朝 添加隐身
		self.战斗单位[self.战斗流程[1].挨打方]:添加法术特效("隐身")
		self.战斗单位[self.战斗流程[1].攻击方].状态特效["隐身"]=nil
		self.战斗单位[self.战斗流程[1].攻击方]:取消变相()
		self.执行流程=68
	elseif self.执行流程==68 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.战斗单位[self.战斗流程[1].挨打方]:增加状态("隐身")
		self.执行流程=6
	elseif self.执行流程==68.1 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.战斗单位[self.战斗流程[1].挨打方]:增加状态("亢龙加攻")
		self.执行流程=6
	elseif self.执行流程==95 then--悬刃
		if self.战斗流程[1].气血~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].气血,1)
		end
		if self.战斗流程[1].魔法~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:设置掉蓝(self.战斗流程[1].魔法,1)
		end
		if self.战斗流程[1].特效~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(self.战斗流程[1].特效)
		end
		self.执行流程=96
	elseif self.执行流程==96 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.执行流程=6
	elseif self.执行流程==100 then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].气血,2)
		if self.战斗流程[1].复活==true then
			self.战斗单位[self.战斗流程[1].攻击方]:复活()
			self.战斗单位[self.战斗流程[1].攻击方]:解除异常状态()
		end
		if self.战斗流程[1].特效~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(self.战斗流程[1].特效)
		end
		self.执行流程=101
	elseif self.执行流程==101 and self.战斗单位[self.战斗流程[1].攻击方].掉血开关==false then
		self.执行流程=6
	elseif self.执行流程==102 then
		if self.战斗流程[1].气血~=nil then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].气血,1)
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("挨打",nil,true)
		self.战斗单位[self.战斗流程[1].攻击方]:开启击退(self.战斗流程[1].死亡)
		end
		if self.战斗流程[1].掉篮~=nil then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉蓝2(self.战斗流程[1].掉篮,1)
		end
		if self.战斗流程[1].受益方 ~= nil and #self.战斗流程[1].受益方 >0 then
			for i=1,#self.战斗流程[1].受益方 do
				if self.战斗流程[1].受益方[i] ~= nil then
				self.战斗单位[self.战斗流程[1].受益方[i].受益方]:设置掉血(self.战斗流程[1].受益方[i].伤害,2)
				end
			end
		end
		self.执行流程=103

	elseif self.执行流程==103 and self.战斗单位[self.战斗流程[1].攻击方]:取状态2() then
		self.执行流程=6

	elseif self.执行流程==104 then
		self.战斗单位[self.战斗流程[1].挨打方.挨打方]:设置掉血(self.战斗流程[1].气血,1)
		self.执行流程=105

	elseif self.执行流程==105 and self.战斗单位[self.战斗流程[1].挨打方.挨打方].掉血开关==false then
		if self.战斗流程[1].挨打方.死亡~=nil then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:死亡处理1(self.战斗流程[1].挨打方[1].死亡)
		self.执行流程=106
		else
		self.执行流程=6
		end

	elseif self.执行流程==106 and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].死亡开关==false then
		self.执行流程=6

	elseif self.执行流程==107  then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗单位[self.战斗流程[1].攻击方].气血,1)
		self.战斗单位[self.战斗流程[1].攻击方]:死亡处理1(1)
		self.执行流程=6

	elseif self.执行流程==108  then
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(self.战斗流程[1].特效)
		if self.战斗流程[1].挨打方[1].取消状态~=nil then
			for i=1,#self.战斗流程[1].挨打方[1].取消状态 do
			self.战斗单位[self.战斗流程[1].攻击方].状态特效[self.战斗流程[1].挨打方[1].取消状态[i]]=nil
			end
		end
		if self.战斗流程[1].魔法~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:设置掉蓝(self.战斗流程[1].魔法,2)
		end
		self.执行流程=109
	elseif self.执行流程==109 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0  then
		self.执行流程=6
	elseif self.执行流程==110 then
		self.战斗单位[self.战斗流程[1].攻击方]:添加怨气(3)
		self.执行流程=6








	elseif self.执行流程==200 then
		--table.print(self.战斗流程[1])
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].挨打方==nil or self.战斗流程[1].挨打方[n].挨打方==0 or self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]==nil then
			table.remove(self.战斗流程[1].挨打方,n)
			end
		end
		--(动作,复原,更新,添加状态,取消状态,结尾气血,法术,连击)
		if self.战斗流程[1].结尾气血~=nil and self.战斗流程[1].结尾气血~=0 then
		    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].结尾气血,1)
		end
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil,self.战斗流程[1].挨打方[1].特效[1])
		if self.战斗流程[1].宝石特效~=nil then
		    self:添加宝石特效(self.战斗流程[1].宝石特效)
		end
		if #self.战斗流程[1].挨打方 <= 0 then
		self.执行流程=6
		else
		self.执行流程=201
		end------------法术攻击开始

	elseif self.执行流程==201   then
		if self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.当前帧> self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.结束帧 *0.75 then
			if self.战斗流程[1].回头是岸~=nil then
			    self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("回头是岸")
			    self.战斗单位[self.战斗流程[1].攻击方].回头是岸=true
			end

			for n=1,#self.战斗流程[1].挨打方 do
				if self.战斗流程[1].挨打方[n].昆山玉碎~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("孟极撤回",0.02)
				end
				if self.战斗流程[1].挨打方[n].结尾气血~=nil and self.战斗流程[1].挨打方[n].结尾气血~=0 then
				self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].挨打方[n].结尾气血,1)
				end
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加怨气(2)
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].特效[1])
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("挨打",nil,true)
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:开启击退(self.战斗流程[1].挨打方[n].死亡)
				if self.战斗流程[1].挨打方[n].魔法伤害~=nil then
				    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[n].魔法伤害,1)
				end
				if self.战斗流程[1].挨打方[n].将军令~=nil then
				    self.战斗单位[self.战斗流程[1].挨打方[n].将军令.挨打方]:设置掉血(self.战斗流程[1].挨打方[n].将军令.伤害,1,self.战斗流程[1].挨打方[n].将军令.死亡)
				end
				if self.战斗流程[1].挨打方[n].黑龙珠~=nil then
				    self.战斗单位[self.战斗流程[1].挨打方[n].黑龙珠.挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[n].黑龙珠.伤害,1)
				end
				if self.战斗流程[1].扣蓝模式==nil then
					if self.战斗流程[1].挨打方[n].掉蓝~=nil then
					    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝(self.战斗流程[1].挨打方[n].掉蓝,1)
					end
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害,self.战斗流程[1].挨打方[n].类型)
				else
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝(self.战斗流程[1].挨打方[n].伤害,1)
				end
				if self.战斗流程[1].挨打方[n].加血方~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].加血方.编号]:设置掉血(self.战斗流程[1].挨打方[n].加血方.气血,2)
					if self.战斗流程[1].挨打方[n].加血方.复活==true then
					    self.战斗单位[self.战斗流程[1].挨打方[n].加血方.编号]:复活()
					    self.战斗单位[self.战斗流程[1].挨打方[n].加血方.编号]:解除异常状态()
					end
				end

				if self.战斗流程[1].挨打方[n].取消状态~=nil then
				    for i=1,#self.战斗流程[1].挨打方[n].取消状态 do
	        			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[i]]=nil
				    end
				end
				if self.战斗流程[1].挨打方[n].昆山玉碎~=nil then
					for i=1,#self.战斗流程[1].挨打方[n].昆山玉碎.目标 do
					    self.战斗单位[self.战斗流程[1].挨打方[n].昆山玉碎.目标[i].目标]:设置掉血(self.战斗流程[1].挨打方[n].昆山玉碎.伤害,1)
					    if i>1 then
					    	self.战斗单位[self.战斗流程[1].挨打方[n].昆山玉碎.目标[i].目标]:换动作("挨打",nil,true)
					    	self.战斗单位[self.战斗流程[1].挨打方[n].昆山玉碎.目标[i].目标]:开启击退(self.战斗流程[1].挨打方[n].昆山玉碎.目标[i].死亡)
					    	self.战斗单位[self.战斗流程[1].挨打方[n].昆山玉碎.目标[i].目标]:添加法术特效("孟极撤回",0.02)
					    end
					end
					--self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].昆山玉碎,1)
				end

				if self.战斗流程[1].挨打方[n].碧血丹心~=nil then
				    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].挨打方[n].碧血丹心.伤害,1,self.战斗流程[1].挨打方[n].碧血丹心.死亡)
				end
				if self.战斗流程[1].挨打方[n].强制气血~=nil then
				   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:同步气血魔法(self.战斗流程[1].挨打方[n].强制气血,1)
				end
				if self.战斗流程[1].挨打方[n].添加状态~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].添加状态)
				end

				if self.战斗流程[1].挨打方[n].反震伤害~=nil then
					--if self.战斗单位[self.战斗流程[1].攻击方].气血>0 then
				    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].挨打方[n].反震伤害.伤害,1,self.战斗流程[1].挨打方[n].反震伤害.死亡)

					--end
				end
			end
	  --     	for n=1,#self.战斗流程[1].挨打方 do

			-- end
	      	self.战斗流程[1]. 庇护气血 = 0
	      	self.战斗流程[1]. 庇护死亡 = 0
	      	self.战斗流程[1]. 庇护单位 = 0
	      	for i=1,#self.战斗流程[1].挨打方 do
	      	    if self.战斗流程[1].挨打方[i].庇护~=nil then
	      	        self.战斗流程[1].庇护气血=self.战斗流程[1].庇护气血+self.战斗流程[1].挨打方[i].庇护.气血
	      	        self.战斗流程[1].庇护单位=self.战斗流程[1].挨打方[i].庇护.单位
	      	        if self.战斗流程[1].挨打方[i].庇护.死亡~=0 then
	      	            self.战斗流程[1].庇护死亡=self.战斗流程[1].挨打方[i].庇护.死亡
	      	        end
	      	    end
	      	end
	      	if self.战斗流程[1].庇护气血>0 then
	      		self.执行流程=213
	      	else
	      	    self.执行流程=202
	      	end
		end

	elseif self.执行流程==202 then
		local 条件通过=#self.战斗流程[1].挨打方
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n] ~= nil and self.战斗流程[1].挨打方[n].挨打方 ~= nil and self.战斗单位[self.战斗流程[1].挨打方[n].挨打方] ~= nil and self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:取状态2() then
			条件通过=条件通过-1
			end
		end
		if 条件通过<=0 then
			if #self.战斗流程[1].挨打方==0 then
				self.执行流程=6
			else
				self.执行流程=203
			end

		end
	elseif self.执行流程==203 and #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].状态~=nil  then
				--print(self.战斗流程[1].挨打方[n].状态)
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].状态)
			end
		end
		self.执行流程=204
	elseif self.执行流程==204 then------------法术结束
			-- if self.战斗单位[self.战斗流程[1].攻击方].气血<=0 then
			--     self.战斗单位[self.战斗流程[1].攻击方]:死亡处理1(2)
			-- end
		self.执行流程=6


	elseif self.执行流程==205 then
		self:置全屏特效(self.战斗流程[1].挨打方[1].特效[1])
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true)
		self.执行流程=206

	elseif self.执行流程==206  and self.掉血流程==nil and  self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		self.执行流程=201

	elseif self.执行流程==207 then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:增加状态(self.战斗流程[1].挨打方[1].增加状态)
		self.执行流程=6
	elseif self.执行流程==209 then
	    self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil,self.战斗流程[1].挨打方[1].特效[1])
		if self.战斗流程[1].宝石特效~=nil then
		    self:添加宝石特效(self.战斗流程[1].宝石特效)
		end
		self.执行流程=209.1
	elseif self.执行流程==209.1 and self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.当前帧> self.战斗单位[self.战斗流程[1].攻击方].动画.动画.施法.结束帧 *0.75 then
	    for n=1,#self.战斗流程[1].挨打方 do
	      self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].特效[1])
	      if self.战斗流程[1].挨打方[n].特效[2]~=nil then
		      self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加攻击特效(self.战斗流程[1].挨打方[n].特效[2])
	      end
	    end
		if self.战斗流程[1].技能冷却~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:添加技能冷却(self.战斗流程[1].技能冷却.名称,self.战斗流程[1].技能冷却.回合,self.回合数)
		end
	    self.执行流程=210
	elseif self.执行流程==210 and #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then--self.战斗单位[self.战斗流程[1].攻击方].动作=="待战"
	    if self.战斗流程[1].回头是岸~=nil then
			self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("回头是岸")
			self.战斗单位[self.战斗流程[1].攻击方].回头是岸=true
		end
		for n=1,#self.战斗流程[1].挨打方 do
		    if self.战斗流程[1].挨打方[n].取消状态~=nil then
		    	for i=1,#self.战斗流程[1].挨打方[n].取消状态 do
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[i]]=nil
		    	end
		    end
		    if self.战斗流程[1].挨打方[n].遗忘~=nil then
		    	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:清除遗忘()
		    	for i=1,#self.战斗流程[1].挨打方[n].遗忘.遗忘 or 0 do
			    	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加技能冷却(self.战斗流程[1].挨打方[n].遗忘.遗忘[i],self.回合数+self.战斗流程[1].挨打方[n].遗忘.回合,self.回合数,1)
		    	end
	    	end
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].添加状态)
		end
		self.执行流程=6
	elseif self.执行流程==213  then
		js=js+1
		if js>=30 then
		self.战斗单位[self.战斗流程[1].庇护单位]:设置掉血(self.战斗流程[1].庇护气血,1,self.战斗流程[1].庇护死亡)
		js=0
		end
		if js==0 then
		 self.执行流程=202
		end
	elseif self.执行流程==300 then
		self:置全屏特效("抓捕")
		self.执行流程=301
	elseif self.执行流程==301 and #self.全屏法术动画==0 then
		if self.战斗流程[1].捕捉成功==true then
		   self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.x=全局游戏宽度+100
		   self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.y=全局游戏高度+100
		   if self.战斗类型==100001 then
			tp.提示:写入("#Y/恭喜你获得了"..self.战斗流程[1].名称.."#Y/作为你的召唤兽，好要好好养它嗷！")
		   end

		end
		self.执行流程=6


   ------------------------------400大话开始-------------------------------------------
	elseif self.执行流程==400 then
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("绝境逢生")
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].恢复气血~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].恢复气血,2)
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝(self.战斗流程[1].挨打方[n].恢复魔法,2)
			end
			if self.战斗流程[1].挨打方[n].复活~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:复活()
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:解除异常状态()
			end

		end

		self.执行流程=401
	elseif self.执行流程==401 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].扣除气血,1,1)
		self.执行流程=6
	elseif self.执行流程==405 then--双管齐下
		for n=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].气血,1)
		end
		self.执行流程=6
	elseif self.执行流程==406 then--双管齐下
	elseif self.执行流程==408 then--报复
		for n=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("报复")
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].气血,1)
			if self.战斗流程[1].挨打方[n].死亡~=0 then
			    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:死亡处理1(self.战斗流程[1].挨打方[n].死亡)
			end
		end
		self.执行流程=6
	elseif self.执行流程==411 then--回源
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("回源")
		if self.战斗流程[1].挨打方[1].魔法~=nil then
		   self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[1].魔法,2)
		end
		self.执行流程=6
	elseif self.执行流程==414 then--大隐于朝 添加隐身
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("隐身")
		self.执行流程=415
	elseif self.执行流程==414.1 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil)
		if self.战斗单位[self.战斗流程[1].攻击方].模型=="去疾" and self.战斗单位[self.战斗流程[1].攻击方].触发变身==nil then
			if self.战斗单位[self.战斗流程[1].攻击方].饰品~=nil then
				self.战斗单位[self.战斗流程[1].攻击方]:重置模型("配饰去疾大")
				self.战斗单位[self.战斗流程[1].攻击方].触发变身=true
			else
				self.战斗单位[self.战斗流程[1].攻击方]:重置模型("去疾大")
				self.战斗单位[self.战斗流程[1].攻击方].触发变身=true
			end
		end
		self.战斗单位[self.战斗流程[1].挨打方]:添加法术特效("隐身")
		self.执行流程=414.2
	elseif self.执行流程==414.2 and #self.战斗单位[self.战斗流程[1].挨打方].法术特效==0 and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		self.战斗单位[self.战斗流程[1].挨打方]:增加状态("隐身")
		self.执行流程=6
	elseif self.执行流程==414.3 then
		if self.战斗流程[1].退场~=nil then
		else
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil)
			if self.战斗单位[self.战斗流程[1].攻击方].模型=="去疾" and self.战斗单位[self.战斗流程[1].攻击方].触发变身==nil then
				if self.战斗单位[self.战斗流程[1].攻击方].饰品~=nil then
					self.战斗单位[self.战斗流程[1].攻击方]:重置模型("配饰去疾大")
					self.战斗单位[self.战斗流程[1].攻击方].触发变身=true
				else
					self.战斗单位[self.战斗流程[1].攻击方]:重置模型("去疾大")
					self.战斗单位[self.战斗流程[1].攻击方].触发变身=true
				end
			end
		end
		if self.战斗流程[1].取消状态~=nil then
			self.战斗单位[self.战斗流程[1].挨打方].状态特效[self.战斗流程[1].取消状态]=nil
		end
		if self.战斗流程[1].添加状态~=nil then
			self.战斗单位[self.战斗流程[1].挨打方]:增加状态(self.战斗流程[1].添加状态)
		end
		self.战斗单位[self.战斗流程[1].挨打方]:添加法术特效("春回大地")
		self.执行流程=6
	elseif self.执行流程==415 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.战斗单位[self.战斗流程[1].攻击方]:增加状态("隐身")
		self.执行流程=6
	elseif self.执行流程==419 then--顾影自怜
		for i=1,#self.战斗流程[1].解除状态 do
		self.战斗单位[self.战斗流程[1].攻击方].状态特效[self.战斗流程[1].解除状态[i]]=nil
		end
		self.执行流程=6
	elseif self.执行流程==422 then--移花接玉
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true)
		self.战斗单位[self.战斗流程[1].挨打方]:添加法术特效("移花接玉")
		self.执行流程=423
	elseif self.执行流程==423 and #self.战斗单位[self.战斗流程[1].挨打方].法术特效==0  then--移花接玉2
		for i=1,#self.战斗流程[1].自己解除状态 do
			self.战斗单位[self.战斗流程[1].攻击方].状态特效[self.战斗流程[1].自己解除状态[i]]=nil
		end
		for i=1,#self.战斗流程[1].目标解除状态 do
			self.战斗单位[self.战斗流程[1].挨打方].状态特效[self.战斗流程[1].目标解除状态[i]]=nil
		end
		for i=1,#self.战斗流程[1].自己添加状态 do
			self.战斗单位[self.战斗流程[1].攻击方]:增加状态(self.战斗流程[1].自己添加状态[i])
		end
		for i=1,#self.战斗流程[1].目标添加状态 do
			self.战斗单位[self.战斗流程[1].挨打方]:增加状态(self.战斗流程[1].目标添加状态[i])
		end
		self.执行流程=6
	elseif self.执行流程==425 then--仙风道骨
		self.战斗单位[self.战斗流程[1].挨打方]:添加法术特效(self.战斗流程[1].特效)
		self.执行流程=426
	elseif self.执行流程==426 and #self.战斗单位[self.战斗流程[1].挨打方].法术特效==0 then--仙风道骨
		self.战斗单位[self.战斗流程[1].挨打方]:设置掉血(self.战斗流程[1].气血,2)
		self.执行流程=6
	elseif self.执行流程==430   then--化无消耗
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("化无消耗")
			if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
				self.全场特效[2].化无=nil
			else
				self.全场特效[1].化无=nil
			end
		self.执行流程=431
	elseif self.执行流程==431 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.执行流程=6
	elseif self.执行流程==432 then--
		if self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].敌我==1 then
			self:置全屏特效("将死")
		else
			self:置全屏特效("将死2")
		end

		self.执行流程=433
	elseif self.执行流程==433 and #self.全屏法术动画==0 then
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].解除异常~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:解除异常状态()
			end
		end
		self.执行流程=6
	elseif self.执行流程==435  then
		for n=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].气血显示=true
		end
		self.执行流程=6
	elseif self.执行流程==436  then
		for n=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].气血显示=false
		end
		self.执行流程=6
		if self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].敌我==1 then
		    self.全场特效[2].明察秋毫=nil
		elseif self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].敌我==2 then
			self.全场特效[1].明察秋毫=nil
		end
	elseif self.执行流程==437  then
		self.战斗单位[self.战斗流程[1].挨打方].状态特效["隐身"]=nil
		self.战斗单位[self.战斗流程[1].挨打方]:取消变相()
		self.执行流程=6
	elseif self.执行流程==437.1  then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true,nil,nil,nil,nil)
		if self.战斗单位[self.战斗流程[1].攻击方].模型=="去疾" and self.战斗单位[self.战斗流程[1].攻击方].触发变身==nil then
			if self.战斗单位[self.战斗流程[1].攻击方].饰品~=nil then
				self.战斗单位[self.战斗流程[1].攻击方]:重置模型("配饰去疾大")
				self.战斗单位[self.战斗流程[1].攻击方].触发变身=true
			else
				self.战斗单位[self.战斗流程[1].攻击方]:重置模型("去疾大")
				self.战斗单位[self.战斗流程[1].攻击方].触发变身=true
			end
		end
		self:置全屏特效("火眼特效")
		for i=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[i]].状态特效["隐身"]=nil
			self.战斗单位[self.战斗流程[1].挨打方[i]]:取消变相()
		end
		self.执行流程=62
	elseif self.执行流程==438  then---复活处理//吉人天相 涅槃
		self.战斗单位[self.战斗流程[1].挨打方]:添加法术特效(self.战斗流程[1].特效)
		self.战斗单位[self.战斗流程[1].挨打方]:设置掉血(self.战斗流程[1].恢复气血,2)
		self.战斗单位[self.战斗流程[1].挨打方]:设置掉蓝(self.战斗流程[1].恢复魔法,2)
		if self.战斗流程[1].解除异常~=nil then
		    self.战斗单位[self.战斗流程[1].挨打方]:解除异常状态()
		end
		self.执行流程=439
	elseif self.执行流程==439 and #self.战斗单位[self.战斗流程[1].挨打方].法术特效==0 then
		self.战斗单位[self.战斗流程[1].挨打方]:复活()
		self.执行流程=440
	elseif self.执行流程==440 and  not self.战斗单位[self.战斗流程[1].挨打方].返回开关 then
		self.执行流程=6
	elseif self.执行流程==442 then
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("如虎添翼")
		self.执行流程=443
	elseif self.执行流程==443 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		for n=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态("如虎添翼")
		end
		self.执行流程=6
	elseif self.执行流程==445 then-------回蓝回血符文
		if self.战斗流程[1].魔法~=nil then
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉蓝2(self.战斗流程[1].魔法,2)
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("加蓝")
		elseif self.战斗流程[1].气血~=nil then
	    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].气血,2)
	    self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效("加血")
		end
		self.执行流程=6
	elseif self.执行流程==450 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true)
		self:置全屏特效("一视同仁")

		self.执行流程=454
	elseif self.执行流程==451 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true)
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(self.战斗流程[1].特效)
		self.执行流程=452
	elseif self.执行流程==452 and self.战斗单位[self.战斗流程[1].攻击方].动作~="施法"then

		self.战斗单位[self.战斗流程[1].攻击方]:重置模型(self.战斗流程[1].模型)
		self.执行流程=453
	elseif self.执行流程==453 and self.战斗单位[self.战斗流程[1].攻击方].重置模型开始==nil then
		self.执行流程=6
	elseif self.执行流程==454  then
		for i=1,#self.战斗流程[1].挨打方 do
			self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置气血(self.战斗流程[1].挨打方[i].气血)
			self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置魔法(self.战斗流程[1].挨打方[i].魔法)
			if self.战斗流程[1].挨打方[i].复活~=nil then
			    self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:复活()
			    self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:解除异常状态()
			end
		end
		self.执行流程=455
	elseif self.执行流程==455  and #self.全屏法术动画==0 then
		self.执行流程=6
	elseif self.执行流程==456 then
		self.战斗单位[self.战斗流程[1].挨打方]:召还()
		self.执行流程=6
	elseif self.执行流程==457 then
		if self.战斗流程[1].次数<=1 then
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("单射",true)
			self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("单射",0.05)
		else
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("连射",true)
			--self.战斗单位[self.战斗流程[1].攻击方].动画:置帧率("连射",0.05)
		end

		self.执行流程=458

	elseif self.执行流程==458 and self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		if self.战斗流程[1].躲避 then
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("射")
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:开启躲避()
			self.执行流程=459
		else
			for n=1,#self.战斗流程[1].挨打方 do
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("挨打",nil,true,nil)
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:开启击退(self.战斗流程[1].挨打方[n].死亡)
			 	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害,self.战斗流程[1].挨打方[n].伤害类型)
			 	if self.战斗流程[1].挨打方[n].特效~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("射")
			 	end

				if self.战斗流程[1].挨打方[n].浩然正气~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("浩然正气")
					self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].浩然伤害,1)
				end
				if n==1 then
				   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加怨气(1)
				end
			end
			if self.战斗流程[1].返回==true then
				self.执行流程=1003
		    else
		    	self.执行流程=6
		    end
		end
	elseif self.执行流程==459 then
	    js=js+1
		if js>=75 then
		   js=0
		   self.执行流程=6
		end
	elseif self.执行流程==500 then
		local 内容 = {}
		内容.敌我=self.战斗单位[self.战斗流程[1].攻击方].敌我
		内容.名称=self.战斗流程[1].特效
		if self.全场特效[内容.敌我][内容.名称]==nil then
		   self:添加全场特效(内容)
		end

		self.执行流程=6

	elseif self.执行流程==501 then
		if self.双管齐下特效==nil then
		   self:添加双管齐下特效()
		end

		self.执行流程=6
	----------------------孩子流程-------------------------------------------
	elseif self.执行流程==502 then
    	self.战斗单位[self.战斗流程[1].攻击方]:孩子喊话(self.战斗流程[1].技能)
    	self.战斗单位[self.战斗流程[1].攻击方]:孩子施法(self.战斗流程[1].技能)

		self.执行流程=503
	elseif self.执行流程==503 then
		if self.战斗单位[self.战斗流程[1].攻击方]:孩子施法完毕()==true then
			--self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(self.战斗流程[1].技能)
			self.执行流程=504
		end
	 elseif self.执行流程==504 then
			if self.战斗流程[1].解冰~=nil then
			    self.战斗单位[self.战斗流程[1].攻击方]:解冰()
			end
			if self.战斗流程[1].解混~=nil then
			    self.战斗单位[self.战斗流程[1].攻击方]:解混()
			end
			if self.战斗流程[1].解毒~=nil then
			    self.战斗单位[self.战斗流程[1].攻击方]:解毒()
			end
	 	   self.执行流程=6


	elseif self.执行流程==900 then
		if self.战斗流程[1].id==tp.队伍[1].数字id or self.战斗流程[1].id==0 then
		tp.提示:写入(self.战斗流程[1].内容)
		end
		self.执行流程=6
	elseif self.执行流程==901 then
		if self.战斗流程[1].id==tp.队伍[1].数字id or self.战斗流程[1].id==0 then
		tp.窗口.消息框:添加文本(self.战斗流程[1].内容)
		end
		self.执行流程=6
	elseif self.执行流程==600 then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]=战斗单位类1()
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:创建单位(self.战斗流程[1].挨打方[1].数据,self.战斗流程[1].挨打方[1].队伍,self.战斗流程[1].挨打方[1].挨打方)

		if self.战斗流程[1].闪现~=nil then
		    self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].是否显示=false
		    self.执行流程=613
		else
			self.执行流程=6
		end
	elseif self.执行流程==601 then
		self.执行流程=602
	elseif self.执行流程==602  then
		if self.战斗流程[1].成功==false then
			self.执行流程=603
		else
			self.执行流程=605
			self.战斗流程[1].等待计时=时间
			self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("成功",nil,{x=0,y=10})
			if tp.音效开启 then
		      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/逃跑成功.mp3","音乐",nil)
		      临时音效:播放()
		      临时音效:置音量(游戏音效*0.5)
		    end
		end

	elseif self.执行流程==603 then
		self.战斗流程[1].等待计时=时间
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("失败",nil,{x=0,y=10})
		self.执行流程=604
		if tp.音效开启 then
	      local 临时音效 = tp.资源:载入(wdf配置.."/Audio/逃跑失败.mp3","音乐",nil)
	      临时音效:播放()
	      临时音效:置音量(游戏音效*0.5)
	    end
	elseif self.执行流程==604 then
		if 时间-self.战斗流程[1].等待计时>=2 then
		self.执行流程=6
		end

	elseif self.执行流程==605 then
		if 时间-self.战斗流程[1].等待计时>=1 then
			self.战斗单位[self.战斗流程[1].攻击方].是否显示=false
			if self.战斗流程[1].结束 and tp.队伍[1].数字id==self.战斗流程[1].id then
			发送数据(5506)
			end
			self.执行流程=6
		end
	elseif self.执行流程==607 then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]=战斗单位类1()
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:创建单位(self.战斗流程[1].挨打方[1].数据,self.战斗流程[1].挨打方[1].队伍,self.战斗流程[1].挨打方[1].挨打方)
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].是否显示=false
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("施法",true)
		self:添加战斗提醒文字(self.战斗单位[self.战斗流程[1].攻击方].名称.."使用了召唤")
		self.执行流程=608
	elseif self.执行流程==608 then
		if self.战斗单位[self.战斗流程[1].攻击方].动作=="待战" then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].是否显示=true
		self.执行流程=609
		self.战斗流程[1].延时等待=时间
		end
	elseif self.执行流程==609 and 时间-self.战斗流程[1].延时等待>=1 then
		self.执行流程=6
	elseif self.执行流程==610 then
		self.战斗单位[self.战斗流程[1].攻击方].状态特效[self.战斗流程[1].状态]=nil
		self.执行流程=6
	elseif self.执行流程==613 then
		self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("闪现")
		self.执行流程=614
	elseif self.执行流程==614 and #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].法术特效==0 then
	 	self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].是否显示=true
		self.执行流程=6
	elseif self.执行流程==1000 then--攻击方只添加法术特效
		self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(self.战斗流程[1].特效)
		self.执行流程=1001
	elseif self.执行流程==1001 and #self.战斗单位[self.战斗流程[1].攻击方].法术特效==0 then
		self.执行流程=6
	elseif self.执行流程==1002  then--攻击方掉血
		self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].掉血,1)
		self.执行流程=1003
	elseif self.执行流程==1003 then
		js=js+1
		if js>=30 then
		   js=0
		   self.执行流程=6
		end
	elseif self.执行流程==2000  then--孟极暗影离魂
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("猛击攻击1",0.02,{x=0,y=-13})
		if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
		self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
		end
		self.执行流程=2001
	elseif self.执行流程==2001 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then--孟极暗影离魂
		for i=1,#self.战斗流程[1].挨打方 do
		self.战斗单位[self.战斗流程[1].攻击方]:添加孟极特效("猛击攻击2",-0.01,nil,self.战斗流程[1].挨打方[i].挨打方,self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].显示xy.x,self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].显示xy.y,self.战斗单位[self.战斗流程[1].攻击方].显示xy.x,self.战斗单位[self.战斗流程[1].攻击方].显示xy.y)
		end
		self.战斗单位[self.战斗流程[1].攻击方].孟极移动=true
		self.执行流程=2001.1
	elseif self.执行流程==2001.1 and self.战斗单位[self.战斗流程[1].攻击方].孟极移动==false  then
		self.执行流程=6
	elseif self.执行流程==2002 then--孟极暗影离魂
		for i=1,#self.战斗流程[1].挨打方 do
			qyx("攻击","bb","孟极")
			local 速度 = 0.014
			if self.战斗流程[1].挨打方[i].连击 then
			    速度 = 0.036
			end
			local py组 = {[1]={x=80,y=10},[2]={x=-100,y=-10},}
			local fx = self.战斗单位[self.战斗流程[1].攻击方].敌我
			self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加攻击特效("猛击攻击"..self.战斗流程[1].挨打方[i].特效,速度,py组[fx])--,nil,nil,nil,方向[self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].敌我])
			local 染色方案 = self.战斗单位[self.战斗流程[1].攻击方].染色方案
			local 染色组= self.战斗单位[self.战斗流程[1].攻击方].染色组
			self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].攻击特效[#self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].攻击特效]:置染色(染色方案,染色组[1],染色组[1],染色组[1])
			if self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].敌我==2 then
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].攻击特效[#self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].攻击特效]:置方向(2)
			end
			if self.战斗流程[1].挨打方[i].躲避~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:开启躲避()
			else
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:换动作("挨打",true)
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉血(self.战斗流程[1].挨打方[i].伤害,self.战斗流程[1].挨打方[i].伤害类型,self.战斗流程[1].挨打方[i].死亡)
				if self.战斗流程[1].挨打方[i].浩然正气~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("浩然正气")
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉血(self.战斗流程[1].挨打方[i].浩然伤害,1)
				end
				if self.战斗流程[1].挨打方[i].仙法~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉血(self.战斗流程[1].挨打方[i].仙法伤害,self.战斗流程[1].挨打方[i].仙法伤害类型)
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效(self.战斗流程[1].挨打方[i].仙法)
				end
				if self.战斗流程[1].挨打方[i].吸血伤害~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("慈乌反哺")
					self.战斗单位[self.战斗流程[1].挨打方[i].吸血伤害.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].吸血伤害.气血,2)
				if self.战斗流程[1].挨打方[i].吸血伤害.复活==true then
					self.战斗单位[self.战斗流程[1].挨打方[i].吸血伤害.挨打方]:复活()
					self.战斗单位[self.战斗流程[1].挨打方[i].吸血伤害.挨打方]:解除异常状态()
				end
				end
				if self.战斗流程[1].挨打方[i].吸蓝伤害~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("反哺之私")
					self.战斗单位[self.战斗流程[1].挨打方[i].吸蓝伤害.挨打方]:设置掉蓝(self.战斗流程[1].挨打方[i].吸蓝伤害.魔法,2)
				end
				if self.战斗流程[1].挨打方[i].掉篮~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[i].掉篮,1)
				end
				if self.战斗流程[1].挨打方[i].隔山~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].隔山.挨打方]:换动作("挨打",true)
					self.战斗单位[self.战斗流程[1].挨打方[i].隔山.挨打方]:添加法术特效("隔山打牛",nil,nil,nil,nil,2)
					self.战斗单位[self.战斗流程[1].挨打方[i].隔山.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].隔山.伤害,1,self.战斗流程[1].挨打方[i].隔山.死亡)
				end
				if self.战斗流程[1].挨打方[i].鬼手~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].鬼手.挨打方]:换动作("挨打",true)
					self.战斗单位[self.战斗流程[1].挨打方[i].鬼手.挨打方]:添加法术特效("隔山打牛",nil,nil,nil,nil,2)
					self.战斗单位[self.战斗流程[1].挨打方[i].鬼手.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].鬼手.伤害,1,self.战斗流程[1].挨打方[i].鬼手.死亡)
				end
				if self.战斗流程[1].挨打方[i].庇护~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].庇护.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].庇护.气血,1,self.战斗流程[1].挨打方[i].庇护.死亡)
				end
			end
		end
		self.执行流程=2002.1
	elseif self.执行流程==2002.1 then
		if self.战斗流程[1].挨打方[1]~=nil then
			for i=1,#self.战斗流程[1].挨打方 do
			    if #self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].攻击特效==0 then
			        self.执行流程=2002.2
			        break
			    end
			end
		else
		    self.执行流程=6
		end
	elseif self.执行流程==2002.2  then
		local x = 0
		for i=1,#self.战斗流程[1].挨打方 do
		    if self.战斗流程[1].挨打方[i].返回==true then
		    	x=x+1
			    self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("孟极撤回",0.05,self.战斗单位[self.战斗流程[1].攻击方].模型,self.战斗单位[self.战斗流程[1].攻击方].染色方案,self.战斗单位[self.战斗流程[1].攻击方].染色组)--
		    end
		end
		if x==#self.战斗流程[1].挨打方 then
		    self.战斗流程[1].返回=true
		end
		self.执行流程=2002.3
	 elseif self.执行流程==2002.3 then
	 	if self.战斗流程[1].返回 then
	 		self.执行流程=1003--2002.4
	 	else
		 	self.执行流程=6
		 end
------------------------------心猿--------------------------------------------
    elseif self.执行流程==3000  then
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("心猿攻击1",0.02,{x=0,y=-13})
		if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
		self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
		end
		self.执行流程=3001
	elseif self.执行流程==3001 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then
		for i=1,#self.战斗流程[1].挨打方 do
		self.战斗单位[self.战斗流程[1].攻击方]:添加心猿特效("心猿攻击2",-0.01,nil,self.战斗流程[1].挨打方[i].挨打方,self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].显示xy.x,self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].显示xy.y,self.战斗单位[self.战斗流程[1].攻击方].显示xy.x,self.战斗单位[self.战斗流程[1].攻击方].显示xy.y)
		end
		self.战斗单位[self.战斗流程[1].攻击方].心猿移动=true
		self.执行流程=3001.1
	elseif self.执行流程==3001.1 and self.战斗单位[self.战斗流程[1].攻击方].心猿移动==false  then
		self.执行流程=6
	elseif self.执行流程==3002 then
		for i=1,#self.战斗流程[1].挨打方 do
			qyx("攻击","bb","心猿")
			if self.战斗流程[1].挨打方[i].躲避~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加心猿特效2("心猿攻击"..self.战斗流程[1].挨打方[i].特效,0.05,nil,self.战斗单位[self.战斗流程[1].攻击方].模型,self.战斗单位[self.战斗流程[1].攻击方].染色方案,self.战斗单位[self.战斗流程[1].攻击方].染色组)
			else
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加心猿特效2("心猿攻击"..self.战斗流程[1].挨打方[i].特效,0.05,nil,self.战斗单位[self.战斗流程[1].攻击方].模型,self.战斗单位[self.战斗流程[1].攻击方].染色方案,self.战斗单位[self.战斗流程[1].攻击方].染色组)
				self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉血(self.战斗流程[1].挨打方[i].伤害,self.战斗流程[1].挨打方[i].伤害类型,self.战斗流程[1].挨打方[i].死亡)
				if self.战斗流程[1].挨打方[i].浩然正气~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("浩然正气")
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉血(self.战斗流程[1].挨打方[i].浩然伤害,1)
				end
				if self.战斗流程[1].挨打方[i].仙法~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉血(self.战斗流程[1].挨打方[i].仙法伤害,self.战斗流程[1].挨打方[i].仙法伤害类型)
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效(self.战斗流程[1].挨打方[i].仙法)
				end
				if self.战斗流程[1].挨打方[i].吸血伤害~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("慈乌反哺")
					self.战斗单位[self.战斗流程[1].挨打方[i].吸血伤害.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].吸血伤害.气血,2)
					if self.战斗流程[1].挨打方[i].吸血伤害.复活==true then
						self.战斗单位[self.战斗流程[1].挨打方[i].吸血伤害.挨打方]:复活()
						self.战斗单位[self.战斗流程[1].挨打方[i].吸血伤害.挨打方]:解除异常状态()
					end
				end
				if self.战斗流程[1].挨打方[i].吸蓝伤害~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("反哺之私")
					self.战斗单位[self.战斗流程[1].挨打方[i].吸蓝伤害.挨打方]:设置掉蓝(self.战斗流程[1].挨打方[i].吸蓝伤害.魔法,2)
				end
				if self.战斗流程[1].挨打方[i].掉篮~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[i].掉篮,1)
				end
				if self.战斗流程[1].挨打方[i].隔山~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].隔山.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].隔山.伤害,1,self.战斗流程[1].挨打方[i].隔山.死亡)
				end
				if self.战斗流程[1].挨打方[i].鬼手~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].鬼手.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].鬼手.伤害,1,self.战斗流程[1].挨打方[i].鬼手.死亡)
				end
				if self.战斗流程[1].挨打方[i].庇护~=nil then
					self.战斗单位[self.战斗流程[1].挨打方[i].庇护.挨打方]:设置掉血(self.战斗流程[1].挨打方[i].庇护.气血,1,self.战斗流程[1].挨打方[i].庇护.死亡)
				end
			end
			if self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].敌我==2 then
			self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].心猿特效2[#self.战斗单位[self.战斗流程[1].挨打方[i].挨打方].心猿特效2]:置方向(2)
			end
		end
		self.执行流程=3002.1
	elseif self.执行流程==3002.1 then
		if self.战斗流程[1].挨打方[1]~=nil then
		    if #self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].心猿特效2==0 then
		        self.执行流程=3002.2
		    end
		else
		    self.执行流程=6
		end
	elseif self.执行流程==3002.2  then
		if self.战斗流程[1].挨打方[1]~=nil then
			for i=1,#self.战斗流程[1].挨打方 do
			    if self.战斗流程[1].挨打方[i].返回==true then
				    --self.战斗单位[self.战斗流程[1].挨打方[i].挨打方]:添加法术特效("孟极撤回",0.05,self.战斗单位[self.战斗流程[1].攻击方].模型,self.战斗单位[self.战斗流程[1].攻击方].染色方案,self.战斗单位[self.战斗流程[1].攻击方].染色组)--
			    end
			end
			self.执行流程=6
		else
		    self.执行流程=6
		end
------------------------------------------------------------------------------
	elseif self.执行流程==2003 then--天降脱兔
		self.战斗单位[self.战斗流程[1].攻击方].水中探月=true
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("龙兔起跳",0.05)
		if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
		self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
		end
		self.执行流程=2004
	elseif self.执行流程==2004 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0 then--天降脱兔
		--table.print(self.敌方位置[1])
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("龙兔起跳2",0.03,{x=50,y=0},nil,self.敌方位置[1])
		self.执行流程=2005
	elseif self.执行流程==2005 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0 then--天降脱兔
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].取消状态~=nil then
				for k=1,#self.战斗流程[1].挨打方[n].取消状态 do
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[k]]=nil
				end
				self.战斗流程[1].挨打方[n].取消状态=nil
			end
			if self.战斗流程[1].挨打方[n].添加状态~=nil then
			   self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态("震荡")
			end
			for i=1,#self.战斗流程[1].挨打方[n].伤害组 do
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("挨打",nil,true)--
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:开启击退(self.战斗流程[1].挨打方[n].伤害组[i].死亡)
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害组[i].伤害,self.战斗流程[1].挨打方[n].伤害组[i].伤害类型)--,self.战斗流程[1].挨打方[n].伤害组[i].死亡
			end







			--降低20躲闪率2回合

		end
		self.执行流程=2006
	elseif self.执行流程==2006 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0 then
		--self.战斗单位[self.战斗流程[1].攻击方]
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("龙兔起跳3",0.00,{x=0,y=0},1)
		if self.战斗单位[self.战斗流程[1].攻击方].敌我==1 then
		self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(2)
		end
		self.执行流程=2007
	elseif self.执行流程==2007 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0 then
		self.战斗单位[self.战斗流程[1].攻击方]:换动作("待战")
		self.执行流程=17.1
	elseif self.执行流程==2008 then
		if self.战斗流程[1].次数==1 then
			self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("水中探月",0.02,{x=0,y=0},1,nil,1)
			self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("水中探月2",0.02,{x=100,y=0},nil,self.敌方位置[self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].位置])
			self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(1)
		end
		self.战斗单位[self.战斗流程[1].攻击方].水中探月=true
		self.执行流程=2009
	elseif self.执行流程==2009 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("水中探月"..self.战斗流程[1].特效,0.04,{x=130,y=30},nil,self.敌方位置[self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].位置])
		self.战斗单位[self.战斗流程[1].攻击方].显示xy.x,self.战斗单位[self.战斗流程[1].攻击方].显示xy.y=self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.x+100,self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].显示xy.y
		self.执行流程=2010
	elseif self.执行流程==2010 and self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效].当前帧>=10  then
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].伤害~=nil then
			if self.战斗流程[1].挨打方[n].取消状态~=nil then
				for k=1,#self.战斗流程[1].挨打方[n].取消状态 do
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[k]]=nil
				end
				self.战斗流程[1].挨打方[n].取消状态=nil
			end
			if self.战斗流程[1].挨打方[n].掉篮~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉蓝2(self.战斗流程[1].挨打方[n].掉篮,1)
			end
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("挨打",nil,true)
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:开启击退(self.战斗流程[1].挨打方[n].死亡)
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害,self.战斗流程[1].挨打方[n].伤害类型)
			if self.战斗流程[1].挨打方[n].附仙法攻击~=nil then
			    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效(self.战斗流程[1].挨打方[n].仙法)
			    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].仙法伤害,self.战斗流程[1].挨打方[n].仙法伤害类型)
			end
			if self.战斗流程[1].挨打方[n].浩然正气~=nil then
			    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("浩然正气")
			    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].浩然伤害,1)
			end
			if self.战斗流程[1].挨打方[n].隔山~=nil then
			    self.战斗单位[self.战斗流程[1].挨打方[n].隔山.挨打方]:设置掉血(self.战斗流程[1].挨打方[n].隔山.伤害,1,self.战斗流程[1].挨打方[n].隔山.死亡)
			end
			if self.战斗流程[1].挨打方[n].增加状态~=nil then
				for i=1,#self.战斗流程[1].挨打方[n].增加状态 do
			    	self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态(self.战斗流程[1].挨打方[n].增加状态[i])
				end
			end
			if self.战斗流程[1].挨打方[n].庇护~=nil then
				self.战斗单位[self.战斗流程[1].挨打方[n].庇护.单位]:设置掉血(self.战斗流程[1].挨打方[n].庇护.气血,1,self.战斗流程[1].挨打方[n].庇护.死亡)
			end


			if self.战斗流程[1].挨打方[n].雾里看花~=nil then
			    self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:增加状态("雾里看花")
			end
			end
		end
		if self.战斗流程[1].反震伤害~=nil then
		    self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].反震伤害,1,self.战斗流程[1].反震死亡)
		end
		if self.战斗流程[1].碧血丹心~=nil then
			self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(self.战斗流程[1].碧血丹心.伤害,1,self.战斗流程[1].碧血丹心.死亡)
		end


		if self.战斗流程[1].吸血伤害~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("慈乌反哺")
		    self.战斗单位[self.战斗流程[1].吸血伤害.挨打方]:设置掉血(self.战斗流程[1].吸血伤害.气血,2)
		    if self.战斗流程[1].吸血伤害.复活==true then
				self.战斗单位[self.战斗流程[1].吸血伤害.挨打方]:复活()
				self.战斗单位[self.战斗流程[1].吸血伤害.挨打方]:解除异常状态()
		    end
		end
		if self.战斗流程[1].吸蓝伤害~=nil then
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:添加法术特效("反哺之私")
			self.战斗单位[self.战斗流程[1].吸蓝伤害.挨打方]:设置掉蓝(self.战斗流程[1].吸蓝伤害.魔法,2)
		end
		if self.战斗流程[1].反震死亡==1 or self.战斗流程[1].反震死亡==2 then
			self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
			self.执行流程=2012
		elseif self.战斗流程[1].反击伤害~=nil then
			self.执行流程=2010.1
		elseif self.战斗流程[1].返回==true then
		    self.执行流程=2011
		else
			self.执行流程=2012.1
		end
	elseif self.执行流程==2010.1 and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="挨打" and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="攻击" then
		local fj = self.战斗流程[1].反击伤害[1]
		if fj~=nil then
			self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
			self.战斗单位[self.战斗流程[1].攻击方]:换动作("挨打",true)
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方]:换动作("攻击",true)
			self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动画:置帧率("攻击",0.05)
			self.战斗单位[self.战斗流程[1].攻击方]:设置掉血(fj.反击伤害,fj.伤害类型,self.战斗流程[1].反击死亡)
			if fj.反击特效~=nil then
				self.战斗单位[self.战斗流程[1].攻击方]:添加法术特效(fj.反击特效,0.05)
			end
			table.remove(self.战斗流程[1].反击伤害,1)
		else
			self.执行流程=2010.2
		end
	elseif self.执行流程==2010.2 and self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].动作~="攻击"  then
		if self.战斗流程[1].反击死亡==0 and self.战斗流程[1].返回==true then
			self.战斗单位[self.战斗流程[1].攻击方].水中探月=true
			self.执行流程=2011
		else
			self.执行流程=6
		end
	elseif self.执行流程==2011 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then
		--(名称,加速,py,初始xy,固定,倒序)
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("水中探月",0.02,{x=100,y=0},nil,self.敌方位置[self.战斗单位[self.战斗流程[1].挨打方[1].挨打方].位置],1)
		-- self.战斗单位[self.战斗流程[1].攻击方].攻击特效[#self.战斗单位[self.战斗流程[1].攻击方].攻击特效]:置方向(1)
		self.战斗单位[self.战斗流程[1].攻击方]:添加攻击特效("水中探月",0.02,{x=0,y=0},1)
		self.战斗单位[self.战斗流程[1].攻击方].显示xy.x,self.战斗单位[self.战斗流程[1].攻击方].显示xy.y=self.战斗单位[self.战斗流程[1].攻击方].初始xy.x,self.战斗单位[self.战斗流程[1].攻击方].初始xy.y
		self.执行流程=2012
	elseif self.执行流程==2012 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then
		self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
		self.执行流程=6
	elseif self.执行流程==2012.1 and #self.战斗单位[self.战斗流程[1].攻击方].攻击特效==0  then
		--self.战斗单位[self.战斗流程[1].攻击方].水中探月=nil
		self.执行流程=6
	elseif self.执行流程==2013 then
		for n=1,#self.战斗流程[1].挨打方 do
			if self.战斗流程[1].挨打方[n].取消状态~=nil then
				for k=1,#self.战斗流程[1].挨打方[n].取消状态 do
				self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效[self.战斗流程[1].挨打方[n].取消状态[k]]=nil
				end
				self.战斗流程[1].挨打方[n].取消状态=nil
			end
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方].状态特效.雾里看花=nil
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:添加法术特效("雾里看花碎")
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:换动作("挨打",nil,true)
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:开启击退(self.战斗流程[1].挨打方[n].死亡)
			self.战斗单位[self.战斗流程[1].挨打方[n].挨打方]:设置掉血(self.战斗流程[1].挨打方[n].伤害,1)
		end
		self.执行流程=6
	end
end


function 战斗类:自动状态检测(内容)
if 内容.战斗编号 == 0 then
内容.战斗编号 = 1
end
if self.自动战斗按钮 ~= nil and self.自动战斗按钮[内容.编号] ~= nil and self.自动战斗按钮[内容.编号].置文字 ~= nil then
self.自动战斗按钮[内容.编号]:置文字(内容.状态)
end
if self.战斗单位 ~= nil and self.战斗单位[内容.战斗编号] ~= nil and self.战斗单位[内容.战斗编号].数据 ~= nil then
if 内容.状态 == "取消" then
self.战斗单位[内容.战斗编号].数据.自动战斗 = true
else
self.战斗单位[内容.战斗编号].数据.自动战斗 = false
end
if self.战斗指令 ~= nil and self.战斗指令.更新自动数据 ~= nil then
self.战斗指令:更新自动数据(内容.战斗编号,self.战斗单位[内容.战斗编号].数据.自动战斗)
end
end
end


function 战斗类:置全屏特效(名称)
	local n = self:取全屏法术(名称)
	self.全屏法术动画[#self.全屏法术动画+1]={}
	self.全屏法术动画[#self.全屏法术动画].动画=tp:载入特效(名称)
	self.全屏法术动画[#self.全屏法术动画].x=n.x
	self.全屏法术动画[#self.全屏法术动画].y=n.y
	self.全屏法术动画[#self.全屏法术动画].加速=n.加速
		self.全屏法术动画[#self.全屏法术动画].方向=n.方向
end

function 战斗类:添加战斗提醒文字(q)
  self.战斗信息提示.开关=true
  self.战斗信息提示.文字=q
  self.战斗信息提示2:清空()

  self.战斗信息提示2:添加文本(q)
  if self.战斗信息提示2.行数量>1 then
     self.战斗信息提示2:滚动(1)
  end
  self.战斗信息提示.起始时间=os.time()
end
--10 8 6 7 9        5 3 1 2 4
function 战斗类:显示(dt,x,y)
	local 布局 = 取战斗布局参数(self.战斗背景)
	self.战斗背景:置拉伸(布局.偏移x,布局.偏移y,布局.偏移x + 布局.背景宽度,布局.偏移y + 布局.背景高度)
	self.战斗背景:显示(布局.偏移x,布局.偏移y)
	local 怨气x, 怨气y = 适配战斗坐标(343,5,布局)
	local 怒气x, 怒气y = 适配战斗坐标(401,5,布局)
	local 回合标题x, 回合标题y = 适配战斗坐标(14,53,布局)
	local 回合数字x, 回合数字y = 适配战斗坐标(32,53,布局)
	self.怨气:显示(怨气x,怨气y)
	self.怒气:显示(怒气x,怒气y)
	zts2:置颜色(0xFFc7fc00):显示(回合标题x,回合标题y,"第")
	zts3:置颜色(0xFFffff00):显示(回合数字x,回合数字y,self.回合数)
	if self.回合数<10 then
	  local 回合文本x, 回合文本y = 适配战斗坐标(40,53,布局)
	  zts2:置颜色(0xFFc7fc00):显示(回合文本x,回合文本y,"回合")
	elseif self.回合数<100 then
	  local 回合文本x, 回合文本y = 适配战斗坐标(58,53,布局)
	  zts2:置颜色(0xFFc7fc00):显示(回合文本x,回合文本y,"回合")
	end
	for k,v in pairs(self.全场特效[1]) do-----这个会报错状态特效
		if self.全场特效[1][k]~=nil then
		    self.全场特效[1][k].特效:更新(dt)
		    self.全场特效[1][k].特效:显示(适配战斗横坐标(self.全场特效[1][k].x,布局),适配战斗纵坐标(self.全场特效[1][k].y,布局))
		end
	end
	for k,v in pairs(self.全场特效[2]) do
		if self.全场特效[2][k]~=nil then
		    self.全场特效[2][k].特效:更新(dt)
		    self.全场特效[2][k].特效:显示(适配战斗横坐标(self.全场特效[2][k].x,布局),适配战斗纵坐标(self.全场特效[2][k].y,布局))
		end
	end
	-- self.测试光效:更新(dt)--384-332
	-- self.测试光效:显示(x,y)
	-- print(x,y)

	for k=1,#self.敌方排序 do
		for i=1,#self.战斗单位 do
			if self.战斗单位[i].敌我==2 then
			    if self.战斗单位[i].数据.位置==self.敌方排序[k] and i~= self.显示一位 then
			    	self.战斗单位[i]:显示(dt,x,y)
			    end
			end
		end
	end

	if self.双管齐下特效~=nil then
	   self.双管齐下特效:更新(dt)
	   self.双管齐下特效:显示(适配战斗横坐标(410,布局),适配战斗纵坐标(335,布局))
	end

	for k=1,#self.我方排序 do
		for i=1,#self.战斗单位 do
			if self.战斗单位[i].敌我==1 then
				if self.战斗单位[i].数据.位置==self.我方排序[k] and i~= self.显示一位 then
				    self.战斗单位[i]:显示(dt,x,y)
				end
			end
		end
	end


	for n=1,#self.战斗单位 do
	self.战斗单位[n]:血条显示(x,y)
	self.战斗单位[n]:喊话显示(x,y)
	end



	for i=1,#self.全屏法术动画 do
		if self.全屏法术动画[i]~=nil then
		    self.全屏法术动画[i].动画:更新(dt+self.全屏法术动画[i].加速)
		    self.全屏法术动画[i].动画:显示(适配战斗横坐标(self.全屏法术动画[i].x,布局),适配战斗纵坐标(self.全屏法术动画[i].y,布局))
			if self.全屏法术动画[i].动画.当前帧==self.全屏法术动画[i].动画.结束帧 then
			table.remove(self.全屏法术动画,i)
			end
		end
	end
	for n=1,#self.战斗单位 do
		for i=1,#self.战斗单位[n].法术特效 do
			if self.战斗单位[n].法术特效[i]~=nil then
				if self.战斗单位[n].法术特效[i].加速==nil then
				self.战斗单位[n].法术特效[i]:更新(dt)
				else
				self.战斗单位[n].法术特效[i]:更新(dt+self.战斗单位[n].法术特效[i].加速)
				end
				self.战斗单位[n].法术特效[i]:显示(self.战斗单位[n].显示xy.x,self.战斗单位[n].显示xy.y+self.战斗单位[n].法术特效[i].附加y)
				if self.战斗单位[n].法术特效[i].当前帧==self.战斗单位[n].法术特效[i].结束帧 then
				table.remove(self.战斗单位[n].法术特效,i)
				end
			end
		end
		if self.战斗单位[n].掉血开关 then
			-- if self.战斗单位[n].伤害类型==2  then
			-- self.战斗单位[n]:加血显示()
			-- else
			self.战斗单位[n]:掉血显示()
			--end
		end
		for k=1,#self.战斗单位[n].心猿特效2 do
		  if self.战斗单位[n].心猿特效2[1]~=nil then
		    self.战斗单位[n].心猿特效2[1]:更新(dt+self.战斗单位[n].心猿特效2[1].加速)
		    if self.战斗单位[n].心猿特效2[1].py~=nil then
			    self.战斗单位[n].心猿特效2[1]:显示(self.战斗单位[n].显示xy.x+self.战斗单位[n].心猿特效2[1].py.x,self.战斗单位[n].显示xy.y+self.战斗单位[n].心猿特效2[1].py.y)
		    else
			    self.战斗单位[n].心猿特效2[1]:显示(self.战斗单位[n].显示xy.x,self.战斗单位[n].显示xy.y)
			end
		    if self.战斗单位[n].心猿特效2[1].当前帧==self.战斗单位[n].心猿特效2[1].结束帧 then
		      table.remove(self.战斗单位[n].心猿特效2,1)
		    end
		  end
		end
		if #self.战斗单位[n].大圣特效~=0 then
			local x = self.战斗单位[n].大圣特效控制.动作
			if self.战斗单位[n].大圣特效控制.开始==1 then
				self.战斗单位[n].大圣特效控制.开始=0
				self.战斗单位[n].大圣特效[x].当前帧=self.战斗单位[n].大圣特效[x].开始帧
			end
			self.战斗单位[n].大圣特效[x]:更新(dt+self.战斗单位[n].大圣特效[x].加速)
			self.战斗单位[n].大圣特效[x]:显示(self.战斗单位[n].大圣特效[x].xy.x,self.战斗单位[n].大圣特效[x].xy.y)
			if self.战斗单位[n].大圣特效[x].当前帧==self.战斗单位[n].大圣特效[x].结束帧 then
				if x==3 then
					self.战斗单位[n].大圣特效={}
				elseif x==2 then
					self.战斗单位[n].大圣特效控制.动作=1
			    end
			end
		end
	end
	if self.显示一位~=0 then
	    self.战斗单位[ self.显示一位]:显示(dt,x,y)
	end
	for n=1,#self.战斗单位 do
		for i=1,#self.战斗单位[n].技能冷却 do
			if self.战斗单位[n].技能冷却[i]~=nil then
				if self.战斗单位[n].技能冷却[i].结束回合+0==self.回合数 then
				table.remove(self.战斗单位[n].技能冷却,i)
				else
					self.战斗单位[n].技能冷却[i].剩余回合=self.战斗单位[n].技能冷却[i].结束回合-self.回合数
					if self.战斗单位[n].技能冷却[i].剩余回合<=0 then
					table.remove(self.战斗单位[n].技能冷却,i)
					end
				end
			end
		end
	end
	if self.星阵计时~=nil and os.time()-self.星阵计时>=1 and os.time()-self.星阵计时<=5 then
	    if self.星阵特效[1]~=nil and self.星阵特效[1].特效~=nil  then
	    	self.星阵特效[1].特效:置方向(self.星阵特效[1].方向)
	        self.星阵特效[1].特效:更新()
		    self.星阵特效[1].特效:显示(适配战斗横坐标(self.星阵特效[1].x,布局),适配战斗纵坐标(self.星阵特效[1].y,布局))
	    end
	    if self.星阵特效[2]~=nil and self.星阵特效[2].特效~=nil  then
	    	self.星阵特效[2].特效:置方向(self.星阵特效[1].方向)
	        self.星阵特效[2].特效:更新(dt)
		    self.星阵特效[2].特效:显示(适配战斗横坐标(self.星阵特效[2].x,布局),适配战斗纵坐标(self.星阵特效[2].y,布局))
	    end
	end
	if self.星阵计时1~=nil and os.time()-self.星阵计时1>=10 and os.time()-self.星阵计时1<=14 then
	    if self.星阵特效1[1]~=nil and self.星阵特效1[1].特效~=nil  then
	    	self.星阵特效1[1].特效:置方向(self.星阵特效1[1].方向)
	        self.星阵特效1[1].特效:更新()
		    self.星阵特效1[1].特效:显示(适配战斗横坐标(self.星阵特效1[1].x,布局),适配战斗纵坐标(self.星阵特效1[1].y,布局))
	    end
	    if self.星阵特效1[2]~=nil and self.星阵特效1[2].特效~=nil  then
	    	self.星阵特效1[2].特效:置方向(self.星阵特效1[1].方向)
	        self.星阵特效1[2].特效:更新(dt)
		    self.星阵特效1[2].特效:显示(适配战斗横坐标(self.星阵特效1[2].x,布局),适配战斗纵坐标(self.星阵特效1[2].y,布局))
	    end
	end
	if self.星阵计时2~=nil and os.time()-self.星阵计时2>=20 and os.time()-self.星阵计时2<=24 then
	    if self.星阵特效2[1]~=nil and self.星阵特效2[1].特效~=nil  then
	    	self.星阵特效2[1].特效:置方向(self.星阵特效2[1].方向)
	        self.星阵特效2[1].特效:更新()
		    self.星阵特效2[1].特效:显示(适配战斗横坐标(self.星阵特效2[1].x,布局),适配战斗纵坐标(self.星阵特效[1].y,布局))
	    end
	    if self.星阵特效2[2]~=nil and self.星阵特效2[2].特效~=nil  then
	    	self.星阵特效2[2].特效:置方向(self.星阵特效2[1].方向)
	        self.星阵特效2[2].特效:更新(dt)
		    self.星阵特效2[2].特效:显示(适配战斗横坐标(self.星阵特效2[2].x,布局),适配战斗纵坐标(self.星阵特效2[2].y,布局))
	    end
	end
	if self.星阵计时3~=nil and os.time()-self.星阵计时3>=30 and os.time()-self.星阵计时3<=34 then
	    if self.星阵特效3[1]~=nil and self.星阵特效3[1].特效~=nil  then
	    	self.星阵特效3[1].特效:置方向(self.星阵特效3[1].方向)
	        self.星阵特效3[1].特效:更新()
		    self.星阵特效3[1].特效:显示(适配战斗横坐标(self.星阵特效3[1].x,布局),适配战斗纵坐标(self.星阵特效3[1].y,布局))
	    end
	    if self.星阵特效3[2]~=nil and self.星阵特效3[2].特效~=nil  then
	    	self.星阵特效3[2].特效:置方向(self.星阵特效3[1].方向)
	        self.星阵特效3[2].特效:更新(dt)
		    self.星阵特效3[2].特效:显示(适配战斗横坐标(self.星阵特效3[2].x,布局),适配战斗纵坐标(self.星阵特效3[2].y,布局))
	    end
	end
	if self.星阵计时4~=nil and os.time()-self.星阵计时4>=40 and os.time()-self.星阵计时4<=44 then
	    if self.星阵特效4[1]~=nil and self.星阵特效4[1].特效~=nil  then
	    	self.星阵特效4[1].特效:置方向(self.星阵特效4[1].方向)
	        self.星阵特效4[1].特效:更新()
		    self.星阵特效4[1].特效:显示(适配战斗横坐标(self.星阵特效4[1].x,布局),适配战斗纵坐标(self.星阵特效4[1].y,布局))
	    end
	    if self.星阵特效4[2]~=nil and self.星阵特效4[2].特效~=nil  then
	    	self.星阵特效4[2].特效:置方向(self.星阵特效4[1].方向)
	        self.星阵特效4[2].特效:更新(dt)
		    self.星阵特效4[2].特效:显示(适配战斗横坐标(self.星阵特效4[2].x,布局),适配战斗纵坐标(self.星阵特效4[2].y,布局))
	    end
	end
	if self.星阵计时5~=nil and os.time()-self.星阵计时5>=50 and os.time()-self.星阵计时5<=54 then
	    if self.星阵特效5[1]~=nil and self.星阵特效5[1].特效~=nil  then
	    	self.星阵特效5[1].特效:置方向(self.星阵特效5[1].方向)
	        self.星阵特效5[1].特效:更新()
		    self.星阵特效5[1].特效:显示(适配战斗横坐标(self.星阵特效5[1].x,布局),适配战斗纵坐标(self.星阵特效5[1].y,布局))
	    end
	    if self.星阵特效5[2]~=nil and self.星阵特效5[2].特效~=nil  then
	    	self.星阵特效5[2].特效:置方向(self.星阵特效5[1].方向)
	        self.星阵特效5[2].特效:更新(dt)
		    self.星阵特效5[2].特效:显示(适配战斗横坐标(self.星阵特效5[2].x,布局),适配战斗纵坐标(self.星阵特效5[2].y,布局))
	    end
	end


--self.宝石光效=
	for i=1,#self.宝石光效 do
		if self.宝石光效[i]~=nil then
		    self.宝石光效[i].动画:更新(dt+self.宝石光效[i].加速)
		    self.宝石光效[i].动画:显示(适配战斗横坐标(self.宝石光效[i].x,布局),适配战斗纵坐标(self.宝石光效[i].y,布局))
			if self.宝石光效[i].动画.当前帧==self.宝石光效[i].动画.结束帧 then
			table.remove(self.宝石光效,i)
			end
		end
	end

  -- if self.观战模式 then
  --     self.观战底图:显示(全局游戏宽度/2-80,全局游戏高度-620)
  --     zts:显示(全局游戏宽度/2-46,全局游戏高度-580," 观 战 模 式")
  --     self.观战按钮:显示(全局游戏宽度/2-75,全局游戏高度-610)
  -- end












  	if self.进程=="命令" then
	    self.秒显示=0
	    self.分显示=0
	    self.结果=时间-self.命令数据.计时
	    self.显示时间=0
	    if self.结果>=1 then
	      self.命令数据.计时=时间
	      self.命令数据.秒=self.命令数据.秒-1
	      if self.命令数据.秒<0 then
	        if self.命令数据.分<=0 and self.命令数据.秒<=0 then
	          self.战斗指令:结束()
	          self.进程="等待"
	          self.显示时间=1
	        elseif self.命令数据.秒<=0 then
	          self.命令数据.秒=9
	          self.命令数据.分=self.命令数据.分-1
	        end
	      end
	    end
	    if self.显示时间==0 then
	      self.分显示=self.命令数据.分+1
	      if self.分显示>10 then
	       self.分显示=1
	      end
	      self.秒显示=self.命令数据.秒+1
	      if self.秒显示>10 then
	       self.秒显示=1
	      end
	      self.数字图片[self.分显示]:显示(全局游戏宽度/2-30,50)
	      self.数字图片[self.秒显示]:显示(全局游戏宽度/2+10,50)
	      self.战斗指令:显示(dt,x,y)

	    end
		if self.提示 ~= "" and self.提示 ~= nil then
			tp.提示:战斗提示(x,y,self.提示)
		end

	elseif self.进程=="等待" then
		self.请等待:显示(全局游戏宽度/2-95,50)
	end
	if self.进程=="执行" then
		if self.战斗信息提示.开关 then
			if os.time()-self.战斗信息提示.起始时间 >=2 then
				self.战斗信息提示.开关 =false
			end
		end
	end

	if self.观战模式 then
	    self.观战按钮:更新(x,y)
	    self.观战按钮:显示(适配战斗横坐标(740,布局),适配战斗纵坐标(439,布局),nil,3)
	    if self.观战按钮:事件判断() then
			发送数据(5510)
	    end
	else


if self.我方位置 then
			self.自动战斗按钮[1]:更新1(x,y)
			self.自动战斗按钮[1]:显示(适配战斗横坐标(780,布局),self.我方位置[1].y,nil,3)
			for i=1,4 do
				if  tp.招募信息~= nil and #tp.招募信息 >= i  then
					self.自动战斗按钮[i+1]:更新1(x,y)
					self.自动战斗按钮[i+1]:显示(适配战斗横坐标(780,布局),self.我方位置[i+1].y,nil,3)
					if self.自动战斗按钮[i+1]:事件判断() then
						发送数据(5529+i)
					end
				end
			end
		end


		--self.自动战斗按钮:更新1(x,y)
		--self.自动战斗按钮:显示(700+全局游戏x差+40,185 +254+全局游戏y差/5*3,nil,3)
	    if self.自动战斗按钮[1]:事件判断() then
	        if self.自动开关 then
				发送数据(5507)
				self.自动开关 = false
	        else
	          self.自动开关=true
	          发送数据(5507)
	        end
	    end
        if self.自动开关  then
			 self.自动栏.鼠标=false
			 self.自动栏:检查点(x,y)
			 self.自动栏:显示(dt,x,y)
		end
		if self.人物界面.可视==true then
			self.人物界面.鼠标=false
			self.人物界面:检查点(x,y)
			self.人物界面:显示(dt,x,y)
		end
		if self.人物抗性.可视==true then
			self.人物抗性.鼠标=false
			self.人物抗性:检查点(x,y)
			self.人物抗性:显示(dt,x,y)
		end
		if self.宝宝界面.可视==true then
			self.宝宝界面.鼠标=false
			self.宝宝界面:检查点(x,y)
			self.宝宝界面:显示(dt,x,y)
		end
		if self.宝宝技能.可视==true then
			self.宝宝技能.鼠标=false
			self.宝宝技能:检查点(x,y)
			self.宝宝技能:显示(dt,x,y)
		end
		if self.宝宝抗性.可视==true then
			self.宝宝抗性.鼠标=false
			self.宝宝抗性:检查点(x,y)
			self.宝宝抗性:显示(dt,x,y)
		end
	end








end
return 战斗类
