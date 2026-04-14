--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-19 18:42:50
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 当日时间 = getTodayTimeStamp()
local 当前时间 = os.time()
local 天亮时间 = FormatTime(当日时间,0,6)--自己定义天亮时间
local 天黑时间 = FormatTime(当日时间,0,19)
local 夜景地图开关 = false
if 当前时间>=天亮时间 and 当前时间<=天黑时间 then
    夜景地图开关 = false
else
    夜景地图开关 = true
end
function 取Bgm(map)
	if map == 1010 or map==1011 or map==1404 or map==1012 or map==1016 or map==1017 or map==1018 or map==1019 or map==1020 or map==1021 or map==1023 or map==1024 or map==1025 or map==1026 or map==1027 or map==1028 or map==1029 or map==1030 or map==1031 or map==1032 or map==1033 or map==1034 or map==1035 or map==1050 or map==1052 or map==1053 or map==1054 or map==1055 or map==1056 or map==1057 or map==5036  then
		return "92DD1A7A"
	elseif map == 1002 or map==1041 or map==1043 or map==1042  then
		return "2C3D8AF0"
	elseif map == 1003 or map==1044 or map==1045 or map==1046 then
		return "05122F2E"
 	elseif map == 1004 or map==1005 or map==1006 or map==1007 or map==1008 or map==1009 or map==1090  then
		return "0760A6FF"
	elseif map == 6004 or map==6005 or map==6006 or map==6007 or map==6008 or map==6009 or map==6090  then
		return "0760A6FF"
	elseif map == 1013 or map==1014 or map==1015 or map==1022 or map==1049 or map==1050 or map==1054 or map==1410 or map==14101 or map==1185  then
		return "92DD1A7A"
 	elseif map == 1070 or map==1071 or map==1404 or map==1072 or map==1073 or map==1074 or map==1075 or map==1076 or map==1077 or map==1078 or map==1079 or map==1080 or map==1081 or map==1082 or map==1083 or map==1084 or map==1085 or map==1086 or map==1087 or map==1088  then
		return "12CA4D6F"
 	elseif map == 1091  then
		return "782ACED5"
 	elseif map == 1092 or map==1103 or map==1093 or map==1094 or map==1095 or map==1096 or map==1097 or map==1098 or map==1099 or map==1101 or map==1102 or map==1104 or map==1105  then
		return "927CDF25"
 	elseif map == 1117 or map==1116 or map==1118 or map==1119 or map==1120 or map==1121  then
		return "44E80D93"
 	elseif  map==1125 or map==2225  then
 		return "00000153"
 	elseif map == 1124  or map==1394 or map==1627 then
		return "66F50053"
 	elseif map == 1127 or map==1128 or map==1129 or map==1130 or map==1300 or map==1301 then
		return "F21C8B36"
 	elseif map == 1131 or map==1134 or map==1132 or map==1133 then
		return "9E796497"
	elseif map == 1135 or map==1136  or map==1137 or map==1138 or map==1139  then
		return "7DC0D127"
	elseif map == 1140 or map==1141  then
		return "514D86BD"
 	elseif map == 1142 or map==1143  then
		return "1B5255F0"
	elseif map == 1144 or map==1145 or map==1146 or map==1147 or map==1148 or map==1170 then
		return "7CBCD3F1"
	elseif map == 1184  then
		return "12CA4D6F"
	elseif map == 1174 or map==1177 or map==1178 or map==1179 or map==1180 or map==1181 or map==1182 or map==1183 or map==1186 or map==1187 or map==1188 or map==1189 or map==1190 or map==1191 or map==1192  then
		return "F4CFD4E1"
	elseif map == 1193 or map==11931 or map==1461 or map==1218 or map==1595 then
		return "DA3423A6"
	elseif map == 1201 or map==1208 or map==1473 or map==2473 or map==3473 or map==4473 or map==1209 or map==1210 or map==1211 or map==1212  then
		return "F515387C"
	elseif map == 1203 or map==12031 or map==1204 or map==1205 or map==1206 or map==1207 then
		return "65895D83"
	elseif map == 1236 or map==1237  or map==6010 or map==1238 or map==1239 or map==1240 or map==1241 or map==1242 or map==1243 or map==1244 or map==1246 or map==1247 or map==1249 or map==1250 or map==1251 or map==1252 or map==1253 or map==1254 or map==1255 or map==1257 or map==1258 or map==1259 or map==1260 or map==1261 or map==1262 or map==1264 or map==1265 or map==1266 or map==1267 or map==1268 or map==1269 or map==1270 or map==1271 or map==1272 or map==1273 or map==1275 or map==1276 or map==1277 or map==1278 or map==1280 or map==1281 or map==1282 or map==1283 or map==1284 or map==1285 or map==1286 or map==1287 or map==1288  then
		return "EECF4435"
	elseif map == 1291  or map == 1292 then
		return "514D86BD"
	elseif map == 1295  then
		return "514D86BD"
	elseif map == 1299  then
		return "7DC0D127"
	elseif map == 1349  then
		return "F4CFD4E1"
	elseif map == 1379 or map==1478  then
		return "7CBCD3F1"
	elseif map == 1381  then
		return "00000138"
	elseif map == 1385  then
		return "10000003"
	elseif map == 1392  then
		return "10000033"
	elseif map == 1394  then
		return "66F50053"
	elseif map == 1395  then
		return "00000128"
	elseif map == 1465 or map==1466 or map==1214 or map==1215 or map==1216 or map==1213 then
		return "EE09CA76"
	elseif map == 1472 or map==1474 or map==1475 or map==1499 or map==1115 or map==1126 or map==3242 then
		return "6D3E1ADC"
	elseif map==1217 or map==1200  then
		return "B3410373"
	elseif map == 1477 or map==1110 or map==1153 or map==1160 or map==1172 or map==1175  then
		return "26275208"
	elseif map == 1529  then
		return "00000140"
	elseif map == 1537  then
		return "00000152"
	elseif map == 1538  then
		return "00000139"
	elseif map == 1539 or map==1540 or map==1541 or map==1542 or map==1572  then
		return "10000027"
	elseif map == 1550 or map==1552 or map==1553  then
		return "00000151"
	elseif map == 1585 or map==1586 or map==1595  then
		return "10000032"
	elseif map == 1629  then
		return "5B16619E"
	elseif map == 1616  then
		return "66F50053"
	elseif map == 1635  then
		return "9B3E3667"
	elseif map == 6293 or map == 1732 or map == 5037 then
	 	return "00000149"
	elseif map == 1440 or map==3239 then
	 	return "00000142"
	elseif map == 1441 or map==3240 or map==3241 then
	 	return "00000141"
	elseif map == 1451 then
	 	return "00000148"
	elseif map == 1442 then
	 	return "00000143"
	elseif map == 1197 or map == 1293 or map == 1294 or map == 1296 or map ==  1451 then
	 	return "00000130"
	elseif map == 1404 or map == 6010 then
	    return "F515387C"
	else
		return "1"
	end
