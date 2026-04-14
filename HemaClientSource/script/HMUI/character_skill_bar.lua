-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-05 22:39:04
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-03-04 21:55:11
local 人物技能栏 = class()
local insert = table.insert
local min = math.min
local floor = math.floor
local tp
local zts
local zts2
local zts3
local zts4
local qz=math.floor
function 人物技能栏:初始化(根)
	self.ID = 10
	self.x = 35
	self.y = 73
	self.xx = 0
	self.yy = 0
	self.注释 = "人物技能栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.坐标组={[1]=0,[2]=176,[3]=353}
	self.状态="师门"
	tp = 根
	zts = tp.字体表.普通字体
	zts2 = tp.字体表.大话字体5
	zts4 = tp.字体表.大话字体6
	zts3 = tp.字体表.普通字体__
	self.说明本文=根._丰富文本(190,270)
	self.说明本文:置行距(2)
	self.说明本文:置行度(2)
end
function 人物技能栏:技能消耗(熟练度,名称)
  local 耗蓝 = 1
 ----------------//睡//---------------------
  if 名称=="催眠咒" then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="瞌睡咒"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
    elseif 名称=="离魂咒"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
    elseif 名称=="迷魂醉"  then
      耗蓝=qz(熟练度*0.198)
      return 耗蓝
  elseif 名称=="百日眠"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//混//---------------------
  elseif 名称=="反间之计"  then
      耗蓝=qz(熟练度*0.117)
      return 耗蓝
  elseif 名称=="情真意切"  then
      耗蓝=qz(熟练度*0.153)
      return 耗蓝
  elseif 名称=="馋言相加"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="借刀杀人"  then
      耗蓝=qz(熟练度*0.218)
      return 耗蓝
  elseif 名称=="失心狂乱"  then
      耗蓝=qz(熟练度*0.751)
      return 耗蓝
-----------------//冰//---------------------
  elseif 名称=="作茧自缚"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="金蛇缠丝"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="天罗地网"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="作壁上观"  then
      耗蓝=qz(熟练度*0.198)
      return 耗蓝
  elseif 名称=="四面楚歌"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//毒//---------------------
  elseif 名称=="蛇蝎美人"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="追魂迷香"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="断肠烈散"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="鹤顶红粉"  then
      耗蓝=qz(熟练度*0.198)
      return 耗蓝
  elseif 名称=="万毒攻心"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//雷//---------------------
  elseif 名称=="雷霆霹雳"  then--
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="日照光华"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="雷神怒击"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="电闪雷鸣"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="天诛地灭"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//水//---------------------
  elseif 名称=="龙卷雨击"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="龙腾水溅"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="龙啸九天"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="蛟龙出海"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="九龙冰封"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//风//---------------------
  elseif 名称=="飞砂走石"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="乘风破浪"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="太乙生风"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="风雷涌动"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="袖里乾坤"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//火//---------------------
  elseif 名称=="地狱烈火"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="天雷怒火"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="三味真火"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="烈火骄阳"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="九阴纯火"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//牛//---------------------
  elseif 名称=="妖之魔力"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="力神复苏"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="狮王之怒"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="兽王神力"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="魔神附身"  then
      耗蓝=qz(熟练度*0.737)
      return 耗蓝
-----------------//震慑//---------------------
  elseif 名称=="夺命勾魂"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="追神摄魄"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="魔音摄心"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="销魂蚀骨"  then
      耗蓝=qz(熟练度*0.175)
      return 耗蓝
  elseif 名称=="阎罗追命"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//盘丝//---------------------
  elseif 名称=="红袖添香"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="莲步轻舞"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="楚楚可怜"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="魔神护体"  then
      耗蓝=qz(熟练度*0.175)
      return 耗蓝
  elseif 名称=="含情脉脉"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//速//---------------------
  elseif 名称=="魔之飞步"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="急速之魔"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="魔神飞舞"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="天外飞魔"  then
      耗蓝=qz(熟练度*0.175)
      return 耗蓝
  elseif 名称=="乾坤借速"  then
      耗蓝=qz(熟练度*0.721)
      return 耗蓝
-----------------//鬼火//---------------------
  elseif 名称=="幽冥鬼火"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="火影迷踪"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="冥烟销骨"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="落日熔金"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="血海深仇"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
