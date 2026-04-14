local qmxsj = 取模型初始数据
function 引擎.临时取音效(动作,类型,临时模型,法术)
	--print(string.format("%s - %s - %s - %s", 动作,类型,临时模型,法术))
	if 游戏音效>0 and tp.音效开启  then
		if 类型=="bb" then
			if 动作=="攻击" then
				if 攻击音效表[临时模型]~=nil then
					攻击音效表[临时模型]:停止()
					攻击音效表[临时模型]:播放()
					攻击音效表[临时模型]:置音量(游戏音效)
				else
					法术音效表.宝宝统一:停止()
					法术音效表.宝宝统一:播放()
					法术音效表.宝宝统一:置音量(游戏音效)
				end
			elseif 动作=="施法" then
				if 法术~=nil and 法术音效表[法术]~=nil then
				    法术音效表[法术]:停止()
				    法术音效表[法术]:播放()
				    法术音效表[法术]:置音量(游戏音效)
			    end
				if 施法音效表[临时模型]~=nil then
					施法音效表[临时模型]:停止()
					施法音效表[临时模型]:播放()
					施法音效表[临时模型]:置音量(游戏音效)
				end

			elseif 动作=="挨打" then
			    if 挨打音效表[临时模型]~=nil then
					挨打音效表[临时模型]:停止()
					挨打音效表[临时模型]:播放()
					挨打音效表[临时模型]:置音量(游戏音效)
				else
					-- 统一挨打声音
					挨打音效表.统一:停止()
					挨打音效表.统一:播放()
					挨打音效表.统一:置音量(游戏音效)
				end
			end
		end
		if 类型=="角色" then
			if 动作=="攻击" then
				if 角色攻击音效表[临时模型]~=nil then
					角色攻击音效表[临时模型]:停止()
					角色攻击音效表[临时模型]:播放()
					角色攻击音效表[临时模型]:置音量(游戏音效)
				else
					法术音效表.宝宝统一:停止()
					法术音效表.宝宝统一:播放()
					法术音效表.宝宝统一:置音量(游戏音效)
				end
			elseif 动作=="施法" then
				if 角色施法音效表[临时模型]~=nil then
					角色施法音效表[临时模型]:停止()
					角色施法音效表[临时模型]:播放()
					角色施法音效表[临时模型]:置音量(游戏音效)
				else
					-- 统一角色施法声音
					角色施法音效表.统一:停止()
					角色施法音效表.统一:播放()
					角色施法音效表.统一:置音量(游戏音效)
				end
                if 法术~=nil and 法术音效表[法术]~=nil then
				    法术音效表[法术]:停止()
				    法术音效表[法术]:播放()
				    法术音效表[法术]:置音量(游戏音效)

			    end


			elseif 动作=="挨打" then

			    if 角色挨打音效表[临时模型]~=nil then
					角色挨打音效表[临时模型]:停止()
					角色挨打音效表[临时模型]:播放()
					角色挨打音效表[临时模型]:置音量(游戏音效)
				else
					-- 统一挨打声音
					角色挨打音效表.统一:停止()
					角色挨打音效表.统一:播放()
					角色挨打音效表.统一:置音量(游戏音效)
				end
			end
		end
		if 类型=="hz" then
		    if 动作=="男" then
				攻击音效表.男孩:停止()
				攻击音效表.男孩:播放()
				攻击音效表.男孩:置音量(游戏音效)
			elseif 动作=="射" then
				攻击音效表.孟极:停止()
				攻击音效表.孟极:播放()
				攻击音效表.孟极:置音量(游戏音效)
		    else
				攻击音效表.女孩:停止()
				攻击音效表.女孩:播放()
				攻击音效表.女孩:置音量(游戏音效)
		    end
		end
	end