end
function 取场景等级(map)
	if map == 1465 then--"珊瑚海岛"
	return 1,11
	elseif map == 1004 then--大雁塔一层
	return 15,15
	elseif map == 1005 then--大雁塔二层
	return 20,20
	elseif map == 1006 then--大雁塔三层
	return 25,25
	elseif map == 1007 then--大雁塔四层
	return 30,30
	elseif map == 1008 then--大雁塔五层
	return 35,35
	elseif map == 1009 then--大雁塔六层
	return 40,40
	elseif map == 1091 then--长寿村外
	return 40,40
	elseif map == 1092 then--傲来国
	return 45,45
	elseif map == 1477 then--大唐境内
	return 10,10
	elseif map == 1118 then--海底迷宫1
	return 40,40
	elseif map == 1119 then--海底迷宫2
	return 45,45
	elseif map == 1120 then--海底迷宫3
	return 50,50
	elseif map == 1121 then--海底迷宫4
	return 55,55
	elseif map == 1127 then--地狱迷宫二层
	return 60,60
	elseif map == 1128 then--地狱迷宫四层
	return 60,60
	elseif map == 1129 then--地狱迷宫一层
	return 60,60
	elseif map == 1130 then--地狱迷宫三层
	return 60,60
	elseif map == 1131 then--狮驼岭
	return 70,70
	elseif map == 1140 then--普陀山
	return 50,50
	elseif map == 1478 then--大唐边境
	return 30,30
	elseif map == 1174 then--北俱芦洲
	return 70,70
	elseif map == 1177 then--龙窟一层
	return 65,65
	elseif map == 1178 then--龙窟二层
	return 70,70
	elseif map == 1179 then--龙窟三层
	return 75,75
	elseif map == 1180 then--龙窟四层
	return 80,80
	elseif map == 1181 then--龙窟五层
	return 85,85
	elseif map == 1182 then--龙窟六层
	return 90,90
	elseif map == 1183 then--龙窟七层
	return 90,90
	elseif map == 1186 then--凤巢一层
	return 65,65
	elseif map == 1187 then--凤巢二层
	return 70,70
	elseif map == 1188 then--凤巢三层
	return 75,75
	elseif map == 1189 then--凤巢四层
	return 80,80
	elseif map == 1190 then--凤巢五层
	return 85,85
	elseif map == 1191 then--凤巢六层
	return 85,85
	elseif map == 1192 then--凤巢七层
	return 85,85
	elseif map == 1193 then--长安东
	return 10,10
	elseif map == 11931 then--长安东夜
	return 10,10
	elseif map == 1635 then--五指山
	return 20,20
	elseif map == 1473 then--御马监
	return 60,60
	elseif map == 1201 then--瑶池
	return 90,90
	elseif map == 1203 then--斧头帮
	return 30,30
	elseif map == 12031 then--斧头帮
	return 30,30
	elseif map == 1214 then--海岛洞窟1
	return 5,5
	elseif map == 1215 then--海岛洞窟2
	return 5,5
	elseif map == 1216 then--海岛洞窟3
	return 5,5
	elseif map == 1217 then--蟠桃园后
	return 90,90
	elseif map == 1295 then--四圣庄
	return 100,100
	elseif map == 1299 then--万寿山
	return 110,110
	elseif map == 1300 then--白骨山
	return 120,120
	--==================
	end