-----------------//遗忘//---------------------
  elseif 名称=="麻沸散"  then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="鬼失惊"  then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="乱魂钉"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="失心疯"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="孟婆汤"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
-----------------//三尸//---------------------
  elseif 名称=="吸血水蛭"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="六翅毒蝉"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="啮骨抽髓"  then
      耗蓝=qz(熟练度*0.168)
      return 耗蓝
  elseif 名称=="血煞之蛊"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="吸星大法"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
-----------------//魅惑//-------------------------
  elseif 名称=="幽怜魅影我" or 名称=="幽怜魅影敌" or 名称=="幽怜魅影" then
      耗蓝=qz(熟练度*0.113)
      return 耗蓝
  elseif 名称=="醉生梦死我" or 名称=="醉生梦死敌" or 名称=="醉生梦死" then
      耗蓝=qz(熟练度*0.143)
      return 耗蓝
  elseif 名称=="一曲销魂我" or 名称=="一曲销魂敌" or 名称=="一曲销魂" then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="秦丝冰雾我"or 名称=="秦丝冰雾敌" or 名称=="秦丝冰雾" then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="倩女幽魂我" or 名称=="倩女幽魂敌" or 名称=="倩女幽魂" then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
---------------龙族--------------------
  elseif 名称=="平地生雷"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="惊霆贯顶"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="列缺霹雳"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="风雷万钧"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="震天动地"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝

      ------------------------------------------
  elseif 名称=="久旱初雨"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="兴云致雨"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="润物无声"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="沛然莫御"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="泽被万物"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝

      ------------------------------------------
  elseif 名称=="碧海潮生"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="怒涛拍岸"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="洪波涌起"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="白浪滔天"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="沧海横流"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
      ------------------------------------------
  elseif 名称=="激浊扬清"  then
      耗蓝=qz(熟练度*0.107)
      return 耗蓝
  elseif 名称=="狂飙怒号"  then
      耗蓝=qz(熟练度*0.123)
      return 耗蓝
  elseif 名称=="扶摇而上"  then
      耗蓝=qz(熟练度*0.178)
      return 耗蓝
  elseif 名称=="凌虚御风"  then
      耗蓝=qz(熟练度*0.318)
      return 耗蓝
  elseif 名称=="飞举九天"  then
      耗蓝=qz(熟练度*0.706)
      return 耗蓝
 --------------------召唤兽--------------------
  elseif 名称=="春回大地"  then
      return 21000
  elseif 名称=="夺魂索命"  then
      return 20000
  elseif 名称=="春暖花开"  then
      return  37975
  elseif 名称=="绝境逢生"  then
      return  0
  elseif 名称=="子虚乌有"  then
      return  6300
  elseif 名称=="春意盎然"  then
      return  21000
  elseif 名称=="妙手回春"  then
      return  21000
  elseif 名称=="炊金镶玉"  then
      return  12600
  elseif 名称=="枯木逢春"  then
      return  12600
  elseif 名称=="西天净土"  then
      return  12600
  elseif 名称=="烽火燎原"  then
      return  12600
  elseif 名称=="如人饮水"  then
      return  12600
  elseif 名称=="开山裂石"  then
    return  210
  elseif 名称=="戟指怒目"  then
    return  525
  elseif 名称=="气贯长虹"  then
    return  1260
  elseif 名称=="恭行天罚"  then
    return  2100
  elseif 名称=="泽披天下"  then
    return  6300
  elseif 名称=="拖泥带水"  then
    return  210
  elseif 名称=="迟徊不决"  then
    return  525
  elseif 名称=="神迟魂钝"  then
    return  1260
  elseif 名称=="泥足巨人"  then
    return  2100
  elseif 名称=="濯后涤尘"  then
    return  210
  elseif 名称=="洞若观火"  then
    return  525
  elseif 名称=="慧眼菩提"  then
    return  1260
  elseif 名称=="醍醐灌顶"  then
    return  2100
  elseif 名称=="高级醍醐"  then
    return  2100
  elseif 名称=="余音袅袅"  then
    return  2100
  elseif 名称=="柔若无骨"  then
    return  210
  elseif 名称=="烟行媚视"  then
    return  525
  elseif 名称=="红衰翠减"  then
    return  1260
  elseif 名称=="此恨绵绵"  then
    return  2100
  elseif 名称=="舍生取义"  then
    return  26250
  elseif 名称=="兵临城下" then
    return  0
  elseif 名称=="背水一战"   then
    return  0
  elseif 名称=="天魔解体"  then
    return  0
  elseif 名称=="分光化影"  then
    return  0
  elseif 名称=="青面獠牙"  then

     -- 耗蓝 = qz(攻击方.魔法*攻击方.青面獠牙.消耗*0.01)
     -- 攻击方.青面獠牙.伤害基础=耗蓝
    return 0
  elseif 名称=="小楼夜哭"  then
      -- 耗蓝 = qz(攻击方.魔法*攻击方.小楼夜哭.消耗*0.01)
      -- 攻击方.小楼夜哭.伤害基础=耗蓝
    return 0


  else
   return 0
  end