end
攻击音效表={
	男孩=FMOD类4(wdf配置.."/Audio/A93.mp3",2,nil,nil,0 or 0),
	女孩=FMOD类4(wdf配置.."/Audio/A94.mp3",2,nil,nil,0 or 0),
	莲生=FMOD类4(wdf配置.."/Audio/A56.wav",2,nil,nil,0 or 0),
	猴精=FMOD类4(wdf配置.."/Audio/A2.mp3",2,nil,nil,0 or 0),
	神兵=FMOD类4(wdf配置.."/Audio/A4.mp3",2,nil,nil,0 or 0),
	--舍生女娲=FMOD类4(wdf配置.."/Audio/A5.mp3",2,nil,nil,0 or 0),
	神灵=FMOD类4(wdf配置.."/Audio/A6.mp3",2,nil,nil,0 or 0),
	桃花仙=FMOD类4(wdf配置.."/Audio/A6.mp3",2,nil,nil,0 or 0),
	金钢仙=FMOD类4(wdf配置.."/Audio/A9.mp3",2,nil,nil,0 or 0),
	--食土兽=FMOD类4(wdf配置.."/Audio/A10.mp3",2,nil,nil,0 or 0),
	黄金兽=FMOD类4(wdf配置.."/Audio/A11.mp3",2,nil,nil,0 or 0),
	泥石怪=FMOD类4(wdf配置.."/Audio/A13.mp3",2,nil,nil,0 or 0),
	喷火牛=FMOD类4(wdf配置.."/Audio/A14.mp3",2,nil,nil,0 or 0),
	哥俩好=FMOD类4(wdf配置.."/Audio/A18.mp3",2,nil,nil,0 or 0),
	剑精灵=FMOD类4(wdf配置.."/Audio/A19.mp3",2,nil,nil,0 or 0),
	阴剑=FMOD类4(wdf配置.."/Audio/A19.mp3",2,nil,nil,0 or 0),
	阳剑=FMOD类4(wdf配置.."/Audio/A19.mp3",2,nil,nil,0 or 0),
	雷兽=FMOD类4(wdf配置.."/Audio/A20.mp3",2,nil,nil,0 or 0),
	罗刹鬼姬=FMOD类4(wdf配置.."/Audio/A21.mp3",2,nil,nil,0 or 0),
	狮蝎=FMOD类4(wdf配置.."/Audio/A22.mp3",2,nil,nil,0 or 0),
	垂云叟=FMOD类4(wdf配置.."/Audio/A23.mp3",2,nil,nil,0 or 0),
	范式之魂=FMOD类4(wdf配置.."/Audio/A24.mp3",2,nil,nil,0 or 0),
	浪淘沙=FMOD类4(wdf配置.."/Audio/A25.mp3",2,nil,nil,0 or 0),
	五叶=FMOD类4(wdf配置.."/Audio/A26.mp3",2,nil,nil,0 or 0),
	颜如玉=FMOD类4(wdf配置.."/Audio/A27.mp3",2,nil,nil,0 or 0),
	紫霞仙子=FMOD类4(wdf配置.."/Audio/A34.mp3",2,nil,nil,0 or 0),
	牛魔王=FMOD类4(wdf配置.."/Audio/A35.mp3",2,nil,nil,0 or 0),
	春三十娘=FMOD类4(wdf配置.."/Audio/A34.mp3",2,nil,nil,0 or 0),
	至尊小宝=FMOD类4(wdf配置.."/Audio/A37.mp3",2,nil,nil,0 or 0),
	白晶晶=FMOD类4(wdf配置.."/Audio/A34.mp3",2,nil,nil,0 or 0),
	青霞仙子=FMOD类4(wdf配置.."/Audio/A34.mp3",2,nil,nil,0 or 0),
	泾河龙王=FMOD类4(wdf配置.."/Audio/A40.mp3",2,nil,nil,0 or 0),
	打手=FMOD类4(wdf配置.."/Audio/A45.mp3",2,nil,nil,0 or 0),
	猪怪=FMOD类4(wdf配置.."/Audio/A45.mp3",2,nil,nil,0 or 0),
	夜叉=FMOD类4(wdf配置.."/Audio/A46.mp3",2,nil,nil,0 or 0),
	龙马=FMOD类4(wdf配置.."/Audio/A51.mp3",2,nil,nil,0 or 0),
	画皮娘子=FMOD类4(wdf配置.."/Audio/A52.mp3",2,nil,nil,0 or 0),
	冥灵妃子=FMOD类4(wdf配置.."/Audio/A59.mp3",2,nil,nil,0 or 0),
	葫芦娃娃=FMOD类4(wdf配置.."/Audio/A60.mp3",2,nil,nil,0 or 0),
	当康=FMOD类4(wdf配置.."/Audio/A62.mp3",2,nil,nil,0 or 0),
	赭炎=FMOD类4(wdf配置.."/Audio/A64.mp3",2,nil,nil,0 or 0),
	松鼠=FMOD类4(wdf配置.."/Audio/A66.mp3",2,nil,nil,0 or 0),
	粽小仙=FMOD类4(wdf配置.."/Audio/A68.mp3",2,nil,nil,0 or 0),
	-- 天龙女=FMOD类4(wdf配置.."/Audio/A69.mp3",2,nil,nil,0 or 0),
	-- 吉祥果=FMOD类4(wdf配置.."/Audio/A71.mp3",2,nil,nil,0 or 0),
	-- 铁扇公主=FMOD类4(wdf配置.."/Audio/A72.mp3",2,nil,nil,0 or 0),
	九戒=FMOD类4(wdf配置.."/Audio/A75.mp3",2,nil,nil,0 or 0),
	--金不换=FMOD类4(wdf配置.."/Audio/A77.mp3",2,nil,nil,0 or 0),
	妖火狼=FMOD类4(wdf配置.."/Audio/A83.mp3",2,nil,nil,0 or 0),
	狐小妖=FMOD类4(wdf配置.."/Audio/A92.mp3",2,nil,nil,0 or 0),
	孟极=FMOD类4(wdf配置.."/Audio/A57.mp3",2,nil,nil,0 or 0),
	神·龙马=FMOD类4(wdf配置.."/Audio/A58.wav",2,nil,nil,0 or 0),
	天神·龙马=FMOD类4(wdf配置.."/Audio/A58.wav",2,nil,nil,0 or 0),
}
挨打音效表={
	统一=FMOD类4(wdf配置.."/Audio/RW37.wav",2,nil,nil,0 or 0),
	神·龙马=FMOD类4(wdf配置.."/Audio/A60.wav",2,nil,nil,0 or 0),
    天神·龙马=FMOD类4(wdf配置.."/Audio/A60.wav",2,nil,nil,0 or 0),
}
施法音效表={
	统一=FMOD类4(wdf配置.."/Audio/RW2.wav",2,nil,nil,0 or 0),
	神·吉祥果=FMOD类4(wdf配置.."/Audio/A61.wav",2,nil,nil,0 or 0),
	天神·吉祥果=FMOD类4(wdf配置.."/Audio/A61.wav",2,nil,nil,0 or 0),

}
法术音效表={
	反间之计=FMOD类4(wdf配置.."/Audio/7DA4B40B.wav",2,nil,nil,0 or 0),--tp.资源:载入(wdf配置.."/Audio/主题.mp3","音乐",nil)--FMOD类4(){序号="7DA4B40B",资源="sound.wdf"},
	情真意切=FMOD类4(wdf配置.."/Audio/4079E157.wav",2,nil,nil,0 or 0),--{序号="4079E157",资源="sound.wdf"},
	谗言相加=FMOD类4(wdf配置.."/Audio/6A60DFC8.wav",2,nil,nil,0 or 0),--{序号="6A60DFC8",资源="sound.wdf"},
	借刀杀人=FMOD类4(wdf配置.."/Audio/1532314A.wav",2,nil,nil,0 or 0),--{序号="1532314A",资源="sound.wdf"},
	失心狂乱=FMOD类4(wdf配置.."/Audio/89428D6D.wav",2,nil,nil,0 or 0),--{序号="89428D6D",资源="sound.wdf"},

	作茧自缚=FMOD类4(wdf配置.."/Audio/858EE668.wav",2,nil,nil,0 or 0),--{序号="858EE668",资源="sound.wdf"},
	金蛇缠丝=FMOD类4(wdf配置.."/Audio/065381A5.wav",2,nil,nil,0 or 0),--{序号="065381A5",资源="sound.wdf"},
	天罗地网=FMOD类4(wdf配置.."/Audio/5C6E37A9.wav",2,nil,nil,0 or 0),--{序号="5C6E37A9",资源="sound.wdf"},
	作壁上观=FMOD类4(wdf配置.."/Audio/1D106AE1.wav",2,nil,nil,0 or 0),--{序号="1D106AE1",资源="sound.wdf"},
	四面楚歌=FMOD类4(wdf配置.."/Audio/6D7E89A3.wav",2,nil,nil,0 or 0),--{序号="6D7E89A3",资源="sound.wdf"},

	催眠咒=FMOD类4(wdf配置.."/Audio/D9535056.wav",2,nil,nil,0 or 0),--{序号="D9535056",资源="sound.wdf"},
	瞌睡咒=FMOD类4(wdf配置.."/Audio/0A442082.wav",2,nil,nil,0 or 0),--{序号="0A442082",资源="sound.wdf"},
	离魂咒=FMOD类4(wdf配置.."/Audio/D5E20BC2.wav",2,nil,nil,0 or 0),--{序号="D5E20BC2",资源="sound.wdf"},
	迷魂醉=FMOD类4(wdf配置.."/Audio/CF12D4CB.wav",2,nil,nil,0 or 0),---{序号="CF12D4CB",资源="sound.wdf"},
	百日眠=FMOD类4(wdf配置.."/Audio/5586FB19.wav",2,nil,nil,0 or 0),--{序号="5586FB19",资源="sound.wdf"},

	蛇蝎美人=FMOD类4(wdf配置.."/Audio/8A76B82C.wav",2,nil,nil,0 or 0),--{序号="8A76B82C",资源="sound.wdf"},
	追魂迷香=FMOD类4(wdf配置.."/Audio/F2A2FEE8.wav",2,nil,nil,0 or 0),--{序号="F2A2FEE8",资源="sound.wdf"},
	断肠烈散=FMOD类4(wdf配置.."/Audio/F5298844.wav",2,nil,nil,0 or 0),--{序号="F5298844",资源="sound.wdf"},
	鹤顶红粉=FMOD类4(wdf配置.."/Audio/AF40C083.wav",2,nil,nil,0 or 0),--{序号="AF40C083",资源="sound.wdf"},
	万毒攻心=FMOD类4(wdf配置.."/Audio/E963832B.wav",2,nil,nil,0 or 0),--{序号="E963832B",资源="sound.wdf"},

	夺命勾魂=FMOD类4(wdf配置.."/Audio/1EB9D5CB.wav",2,nil,nil,0 or 0),--{序号="1EB9D5CB",资源="sound.wdf"},
	追神摄魄=FMOD类4(wdf配置.."/Audio/2F2B925B.wav",2,nil,nil,0 or 0),--{序号="2F2B925B",资源="sound.wdf"},
	魔音摄心=FMOD类4(wdf配置.."/Audio/F30EE824.wav",2,nil,nil,0 or 0),--{序号="F30EE824",资源="sound.wdf"},
	销魂蚀骨=FMOD类4(wdf配置.."/Audio/7F967823.wav",2,nil,nil,0 or 0),--{序号="7F967823",资源="sound.wdf"},
	阎罗追命=FMOD类4(wdf配置.."/Audio/FC0F071D.wav",2,nil,nil,0 or 0),--{序号="FC0F071D",资源="sound.wdf"},

	妖之魔力=FMOD类4(wdf配置.."/Audio/A8FDDAB9.wav",2,nil,nil,0 or 0),--{序号="A8FDDAB9",资源="sound.wdf"},
	力神复苏=FMOD类4(wdf配置.."/Audio/4AC3546C.wav",2,nil,nil,0 or 0),--{序号="4AC3546C",资源="sound.wdf"},
	狮王之怒=FMOD类4(wdf配置.."/Audio/608A8727.wav",2,nil,nil,0 or 0),--{序号="608A8727",资源="sound.wdf"},
	兽王神力=FMOD类4(wdf配置.."/Audio/BDF3DAE9.wav",2,nil,nil,0 or 0),--{序号="BDF3DAE9",资源="sound.wdf"},
	魔神附身=FMOD类4(wdf配置.."/Audio/7026818B.wav",2,nil,nil,0 or 0),--{序号="7026818B",资源="sound.wdf"},

	红袖添香=FMOD类4(wdf配置.."/Audio/E5750DDE.wav",2,nil,nil,0 or 0),--{序号="E5750DDE",资源="sound.wdf"},
	莲步轻舞=FMOD类4(wdf配置.."/Audio/991EEAC1.wav",2,nil,nil,0 or 0),--{序号="991EEAC1",资源="sound.wdf"},
	楚楚可怜=FMOD类4(wdf配置.."/Audio/2EB5BED4.wav",2,nil,nil,0 or 0),--{序号="2EB5BED4",资源="sound.wdf"},
	魔神护体=FMOD类4(wdf配置.."/Audio/45063990.wav",2,nil,nil,0 or 0),--{序号="45063990",资源="sound.wdf"},
	含情脉脉=FMOD类4(wdf配置.."/Audio/CA2B4AA8.wav",2,nil,nil,0 or 0),--{序号="CA2B4AA8",资源="sound.wdf"},

	魔之飞步=FMOD类4(wdf配置.."/Audio/04FD7D2D.wav",2,nil,nil,0 or 0),--{序号="04FD7D2D",资源="sound.wdf"},
	急速之魔=FMOD类4(wdf配置.."/Audio/438851E8.wav",2,nil,nil,0 or 0),--{序号="438851E8",资源="sound.wdf"},
	魔神飞舞=FMOD类4(wdf配置.."/Audio/F555F466.wav",2,nil,nil,0 or 0),--{序号="F555F466",资源="sound.wdf"},
	天外飞魔=FMOD类4(wdf配置.."/Audio/0EED5066.wav",2,nil,nil,0 or 0),--{序号="0EED5066",资源="sound.wdf"},
	乾坤借速=FMOD类4(wdf配置.."/Audio/D216F160.wav",2,nil,nil,0 or 0),--{序号="D216F160",资源="sound.wdf"},

	飞砂走石=FMOD类4(wdf配置.."/Audio/210EE75F.wav",2,nil,nil,0 or 0),--{序号="210EE75F",资源="sound.wdf"},
	乘风破浪=FMOD类4(wdf配置.."/Audio/00F46AED.wav",2,nil,nil,0 or 0),--{序号="00F46AED",资源="sound.wdf"},
	太乙生风=FMOD类4(wdf配置.."/Audio/C53C7E40.wav",2,nil,nil,0 or 0),--{序号="C53C7E40",资源="sound.wdf"},
	风雷涌动=FMOD类4(wdf配置.."/Audio/C46776E4.wav",2,nil,nil,0 or 0),--{序号="C46776E4",资源="sound.wdf"},
	袖里乾坤=FMOD类4(wdf配置.."/Audio/992695BF.wav",2,nil,nil,0 or 0),--{序号="992695BF",资源="sound.wdf"},

	雷霆霹雳=FMOD类4(wdf配置.."/Audio/87948020.wav",2,nil,nil,0 or 0),--{序号="87948020",资源="sound.wdf"},
	日照光华=FMOD类4(wdf配置.."/Audio/879132BF.wav",2,nil,nil,0 or 0),--{序号="879132BF",资源="sound.wdf"},
	雷神怒击=FMOD类4(wdf配置.."/Audio/F6EE8F02.wav",2,nil,nil,0 or 0),--{序号="F6EE8F02",资源="sound.wdf"},
	电闪雷鸣=FMOD类4(wdf配置.."/Audio/79EB87A3.wav",2,nil,nil,0 or 0),--{序号="79EB87A3",资源="sound.wdf"},
	天诛地灭=FMOD类4(wdf配置.."/Audio/93552858.wav",2,nil,nil,0 or 0),--{序号="93552858",资源="sound.wdf"},

	龙卷雨击=FMOD类4(wdf配置.."/Audio/0C9B6653.wav",2,nil,nil,0 or 0),--{序号="0C9B6653",资源="sound.wdf"},
	龙腾水溅=FMOD类4(wdf配置.."/Audio/FC155C24.wav",2,nil,nil,0 or 0),--{序号="FC155C24",资源="sound.wdf"},
	龙啸九天=FMOD类4(wdf配置.."/Audio/8D1A115D.wav",2,nil,nil,0 or 0),--{序号="8D1A115D",资源="sound.wdf"},
	蛟龙出海=FMOD类4(wdf配置.."/Audio/AD42F1C7.wav",2,nil,nil,0 or 0),--{序号="AD42F1C7",资源="sound.wdf"},
	九龙冰封=FMOD类4(wdf配置.."/Audio/92FCC21E.wav",2,nil,nil,0 or 0),--{序号="92FCC21E",资源="sound.wdf"},

	地狱烈火=FMOD类4(wdf配置.."/Audio/BAC11D9F.wav",2,nil,nil,0 or 0),--{序号="BAC11D9F",资源="sound.wdf"},
	天雷怒火=FMOD类4(wdf配置.."/Audio/AA98F001.wav",2,nil,nil,0 or 0),--{序号="AA98F001",资源="sound.wdf"},
	三味真火=FMOD类4(wdf配置.."/Audio/FDDAEB71.wav",2,nil,nil,0 or 0),--{序号="FDDAEB71",资源="sound.wdf"},
	烈火骄阳=FMOD类4(wdf配置.."/Audio/3E51C899.wav",2,nil,nil,0 or 0),--{序号="3E51C899",资源="sound.wdf"},
	九阴纯火=FMOD类4(wdf配置.."/Audio/89053AD3.wav",2,nil,nil,0 or 0),--{序号="89053AD3",资源="sound.wdf"},

	幽冥鬼火=FMOD类4(wdf配置.."/Audio/91BA3268.wav",2,nil,nil,0 or 0),--{序号="91BA3268",资源="sound.wd2"},
	火影迷踪=FMOD类4(wdf配置.."/Audio/70ECE526.wav",2,nil,nil,0 or 0),--{序号="70ECE526",资源="sound.wd2"},
	冥烟销骨=FMOD类4(wdf配置.."/Audio/6499EE9D.wav",2,nil,nil,0 or 0),--{序号="6499EE9D",资源="sound.wd2"},
	落日熔金=FMOD类4(wdf配置.."/Audio/9D00A31D.wav",2,nil,nil,0 or 0),--{序号="9D00A31D",资源="sound.wd2"},
	血海深仇=FMOD类4(wdf配置.."/Audio/187FCD1A.wav",2,nil,nil,0 or 0),--{序号="187FCD1A",资源="sound.wd2"},

	吸血水蛭=FMOD类4(wdf配置.."/Audio/A50537C6.wav",2,nil,nil,0 or 0),--{序号="A50537C6",资源="sound.wd2"},
	六翅毒蝉=FMOD类4(wdf配置.."/Audio/692FB22F.wav",2,nil,nil,0 or 0),--{序号="692FB22F",资源="sound.wd2"},
	啮骨抽髓=FMOD类4(wdf配置.."/Audio/592174E7.wav",2,nil,nil,0 or 0),--{序号="592174E7",资源="sound.wd2"},
	血煞之蛊=FMOD类4(wdf配置.."/Audio/5DEB3089.wav",2,nil,nil,0 or 0),--{序号="5DEB3089",资源="sound.wd2"},
	吸星大法=FMOD类4(wdf配置.."/Audio/BB4A31E9.wav",2,nil,nil,0 or 0),--{序号="BB4A31E9",资源="sound.wd2"},

	麻沸散=FMOD类4(wdf配置.."/Audio/0D182246.wav",2,nil,nil,0 or 0),--{序号="0D182246",资源="sound.wd2"},
	鬼失惊=FMOD类4(wdf配置.."/Audio/1A872FB0.wav",2,nil,nil,0 or 0),--{序号="1A872FB0",资源="sound.wd2"},
	乱魂钉=FMOD类4(wdf配置.."/Audio/D80CE00D.wav",2,nil,nil,0 or 0),--{序号="D80CE00D",资源="sound.wd2"},
	失心疯=FMOD类4(wdf配置.."/Audio/F9B080F2.wav",2,nil,nil,0 or 0),--{序号="F9B080F2",资源="sound.wd2"},
	孟婆汤=FMOD类4(wdf配置.."/Audio/6A12B7BA.wav",2,nil,nil,0 or 0),--{序号="6A12B7BA",资源="sound.wd2"},

	幽怜魅影=FMOD类4(wdf配置.."/Audio/42BF74E5.wav",2,nil,nil,0 or 0),--{序号="42BF74E5",资源="sound.wd2"},
	醉生梦死=FMOD类4(wdf配置.."/Audio/A249FA7D.wav",2,nil,nil,0 or 0),--{序号="A249FA7D",资源="sound.wd2"},
	一曲销魂=FMOD类4(wdf配置.."/Audio/7FFF61E7.wav",2,nil,nil,0 or 0),--{序号="7FFF61E7",资源="sound.wd2"},
	秦丝冰雾=FMOD类4(wdf配置.."/Audio/BE68BDBF.wav",2,nil,nil,0 or 0),--{序号="BE68BDBF",资源="sound.wd2"},
	倩女幽魂=FMOD类4(wdf配置.."/Audio/6A12B7BA.wav",2,nil,nil,0 or 0),--{序号="6A12B7BA",资源="sound.wd2"},
	宝宝统一=FMOD类4(wdf配置.."/Audio/04AE10A2.wav",2,nil,nil,0 or 0),--{序号="6A12B7BA",资源="sound.wd2"},
	男性统一=FMOD类4(wdf配置.."/Audio/0324EFA2.wav",2,nil,nil,0 or 0),--{序号="6A12B7BA",资源="sound.wd2"},
	女性统一=FMOD类4(wdf配置.."/Audio/00085193.wav",2,nil,nil,0 or 0),--{序号="6A12B7BA",资源="sound.wd2"},
}
角色攻击音效表={
	逍遥生=FMOD类4(wdf配置.."/Audio/RW307.wav",2,nil,nil,0 or 0),
    剑侠客=FMOD类4(wdf配置.."/Audio/RW603.wav",2,nil,nil,0 or 0),
    猛壮士=FMOD类4(wdf配置.."/Audio/RW395.wav",2,nil,nil,0 or 0),
    飞剑侠=FMOD类4(wdf配置.."/Audio/RW58.wav",2,nil,nil,0 or 0),
    纯阳子=FMOD类4(wdf配置.."/Audio/RW260.wav",2,nil,nil,0 or 0),
    神秀生=FMOD类4(wdf配置.."/Audio/RW260.wav",2,nil,nil,0 or 0),
    俏千金=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    英女侠=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    飞燕女=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    燕山雪=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    玲珑女=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    红拂女=FMOD类4(wdf配置.."/Audio/RW686.wav",2,nil,nil,0 or 0),
    智圣仙=FMOD类4(wdf配置.."/Audio/RW260.wav",2,nil,nil,0 or 0),
    龙战将=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    神天兵=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    武尊神=FMOD类4(wdf配置.."/Audio/RW541.wav",2,nil,nil,0 or 0),
    紫薇神=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    青阳使=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    舞天姬=FMOD类4(wdf配置.."/Audio/RW969.wav",2,nil,nil,0 or 0),
    玄剑娥=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    精灵仙=FMOD类4(wdf配置.."/Audio/RW207.wav",2,nil,nil,0 or 0),
    玄天姬=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    霓裳仙=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    云中君=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    巨魔王=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    夺命妖=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    虎头怪=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    逆天魔=FMOD类4(wdf配置.."/Audio/RW260.wav",2,nil,nil,0 or 0),
    混天魔=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    绝影魔=FMOD类4(wdf配置.."/Audio/RW322.wav",2,nil,nil,0 or 0),
    狐美人=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    骨精灵=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    小蛮妖=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    媚灵狐=FMOD类4(wdf配置.."/Audio/RW1369.wav",2,nil,nil,0 or 0),
    九尾狐=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    霜月灵=FMOD类4(wdf配置.."/Audio/RW451.wav",2,nil,nil,0 or 0),
    无涯子=FMOD类4(wdf配置.."/Audio/RW110.wav",2,nil,nil,0 or 0),
    南冠客=FMOD类4(wdf配置.."/Audio/RW110.wav",2,nil,nil,0 or 0),
    祭剑魂=FMOD类4(wdf配置.."/Audio/RW96.wav",2,nil,nil,0 or 0),
    猎魂引=FMOD类4(wdf配置.."/Audio/RW70.wav",2,nil,nil,0 or 0),
    幽梦影=FMOD类4(wdf配置.."/Audio/RW402.wav",2,nil,nil,0 or 0),
    墨衣行=FMOD类4(wdf配置.."/Audio/RW134.wav",2,nil,nil,0 or 0),
    夜溪灵=FMOD类4(wdf配置.."/Audio/RW127.wav",2,nil,nil,0 or 0),
    镜花影=FMOD类4(wdf配置.."/Audio/RW134.wav",2,nil,nil,0 or 0),
}
角色施法音效表={
	统一=FMOD类4(wdf配置.."/Audio/RW2.wav",2,nil,nil,0 or 0),
    逍遥生=FMOD类4(wdf配置.."/Audio/RW401.wav",2,nil,nil,0 or 0),
    剑侠客=FMOD类4(wdf配置.."/Audio/RW401.wav",2,nil,nil,0 or 0),
    猛壮士=FMOD类4(wdf配置.."/Audio/RW93.wav",2,nil,nil,0 or 0),
    飞剑侠=FMOD类4(wdf配置.."/Audio/RW342.wav",2,nil,nil,0 or 0),
    纯阳子=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    俏千金=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    英女侠=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    飞燕女=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    燕山雪=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    红拂女=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    智圣仙=FMOD类4(wdf配置.."/Audio/RW1917.wav",2,nil,nil,0 or 0),
    龙战将=FMOD类4(wdf配置.."/Audio/RW1906.wav",2,nil,nil,0 or 0),
    神天兵=FMOD类4(wdf配置.."/Audio/RW1681.wav",2,nil,nil,0 or 0),
    武尊神=FMOD类4(wdf配置.."/Audio/RW738.wav",2,nil,nil,0 or 0),
    紫薇神=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    舞天姬=FMOD类4(wdf配置.."/Audio/RW746.wav",2,nil,nil,0 or 0),
    玄剑娥=FMOD类4(wdf配置.."/Audio/RW341.wav",2,nil,nil,0 or 0),
    精灵仙=FMOD类4(wdf配置.."/Audio/RW746.wav",2,nil,nil,0 or 0),
    玄天姬=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    霓裳仙=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    巨魔王=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    夺命妖=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    虎头怪=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    逆天魔=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    混天魔=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    狐美人=FMOD类4(wdf配置.."/Audio/RW746.wav",2,nil,nil,0 or 0),
    骨精灵=FMOD类4(wdf配置.."/Audio/RW746.wav",2,nil,nil,0 or 0),
    小蛮妖=FMOD类4(wdf配置.."/Audio/RW746.wav",2,nil,nil,0 or 0),
    媚灵狐=FMOD类4(wdf配置.."/Audio/RW1122.wav",2,nil,nil,0 or 0),
    九尾狐=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    无涯子=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    祭剑魂=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    猎魂引=FMOD类4(wdf配置.."/Audio/RW145.wav",2,nil,nil,0 or 0),
    幽梦影=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    墨衣行=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    夜溪灵=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),

    神秀生=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    玲珑女=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    青阳使=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    云中君=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
    绝影魔=FMOD类4(wdf配置.."/Audio/RW1906.wav",2,nil,nil,0 or 0),
    霜月灵=FMOD类4(wdf配置.."/Audio/RW342.wav",2,nil,nil,0 or 0),
    南冠客=FMOD类4(wdf配置.."/Audio/RW1906.wav",2,nil,nil,0 or 0),
    镜花影=FMOD类4(wdf配置.."/Audio/RW1135.wav",2,nil,nil,0 or 0),
}
角色挨打音效表={
	统一=FMOD类4(wdf配置.."/Audio/RW37.wav",2,nil,nil,0 or 0),
    逍遥生=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    剑侠客=FMOD类4(wdf配置.."/Audio/RW255.wav",2,nil,nil,0 or 0),
    猛壮士=FMOD类4(wdf配置.."/Audio/RW103.wav",2,nil,nil,0 or 0),
    飞剑侠=FMOD类4(wdf配置.."/Audio/RW60.wav",2,nil,nil,0 or 0),
    纯阳子=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    俏千金=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    英女侠=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    飞燕女=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    燕山雪=FMOD类4(wdf配置.."/Audio/RW128.wav",2,nil,nil,0 or 0),
    红拂女=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    智圣仙=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    龙战将=FMOD类4(wdf配置.."/Audio/RW278.wav",2,nil,nil,0 or 0),
    神天兵=FMOD类4(wdf配置.."/Audio/RW278.wav",2,nil,nil,0 or 0),
    武尊神=FMOD类4(wdf配置.."/Audio/RW345.wav",2,nil,nil,0 or 0),
    紫薇神=FMOD类4(wdf配置.."/Audio/RW345.wav",2,nil,nil,0 or 0),
    舞天姬=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    玄剑娥=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    精灵仙=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    玄天姬=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    霓裳仙=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    巨魔王=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    夺命妖=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    虎头怪=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    逆天魔=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    混天魔=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    狐美人=FMOD类4(wdf配置.."/Audio/RW104.wav",2,nil,nil,0 or 0),
    骨精灵=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    小蛮妖=FMOD类4(wdf配置.."/Audio/RW142.wav",2,nil,nil,0 or 0),
    媚灵狐=FMOD类4(wdf配置.."/Audio/RW1358.wav",2,nil,nil,0 or 0),
    九尾狐=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    无涯子=FMOD类4(wdf配置.."/Audio/RW78.wav",2,nil,nil,0 or 0),
    祭剑魂=FMOD类4(wdf配置.."/Audio/RW125.wav",2,nil,nil,0 or 0),
    猎魂引=FMOD类4(wdf配置.."/Audio/RW135.wav",2,nil,nil,0 or 0),
    幽梦影=FMOD类4(wdf配置.."/Audio/RW155.wav",2,nil,nil,0 or 0),
    墨衣行=FMOD类4(wdf配置.."/Audio/RW64.wav",2,nil,nil,0 or 0),
    夜溪灵=FMOD类4(wdf配置.."/Audio/RW57.wav",2,nil,nil,0 or 0),

    神秀生=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    玲珑女=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    青阳使=FMOD类4(wdf配置.."/Audio/RW278.wav",2,nil,nil,0 or 0),
    云中君=FMOD类4(wdf配置.."/Audio/RW50.wav",2,nil,nil,0 or 0),
    绝影魔=FMOD类4(wdf配置.."/Audio/RW241.wav",2,nil,nil,0 or 0),
    霜月灵=FMOD类4(wdf配置.."/Audio/RW142.wav",2,nil,nil,0 or 0),
    南冠客=FMOD类4(wdf配置.."/Audio/RW78.wav",2,nil,nil,0 or 0),
    镜花影=FMOD类4(wdf配置.."/Audio/RW104.wav",2,nil,nil,0 or 0),
}

		战斗背景音效表={
	    [1]=FMOD类4(wdf配置.."/Audio/战斗音乐1.mp3",2,nil,nil,0 or 0),--tp.资源:载入(wdf配置.."/Audio/战斗音乐"..内容.音乐..".mp3","音乐",nil)
	    [2]=FMOD类4(wdf配置.."/Audio/战斗音乐2.mp3",2,nil,nil,0 or 0),
	    [3]=FMOD类4(wdf配置.."/Audio/战斗音乐3.mp3",2,nil,nil,0 or 0),
	    [4]=FMOD类4(wdf配置.."/Audio/战斗音乐4.mp3",2,nil,nil,0 or 0),
	    [5]=FMOD类4(wdf配置.."/Audio/战斗音乐5.mp3",2,nil,nil,0 or 0),
	    [6]=FMOD类4(wdf配置.."/Audio/战斗音乐6.mp3",2,nil,nil,0 or 0),
	    [7]=FMOD类4(wdf配置.."/Audio/战斗音乐7.mp3",2,nil,nil,0 or 0),
	    [8]=FMOD类4(wdf配置.."/Audio/战斗音乐8.mp3",2,nil,nil,0 or 0),
	    [9]=FMOD类4(wdf配置.."/Audio/战斗音乐9.mp3",2,nil,nil,0 or 0),
	    [10]=FMOD类4(wdf配置.."/Audio/战斗音乐10.mp3",2,nil,nil,0 or 0),
	    [11]=FMOD类4(wdf配置.."/Audio/战斗音乐11.mp3",2,nil,nil,0 or 0),
	    [12]=FMOD类4(wdf配置.."/Audio/战斗音乐12.mp3",2,nil,nil,0 or 0),
	    [13]=FMOD类4(wdf配置.."/Audio/战斗音乐13.mp3",2,nil,nil,0 or 0),
	}

    地图背景音效表={
    [1]=FMOD类4(wdf配置.."/Audio/92DD1A7A.mp3",2,nil,nil,0 or 0),
    [2]=FMOD类4(wdf配置.."/Audio/2C3D8AF0.mp3",2,nil,nil,0 or 0),
    [3]=FMOD类4(wdf配置.."/Audio/05122F2E.mp3",2,nil,nil,0 or 0),
    [4]=FMOD类4(wdf配置.."/Audio/0760A6FF.mp3",2,nil,nil,0 or 0),
    [5]=FMOD类4(wdf配置.."/Audio/12CA4D6F.mp3",2,nil,nil,0 or 0),
}
function 取模型初始数据(模型)
  local 角色信息 = {
    俏千金 = {模型="俏千金",性别="女",种族="人",门派={"方寸山","女儿村","程府"},武器={"刀","枪"}},
    英女侠 = {模型="英女侠",性别="女",种族="人",门派={"方寸山","化生寺","程府"},武器={"棒","刀"}},
    飞燕女 = {模型="飞燕女",性别="女",种族="人",门派={"方寸山","女儿村","程府"},武器={"钩","鞭"}},
    燕山雪 = {模型="燕山雪",性别="女",种族="人",门派={"方寸山","女儿村","程府"},武器={"刀","剑"}},
    红拂女 = {模型="红拂女",性别="女",种族="人",门派={"方寸山","女儿村","程府"},武器={"剑","鞭"}},
    玲珑女 = {模型="玲珑女",性别="女",种族="人",门派={"方寸山","女儿村","程府"},武器={"刀"}},
    猛壮士 = {模型="猛壮士",性别="男",种族="人",门派={"程府","化生寺","方寸山"},武器={"拳","斧"}},
    逍遥生 = {模型="逍遥生",性别="男",种族="人",门派={"程府","化生寺","方寸山"},武器={"扇","剑"}},
    剑侠客 = {模型="剑侠客",性别="男",种族="人",门派={"程府","化生寺","方寸山"},武器={"锤","剑"}},
    飞剑侠 = {模型="飞剑侠",性别="男",种族="人",门派={"程府","化生寺","方寸山"},武器={"拳","剑"}},
    纯阳子 = {模型="纯阳子",性别="男",种族="人",门派={"程府","化生寺","方寸山"},武器={"扇","书"}},
    神秀生 = {模型="神秀生",性别="男",种族="人",门派={"程府","化生寺","方寸山"},武器={"剑"}},
    狐美人 = {模型="狐美人",性别="女",种族="魔",门派={"盘丝洞","地府","魔王寨"},武器={"爪","鞭"}},
    骨精灵 = {模型="骨精灵",性别="女",种族="魔",门派={"盘丝洞","地府","魔王寨"},武器={"棒","剑"}},
    小蛮妖 = {模型="小蛮妖",性别="女",种族="魔",门派={"盘丝洞","地府","魔王寨"},武器={"钩","刀"}},
    媚灵狐 = {模型="媚灵狐",性别="女",种族="魔",门派={"盘丝洞","地府","魔王寨"},武器={"刀","环"}},
    九尾狐 = {模型="九尾狐",性别="女",种族="魔",门派={"盘丝洞","地府","魔王寨"},武器={"爪","鞭"}},
    霜月灵 = {模型="霜月灵",性别="女",种族="魔",门派={"盘丝洞","地府","魔王寨"},武器={"刀"}},
    夺命妖 = {模型="夺命妖",性别="男",种族="魔",门派={"狮驼岭","地府","魔王寨"},武器={"刀","幡"}},
    巨魔王 = {模型="巨魔王",性别="男",种族="魔",门派={"狮驼岭","地府","魔王寨"},武器={"刀","枪"}},
    虎头怪 = {模型="虎头怪",性别="男",种族="魔",门派={"狮驼岭","地府","魔王寨"},武器={"棒","枪"}},
    逆天魔 = {模型="逆天魔",性别="男",种族="魔",门派={"狮驼岭","地府","魔王寨"},武器={"枪","斧"}},
    混天魔 = {模型="混天魔",性别="男",种族="魔",门派={"狮驼岭","地府","魔王寨"},武器={"刀","斧"}},
    绝影魔 = {模型="绝影魔",性别="男",种族="魔",门派={"狮驼岭","地府","魔王寨"},武器={"枪"}},
    舞天姬 = {模型="舞天姬",性别="女",种族="仙",门派={"天宫","普陀山","龙宫"},武器={"飘","棒"}},
    玄剑娥 = {模型="玄剑娥",性别="女",种族="仙",门派={"天宫","普陀山","龙宫"},武器={"枪","剑"}},
    精灵仙 = {模型="精灵仙",性别="女",种族="仙",门派={"天宫","普陀山","龙宫"},武器={"拳","环"}},
    玄天姬 = {模型="玄天姬",性别="女",种族="仙",门派={"天宫","普陀山","龙宫"},武器={"飘","飘"}},
    霓裳仙 = {模型="霓裳仙",性别="女",种族="仙",门派={"天宫","普陀山","龙宫"},武器={"飘","飘"}},
    云中君 = {模型="云中君",性别="女",种族="仙",门派={"天宫","普陀山","龙宫"},武器={"飘"}},
    神天兵 = {模型="神天兵",性别="男",种族="仙",门派={"天宫","五庄观","龙宫"},武器={"锤","枪"}},
    龙战将 = {模型="龙战将",性别="男",种族="仙",门派={"天宫","五庄观","龙宫"},武器={"棒","爪"}},
    智圣仙 = {模型="智圣仙",性别="男",种族="仙",门派={"天宫","五庄观","龙宫"},武器={"剑","浮尘"}},
    武尊神 = {模型="武尊神",性别="男",种族="仙",门派={"天宫","五庄观","龙宫"},武器={"枪","爪"}},
    紫薇神 = {模型="紫薇神",性别="男",种族="仙",门派={"天宫","五庄观","龙宫"},武器={"剑","幡"}},
    青阳使 = {模型="青阳使",性别="男",种族="仙",门派={"天宫","五庄观","龙宫"},武器={"枪"}},
    夜溪灵 = {模型="夜溪灵",性别="女",种族="鬼",门派={"白骨洞","阴都","兰若寺"},武器={"灯","环"}},
    幽梦影 = {模型="幽梦影",性别="女",种族="鬼",门派={"白骨洞","阴都","兰若寺"},武器={"飘","环"}},
    墨衣行 = {模型="墨衣行",性别="女",种族="鬼",门派={"白骨洞","阴都","兰若寺"},武器={"鞭","钩"}},
    镜花影 = {模型="镜花影",性别="女",种族="鬼",门派={"白骨洞","阴都","兰若寺"},武器={"剑"}},
    猎魂引 = {模型="猎魂引",性别="男",种族="鬼",门派={"白骨洞","阴都","三尸派"},武器={"拳","枪"}},
    无涯子 = {模型="无涯子",性别="男",种族="鬼",门派={"白骨洞","阴都","三尸派"},武器={"书","幡"}},
    祭剑魂 = {模型="祭剑魂",性别="男",种族="鬼",门派={"白骨洞","阴都","三尸派"},武器={"刀","剑"}},
    南冠客 = {模型="南冠客",性别="男",种族="鬼",门派={"白骨洞","阴都","三尸派"},武器={"剑"}},
    木兰行 = {模型="木兰行",性别="女",种族="龙",门派={"瀛洲","流洲","蓬莱"},武器={"弓","枪"}},
    莫解语 = {模型="莫解语",性别="女",种族="龙",门派={"瀛洲","流洲","蓬莱"},武器={"剑","灯"}},
    骊珠儿 = {模型="骊珠儿",性别="女",种族="龙",门派={"瀛洲","流洲","蓬莱"},武器={"锤","钩"}},
    沧浪君 = {模型="沧浪君",性别="男",种族="龙",门派={"方壶","流洲","蓬莱"},武器={"剑","书"}},
    龙渊客 = {模型="龙渊客",性别="男",种族="龙",门派={"方壶","流洲","蓬莱"},武器={"枪","刀"}},
    忘忧子 = {模型="忘忧子",性别="男",种族="龙",门派={"方壶","流洲","蓬莱"},武器={"弓","环"}},

  }
  return 角色信息[模型]