end
function 取地图名称(id)

	if id==nil then
	    return "未知"
	end
	if id==1002 then
	 	return "化生寺"
	elseif id == 1003 then
	 	return "皇宫"
	elseif id == 1404 then
	 	return "庭院"
	elseif id == 6010 then
	 	return "洛阳明堂"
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
	elseif id == 1117 then
	 	return "水晶宫"
	elseif id == 1124 then
	 	return "阎王书房"
	elseif id == 1125 then
	 	return "轮回司"
	elseif id == 2225 then
	 	return "傻逼疗养院"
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
	elseif id == 11931 then
	 	return "长安城东夜"
	elseif id == 1197 then
	 	return "天宫宝库一层"
	elseif id == 1293 then
	 	return "天宫宝库二层"
	elseif id == 1294 then
	 	return "天宫宝库三层"
	elseif id == 1296 then
	 	return "天宫宝库四层"
	elseif id == 1201 then
	 	return "瑶池"
	elseif id == 1203 then
	 	return "斧头帮"
	elseif id == 12031 then
	 	return "斧头帮夜"
	elseif id == 1236 then
	 	return "洛阳城"
	elseif id == 1291 then
	 	return "须弥山"
	elseif id == 5037 then
	 	return "水陆大会比武场"
	elseif id == 1732 then
	 	return "巅峰比武场"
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
	elseif id == 14101 then
	 	return "长安夜"
	elseif id == 1440 then
	 	return "魔王前殿"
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
	 	return "赌坊"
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
	elseif id == 1148 then
	 	return "内室"
	elseif id == 1153 then
	 	return "金山寺大殿"
	elseif id == 1160 then
	 	return "野外山洞"---啥重复？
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
	elseif id == 1214 then
	 	return "海岛洞窟一层"
	elseif id == 1215 then
	 	return "海岛洞窟二层"
	elseif id == 1216 then
	 	return "海岛洞窟三层"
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
	elseif id == 1292 then
	 	return "幻境"
	elseif id == 1451 then
	 	return "野外山洞"
    elseif id == 1595 then
        return "孤竹城"
    elseif id == 3239 then
        return "秦陵幽宫"
	elseif id == 1218 then
	 	return "帮派"
	elseif id == 3240 then
	 	return "魔王幻境中殿"
	elseif id == 3241 then
	 	return "火云洞幻境"
	elseif id == 3242 then
	 	return "八卦阵幻境"
	elseif id == 3243 then
	 	return "凤巢幻境一层"
	elseif id == 3244 then
	 	return "凤巢幻境二层"
	elseif id == 3245 then
	 	return "凤巢幻境三层"
	elseif id == 3246 then
	 	return "凤巢幻境四层"
	elseif id == 3247 then
	 	return "凤巢幻境五层"
	elseif id == 3248 then
	 	return "凤巢幻境六层"
	elseif id == 3249 then
	 	return "凤巢幻境七层"
	else
		return "未知地图"
	end