end

function 人物技能栏:打开()
	if self.可视 then
		self.窗口时间 = 0
		窗口音效(false)
		self.可视 = false
		self.资源组 = nil
		return
	else
		窗口音效(true)
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 人物技能栏:加载数据()

	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 队伍 = type(tp.队伍) == "table" and tp.队伍[1] or {}
	local 人物技能 = type(队伍.人物技能) == "table" and 队伍.人物技能 or {}
	self.资源组={
	[1]=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000159),--大背景
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000161),--其他小背景遮盖
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000157),0,0,3,true,true),--师门
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000158),0,0,3,true,true),--其他
	[6] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000163),--熟练度背景
	[7] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000164),--熟练度进度条
	[8] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000162),--？
	}

	self.门派=type(队伍.门派) == "table" and 队伍.门派 or {}
	self.临时技能={}
	for n=1,3 do
		self.临时技能[n]={}
		for i=1,5 do
			local 原技能 = 人物技能
			local 当前技能 = type(原技能) == "table" and type(原技能[n]) == "table" and type(原技能[n][i]) == "table" and 原技能[n][i] or {}
			local 技能名称 = tostring(当前技能.名称 or "")
			local jn = 引擎.取大话技能(技能名称) or {}
			self.临时技能[n][i]={}
			self.临时技能[n][i].信息={}
			self.临时技能[n][i].信息.名称=技能名称
			self.临时技能[n][i].信息.学会=当前技能.学会 == true
			self.临时技能[n][i].信息.熟练度=tonumber(当前技能.熟练度 or 0) or 0
			self.临时技能[n][i].信息.熟练度上限=tonumber(当前技能.熟练度上限 or 1) or 1
			self.临时技能[n][i].信息.说明=jn[1] or ""
			self.临时技能[n][i].信息.消耗=self:技能消耗(self.临时技能[n][i].信息.熟练度,技能名称)----jn[2]
			self.临时技能[n][i].信息.介绍1=jn[7] or ""
			self.临时技能[n][i].信息.介绍2=jn[8] or ""
			self.临时技能[n][i].信息.介绍3=jn[9] or ""
			self.临时技能[n][i].信息.资源地址=jn[6] or ""
			self.临时技能[n][i].信息.资源序号=jn[5] or 0
			self.临时技能[n][i].图标=nil
			if self.临时技能[n][i].信息.资源地址 ~= "" and jn[4] ~= nil then
				self.临时技能[n][i].图标=tp.资源:载入(self.临时技能[n][i].信息.资源地址,"网易WDF动画",jn[4])
			end
		end
	end
	self.资源组[2]:绑定窗口_(10)
	self.资源组[4]:绑定窗口_(10)
	self.资源组[5]:绑定窗口_(10)
end

