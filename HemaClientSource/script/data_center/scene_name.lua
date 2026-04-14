--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-08 21:24:49
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
function 取正常地图(id)
 	if id>=1600 and id <=1620 then
     	return false
  	elseif id==5001 then
     	return false
    elseif id>=6003 and id<=6009 then
    	return false
    elseif id>=6010 and id<=6019 then
    	return false
    elseif id==6020 then
    	return false
    end
  	return true
end

function 取地图名称(id)
	-- if id==nil then
	--     return "未知"
	-- end


	if id==1002 then
	 	return "化生寺"
	elseif id == 1003 then
	 	return "皇宫"
	elseif id == 1004 or id == 6004 then
	 	return "大雁塔一层"
	elseif id == 1005 or id == 6005 then
	 	return "大雁塔二层"
	elseif id == 1006 or id == 6006 then
	 	return "大雁塔三层"
	elseif id == 1007 or id == 6007 then
	 	return "大雁塔四层"
	elseif id == 1008 or id == 6008 then
	 	return "大雁塔五层"
	elseif id == 1090 or id == 6090 then
	 	return "大雁塔六层"
	elseif id == 1009 or id == 6009 then
	 	return "大雁塔顶"
	elseif id == 1013 then
	 	return "长安钱庄"
	elseif id == 1014 then
	 	return "长安当铺"
	elseif id == 1015 then
	 	return "长安杂货店"
	elseif id == 1022 then
	 	return "长安布庄"
	elseif id == 1041 then
	 	return "大雄宝殿"
	elseif id == 1043 then
	 	return "玄空僧房"
	elseif id == 1044 then
	 	return "金銮殿"
	elseif id == 1049 then
	 	return "丞相府"
	elseif id == 1050 then
	 	return "衙门"
	elseif id == 1051 then
	 	return "死牢"
	elseif id == 1054 then
	 	return "程咬金府"
	elseif id == 1070 then
	 	return "长寿村"
	elseif id == 1091 then
	 	return "长寿村外"
	elseif id == 1092 then
	 	return "傲来国"
	elseif id == 1103 then
	 	return "水帘洞"
	elseif id == 1124 then
	 	return "阎王书房"
	elseif id == 1125 then
	 	return "轮回司"
	elseif id == 1127 then
	 	return "地狱迷宫二层"
	elseif id == 1128 then
	 	return "地狱迷宫四层"
	elseif id == 1129 then
	 	return "地狱迷宫一层"
	elseif id == 1130 then
	 	return "地狱迷宫三层"
	elseif id == 1131 then
	 	return "狮驼岭"
	elseif id == 1134 then
	 	return "狮子洞"
	elseif id == 1135 then
	 	return "方寸山"
	elseif id == 1136 then
	 	return "方寸后山"
	elseif id == 1137 then
	 	return "方寸大殿"
	elseif id == 1140 then
	 	return "普陀山"
	elseif id == 1141 then
	 	return "潮音洞"
	elseif id == 1142 then
	 	return "女儿村"
	elseif id == 1143 then
	 	return "孙婆婆家"
	elseif id == 1144 then
	 	return "盘丝洞"
	elseif id == 1145 then
	 	return "魔王寨"
	elseif id == 1146 then
	 	return "五庄观"
	elseif id == 1147 then
	 	return "五庄观大殿"
	elseif id == 1174 then
	 	return "北俱芦洲"
	elseif id == 1177 then
	 	return "龙窟一层"
	elseif id == 1178 then
	 	return "龙窟二层"
	elseif id == 1179 then
	 	return "龙窟三层"
	elseif id == 1180 then
	 	return "龙窟四层"
	elseif id == 1181 then
	 	return "龙窟五层"
	elseif id == 1182 then
	 	return "龙窟六层"
	elseif id == 1183 then
	 	return "龙窟七层"
	elseif id == 1184 then
	 	return "GM之家"
	elseif id == 1185 then
	 	return "长安茅厕"
	elseif id == 1186 then
	 	return "凤巢一层"
	elseif id == 1187 then
	 	return "凤巢二层"
	elseif id == 1188 then
	 	return "凤巢三层"
	elseif id == 1189 then
	 	return "凤巢四层"
	elseif id == 1190 then
	 	return "凤巢五层"
	elseif id == 1191 then
	 	return "凤巢六层"
	elseif id == 1192 then
	 	return "凤巢七层"
	elseif id == 1193 then
	 	return "长安城东"
	elseif id == 1201 then
	 	return "瑶池"
	elseif id == 1203 then
	 	return "斧头帮"
	elseif id == 1236 then
	 	return "洛阳城"
	elseif id == 1291 then
	 	return "须弥山"
	elseif id == 1293 then
	 	return "天宫寻宝一层"
	elseif id == 6293 then
	 	return "水陆大会"
	elseif id == 1294 then
	 	return "天宫寻宝二层"
	elseif id == 1295 then
	 	return "四圣庄"
	elseif id == 1299 then
	 	return "万寿山"
	elseif id == 1300 then
	 	return "白骨山"
	elseif id == 1301 then
	 	return "白骨洞"
	elseif id == 1349 then
	 	return "灵兽村"
	elseif id == 1379 then
	 	return "人参果园"
	elseif id == 1381 then
	 	return "修罗古城"
	elseif id == 1385 then
	 	return "大闹天宫"
	elseif id == 1392 then
	 	return "龙神比武场"
	elseif id == 1394 then
	 	return "阴都殿"
	elseif id == 1395 then
	 	return "兰若寺"
	elseif id == 1410 then
	 	return "长安"
	elseif id == 1441 then
	 	return "魔王中殿"
	elseif id == 1442 then
	 	return "移山大殿"
	elseif id == 1444 then
	 	return "通风幻阵"
	elseif id == 1461 then
	 	return "帮派"
	elseif id == 1208 then
	 	return "东海渔村"
	elseif id == 1465 then
	 	return "珊瑚海岛"
	elseif id == 1466 then
	 	return "地下鬼岛"
	elseif id == 1472 then
	 	return "天宫"
	elseif id == 1473 then
	 	return "御马监"
	elseif id == 2473 then
	 	return "灵兽园"
	elseif id == 3473 then
	 	return "万兽园"
	elseif id == 4473 then
	 	return "圣兽园"
	elseif id == 1474 then
	 	return "广寒宫"
	elseif id == 1475 then
	 	return "老君丹房"
	elseif id == 1477 then
	 	return "大唐境内"
	elseif id == 1478 then
	 	return "大唐边境"
	elseif id == 1499 then
	 	return "凌霄宝殿"
	elseif id == 1529 then
	 	return "宝象国"
	elseif id == 1537 then
	 	return "平顶山"
	elseif id == 1538 then
	 	return "火云戈壁"
	elseif id == 1539 then
	 	return "波月洞"
	elseif id == 1540 then
	 	return "莲花洞"
	elseif id == 1541 then
	 	return "火云洞"
	elseif id == 1542 then
	 	return "金兜洞"
	elseif id == 1550 then
	 	return "女儿国"
	elseif id == 1552 then
	 	return "女儿国国王寝宫"
	elseif id == 1553 then
	 	return "女儿国王宫"
	elseif id == 1572 then
	 	return "无忧谷"
	elseif id == 1585 then
	 	return "富甲天下"
	elseif id == 1586 then
	 	return "富甲天下"
	elseif id == 1595 then
	 	return "孤竹城"
	elseif id == 1616 then
	 	return "地府"
	elseif id == 1627 then
	 	return "阎王殿"
	elseif id == 1629 then
	 	return "齐天大殿"
	elseif id == 1635 then
	 	return "五指山"
	elseif id == 1217 then
	 	return "蟠桃园"
	elseif id == 1028 then
	 	return "长安酒店"
	elseif id == 1020 then
	 	return "长安武器店"
	elseif id == 1025 then
	 	return "冯记铁铺"
	elseif id == 1018 then
	 	return "长安乐坊"
	elseif id == 1033 then
	 	return "留香阁"
	elseif id == 1010 then
	 	return "长安赌坊"
	elseif id == 1015 then
	 	return "广源钱庄"
	elseif id == 5035 then
	 	return "张记布庄"
	elseif id == 1027 then
	 	return "广源酒馆"
	elseif id == 1016 then
	 	return "回春堂"
	elseif id == 1019 then
	 	return "长安书店"
	elseif id == 1021 then
	 	return "长安福寿店"
	elseif id == 5036 then
	 	return "长乐赌坊"
	elseif id == 1017 then
	 	return "长安饰品店"
	elseif id == 1030 then
	 	return "云来酒店"
	elseif id == 1024 then
	 	return "长风镖局"
	elseif id == 1023 then
	 	return "长安武馆"
	elseif id == 1011 then
	 	return "国子监考场"
	elseif id == 1012 then
	 	return "长安城隍庙"
	elseif id == 1026 then
	 	return "国子监书库"
	elseif id == 1035 then
	 	return "民居"
	elseif id == 1052 then
	 	return "厢房"
	elseif id == 1053 then
	 	return "厢房"
	elseif id == 1055 then
	 	return "厢房"
	elseif id == 1057 then
	 	return "秦琼府"
	elseif id == 1049 then
	 	return "丞相府"
	elseif id == 1050 then
	 	return "长安衙门"
	elseif id == 1029 then
	 	return "长安客栈"
	elseif id == 1031 then
	 	return "怜香轩"
	elseif id == 1032 then
	 	return "惜玉轩"
	elseif id == 1034 then
	 	return "南北杂货店"
	elseif id == 1035 then
	 	return "民居"
	elseif id == 1042 then
	 	return "方丈室"
	elseif id == 1045 then
	 	return "厢房"
	elseif id == 1046 then
	 	return "厢房"
	elseif id == 1050 then
	 	return "衙门"
	elseif id == 1052 then
	 	return "程府内室"
	elseif id == 1053 then
	 	return "程府客房"
	elseif id == 1055 then
	 	return "秦府空房"
	elseif id == 1056 then
	 	return "秦府内室"
	elseif id == 1057 then
	 	return "秦琼府"
	elseif id == 5034 then
	 	return "元裕钱庄"
	elseif id == 5035 then
	 	return "牛记布店"
	elseif id == 1071 then
	 	return "茶楼"
	elseif id == 1072 then
	 	return "长寿村当铺"
	elseif id == 1073 then
	 	return "长寿村打铁铺"
	elseif id == 1074 then
	 	return "长寿村服装店"
	elseif id == 1075 then
	 	return "长寿酒馆"
	elseif id == 1076 then
	 	return "仙露酒店"
	elseif id == 1077 then
	 	return "长寿村丹房"
	elseif id == 1078 then
	 	return "民居"
	elseif id == 1079 then
	 	return "民居"
	elseif id == 1080 then
	 	return "村长家"
	elseif id == 1081 then
	 	return "长寿村钱庄"
	elseif id == 1082 then
	 	return "长寿神庙"
	elseif id == 1083 then
	 	return "长寿村饰品店"
	elseif id == 1084 then
	 	return "长寿武馆"
	elseif id == 1085 then
	 	return "长寿村武器店"
	elseif id == 1086 then
	 	return "议事厅"
	elseif id == 1087 then
	 	return "杂货店"
	elseif id == 1088 then
	 	return "杂货间"
	elseif id == 1093 then
	 	return "茶楼"
	elseif id == 1094 then
	 	return "傲来国当铺"
	elseif id == 1095 then
	 	return "傲来国服装店"
	elseif id == 1096 then
	 	return "傲来国皇宫"
	elseif id == 1097 then
	 	return "傲来国酒店"
	elseif id == 1098 then
	 	return "民居"
	elseif id == 1099 then
	 	return "傲来国钱庄"
	elseif id == 1101 then
	 	return "傲来国武器店"
	elseif id == 1102 then
	 	return "傲来国武馆"
	elseif id == 1104 then
	 	return "同义堂"
	elseif id == 1105 then
	 	return "傲来国杂货店"
	elseif id == 1115 then
	 	return "天牢"
	elseif id == 1126 then
	 	return "地牢"
	elseif id == 1138 then
	 	return "禅房"
	elseif id == 1139 then
	 	return "斜月三星洞"
	elseif id == 1148 then
	 	return "内室"
	elseif id == 1153 then
	 	return "金山寺大殿"
	elseif id == 1160 then
	 	return "野外山洞"
	elseif id == 1172 then
	 	return "民居"
	elseif id == 1175 then
	 	return "死牢"
	elseif id == 1200 then
	 	return "御马监察所"
	elseif id == 1204 then
	 	return "客房"
	elseif id == 1205 then
	 	return "议会厅"
	elseif id == 1206 then
	 	return "帮主住房"
	elseif id == 1207 then
	 	return "休息间"
	elseif id == 1209 then
	 	return "樵夫家"
	elseif id == 1210 then
	 	return "草药店"
	elseif id == 1211 then
	 	return "武器店"
	elseif id == 1212 then
	 	return "渔夫家客厅"
	elseif id == 1237 then
	 	return "城隍庙"
	elseif id == 1238 then
	 	return "钱庄"
	elseif id == 1239 then
	 	return "武器店"
	elseif id == 1240 then
	 	return "民居"
	elseif id == 1241 then
	 	return "民居"
	elseif id == 1242 then
	 	return "民居"
	elseif id == 1243 then
	 	return "广茂钱庄"
	elseif id == 1244 then
	 	return "衙门厢房"
	elseif id == 1246 then
	 	return "洛阳酒楼"
	elseif id == 1247 then
	 	return "当铺"
	elseif id == 1249 then
	 	return "赌场"
	elseif id == 1250 then
	 	return "大赌场"
	elseif id == 1251 then
	 	return "福寿店"
	elseif id == 1252 then
	 	return "温香轩"
	elseif id == 1253 then
	 	return "暖玉轩"
	elseif id == 1254 then
	 	return "镖局厢房"
	elseif id == 1255 then
	 	return "乐坊"
	elseif id == 1257 then
	 	return "衙门"
	elseif id == 1258 then
	 	return "酒店"
	elseif id == 1259 then
	 	return "洛阳客栈"
	elseif id == 1260 then
	 	return "民居"
	elseif id == 1261 then
	 	return "民居"
	elseif id == 1262 then
	 	return "民居"
	elseif id == 1263 then
	 	return "牛记布店"
	elseif id == 1264 then
	 	return "牛记布店"
	elseif id == 1265 then
	 	return "桥边厢房"
	elseif id == 1266 then
	 	return "桥边厢房"
	elseif id == 1267 then
	 	return "洛阳青楼"
	elseif id == 1268 then
	 	return "饰品店"
	elseif id == 1269 then
	 	return "书店"
	elseif id == 1270 then
	 	return "铁匠店"
	elseif id == 1271 then
	 	return "洛阳药店"
	elseif id == 1272 then
	 	return "云来酒店"
	elseif id == 1273 then
	 	return "洛阳当铺"
	elseif id == 1275 then
	 	return "服饰店"
	elseif id == 1276 then
	 	return "杂货铺"
	elseif id == 1277 then
	 	return "赌场"
	elseif id == 1278 then
	 	return "酒馆"
	elseif id == 1280 then
	 	return "乐坊"
	elseif id == 1281 then
	 	return "饰品店"
	elseif id == 1282 then
	 	return "福寿店"
	elseif id == 1283 then
	 	return "武器店"
	elseif id == 1284 then
	 	return "药店"
	elseif id == 1285 then
	 	return "铁匠屋"
	elseif id == 1286 then
	 	return "酒店"
	elseif id == 1287 then
	 	return "大赌场"
	elseif id == 1288 then
	 	return "镖局大厅"
	elseif id == 1116 then
	 	return "龙宫"
	elseif id == 1117 then
	 	return "水晶宫"
	elseif id == 1118 then
	 	return "海底迷宫一层"
	elseif id == 1119 then
	 	return "海底迷宫二层"
	elseif id == 1120 then
	 	return "海底迷宫三层"
	elseif id == 1121 then
	 	return "海底迷宫四层"
	elseif id == 1466 then
	 	return "地下鬼岛"
	elseif id == 1170 then
	 	return "高老庄大厅"
	elseif id == 1138 then
	 	return "禅房"
	elseif id == 1139 then
	 	return "斜月三星洞"
	elseif id == 1133 then
	 	return "老雕洞"
	elseif id == 1132 then
	 	return "白象洞"

	elseif id == 1404 then
	 	return "庭院"


	elseif id == 1292 then
	 	return "幻境"

	else
		return "未知地图"
	end
end