end
function 小地图介绍加载(map)
	if map==nil then
		return
	end
	if map==1002 then
		return 'xdt.wdf',0x00000170
	 	--  return "化生寺"
	elseif map == 3239 then
		return 'xdt.wdf',0x00000192
	 	--  return "秦陵"
	elseif map == 6010 then
		return 'xdt.wdf',0x00000194
	 	--  return "洛阳明堂"
	elseif map == 1003 then
		return 'xdt.wdf',0x00000171
	 	--  return "皇宫"
	elseif map == 1404 then
		return 'xdt.wdf',0x00000206
	 	--  return "庭院"
	elseif map == 1004 or map == 6004  then
		return 'xdt.wdf',0x00000198
	 	--  return "大雁塔一层"
	elseif map == 1005 or map == 6005  then
		return 'xdt.wdf',0x00000199
	 	--  return "大雁塔二层"
	elseif map == 1006 or map == 6006  then
		return 'xdt.wdf',0x00000200
	 	--  return "大雁塔三层"
	elseif map == 1007 or map == 6007  then
		return 'xdt.wdf',0x00000201
	 	--  return "大雁塔四层"
	elseif map == 1008  or map == 6008 then
		return 'xdt.wdf',0x00000202
	 	--  return "大雁塔五层"
	elseif map == 1090 or map == 6090  then
		return 'xdt.wdf',0x00000203
	 	--  return "大雁塔六层"
	elseif map == 1009 or map == 6009  then
		return 'xdt.wdf',0x00000204
	 	--  return "大雁塔顶"
	elseif map == 1070 then
		return 'xdt.wdf',0x00000218
	 	--  return "长寿村"

	elseif map == 1091 then
		return 'xdt.wdf',0x00000219
	 	--  return "长寿村外"
	elseif map == 1092 then
		return 'xdt.wdf',0x00000139
	 	--  return "傲来国"
	elseif map == 1127 then
		return 'xdt.wdf',0x00000151
	 	--  return "地狱迷宫二层"
	elseif map == 1128 then
		return 'xdt.wdf',0x00000153
	 	--  return "地狱迷宫四层"
	elseif map == 1129 then
		return 'xdt.wdf',0x00000150
	 	--  return "地狱迷宫一层"
	elseif map == 1130 then
		return 'xdt.wdf',0x00000152
	 	--  return "地狱迷宫三层"
	elseif map == 1131 then
		return 'xdt.wdf',0x00000195
		--狮驼岭
	elseif map == 1218 then
		return 'xdt.wdf',0x00000141
	 	--  return "帮派"
    elseif map == 1125 then
		return 'xdt.wdf',0x00000183
	 	--  return "轮回司"
	elseif map == 1135 then
		return 'xdt.wdf',0x00000155
	 	--  return "方寸山"
	elseif map == 1136 then
		return 'xdt.wdf',0x00000154
	 	--  return "方寸后山"
	elseif map == 1140 then
		return 'xdt.wdf',0x00000191
	 	--  return "普陀山"
	elseif map == 1142 then
		return 'xdt.wdf',0x00000187
	 	--  return "女儿村"
	elseif map == 1146 then
		return 'xdt.wdf',0x00000209
	 	--  return "五庄观"
	elseif map == 1174 then
		return 'xdt.wdf',0x00000144
	 	--  return "北俱芦洲"
	elseif map == 1177 then
		return 'xdt.wdf',0x00000176
	 	--  return "龙窟一层"
	elseif map == 1178 then
		return 'xdt.wdf',0x00000177
	 	--  return "龙窟二层"
	elseif map == 1179 then
		return 'xdt.wdf',0x00000178
	 	--  return "龙窟三层"
	elseif map == 1180 then
		return 'xdt.wdf',0x00000179
	 	--  return "龙窟四层"
	elseif map == 1181 then
		return 'xdt.wdf',0x00000180
	 	--  return "龙窟五层"
	elseif map == 1182 then
		return 'xdt.wdf',0x00000181
	 	--  return "龙窟六层"
	elseif map == 1183 then
		return 'xdt.wdf',0x00000182
	 	--  return "龙窟七层"
	elseif map == 1186 then
		return 'xdt.wdf',0x00000156
	 	--  return "凤巢一层"
	elseif map == 1187 then
		return 'xdt.wdf',0x00000161
	 	--  return "凤巢二层"
	elseif map == 1188 then
		return 'xdt.wdf',0x00000157
	 	--  return "凤巢三层"
	elseif map == 1189 then
		return 'xdt.wdf',0x00000158
	 	--  return "凤巢四层"
	elseif map == 1190 then
		return 'xdt.wdf',0x00000159
	 	--  return "凤巢五层"
	elseif map == 1191 then
		return 'xdt.wdf',0x00000162
	 	--  return "凤巢六层"
	elseif map == 1192 then
		return 'xdt.wdf',0x00000160
	 	--  return "凤巢七层"
	elseif map == 3243 then
		return 'xdt.wdf',0x00000156
	 	--  return "凤巢幻境一层"
	elseif map == 3244 then
		return 'xdt.wdf',0x00000161
	 	--  return "凤巢幻境二层"
	elseif map == 3245 then
		return 'xdt.wdf',0x00000157
	 	--  return "凤巢幻境三层"
	elseif map == 3246 then
		return 'xdt.wdf',0x00000158
	 	--  return "凤巢幻境四层"
	elseif map == 3247 then
		return 'xdt.wdf',0x00000159
	 	--  return "凤巢幻境五层"
	elseif map == 3248 then
		return 'xdt.wdf',0x00000162
	 	--  return "凤巢幻境六层"
	elseif map == 3249 then
		return 'xdt.wdf',0x00000160
	 	--  return "凤巢幻境七层"
	elseif map == 1193 then
		if 夜景地图开关 == false then
			return 'xdt.wdf',0x00000217--"长安东小地图"
		else
			return 'xdt.wdf',0x00000217--"夜景长安东小地图"
		end
	elseif map == 1201 then
		return 'xdt.wdf',0x00000212
	 	--  return "瑶池"
	elseif map == 1203 then
		if 夜景地图开关 == false then
			return 'xdt.wdf',0x00000163--"斧头帮小地图"
		else
			return 'xdt.wdf',0x00000163--"夜景斧头帮小地图"
		end
	elseif map == 1236 then
		return 'xdt.wdf',0x00000184
	 	--  return "洛阳城"
	elseif map == 1295 then
		return 'xdt.wdf',0x00000197
	 	--  return "四圣庄"55
	elseif map == 1299 then
		return 'xdt.wdf',0x00000207
	 	--  return "万寿山"65
	elseif map == 1300 then
		return 'xdt.wdf',0x00000140
	 	--  return "白骨山"16
	elseif map == 1349 then
		return 'xdt.wdf',0x00000174
	 	--  return "灵兽村"36
	elseif map == 1381 then
		return 'xdt.wdf',0x00000210
	 	--  return "修罗古城"68
	elseif map == 1385 then
		return 'xdt.wdf',0x00000047
	 	--  return "大闹天宫"
	elseif map == 1392 then
		return 'xdt.wdf',0x00000142
	 	--  return "龙神比武场"
	elseif map == 1395 then
		return 'xdt.wdf',0x00000173
	 	--  return "兰若寺"35
	elseif map == 1410 then
		if 夜景地图开关 == false then
			return 'xdt.wdf',0x00000216--"长安小地图"
		else
			return 'xdt.wdf',0x00000216--"夜景长安小地图"
		end
	elseif map == 1440 then
		return 'xdt.wdf',0x00000185
		--魔王前殿
	elseif map == 1441 then
		return 'xdt.wdf',0x00000186
	 	--  return "魔王中殿"
	elseif map == 1442 then
		return 'xdt.wdf',0x00000213
	 	--  return "移山大殿"71
	elseif map == 1444 then
		return 'xdt.wdf',0x00000053
	 	--  return "通风幻阵"
	elseif map == 1461 then
		return 'xdt.wdf',0x00000141
	 	--  return "帮派"
	elseif map == 1208 then
		return 'xdt.wdf',0x00000214
	 	--  return "东海渔村"1
	elseif map == 1465 then
		return 'xdt.wdf',0x00000193
	 	--  return "珊瑚海岛"2
	elseif map == 1466 then
		return 'xdt.wdf',0x00000149
	 	--  return "地下鬼岛"3
	elseif map == 1472 then
		return 'xdt.wdf',0x00000205
	 	--  return "天宫"63
	elseif map == 1473 or map == 2473 or map == 3473 or map == 4473 then
		return 'xdt.wdf',0x00000215
	 	--  return "御马监"73
	elseif map == 1474 then
		return 'xdt.wdf',0x00000165
	 	--  return "广寒宫"27
	elseif map == 1118 then
		return 'xdt.wdf',0x00000166
	 	--  return "海底一"27
	elseif map == 1119 then
		return 'xdt.wdf',0x00000167
	 	--  return "海底二"27
	elseif map == 1120 then
		return 'xdt.wdf',0x00000168
	 	--  return "海底三"27
	elseif map == 1121 then
		return 'xdt.wdf',0x00000169
	 	--  return "海底四"27
	elseif map == 1116 then
		return 'xdt.wdf',0x00000175
	 	--  return "龙宫"27
	elseif map == 1126 then
		return 'xdt.wdf',0x00000148
	 	--  return "地牢"27
	elseif map == 1175 then
		return 'xdt.wdf',0x00000196
	 	--  return "死牢"27
	elseif map == 1218 then
		return 'xdt.wdf',0x00000141
	 	--  return "初级帮派"27
	elseif map == 1477 then
		return 'xdt.wdf',0x00000146
	 	--  return "大唐境内"4
	elseif map == 1478 then
		return 'xdt.wdf',0x00000145
	 	--  return "大唐边境"5
	elseif map == 1529 then
		return 'xdt.wdf',0x00000143
	 	--  return "宝象国"
	elseif map == 1537 then
		return 'xdt.wdf',0x00000190
	 	--  return "平顶山"15
	elseif map == 1538 then
		return 'xdt.wdf',0x00000172
	 	--  return "火云戈壁"34
	elseif map == 1550 then
		return 'xdt.wdf',0x00000188
	 	--  return "女儿国"48
	elseif map == 1595 then
		return 'xdt.wdf',0x00000164
	 	--  return "孤竹城"26
	elseif map == 1616 then
		return 'xdt.wdf',0x00000147
	 	--  return "地府"10
	elseif map == 1629 then
		return 'xdt.wdf',0x00000070
	 	--  return "齐天大殿"
	elseif map == 1635 then
		return 'xdt.wdf',0x00000208
		--五指山
	elseif map == 1217 then
		return 'xdt.wdf',0x00000189
		--蟠桃园
	-- elseif map == 1732 then
	-- 	return 'xdt.wdf',0x00000097
		--武神台
	-- elseif map == 1197 then
	--  	return 'xdt.wdf',0x00000098--"天宫宝库一层"
	-- elseif map == 1293 then
	--  	return 'xdt.wdf',0x00000099--"天宫宝库二层"
	-- elseif map == 1294 then
	--  	return 'xdt.wdf',0x00000100--"天宫宝库三层"
	-- elseif map == 1296 then
	--  	return 'xdt.wdf',0x00000101--"天宫宝库四层"
	elseif map == 1627 then
	    return 'xdt.wdf',0x00000211--"阎王殿"
	end