end

-- function 引擎.取音效(yx)
-- 	local yxs = {}
-- 	if yx == "逍遥生" then
-- 		yxs = {死亡=0x00085193,挨打=0x00085193,施法=0x00085193,攻击=0x00085193,防御=0x00085193,资源="sound.wdf"}
-- 	elseif yx == "猛壮士" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "剑侠客" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "飞剑侠" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "纯阳子" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "神秀生" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "夺命妖" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "巨魔王" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "虎头怪" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "逆天魔" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "混天魔" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "绝影魔" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "神天兵" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "龙战将" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "智圣仙" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "武尊神" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "紫薇神" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "青阳使" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "猎魂引" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "无涯子" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "祭剑魂" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "南冠客" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "沧浪君" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "龙渊客" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "忘忧子" then
-- 		yxs = {死亡=0x1D41AE2C,挨打=0x0BC07F9B,施法=nil,攻击=0x16A7F244,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "俏千金" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "英女侠" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "飞燕女" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "燕山雪" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "红拂女" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "玲珑女" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "狐美人" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "骨精灵" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "小蛮妖" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "媚灵狐" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "九尾狐" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "霜月灵" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "舞天姬" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "玄剑娥" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "精灵仙" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "玄天姬" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "霓裳仙" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "云中君" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "夜溪灵" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "幽梦影" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "墨衣行" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "镜花影" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "木兰行" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "莫解语" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}
-- 	elseif yx == "骊珠儿" then
-- 		yxs = {死亡=0x0CD69AD2,挨打=0x04EC461C,施法=nil,攻击=0x00085193,防御=0x053D9A4B,资源="sound.wdf"}



-- 	end




-- 	return yxs
-- end