function 人物技能栏:显示(dt,x,y)
	self.焦点 = false
	self.资源组[4]:更新(x,y,self.状态~="师门")
	self.资源组[5]:更新(x,y,self.状态~="其它")
	self.资源组[2]:更新(x,y)
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:显示(self.x+551,self.y-1)
	self.资源组[4]:显示(self.x+33,self.y+30,true,nil,nil,self.状态 == "师门",2)
	self.资源组[5]:显示(self.x+115,self.y+30,true,nil,nil,self.状态 == "其它",2)
	if self.资源组[4]:事件判断() then
	    self.状态="师门"
	elseif  self.资源组[5]:事件判断() then
	    self.状态="其它"
	elseif  self.资源组[2]:事件判断() then
		self:打开()
		return
	end

	if self.状态=="其它" then
		self.资源组[3]:显示(self.x+24,self.y+75)
	end


	if self.状态=="师门" then
		for n=1,3 do
			local 门派名称 = self.门派[n] or ""
			local sx = self:门派转换(门派名称)
			zts:置颜色(0xFFFBD833)
			zts:显示(self.x+69+n*177-177,self.y+113,"门派:")
			zts2:置颜色(0xFFFBD833)
			zts2:显示(self.x+89+n*177-177,self.y+76,sx)
			zts:置颜色(0xFF00FF00)
			zts:显示(self.x+106+n*177-177,self.y+113,门派名称)
			引擎.画线(self.x+106+n*177-177,self.y+113+14,self.x+106+n*177-177+#门派名称*7,self.y+113+14,0xFF00FF00)
			zts:置颜色(0xFFFFFFFF)
			zts2:置颜色(0xFFFFFFFF)
			for i=1,5 do
				if self.临时技能[n][i].信息.学会 then
				   if self.临时技能[n][i].图标 ~= nil then
				   self.临时技能[n][i].图标:显示(self.x+36+self.坐标组[n],self.y+89+i*49)
				   end
					self.资源组[6]:显示(self.x+72+self.坐标组[n],self.y+103+i*49)

					self.资源组[7]:置区域(0,8,math.min(math.floor((tonumber(self.临时技能[n][i].信息.熟练度 or 0) / math.max(tonumber(self.临时技能[n][i].信息.熟练度上限 or 1) or 1,1)) * 102),102),8)
					self.资源组[7]:显示(self.x+75+self.坐标组[n],self.y+107+i*49)
					zts4:显示(self.x+73+self.坐标组[n],self.y+88+i*49,self.临时技能[n][i].信息.名称)
					zts3:显示(self.x+94+self.坐标组[n],self.y+105+i*49,self.临时技能[n][i].信息.熟练度.."/"..self.临时技能[n][i].信息.熟练度上限)
					if self.临时技能[n][i].图标 ~= nil and self.临时技能[n][i].图标:是否选中(x,y) then
					    tp.提示:技能(x,y,self.临时技能[n][i].信息,nil,nil,1)

					end
				else
					self.资源组[8]:显示(self.x+36+self.坐标组[n],self.y+89+i*49)
					if self.资源组[8]:是否选中(x,y) then
						local 提示文本 = "#Y/当前师门法术尚未学会"
						if self.临时技能[n][i] ~= nil and self.临时技能[n][i].信息 ~= nil and self.临时技能[n][i].信息.名称 ~= "" then
							提示文本 = "#Y/当前师门法术尚未学会：#W/" .. self.临时技能[n][i].信息.名称
						end
						tp.提示:自定义(x-42,y+27,提示文本)
					end
				end
			end
		end














	end

 -- pt=true
 --  print(x-self.x.."**"..y-self.y)
end
function 人物技能栏:门派转换(门派)
	local x = ""

	if 门派=="方寸山" then
		x="睡"
	elseif 门派=="化生寺" then
    	x="混"
	elseif 门派=="程府" then
    	x="冰"
	elseif 门派=="女儿村" then
    	x="毒"
	elseif 门派=="魔王寨" then
		x="牛"
	elseif 门派=="盘丝洞" then
    	x="盘"
	elseif 门派=="地府" then
    	x="震慑"
	elseif 门派=="狮驼岭" then
    	x="速"
	elseif 门派=="五庄观" then
		x="风"
	elseif 门派=="天宫" then
    	x="雷"
	elseif 门派=="普陀山" then
    	x="火"
	elseif 门派=="龙宫" then
    	x="水"
	elseif 门派=="三尸派" then
		x="三尸虫"
	elseif 门派=="阴都" then
    	x="遗忘"
	elseif 门派=="兰若寺" then
    	x="魅惑"
	elseif 门派=="白骨洞" then
    	x="鬼火"
    elseif 门派=="瀛洲" then
		x="苍波"
	elseif 门派=="流洲" then
    	x="霹雳"
	elseif 门派=="蓬莱" then
    	x="甘霖"
	elseif 门派=="方壶" then
    	x="扶摇"
	end
	return x
end
function 人物技能栏:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 人物技能栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 人物技能栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 人物技能栏