end

function 小地图资源加载(map)
	if map==nil then
		return
	end
	if map==1002 then
		return 'xdt.wdf',0x00000001
	 	--  return "化生寺"
	elseif map == 3239 then
		return 'xdt.wdf',0x00000137
	 	--  return "秦陵"
	elseif map == 6010 then
		return 'xdt.wdf',0x00000138
	 	--  return "洛阳明堂"
	elseif map == 1003 then
		return 'xdt.wdf',0x00000002
	 	--  return "皇宫"
	elseif map == 1404 then
		return 'xdt.wdf',0x00000116
	 	--  return "庭院"
	elseif map == 1004 or map == 6004  then
		return 'xdt.wdf',0x00000003
	 	--  return "大雁塔一层"
	elseif map == 1005 or map == 6005  then
		return 'xdt.wdf',0x00000004
	 	--  return "大雁塔二层"
	elseif map == 1006 or map == 6006  then
		return 'xdt.wdf',0x00000005
	 	--  return "大雁塔三层"
	elseif map == 1007 or map == 6007  then
		return 'xdt.wdf',0x00000006
	 	--  return "大雁塔四层"
	elseif map == 1008  or map == 6008 then
		return 'xdt.wdf',0x00000007
	 	--  return "大雁塔五层"
	elseif map == 1090 or map == 6090  then
		return 'xdt.wdf',0x00000010
	 	--  return "大雁塔六层"
	elseif map == 1009 or map == 6009  then
		return 'xdt.wdf',0x00000008
	 	--  return "大雁塔顶"
	elseif map == 1070 then
		return 'xdt.wdf',0x00000009
	 	--  return "长寿村"
	elseif map == 1091 then
		return 'xdt.wdf',0x00000011
	 	--  return "长寿村外"
	elseif map == 1092 then
		return 'xdt.wdf',0x00000012
	 	--  return "傲来国"
	elseif map == 1127 then
		return 'xdt.wdf',0x00000013
	 	--  return "地狱迷宫二层"
	elseif map == 1128 then
		return 'xdt.wdf',0x00000014
	 	--  return "地狱迷宫四层"
	elseif map == 1129 then
		return 'xdt.wdf',0x00000015
	 	--  return "地狱迷宫一层"
	elseif map == 1130 then
		return 'xdt.wdf',0x00000016
	 	--  return "地狱迷宫三层"
	elseif map == 1131 then
		return 'xdt.wdf',0x00000017
		--狮驼岭
	elseif map == 1218 then
		return 'xdt.wdf',0x00000117
	 	--  return "帮派"
    elseif map == 1125 then
		return 'xdt.wdf',0x00000115
	 	--  return "轮回司"
	elseif map == 1135 then
		return 'xdt.wdf',0x00000018
	 	--  return "方寸山"
	elseif map == 1136 then
		return 'xdt.wdf',0x00000019
	 	--  return "方寸后山"
	elseif map == 1140 then
		return 'xdt.wdf',0x00000020
	 	--  return "普陀山"
	elseif map == 1142 then
		return 'xdt.wdf',0x00000021
	 	--  return "女儿村"
	elseif map == 1146 then
		return 'xdt.wdf',0x00000022
	 	--  return "五庄观"
	elseif map == 1174 then
		return 'xdt.wdf',0x00000023
	 	--  return "北俱芦洲"
	elseif map == 1177 then
		return 'xdt.wdf',0x00000024
	 	--  return "龙窟一层"
	elseif map == 1178 then
		return 'xdt.wdf',0x00000025
	 	--  return "龙窟二层"
	elseif map == 1179 then
		return 'xdt.wdf',0x00000026
	 	--  return "龙窟三层"
	elseif map == 1180 then
		return 'xdt.wdf',0x00000027
	 	--  return "龙窟四层"
	elseif map == 1181 then
		return 'xdt.wdf',0x00000028
	 	--  return "龙窟五层"
	elseif map == 1182 then
		return 'xdt.wdf',0x00000029
	 	--  return "龙窟六层"
	elseif map == 1183 then
		return 'xdt.wdf',0x00000030
	 	--  return "龙窟七层"
	elseif map == 1186 then
		return 'xdt.wdf',0x00000031
	 	--  return "凤巢一层"
	elseif map == 1187 then
		return 'xdt.wdf',0x00000032
	 	--  return "凤巢二层"
	elseif map == 1188 then
		return 'xdt.wdf',0x00000033
	 	--  return "凤巢三层"
	elseif map == 1189 then
		return 'xdt.wdf',0x00000034
	 	--  return "凤巢四层"
	elseif map == 1190 then
		return 'xdt.wdf',0x00000035
	 	--  return "凤巢五层"
	elseif map == 1191 then
		return 'xdt.wdf',0x00000036
	 	--  return "凤巢六层"
	elseif map == 1192 then
		return 'xdt.wdf',0x00000037
	 	--  return "凤巢七层"
	elseif map == 1193 then
		if 夜景地图开关 == false then
			return 'xdt.wdf',0x00000038--"长安东小地图"
		else
			return 'xdt.wdf',0x00000118--"夜景长安东小地图"
		end
	elseif map == 1201 then
		return 'xdt.wdf',0x00000039
	 	--  return "瑶池"
	elseif map == 1203 then
		if 夜景地图开关 == false then
			return 'xdt.wdf',0x00000040--"斧头帮小地图"
		else
			return 'xdt.wdf',0x00000119--"夜景斧头帮小地图"
		end
	elseif map == 1236 then
		return 'xdt.wdf',0x00000041
	 	--  return "洛阳城"
	elseif map == 1295 then
		return 'xdt.wdf',0x00000042
	 	--  return "四圣庄"55
	elseif map == 1299 then
		return 'xdt.wdf',0x00000043
	 	--  return "万寿山"65
	elseif map == 1300 then
		return 'xdt.wdf',0x00000044
	 	--  return "白骨山"16
	elseif map == 1349 then
		return 'xdt.wdf',0x00000045
	 	--  return "灵兽村"36
	elseif map == 1381 then
		return 'xdt.wdf',0x00000046
	 	--  return "修罗古城"68
	elseif map == 1385 then
		return 'xdt.wdf',0x00000047
	 	--  return "大闹天宫"
	elseif map == 1392 then
		return 'xdt.wdf',0x00000048
	 	--  return "龙神比武场"
	elseif map == 1395 then
		return 'xdt.wdf',0x00000049
	 	--  return "兰若寺"35
	elseif map == 1410 then
		if 夜景地图开关 == false then
			return 'xdt.wdf',0x00000120--"长安小地图"
		else
			return 'xdt.wdf',0x00000121--"夜景长安小地图"
		end
	elseif map == 1440 then
		return 'xdt.wdf',0x00000093
		--魔王前殿
	elseif map == 1441 then
		return 'xdt.wdf',0x00000051
	 	--  return "魔王中殿"
	elseif map == 1442 then
		return 'xdt.wdf',0x00000052
	 	--  return "移山大殿"71
	elseif map == 1444 then
		return 'xdt.wdf',0x00000053
	 	--  return "通风幻阵"
	elseif map == 1461 then
		return 'xdt.wdf',0x00000117
	 	--  return "帮派"
	elseif map == 1208 then
		return 'xdt.wdf',0x00000122
	 	--  return "东海渔村"1
	elseif map == 1465 then
		return 'xdt.wdf',0x00000123
	 	--  return "珊瑚海岛"2
	elseif map == 1466 then
		return 'xdt.wdf',0x00000057
	 	--  return "地下鬼岛"3
	elseif map == 1472 then
		return 'xdt.wdf',0x00000124
	 	--  return "天宫"63
	elseif map == 1473 or map == 2473 or map == 3473 or map == 4473 then
		return 'xdt.wdf',0x00000125
	 	--  return "御马监"73
	elseif map == 1474 then
		return 'xdt.wdf',0x00000060
	 	--  return "广寒宫"27
	elseif map == 1118 then
		return 'xdt.wdf',0x00000076
	 	--  return "海底一"27
	elseif map == 1119 then
		return 'xdt.wdf',0x00000077
	 	--  return "海底二"27
	elseif map == 1120 then
		return 'xdt.wdf',0x00000078
	 	--  return "海底三"27
	elseif map == 1121 then
		return 'xdt.wdf',0x00000080
	 	--  return "海底四"27
	elseif map == 1116 then
		return 'xdt.wdf',0x00000126
	 	--  return "龙宫"27
	elseif map == 1126 then
		return 'xdt.wdf',0x00000087
	 	--  return "地牢"27
	elseif map == 1175 then
		return 'xdt.wdf',0x00000088
	 	--  return "死牢"27
	elseif map == 1218 then
		return 'xdt.wdf',0x00000117
	 	--  return "初级帮派"27
	elseif map == 1477 then
		return 'xdt.wdf',0x00000127
	 	--  return "大唐境内"4
	elseif map == 1478 then
		return 'xdt.wdf',0x00000128
	 	--  return "大唐边境"5
	elseif map == 1529 then
		return 'xdt.wdf',0x00000064
	 	--  return "宝象国"
	elseif map == 1537 then
		return 'xdt.wdf',0x00000065
	 	--  return "平顶山"15
	elseif map == 1538 then
		return 'xdt.wdf',0x00000066
	 	--  return "火云戈壁"34
	elseif map == 1550 then
		return 'xdt.wdf',0x00000067
	 	--  return "女儿国"48
	elseif map == 1595 then
		return 'xdt.wdf',0x00000068
	 	--  return "孤竹城"26
	elseif map == 1616 then
		return 'xdt.wdf',0x00000129
	 	--  return "地府"10
	elseif map == 1629 then
		return 'xdt.wdf',0x00000070
	 	--  return "齐天大殿"
	elseif map == 1635 then
		return 'xdt.wdf',0x00000130
		--五指山
	elseif map == 1217 then
		return 'xdt.wdf',0x00000061--0x00000061
		--蟠桃园
	elseif map == 1732 then
		return 'xdt.wdf',0x00000097
	-- elseif map == 5037 then
	-- 	return 'xdt.wdf',0x00000097
	-- 	--武神台
	elseif map == 3243 then
		return 'xdt.wdf',0x00000031
	 	--  return "凤巢一层"
	elseif map == 3244 then
		return 'xdt.wdf',0x00000032
	 	--  return "凤巢二层"
	elseif map == 3245 then
		return 'xdt.wdf',0x00000033
	 	--  return "凤巢三层"
	elseif map == 3246 then
		return 'xdt.wdf',0x00000034
	 	--  return "凤巢四层"
	elseif map == 3247 then
		return 'xdt.wdf',0x00000035
	 	--  return "凤巢五层"
	elseif map == 3248 then
		return 'xdt.wdf',0x00000036
	 	--  return "凤巢六层"
	elseif map == 3249 then
		return 'xdt.wdf',0x00000037
	 	--  return "凤巢七层"

	-- elseif map == 1197 then
	--  	return 'xdt.wdf',0x00000098--"天宫宝库一层"
	-- elseif map == 1293 then
	--  	return 'xdt.wdf',0x00000099--"天宫宝库二层"
	-- elseif map == 1294 then
	--  	return 'xdt.wdf',0x00000100--"天宫宝库三层"
	-- elseif map == 1296 then
	--  	return 'xdt.wdf',0x00000101--"天宫宝库四层"
	elseif map == 1627 then
	    return 'xdt.wdf',0x00000132--"阎王殿"
	end
end
function 取场景战斗背景(编号)
  local 名称=取地图名称(编号)
  local 资源={}
  if 名称=="长安" or 名称=="皇宫" or 名称=="化生寺"then
    资源[1]=0x00000048
    资源[5]="smap.wdf"
  elseif 名称=="女儿村" then
    资源[1]=0x00000004
    资源[5]="smap.wdf"
  elseif 名称=="幻境" or 名称=="须弥山" then
    资源[1]=0x00000006
    资源[5]="smap.wdf"
  elseif 名称=="长安城东" then
    资源[1]=0x00000021
    资源[5]="smap.wdf"
  elseif 名称=="孤竹城"  then
    资源[1]=0x00000067
    资源[5]="smap.wdf"
  elseif 名称=="洛阳明堂" then
    资源[1]=0x00000095
    资源[5]="smap.wdf"
  elseif 名称=="方寸山" then
    资源[1]=0x00000090
    资源[5]="smap.wdf"
  elseif 名称=="天宫"  or 名称=="瑶池" or 名称=="灵兽园" then
    资源[1]=0x00000034
    资源[5]="smap.wdf"
  elseif  名称=="御马监"  then
    资源[1]=0x00000086
    资源[5]="smap.wdf"
  elseif 名称=="狮驼岭" then
    资源[1]=0x00000099
    资源[5]="smap.wdf"
  elseif 名称=="修罗古城" then
    资源[1]=0x00000056
    资源[5]="smap.wdf"
  elseif 名称=="海底迷宫一层" or 名称=="海底迷宫二层" or 名称=="海底迷宫三层" or 名称=="海底迷宫四层" then
    资源[1]=0x00000024
    资源[5]="smap.wdf"
  elseif 名称=="地狱迷宫一层" or 名称=="地狱迷宫二层" or 名称=="地狱迷宫三层" or 名称=="地狱迷宫四层" then
    资源[1]=0x00000024
    资源[5]="smap.wdf"
  elseif 名称=="洛阳城" then
    资源[1]=0x00000027
    资源[5]="smap.wdf"
  elseif 名称=="傲来国" then
    资源[1]=0x00000002
    资源[5]="smap.wdf"
  elseif 名称=="北俱芦洲" then
    资源[1]=0x00000019
    资源[5]="smap.wdf"
  elseif 名称=="斧头帮" then
    资源[1]=0x00000023
    资源[5]="smap.wdf"
  elseif 名称=="大雁塔一层" or 名称=="大雁塔二层" or 名称=="大雁塔三层" or 名称=="大雁塔四层" or 名称=="大雁塔五层" or 名称=="大雁塔六层" or 名称=="大雁塔顶"  then
    资源[1]=0x00000005
    资源[5]="smap.wdf"
  elseif 名称=="万寿山" then
    资源[1]=0x00000029
    资源[5]="smap.wdf"
  elseif 名称=="方寸后山" then
    资源[1]=0x00000029
    资源[5]="smap.wdf"
  elseif 名称=="长寿村" then
    资源[1]=0x00000016
    资源[5]="smap.wdf"
  elseif 名称=="凤巢一层" or 名称=="龙窟二层" or 名称=="凤巢三层" or 名称=="凤巢四层" or 名称=="凤巢五层" or 名称=="凤巢六层" or 名称=="凤巢七层" then
    资源[1]=0x00000020
    资源[5]="smap.wdf"
  elseif 名称=="龙窟一层" or 名称=="龙窟二层" or 名称=="龙窟三层" or 名称=="龙窟四层" or 名称=="龙窟五层" or 名称=="龙窟六层" or 名称=="龙窟七层" then
    资源[1]=0x00000051
    资源[5]="smap.wdf"
  elseif 名称=="四圣庄" then
    资源[1]=0x00000044
    资源[5]="smap.wdf"
  elseif 名称=="龙神比武场" then
    资源[1]=0x00000053
    资源[5]="smap.wdf"
  elseif 名称=="大闹天宫" then
    资源[1]=0x00000055
    资源[5]="smap.wdf"
  elseif 名称=="兰若寺" then
    资源[1]=0x00000057
    资源[5]="smap.wdf"
  elseif 名称=="地府" then
    资源[1]=0x00000058
    资源[5]="smap.wdf"
  elseif 名称=="东海渔村" then
    资源[1]=0x00000101
    资源[5]="smap.wdf"
  elseif 名称=="珊瑚海岛" then
    资源[1]=0x00000041
    资源[5]="smap.wdf"
  elseif 名称=="地下鬼岛" then
    资源[1]=0x00000100
    资源[5]="smap.wdf"
  elseif 名称=="大唐境内" then
    资源[1]=0x00000054
    资源[5]="smap.wdf"
  elseif 名称=="大唐边境" then
    资源[1]=0x00000052
    资源[5]="smap.wdf"
  elseif 名称=="女儿国" then
    资源[1]=0x00000047
    资源[5]="smap.wdf"
  elseif 名称=="宝象国" then
    资源[1]=0x00000038
    资源[5]="smap.wdf"
  elseif 名称=="平顶山" or 名称=="古城废墟" then
    资源[1]=0x00000039
    资源[5]="smap.wdf"
  elseif 名称=="火云戈壁" then
    资源[1]=0x00000040
    资源[5]="smap.wdf"
  elseif 名称=="五指山" then
    资源[1]=0x00000037
    资源[5]="smap.wdf"
  elseif 名称=="普陀山" then
    资源[1]=0x00000037
    资源[5]="smap.wdf"
  elseif 名称=="蟠桃园" then
    资源[1]=0x00000034
    资源[5]="smap.wdf"
  elseif 名称=="秦陵幽宫" then
    资源[1]=0x00000031
    资源[5]="smap.wdf"
  elseif 名称=="白骨山" then
    资源[1]=0x00000093
    资源[5]="smap.wdf"
  elseif 名称=="灵兽村" then
    资源[1]=0x00000102
    资源[5]="smap.wdf"
  elseif 名称=="魔王前殿" then
    资源[1]=0x00000012
    资源[5]="smap.wdf"
  elseif 名称=="移山大殿" then
    资源[1]=0x00000060
    资源[5]="smap.wdf"
  else
    资源[1]=0x00000076
    资源[5]="smap.wdf"
  end
  return 资源
end
function 取地图坐标生成(地图ID)
	local tx,ty
	local x,y = 0,0
	local 地图={}
	local map打开 = require("script/resources/MAP")(wdf配置.."/scene/"..地图ID..".map")
	地图.宽度=map打开.Width
	地图.高度=map打开.Height
	地图.行数=map打开.MapRowNum
	地图.列数 =map打开.MapColNum
	local 寻路 = require("script/resources/astart_class")(地图.列数*16,地图.行数*12,map打开:取障碍())
	local 寻路存储 = {}
	local 高度 = math.floor(地图.高度/20)-10
	local 宽度 = math.floor(地图.宽度/20)-10
	tx = 引擎.取随机整数(10,宽度)
	ty = 引擎.取随机整数(10,高度)
	while(寻路:检查点(tx,ty)~=true) do
		tx = 引擎.取随机整数(1,宽度)
		ty = 引擎.取随机整数(1,高度)
	end
	return {tx,ty}
end
