-- Library.lua: questbiblioteket. Generert av tools/bygg_bibliotek.py - ikke rediger for hand.
-- Data fra ForeverDB (github.com/foreverfraddons/forever-db), GPL-3.0. Kildene star i README.md.
-- Felt: n navn, l niva, m minsteniva, x XP, t klasse (1 S, 2 A, 3 B, 4 C, 5 instans), v XP per minutt,
-- r rasemaske, c klassemaske, p ett av disse ma vaere gjort, pg alle disse ma vaere gjort,
-- ex utelukkes av, g giver {kont,x,y}, e mottaker, o malomrader {kont,x,y,...}, f flagg,
-- ga alle steder questen kan hentes {{kont,x,y,navn},...}, ea alle steder den kan leveres,
-- gn giverens navn, en mottakerens navn (nar det er en annen), si gjenstand som starter questen,
-- sk yrkeskrav {ferdighets-id, verdi}. Flagg: 1 instans, 2 elite, 4 klasse, 8 XP anslatt,
-- 16 tid malt, 32 usikker tid, 64 yrke, 128 rase.
local ADDON, ns = ...
ns.Lib = {}
;(function() local t = ns.Lib
t[2]={n="Sharptalon's Claw",l=30,m=20,x=2500,t=2,v=575,r=8589934770,p={6383},e={1,2311,-2555},en="Senani Thunderheart",si="Sharptalon's Claw",f=32}
t[5]={n="Jitters' Growling Gut",l=20,m=17,x=400,t=2,v=318,r=4294967373,p={163},g={0,-10732,337},e={0,-10499,-1162},gn="Jitters",en="Chef Grual"}
t[6]={n="Bounty on Garrick Padfoot",l=5,m=2,x=350,t=2,v=109,r=4294967373,p={18},g={0,-8934,-137},e={0,-8934,-137},o={0,-9056,-461},gn="Deputy Willem"}
t[7]={n="Kobold Camp Cleanup",l=2,m=1,x=150,t=1,v=209,r=4294967373,p={783},g={0,-8903,-163},e={0,-8903,-163},o={0,-8786,-175,0,-8787,-248,0,-8777,-109},gn="Marshal McBride"}
t[8]={n="A Rogue's Deal",l=5,m=1,x=110,t=2,v=74,r=8589934770,g={0,2127,1306},e={0,2270,245},gn="Calvin Montague",en="Innkeeper Renee"}
t[9]={n="The Killing Fields",l=15,m=8,x=1100,t=1,v=466,r=4294967373,g={0,-10129,1055},e={0,-10129,1055},o={0,-9913,1233,0,-10152,1134,0,-10616,1618},gn="Farmer Saldean"}
t[10]={n="The Scrimshank Redemption",l=48,m=39,x=4400,t=3,v=685,p={82},g={1,-7139,-3683},e={1,-7139,-3683},o={1,-9149,-4080},gn="Senior Surveyor Fizzledowser"}
t[11]={n="Riverpaw Gnoll Bounty",l=10,m=6,x=850,t=2,v=187,r=4294967373,p={76},g={0,-9663,694},e={0,-9663,694},o={0,-10022,645,0,-8962,-813,0,-10110,669},gn="Deputy Rainer"}
t[12]={n="The People's Militia",l=12,m=9,x=900,t=2,v=292,r=4294967373,g={0,-10509,1045},e={0,-10509,1045},o={0,-9994,1462,0,-9875,1387,0,-10351,1577},gn="Gryan Stoutmantle"}
t[13]={n="The People's Militia",l=14,m=9,x=1000,t=2,v=291,r=4294967373,p={12},g={0,-10509,1045},e={0,-10509,1045},o={0,-10995,1490,0,-10500,1963,0,-10659,1754},gn="Gryan Stoutmantle"}
t[14]={n="The People's Militia",l=17,m=9,x=1600,t=4,v=158,r=4294967373,p={13},g={0,-10509,1045},e={0,-10509,1045},o={0,-11223,1254,0,-11140,1728,0,-11239,1730},gn="Gryan Stoutmantle"}
t[15]={n="Investigate Echo Ridge",l=3,m=1,x=250,t=1,v=590,r=4294967373,p={7},g={0,-8903,-163},e={0,-8903,-163},o={0,-8725,-172,0,-8703,-99,0,-8788,-199},gn="Marshal McBride"}
t[17]={n="Uldaman Reagent Run",l=42,m=38,x=3500,t=2,v=1420,r=4294967373,p={2500},g={0,-5396,-3016},e={0,-5396,-3016},o={0,-6151,-3048,0,-6063,-3056,0,-6108,-2946},gn="Ghak Healtouch"}
t[18]={n="Brotherhood of Thieves",l=4,m=2,x=350,t=1,v=237,r=4294967373,p={783},g={0,-8934,-137},e={0,-8934,-137},o={0,-9070,-306,0,-9136,-306,0,-9069,-380},gn="Deputy Willem"}
t[19]={n="Tharil'zun",l=25,m=18,x=2600,t=2,v=665,r=4294967373,pg={20,98387},g={0,-9284,-2298},e={0,-9284,-2298},o={0,-9439,-3081},gn="Marshal Marris"}
t[20]={n="Blackrock Menace",l=21,m=18,x=1700,t=2,v=730,r=4294967373,g={0,-9284,-2298},e={0,-9284,-2298},o={0,-9765,-3199,0,-9548,-3262,0,-9205,-2914},gn="Marshal Marris"}
t[21]={n="Skirmish at Echo Ridge",l=5,m=1,x=450,t=1,v=1065,r=4294967373,p={15},g={0,-8903,-163},e={0,-8903,-163},o={0,-8584,-166,0,-8657,-127,0,-8641,-114},gn="Marshal McBride"}
t[22]={n="Goretusk Liver Pie",l=12,m=9,x=900,t=2,v=271,r=4294967373,g={0,-10112,1042},e={0,-10112,1042},o={0,-9648,-2224,0,-9908,1260,0,-10374,1126},gn="Salma Saldean"}
t[23]={n="Ursangous's Paw",l=24,m=20,x=2000,t=2,v=498,r=8589934770,p={6383},e={1,2311,-2555},en="Senani Thunderheart",si="Ursangous's Paw",f=32}
t[24]={n="Shadumbra's Head",l=27,m=20,x=2200,t=2,v=529,r=8589934770,p={6383},e={1,2311,-2555},en="Senani Thunderheart",si="Shadumbra's Head",f=32}
t[25]={n="Stonetalon Standstill",l=25,m=23,x=2000,t=4,v=262,r=8589934770,g={1,2366,-2548},e={1,2366,-2548},o={1,1966,-1246,1,1988,-1022,1,1975,-1135},gn="Mastok Wrilehiss"}
t[26]={n="A Lesson to Learn",l=16,m=16,x=100,t=4,v=79,r=8,c=1024,g={1,10179,2564},e={1,8020,-2679},ga={{1,10179,2564,"Mathrengyl Bearwalker"},{1,-1039,-282,"Turak Runetotem"}},gn="Mathrengyl Bearwalker",en="Dendrite Starblaze",f=132}
t[27]={n="A Lesson to Learn",l=16,m=16,x=100,t=4,v=49,r=32,c=1024,g={1,-1039,-282},e={1,8020,-2679},ga={{1,-1039,-282,"Turak Runetotem"},{1,10179,2564,"Mathrengyl Bearwalker"}},gn="Turak Runetotem",en="Dendrite Starblaze",f=132}
t[28]={n="Trial of the Lake",l=16,m=16,x=900,t=1,v=707,r=32,c=1024,p={27},g={1,8020,-2679},e={1,7874,-2224},o={1,7854,-2212},gn="Dendrite Starblaze",en="Tajarri",f=132}
t[29]={n="Trial of the Lake",l=16,m=16,x=900,t=1,v=707,r=8,c=1024,p={26},g={1,8020,-2679},e={1,7874,-2224},o={1,7854,-2212},gn="Dendrite Starblaze",en="Tajarri",f=132}
t[30]={n="Trial of the Sea Lion",l=16,m=16,x=900,t=2,v=323,r=32,c=1024,p={28},g={1,7874,-2224},e={1,8020,-2679},o={1,7854,-2212},gn="Tajarri",en="Dendrite Starblaze",f=132}
t[31]={n="Aquatic Form",l=16,m=16,x=1200,t=4,v=86,r=32,c=1024,p={30},g={1,8020,-2679},e={1,-1039,-282},gn="Dendrite Starblaze",en="Turak Runetotem",f=132}
t[32]={n="Rise of the Silithid",l=48,m=39,x=5500,t=2,v=1109,r=8589934770,p={113},g={1,-7139,-3683},e={1,1837,-4470},gn="Senior Surveyor Fizzledowser",en="Zilzibin Drumlore"}
t[33]={n="Wolves Across the Border",l=2,m=1,x=150,t=2,v=81,r=4294967373,p={5261},g={0,-8869,-163},e={0,-8869,-163},o={0,-8831,-80,0,-6302,410,0,-8810,-169},gn="Eagan Peltskinner"}
t[34]={n="An Unwelcome Guest",l=24,m=18,x=2000,t=2,v=765,r=4294967373,g={0,-9246,-2045},e={0,-9246,-2045},o={0,-9289,-1919},gn="Martie Jainrose"}
t[35]={n="Further Concerns",l=10,m=7,x=400,t=2,v=279,r=4294967373,p={40},g={0,-9466,74},e={0,-9610,-1032},gn="Marshal Dughan",en="Guard Thomas"}
t[36]={n="Westfall Stew",l=10,m=9,x=400,t=1,v=836,r=4294967373,g={0,-9853,920},e={0,-10112,1042},gn="Verna Furlbrow",en="Salma Saldean"}
t[37]={n="Find the Lost Guards",l=10,m=7,x=200,t=1,v=546,r=4294967373,p={35},g={0,-9610,-1032},e={0,-9336,-986},gn="Guard Thomas",en="A half-eaten body"}
t[38]={n="Westfall Stew",l=13,m=9,x=900,t=4,v=107,r=4294967373,p={36},g={0,-10112,1042},e={0,-10112,1042},o={0,-9907,1246,0,-10262,1494,0,-10830,770},gn="Salma Saldean"}
t[39]={n="Deliver Thomas' Report",l=10,m=7,x=1100,t=1,v=726,r=4294967373,p={71},g={0,-9610,-1032},e={0,-9466,74},gn="Guard Thomas",en="Marshal Dughan"}
t[40]={n="A Fishy Peril",l=10,m=7,x=100,t=4,v=50,r=4294967373,g={0,-9496,73},e={0,-9466,74},gn="Remy \"Two Times\"",en="Marshal Dughan",f=32}
t[45]={n="Discover Rolf's Fate",l=10,m=7,x=400,t=1,v=814,r=4294967373,p={37},g={0,-9336,-986},e={0,-9224,-1234},gn="A half-eaten body",en="Rolf's corpse"}
t[46]={n="Bounty on Murlocs",l=10,m=7,x=850,t=2,v=217,r=4294967373,p={39},g={0,-9610,-1032},e={0,-9610,-1032},o={0,-9905,-1134,0,-9276,-1170,0,-9034,-1222},gn="Guard Thomas"}
t[47]={n="Gold Dust Exchange",l=7,m=4,x=650,t=2,v=220,r=4294967373,g={0,-9496,73},e={0,-9496,73},o={0,-9787,160,0,-9778,100,0,-9876,190},gn="Remy \"Two Times\""}
t[48]={n="Sweet Amber",l=44,m=40,x=3800,t=3,v=724,r=4294967373,g={0,-11273,1455},e={0,-11273,1455},o={0,-13803,373},gn="Grimbooze Thunderbrew"}
t[49]={n="Sweet Amber",l=44,m=40,x=4700,t=3,v=545,r=4294967373,p={48},g={0,-11273,1455},e={0,-11273,1455},o={0,-9974,-3658,1,-7565,-4755,0,-234,-3114},gn="Grimbooze Thunderbrew"}
t[50]={n="Sweet Amber",l=44,m=40,x=4700,t=3,v=736,r=4294967373,p={49},g={0,-11273,1455},e={0,-11273,1455},o={1,6788,-5099,0,3004,-4886,0,3191,-4640},gn="Grimbooze Thunderbrew"}
t[51]={n="Sweet Amber",l=44,m=40,x=4700,t=3,v=649,r=4294967373,p={50},g={0,-11273,1455},e={0,-11273,1455},o={1,-5499,1589},gn="Grimbooze Thunderbrew"}
t[52]={n="Protect the Frontier",l=10,m=7,x=650,t=2,v=144,r=4294967373,g={0,-9610,-1032},e={0,-9610,-1032},o={0,-9784,-1258,0,-8857,-1033,0,-9381,-1165},gn="Guard Thomas"}
t[53]={n="Sweet Amber",l=44,m=40,x=5500,t=4,v=314,r=4294967373,p={51},g={0,-11273,1455},e={0,-11273,1455},o={0,-6851,-1539},gn="Grimbooze Thunderbrew"}
t[54]={n="Report to Goldshire",l=5,m=1,x=200,t=2,v=146,r=4294967373,p={21},g={0,-8903,-163},e={0,-9466,74},gn="Marshal McBride",en="Marshal Dughan"}
t[55]={n="Morbent Fel",l=32,m=20,x=3900,t=2,v=684,r=4294967373,p={325},g={0,-10330,623},e={0,-10330,623},o={0,-10318,377},gn="Sven Yorgen",f=2}
t[56]={n="The Night Watch",l=24,m=18,x=1500,t=3,v=416,r=4294967373,g={0,-10560,-1152},e={0,-10560,-1152},o={0,-10991,-1284,0,-10991,-1360,0,-10912,-1300},gn="Commander Althea Ebonlocke"}
t[57]={n="The Night Watch",l=26,m=18,x=2100,t=3,v=406,r=4294967373,p={56},g={0,-10560,-1152},e={0,-10560,-1152},o={0,-10488,208,0,-10574,301,0,-10516,418},gn="Commander Althea Ebonlocke"}
t[58]={n="The Night Watch",l=30,m=18,x=2500,t=3,v=420,r=4294967373,p={57},g={0,-10560,-1152},e={0,-10560,-1152},o={0,-10345,170,0,-10247,173,0,-10249,289},gn="Commander Althea Ebonlocke"}
t[59]={n="Cloth and Leather Armor",l=10,m=7,x=200,t=4,v=85,r=4294967373,p={39},g={0,-9466,74},e={0,-9532,-1222},gn="Marshal Dughan",en="Sara Timberlain"}
t[60]={n="Kobold Candles",l=7,m=3,x=450,t=2,v=277,r=4294967373,g={0,-9460,32},e={0,-9460,32},o={0,-9787,160,0,-9778,100,0,-9876,190},gn="William Pestle"}
t[61]={n="Shipment to Stormwind",l=7,m=3,x=800,t=1,v=469,r=4294967373,p={60},g={0,-9460,32},e={0,-8858,625},gn="William Pestle",en="Morgan Pestle"}
t[62]={n="The Fargodeep Mine",l=7,m=4,x=450,t=1,v=432,r=4294967373,g={0,-9466,74},e={0,-9466,74},o={0,-9844,126},gn="Marshal Dughan"}
t[63]={n="Call of Water",l=23,m=20,x=1400,t=3,v=402,r=8589934770,c=64,p={220},g={1,-1345,-4048},e={0,419,1843},o={0,419,1832},gn="Islen Waterseer",en="Brazier of Everfount",f=4}
t[64]={n="The Forgotten Heirloom",l=12,m=9,x=900,t=2,v=273,r=4294967373,g={0,-9852,918},e={0,-9852,918},o={0,-9850,1290},gn="Farmer Furlbrow"}
t[65]={n="The Defias Brotherhood",l=18,m=14,x=1400,t=2,v=342,r=4294967373,g={0,-10509,1045},e={0,-9232,-2146},gn="Gryan Stoutmantle",en="Wiley the Black"}
t[66]={n="The Legend of Stalvan",l=28,m=22,x=250,t=1,v=1441,r=4294967373,g={0,-10532,-1213},e={0,-10560,-1125},gn="Madame Eva",en="Clerk Daltry"}
t[67]={n="The Legend of Stalvan",l=28,m=22,x=1200,t=2,v=475,r=4294967373,p={66},g={0,-10560,-1125},e={0,-10957,1564},gn="Clerk Daltry",en="Old Footlocker"}
t[68]={n="The Legend of Stalvan",l=28,m=22,x=1700,t=2,v=511,r=4294967373,p={67},g={0,-10957,1564},e={0,-10560,-1125},gn="Old Footlocker",en="Clerk Daltry"}
t[69]={n="The Legend of Stalvan",l=28,m=22,x=550,t=2,v=499,r=4294967373,p={68},g={0,-10560,-1125},e={0,-9463,16},gn="Clerk Daltry",en="Innkeeper Farley"}
t[70]={n="The Legend of Stalvan",l=28,m=22,x=1700,t=2,v=530,r=4294967373,p={69},g={0,-9463,16},e={0,-8834,984},o={0,-9463,-2},gn="Innkeeper Farley",en="Caretaker Folsom"}
t[71]={n="Report to Thomas",l=10,m=7,x=200,t=1,v=720,r=4294967373,p={45},g={0,-9224,-1234},e={0,-9610,-1032},gn="Rolf's corpse",en="Guard Thomas"}
t[72]={n="The Legend of Stalvan",l=28,m=22,x=250,t=4,v=148,r=4294967373,p={70},g={0,-8834,984},e={0,-8830,985},gn="Caretaker Folsom",en="Sealed Crate",f=32}
t[74]={n="The Legend of Stalvan",l=28,m=22,x=1200,t=3,v=441,r=4294967373,p={72},g={0,-8830,985},e={0,-9545,-1401},gn="Sealed Crate",en="Marshal Haggard"}
t[75]={n="The Legend of Stalvan",l=28,m=22,x=1200,t=2,v=633,r=4294967373,p={74},g={0,-9545,-1401},e={0,-9545,-1401},o={0,-9549,-1439},gn="Marshal Haggard"}
t[76]={n="The Jasperlode Mine",l=10,m=4,x=850,t=1,v=415,r=4294967373,p={62},g={0,-9466,74},e={0,-9466,74},o={0,-9171,-613},gn="Marshal Dughan"}
t[77]={n="A Sticky Situation",l=48,m=42,x=4400,t=2,v=1102,r=8589934770,p={650},g={0,219,-2603},e={0,219,-2603},o={0,393,-3884,0,444,-3790,0,344,-3770},gn="Gilveradin Sunchaser"}
t[78]={n="The Legend of Stalvan",l=28,m=22,x=550,t=3,v=420,r=4294967373,p={75},g={0,-9545,-1401},e={0,-10517,-1159},gn="Marshal Haggard",en="Tavernkeep Smitts"}
t[79]={n="The Legend of Stalvan",l=28,m=22,x=250,t=1,v=870,r=4294967373,p={78},g={0,-10517,-1159},e={0,-10560,-1152},gn="Tavernkeep Smitts",en="Commander Althea Ebonlocke"}
t[80]={n="The Legend of Stalvan",l=28,m=22,x=250,t=4,v=155,r=4294967373,p={79},g={0,-10560,-1152},e={0,-10560,-1125},gn="Commander Althea Ebonlocke",en="Clerk Daltry",f=32}
t[81]={n="Ripple Delivery",l=48,m=42,x=4400,t=2,v=936,r=8589934770,p={77},g={0,219,-2603},e={1,1932,-4515},gn="Gilveradin Sunchaser",en="Dran Droffers"}
t[82]={n="Noxious Lair Investigation",l=47,m=39,x=3200,t=3,v=898,p={992},g={1,-7139,-3683},e={1,-7115,-3730},o={1,-7959,-2453,1,-7851,-2586,1,-7725,-2587},gn="Senior Surveyor Fizzledowser",en="Alchemist Pestlezugg"}
t[83]={n="Red Linen Goods",l=9,m=4,x=800,t=2,v=266,r=4294967373,g={0,-9532,-1222},e={0,-9532,-1222},o={0,-9808,-928,0,-9962,-145},gn="Sara Timberlain"}
t[84]={n="Back to Billy",l=6,m=5,x=150,t=1,v=548,r=4294967373,p={86},g={0,-9890,338},e={0,-9924,38},gn="\"Auntie\" Bernice Stonefield",en="Billy Maclure"}
t[85]={n="Lost Necklace",l=6,m=5,x=150,t=1,v=420,r=4294967373,g={0,-9890,338},e={0,-9924,38},gn="\"Auntie\" Bernice Stonefield",en="Billy Maclure"}
t[86]={n="Pie for Billy",l=6,m=5,x=400,t=4,v=34,r=4294967373,p={85},g={0,-9924,38},e={0,-9890,338},o={0,-5103,-2935,0,-5592,-3663,0,-5553,-3766},gn="Billy Maclure",en="\"Auntie\" Bernice Stonefield"}
t[87]={n="Goldtooth",l=8,m=5,x=900,t=1,v=391,r=4294967373,p={84},g={0,-9924,38},e={0,-9890,338},o={0,-9746,88},gn="Billy Maclure",en="\"Auntie\" Bernice Stonefield"}
t[88]={n="Princess Must Die!",l=9,m=6,x=800,t=2,v=140,r=4294967373,g={0,-9895,332},e={0,-9895,332},o={0,-9778,-884},gn="Ma Stonefield"}
t[89]={n="The Everstill Bridge",l=20,m=15,x=1600,t=1,v=641,r=4294967373,p={125},g={0,-9279,-2269},e={0,-9279,-2269},o={0,-8955,-2212,0,-8830,-1978,0,-8947,-2091},gn="Foreman Oslow"}
t[90]={n="Seasoned Wolf Kabobs",l=25,m=18,x=2000,t=2,v=592,r=4294967373,g={0,-10499,-1162},e={0,-10499,-1162},o={0,-10872,-658,0,-10271,-1013,1,1733,-1600},gn="Chef Grual",sk={185,50},f=64}
t[91]={n="Solomon's Law",l=23,m=17,x=1900,t=3,v=416,r=4294967373,g={0,-9216,-2216},e={0,-9216,-2216},o={0,-9142,-3223,0,-9056,-3210,0,-9181,-3292},gn="Bailiff Conacher"}
t[92]={n="Redridge Goulash",l=18,m=15,x=1400,t=4,v=61,r=4294967373,g={0,-9210,-2063},e={0,-9210,-2063},o={0,1492,-1148,0,1509,-1015,0,-1737,-3050},gn="Chef Breanna"}
t[93]={n="Dusky Crab Cakes",l=20,m=17,x=800,t=3,v=208,r=4294967373,p={5},g={0,-10499,-1162},e={0,-10499,-1162},o={0,-10734,-56,0,-1737,-3050,0,-10631,57},gn="Chef Grual"}
t[94]={n="A Watchful Eye",l=21,m=20,x=1300,t=2,v=522,r=4294967373,g={0,-9553,-728},e={0,-9253,-3405},gn="Theocritus",en="Old Lion Statue"}
t[95]={n="Sven's Revenge",l=25,m=20,x=1000,t=2,v=606,r=4294967373,p={164},g={0,-10330,623},e={0,-11116,-513},gn="Sven Yorgen",en="Mound of loose dirt"}
t[96]={n="Call of Water",l=23,m=20,x=2800,t=2,v=596,r=8589934770,c=64,p={100},g={0,418,1829},e={1,-1345,-4048},gn="Minor Manifestation of Water",en="Islen Waterseer",f=4}
t[97]={n="The Legend of Stalvan",l=28,m=22,x=250,t=3,v=291,r=4294967373,p={80},g={0,-10560,-1125},e={0,-10560,-1152},gn="Clerk Daltry",en="Commander Althea Ebonlocke",f=32}
t[98]={n="The Legend of Stalvan",l=35,m=22,x=4100,t=1,v=1473,r=4294967373,p={97},g={0,-10560,-1152},e={0,-10532,-1213},o={0,-10369,-1255},gn="Commander Althea Ebonlocke",en="Madame Eva"}
t[99]={n="Arugal's Folly",l=15,m=9,x=1400,t=1,v=559,r=8589934770,p={424},g={0,552,1594},e={0,552,1594},o={0,-404,1599,0,-362,1474,0,-344,1392},gn="Dalar Dawnweaver"}
t[100]={n="Call of Water",l=23,m=20,x=1250,t=3,v=365,r=8589934770,c=64,p={63},g={0,419,1843},e={0,418,1829},gn="Brazier of Everfount",en="Minor Manifestation of Water",f=36}
t[101]={n="The Totem of Infliction",l=25,m=18,x=2600,t=3,v=322,r=4294967373,g={0,-10532,-1213},e={0,-10532,-1213},o={0,-10368,174,0,-10250,175,0,-10371,403},gn="Madame Eva"}
t[102]={n="Patrolling Westfall",l=14,m=8,x=1000,t=2,v=246,r=4294967373,g={0,-10511,1042},e={0,-10511,1042},o={0,-11190,802,0,-11097,887,0,-11198,864},gn="Captain Danuvin"}
t[103]={n="Keeper of the Flame",l=16,m=10,x=1200,t=3,v=259,g={0,-11407,1966},e={0,-11407,1966},o={0,-10969,1372,0,-10834,755,0,-2842,-2210},gn="Captain Grayson"}
t[104]={n="The Coastal Menace",l=20,m=15,x=1600,t=2,v=550,g={0,-11407,1966},e={0,-11407,1966},o={0,-11172,1992},gn="Captain Grayson"}
t[105]={n="Alas, Andorhal",l=60,m=50,x=83000,t=2,v=19875,r=8589934770,p={5098},g={0,1761,-723},e={0,1761,-723},o={0,1383,-1531},gn="High Executor Derrington"}
t[106]={n="Young Lovers",l=6,m=5,x=150,t=2,v=234,r=4294967373,g={0,-10014,38},e={0,-9930,500},gn="Maybell Maclure",en="Tommy Joe Stonefield"}
t[107]={n="Note to William",l=6,m=5,x=150,t=1,v=323,r=4294967373,p={111},g={0,-9881,323},e={0,-9460,32},gn="Gramma Stonefield",en="William Pestle"}
t[109]={n="Report to Gryan Stoutmantle",l=10,m=9,x=650,t=1,v=623,r=4294967373,g={0,-10129,1055},e={0,-10509,1045},ga={{0,-10129,1055,"Farmer Saldean"},{0,-9852,918,"Farmer Furlbrow"},{0,-9466,74,"Marshal Dughan"},{0,-9610,-1032,"Guard Thomas"},{0,-9545,-1401,"Marshal Haggard"},{0,-9663,694,"Deputy Rainer"}},gn="Farmer Saldean",en="Gryan Stoutmantle"}
t[110]={n="Insect Part Analysis",l=48,m=39,x=450,t=1,v=5937,p={10},g={1,-7139,-3683},e={1,-7115,-3730},gn="Senior Surveyor Fizzledowser",en="Alchemist Pestlezugg"}
t[111]={n="Speak with Gramma",l=6,m=5,x=150,t=1,v=406,r=4294967373,p={106},g={0,-9930,500},e={0,-9881,323},gn="Tommy Joe Stonefield",en="Gramma Stonefield"}
t[112]={n="Collecting Kelp",l=7,m=5,x=300,t=2,v=168,r=4294967373,p={107},g={0,-9460,32},e={0,-9460,32},o={0,-9504,-412,0,-9524,-286,0,-9442,-410},gn="William Pestle"}
t[113]={n="Insect Part Analysis",l=48,m=39,x=450,t=1,v=16311,p={110},g={1,-7115,-3730},e={1,-7139,-3683},gn="Alchemist Pestlezugg",en="Senior Surveyor Fizzledowser"}
t[114]={n="The Escape",l=7,m=5,x=800,t=1,v=619,r=4294967373,p={112},g={0,-9460,32},e={0,-10014,38},gn="William Pestle",en="Maybell Maclure"}
t[115]={n="Shadow Magic",l=23,m=18,x=2300,t=2,v=531,r=4294967373,pg={20,98387},g={0,-9284,-2298},e={0,-9284,-2298},o={0,-9404,-3056,0,-9358,-3056,0,-9368,-2992},gn="Marshal Marris"}
t[116]={n="Dry Times",l=15,m=12,x=1100,t=4,v=53,r=4294967373,g={0,-9212,-2146},e={0,-9212,-2146},o={0,-9460,8,0,-8886,680,0,-10509,-1156},gn="Barkeep Daniels"}
t[118]={n="The Price of Shoes",l=18,m=14,x=350,t=2,v=318,r=4294967373,g={0,-9259,-2243},e={0,-9457,88},gn="Verner Osgood",en="Smith Argus"}
t[119]={n="Return to Verner",l=18,m=13,x=700,t=2,v=567,r=4294967373,p={118},g={0,-9457,88},e={0,-9259,-2243},gn="Smith Argus",en="Verner Osgood"}
t[120]={n="Messenger to Stormwind",l=14,m=14,x=500,t=3,v=163,r=4294967373,g={0,-9219,-2222},e={0,-8954,521},gn="Magistrate Solomon",en="General Marcus Jonathan"}
t[121]={n="Messenger to Stormwind",l=14,m=14,x=250,t=4,v=127,r=4294967373,p={120},g={0,-8954,521},e={0,-9219,-2222},gn="General Marcus Jonathan",en="Magistrate Solomon"}
t[122]={n="Underbelly Scales",l=18,m=14,x=1700,t=2,v=542,r=4294967373,p={119},g={0,-9259,-2243},e={0,-9259,-2243},o={0,-9525,-2332,0,-9669,-2710,0,-9643,-2346},gn="Verner Osgood"}
t[123]={n="The Collector",l=10,m=7,x=200,t=4,v=83,r=4294967373,e={0,-9466,74},en="Marshal Dughan",si="Gold Pickup Schedule",f=32}
t[124]={n="A Baying of Gnolls",l=20,m=15,x=1200,t=2,v=455,r=4294967373,p={119},g={0,-9259,-2243},e={0,-9259,-2243},o={0,-9073,-2112,0,-9057,-2435,0,-8952,-2208},gn="Verner Osgood"}
t[125]={n="The Lost Tools",l=16,m=15,x=900,t=1,v=656,r=4294967373,g={0,-9279,-2269},e={0,-9279,-2269},o={0,-9366,-2472},gn="Foreman Oslow"}
t[126]={n="Howling in the Hills",l=25,m=15,x=2000,t=2,v=602,r=4294967373,p={124},g={0,-9259,-2243},e={0,-9259,-2243},o={0,-8885,-2171},gn="Verner Osgood"}
t[127]={n="Selling Fish",l=21,m=16,x=1300,t=3,v=323,r=4294967373,g={0,-9261,-2173},e={0,-9261,-2173},o={0,-9437,-2823,0,-9283,-2447,0,-9335,-2810},gn="Dockmaster Baren"}
t[128]={n="Blackrock Bounty",l=25,m=20,x=2000,t=2,v=420,r=4294967373,g={0,-9413,-2255},e={0,-9413,-2255},o={0,-8710,-2231,0,-8797,-2202,0,-8688,-2326},gn="Guard Howe"}
t[129]={n="A Free Lunch",l=15,m=12,x=550,t=1,v=593,r=4294967373,g={0,-9216,-2149},e={0,-9610,-1902},gn="Darcy",en="Guard Parker"}
t[130]={n="Visit the Herbalist",l=15,m=12,x=250,t=2,v=331,r=4294967373,p={129},g={0,-9610,-1902},e={0,-9246,-2045},gn="Guard Parker",en="Martie Jainrose"}
t[131]={n="Delivering Daffodils",l=15,m=12,x=250,t=2,v=333,r=4294967373,p={130},g={0,-9246,-2045},e={0,-9216,-2149},gn="Martie Jainrose",en="Darcy"}
t[132]={n="The Defias Brotherhood",l=18,m=14,x=700,t=3,v=216,r=4294967373,p={65},g={0,-9232,-2146},e={0,-10509,1045},gn="Wiley the Black",en="Gryan Stoutmantle"}
t[133]={n="Ghoulish Effigy",l=27,m=20,x=1700,t=1,v=1172,r=4294967373,p={159},g={0,-10283,74},e={0,-10283,74},o={0,-10367,173,0,-10250,175,0,-10251,272},gn="Abercrombie"}
t[134]={n="Ogre Thieves",l=30,m=20,x=1200,t=3,v=351,r=4294967373,p={133},g={0,-10283,74},e={0,-10283,74},o={0,-11091,-69},gn="Abercrombie"}
t[135]={n="The Defias Brotherhood",l=18,m=14,x=700,t=2,v=409,r=4294967373,p={132},g={0,-10509,1045},e={0,-8815,362},gn="Gryan Stoutmantle",en="Master Mathias Shaw"}
t[136]={n="Captain Sander's Hidden Treasure",l=16,m=10,x=600,t=4,v=156,e={0,-10514,2110},en="Captain's Footlocker",si="Captain Sander's Treasure Map",f=32}
t[138]={n="Captain Sander's Hidden Treasure",l=16,m=10,x=600,t=1,v=839,p={136},g={0,-10514,2110},e={0,-10515,1599},gn="Captain's Footlocker",en="Broken Barrel"}
t[139]={n="Captain Sander's Hidden Treasure",l=16,m=10,x=600,t=1,v=708,p={138},g={0,-10515,1599},e={0,-9797,1595},gn="Broken Barrel",en="Old Jug"}
t[140]={n="Captain Sander's Hidden Treasure",l=16,m=10,x=1200,t=1,v=973,p={139},g={0,-9797,1595},e={0,-9794,2108},ga={{0,-9797,1595,"Old Jug"},{0,-9794,2108,"Locked Chest"}},gn="Old Jug",en="Locked Chest"}
t[141]={n="The Defias Brotherhood",l=18,m=14,x=350,t=2,v=460,r=4294967373,p={135},g={0,-8815,362},e={0,-10509,1045},gn="Master Mathias Shaw",en="Gryan Stoutmantle"}
t[142]={n="The Defias Brotherhood",l=18,m=14,x=1400,t=1,v=664,r=4294967373,p={141},g={0,-10509,1045},e={0,-10509,1045},o={0,-11025,1460,0,-11018,1438},gn="Gryan Stoutmantle"}
t[143]={n="Messenger to Westfall",l=14,m=14,x=500,t=3,v=142,r=4294967373,p={121},g={0,-9219,-2222},e={0,-10509,1045},gn="Magistrate Solomon",en="Gryan Stoutmantle"}
t[144]={n="Messenger to Westfall",l=14,m=14,x=250,t=4,v=128,r=4294967373,p={143},g={0,-10509,1045},e={0,-9219,-2222},gn="Gryan Stoutmantle",en="Magistrate Solomon"}
t[145]={n="Messenger to Darkshire",l=18,m=18,x=1000,t=2,v=382,r=4294967373,p={144},g={0,-9219,-2222},e={0,-10552,-1109},gn="Magistrate Solomon",en="Lord Ello Ebonlocke"}
t[146]={n="Messenger to Darkshire",l=18,m=18,x=350,t=4,v=117,r=4294967373,p={145},g={0,-10552,-1109},e={0,-9219,-2222},gn="Lord Ello Ebonlocke",en="Magistrate Solomon"}
t[147]={n="Manhunt",l=10,m=7,x=850,t=2,v=161,r=4294967373,p={123},g={0,-9466,74},e={0,-9466,74},o={0,-9806,-932},gn="Marshal Dughan"}
t[148]={n="Supplies from Darkshire",l=24,m=20,x=500,t=3,v=354,r=4294967373,p={165},g={0,-10283,74},e={0,-10532,-1213},gn="Abercrombie",en="Madame Eva"}
t[149]={n="Ghost Hair Thread",l=24,m=20,x=500,t=1,v=945,r=4294967373,p={148},g={0,-10532,-1213},e={0,-10780,-1380},gn="Madame Eva",en="Blind Mary"}
t[150]={n="Murloc Poachers",l=20,m=20,x=1600,t=4,v=121,r=4294967373,g={0,-9261,-2173},e={0,-9261,-2173},o={0,-9795,1830,0,-11107,2087,0,-10039,1982},gn="Dockmaster Baren"}
t[151]={n="Poor Old Blanchy",l=14,m=9,x=1300,t=2,v=402,r=4294967373,g={0,-9853,920},e={0,-9853,920},o={0,-9878,1270,0,-10660,1779,0,-10286,1397},gn="Verna Furlbrow"}
t[152]={n="The Coast Isn't Clear",l=19,m=10,x=1500,t=3,v=189,g={0,-11407,1966},e={0,-11407,1966},o={0,-11107,2087,0,-9632,1146,0,-10038,1983},gn="Captain Grayson"}
t[153]={n="Red Leather Bandanas",l=15,m=10,x=1100,t=2,v=350,r=4294967373,g={0,-10636,1127},e={0,-10636,1127},o={0,-10993,1487,0,-10501,1964,0,-10738,1861},gn="Scout Galiaan"}
t[154]={n="Return the Comb",l=24,m=20,x=200,t=1,v=1041,r=4294967373,p={149},g={0,-10780,-1380},e={0,-10532,-1213},gn="Blind Mary",en="Madame Eva"}
t[155]={n="The Defias Brotherhood",l=18,m=14,x=1700,t=1,v=977,r=4294967373,p={142},g={0,-10508,1068},e={0,-10509,1045},o={0,-11068,1526},gn="The Defias Traitor",en="Gryan Stoutmantle"}
t[156]={n="Gather Rot Blossoms",l=24,m=20,x=950,t=3,v=303,r=4294967373,p={158},g={0,-10517,-1159},e={0,-10517,-1159},o={0,-10488,208,0,-10516,418,0,-10574,301},gn="Tavernkeep Smitts"}
t[157]={n="Deliver the Thread",l=24,m=20,x=1500,t=1,v=825,r=4294967373,p={154},g={0,-10532,-1213},e={0,-10283,74},gn="Madame Eva",en="Abercrombie"}
t[158]={n="Zombie Juice",l=24,m=20,x=500,t=2,v=511,r=4294967373,p={157},g={0,-10283,74},e={0,-10517,-1159},gn="Abercrombie",en="Tavernkeep Smitts"}
t[159]={n="Juice Delivery",l=24,m=20,x=950,t=1,v=814,r=4294967373,p={156},g={0,-10517,-1159},e={0,-10283,74},gn="Tavernkeep Smitts",en="Abercrombie"}
t[160]={n="Note to the Mayor",l=30,m=20,x=600,t=2,v=499,r=4294967373,p={134},g={0,-10283,74},e={0,-10552,-1109},gn="Abercrombie",en="Lord Ello Ebonlocke"}
t[161]={n="A Dark Threat Looms",l=18,m=16,x=1400,t=2,v=503,r=4294967373,p={199},g={0,-4738,-3264},e={0,-2649,-2459},gn="Chief Engineer Hinderweir VII",en="Ashlan Stonesmirk"}
t[162]={n="Rise of the Silithid",l=49,m=39,x=5750,t=3,v=854,r=4294967373,p={113},g={1,-7139,-3683},e={1,9634,2496},gn="Senior Surveyor Fizzledowser",en="Gracina Spiritmight"}
t[163]={n="Raven Hill",l=20,m=17,x=400,t=3,v=273,r=4294967373,g={0,-10594,-1201},e={0,-10732,337},gn="Elaine Carevin",en="Jitters"}
t[164]={n="Deliveries to Sven",l=23,m=17,x=900,t=2,v=478,r=4294967373,g={0,-10594,-1201},e={0,-10330,623},gn="Elaine Carevin",en="Sven Yorgen"}
t[165]={n="The Hermit",l=25,m=17,x=1000,t=2,v=561,r=4294967373,g={0,-10594,-1201},e={0,-10283,74},gn="Elaine Carevin",en="Abercrombie"}
t[166]={n="The Defias Brotherhood",l=22,m=14,x=2600,t=5,v=1164,r=4294967373,p={155},g={0,-10509,1045},e={0,-10509,1045},gn="Gryan Stoutmantle",f=1}
t[167]={n="Oh Brother. . .",l=20,m=15,x=1600,t=4,v=147,r=4294967373,g={0,-8469,501},e={0,-8469,501},o={0,-11327,1539},gn="Wilder Thistlenettle"}
t[168]={n="Collecting Memories",l=18,m=14,x=1400,t=4,v=128,r=4294967373,g={0,-8469,501},e={0,-8469,501},o={0,-11315,1577,0,-11337,1541},gn="Wilder Thistlenettle"}
t[169]={n="WANTED: Gath'Ilzogg",l=26,m=15,x=2700,t=2,v=653,r=4294967373,g={0,-9243,-2214},e={0,-9219,-2222},o={0,-9383,-3082},gn="Wanted: Gath'Ilzogg",en="Magistrate Solomon"}
t[170]={n="A New Threat",l=2,m=1,x=150,t=4,v=25,r=4294967373,p={179},g={0,-6217,339},e={0,-6217,339},o={0,-6396,299,0,-6276,532,0,-6305,653},gn="Balir Frosthammer"}
t[173]={n="Worgen in the Woods",l=28,m=23,x=1200,t=2,v=804,r=4294967373,g={0,-10573,-1212},e={0,-10573,-1212},o={0,-10394,-885,0,-10489,-910,0,-10977,-903},gn="Calor"}
t[174]={n="Look To The Stars",l=25,m=20,x=2000,t=4,v=228,r=4294967373,g={0,-10581,-1321},e={0,-10581,-1321},o={1,-4158,-2196,0,-10998,1504,1,1348,-3646},gn="Viktori Prism'Antras"}
t[175]={n="Look To The Stars",l=25,m=20,x=1000,t=1,v=2511,r=4294967373,p={174},g={0,-10581,-1321},e={0,-10780,-1380},gn="Viktori Prism'Antras",en="Blind Mary"}
t[176]={n="WANTED: \"Hogger\"",l=11,m=5,x=900,t=2,v=245,r=4294967373,g={0,-9668,683},e={0,-9466,74},o={0,-10098,642,0,-9946,604,0,-9948,595},gn="Wanted Poster",en="Marshal Dughan"}
t[177]={n="Look To The Stars",l=25,m=20,x=1500,t=1,v=788,r=4294967373,p={175},g={0,-10780,-1380},e={0,-10581,-1321},o={0,-11008,-1355},gn="Blind Mary",en="Viktori Prism'Antras"}
t[178]={n="Theocritus' Retrieval",l=23,m=15,x=1400,t=4,v=215,r=4294967373,e={0,-9553,-728},en="Theocritus",si="Glowing Shadowhide Pendant",f=32}
t[179]={n="Dwarven Outfitters",l=1,m=1,x=100,t=1,v=249,r=4294967373,g={0,-6215,328},e={0,-6215,328},o={0,-8831,-80,0,-6302,410,0,-8810,-169},gn="Sten Stoutarm"}
t[180]={n="WANTED: Lieutenant Fangore",l=26,m=15,x=2700,t=2,v=556,r=4294967373,g={0,-9247,-2152},e={0,-9219,-2222},o={0,-9112,-3311},gn="Wanted: Lieutenant Fangore",en="Magistrate Solomon"}
t[181]={n="Look To The Stars",l=30,m=20,x=2500,t=3,v=427,r=4294967373,p={177},g={0,-10581,-1321},e={0,-10581,-1321},o={0,-11196,-151,0,-11156,-193},gn="Viktori Prism'Antras"}
t[182]={n="The Troll Cave",l=4,m=1,x=350,t=1,v=252,r=4294967373,g={0,-6363,567},e={0,-6363,567},o={0,-6530,408,0,-6515,319,0,-6390,773},gn="Grelin Whitebeard"}
t[183]={n="The Boar Hunter",l=3,m=1,x=250,t=2,v=79,r=4294967373,g={0,-6222,689},e={0,-6222,689},o={0,-6169,689,0,-6190,765,0,-6295,796},gn="Talin Keeneye"}
t[184]={n="Furlbrow's Deed",l=9,m=8,x=600,t=3,v=92,r=4294967373,e={0,-9852,918},en="Farmer Furlbrow",si="Westfall Deed",f=32}
t[185]={n="Tiger Mastery",l=31,m=28,x=1300,t=2,v=739,p={583},g={0,-11620,-52},e={0,-11620,-52},o={0,-11495,-302,0,-11671,60,0,-11566,193},gn="Ajeck Rouack"}
t[186]={n="Tiger Mastery",l=33,m=28,x=1300,t=2,v=723,p={185},g={0,-11620,-52},e={0,-11620,-52},o={0,-11817,-762,0,-11697,-790,0,-11818,264},gn="Ajeck Rouack"}
t[187]={n="Tiger Mastery",l=35,m=28,x=2100,t=2,v=1025,p={186},g={0,-11620,-52},e={0,-11620,-52},o={0,-11961,75,0,-11959,180,0,-11969,-48},gn="Ajeck Rouack"}
t[188]={n="Tiger Mastery",l=37,m=28,x=2900,t=1,v=1532,p={187},g={0,-11620,-52},e={0,-11620,-52},o={0,-11908,165},gn="Ajeck Rouack"}
t[189]={n="Bloodscalp Ears",l=35,m=30,x=2100,t=3,v=366,g={0,-14450,498},e={0,-14450,498},o={0,-11568,577,0,-11695,644,0,-11684,552},gn="Kebok"}
t[190]={n="Panther Mastery",l=31,m=28,x=1300,t=2,v=660,p={583},g={0,-11617,-48},e={0,-11617,-48},o={0,-11698,-410,0,-11724,-508,0,-11495,-302},gn="Sir S. J. Erlgadin"}
t[191]={n="Panther Mastery",l=33,m=28,x=1300,t=2,v=749,p={190},g={0,-11617,-48},e={0,-11617,-48},o={0,-11819,284,0,-11584,315,0,-11837,397},gn="Sir S. J. Erlgadin"}
t[192]={n="Panther Mastery",l=38,m=28,x=2200,t=2,v=887,p={191},g={0,-11617,-48},e={0,-11617,-48},o={0,-12777,-75,0,-12066,-898,0,-12883,-306},gn="Sir S. J. Erlgadin"}
t[193]={n="Panther Mastery",l=40,m=28,x=3200,t=2,v=1005,p={192},g={0,-11617,-48},e={0,-11617,-48},o={0,-12191,-945},gn="Sir S. J. Erlgadin"}
t[194]={n="Raptor Mastery",l=34,m=28,x=1400,t=3,v=566,p={583},g={0,-11629,-55},e={0,-11629,-55},o={0,-11844,671,0,-11847,542,0,-11900,520},gn="Hemet Nesingwary"}
t[195]={n="Raptor Mastery",l=36,m=28,x=1400,t=2,v=982,p={194},g={0,-11629,-55},e={0,-11629,-55},o={0,-12172,268,0,-12038,-209,0,-12182,160},gn="Hemet Nesingwary"}
t[196]={n="Raptor Mastery",l=41,m=28,x=2500,t=3,v=767,p={195},g={0,-11629,-55},e={0,-11629,-55},o={0,-13023,294,0,-13284,517,0,-13128,414},gn="Hemet Nesingwary"}
t[197]={n="Raptor Mastery",l=43,m=28,x=3600,t=2,v=910,p={196},g={0,-11629,-55},e={0,-11629,-55},o={0,-13028,400,0,-13017,193},gn="Hemet Nesingwary"}
t[198]={n="Supplies to Private Thorsen",l=32,m=30,x=650,t=4,v=128,r=4294967373,g={0,-14453,501},e={0,-11314,-203},gn="Krazek",en="Private Thorsen"}
t[199]={n="A Dark Threat Looms",l=18,m=16,x=1400,t=1,v=2374,r=4294967373,p={250},g={0,-4731,-3540},e={0,-4738,-3264},gn="Suspicious Barrel",en="Chief Engineer Hinderweir VII"}
t[200]={n="Bookie Herod",l=35,m=30,x=1400,t=1,v=1993,r=4294967373,p={215},g={0,-11297,-207},e={0,-11568,-566},gn="Lieutenant Doren",en="Bookie Herod's Records"}
t[201]={n="Investigate the Camp",l=32,m=28,x=250,t=4,v=26,g={0,-14453,501},e={0,-14453,501},o={0,-11620,-51},gn="Krazek"}
t[202]={n="Colonel Kurzen",l=40,m=30,x=3200,t=2,v=784,r=4294967373,p={574},g={0,-11297,-207},e={0,-11297,-207},o={0,-11455,-921,0,-11447,-803,0,-11355,-920},gn="Lieutenant Doren"}
t[203]={n="The Second Rebellion",l=33,m=30,x=2000,t=1,v=2012,r=4294967373,g={0,-11310,-205},e={0,-11310,-205},o={0,-11584,-637,0,-11577,-580,0,-11658,-666},gn="Sergeant Yohwa"}
t[204]={n="Bad Medicine",l=34,m=30,x=2700,t=1,v=1501,r=4294967373,g={0,-11310,-205},e={0,-11310,-205},o={0,-11584,-636,0,-11577,-581,0,-11456,-794},gn="Sergeant Yohwa"}
t[205]={n="Troll Witchery",l=40,m=30,x=3200,t=1,v=1775,r=4294967373,p={207},g={0,-11320,-193},e={0,-11320,-193},o={0,-12921,-646,0,-12995,-666,0,-12667,-536},gn="Brother Nimetz"}
t[206]={n="Mai'Zoth",l=46,m=30,x=5000,t=3,v=886,r=4294967373,pg={202,205},g={0,-11320,-193},e={0,-11320,-193},o={0,-12343,-1157},gn="Brother Nimetz"}
t[207]={n="Kurzen's Mystery",l=38,m=30,x=3600,t=2,v=1025,r=4294967373,pg={204,203},g={0,-11320,-193},e={0,-11320,-193},o={0,-12144,639,0,-11983,340,0,-11680,756},gn="Brother Nimetz"}
t[208]={n="Big Game Hunter",l=43,m=28,x=5250,t=2,v=995,pg={188,193,197},g={0,-11629,-55},e={0,-11629,-55},o={0,-12682,-217},gn="Hemet Nesingwary"}
t[209]={n="Skullsplitter Tusks",l=42,m=37,x=3500,t=3,v=505,p={189},g={0,-14450,498},e={0,-14450,498},o={0,-12922,-650,0,-13002,-660,0,-13028,-786},gn="Kebok"}
t[210]={n="Krazek's Cookery",l=37,m=32,x=1400,t=3,v=530,r=4294967373,g={0,-11309,-187},e={0,-14453,501},gn="Corporal Kaleb",en="Krazek"}
t[211]={n="Alas, Andorhal",l=60,m=50,x=83000,t=1,v=28795,r=4294967373,p={5097},g={0,958,-1419},e={0,958,-1419},o={0,1383,-1531},gn="Commander Ashlam Valorfist"}
t[212]={n="A Meal Served Cold",l=40,m=35,x=4700,t=4,v=355,r=4294967373,g={0,-9080,823},e={0,-9080,823},o={0,-12906,418,0,-12905,-79,0,-12996,-86},gn="Angus Stern"}
t[213]={n="Hostile Takeover",l=36,m=31,x=2800,t=4,v=293,g={0,-14450,498},e={0,-14450,498},o={0,-11961,-517,0,-12045,-649,0,-12149,-555},gn="Kebok"}
t[214]={n="Red Silk Bandanas",l=17,m=14,x=1300,t=5,v=284,r=4294967373,p={155},g={0,-10505,1033},e={0,-10505,1033},o={0,-11199,1519,0,-11126,1514,0,-11190,1574},gn="Scout Riell",f=1}
t[215]={n="Jungle Secrets",l=33,m=30,x=1300,t=3,v=336,r=4294967373,g={0,-11314,-203},e={0,-11297,-207},gn="Private Thorsen",en="Lieutenant Doren",f=32}
t[216]={n="Between a Rock and a Thistlefur",l=24,m=21,x=2000,t=2,v=430,r=8589934770,g={1,3345,1014},e={1,3345,1014},o={1,3297,-428,1,3295,-546,1,3182,-169},gn="Karang Amakkar"}
t[217]={n="In Defense of the King's Lands",l=17,m=10,x=1600,t=4,v=173,r=4294967373,pg={263,267},g={0,-5843,-2635},e={0,-5843,-2635},o={0,-6154,-2951},gn="Captain Rugelfuss"}
t[218]={n="The Stolen Journal",l=5,m=1,x=550,t=1,v=562,r=4294967373,p={182},g={0,-6363,567},e={0,-6363,567},o={0,-6509,301},gn="Grelin Whitebeard"}
t[219]={n="Missing In Action",l=25,m=19,x=2600,t=1,v=1287,r=4294967373,g={0,-8757,-2187},e={0,-9284,-2298},o={0,-9280,-2296},gn="Corporal Keeshan",en="Marshal Marris"}
t[220]={n="Call of Water",l=23,m=20,x=450,t=3,v=273,r=8589934770,c=64,p={1534},g={1,-3618,-1777},e={1,-1345,-4048},gn="Brine",en="Islen Waterseer",f=4}
t[221]={n="Worgen in the Woods",l=29,m=23,x=1800,t=2,v=785,r=4294967373,p={173},g={0,-10573,-1212},e={0,-10573,-1212},o={0,-11076,-917,0,-10966,-927,0,-10623,-896},gn="Calor"}
t[222]={n="Worgen in the Woods",l=31,m=23,x=1900,t=2,v=640,r=4294967373,p={221},g={0,-10573,-1212},e={0,-10573,-1212},o={0,-10990,-1125,0,-11101,-1148,0,-11196,-869},gn="Calor"}
t[223]={n="Worgen in the Woods",l=31,m=23,x=3200,t=3,v=492,r=4294967373,p={222},g={0,-10573,-1212},e={0,-10599,-1200},gn="Calor",en="Jonathan Carevin",f=32}
t[224]={n="In Defense of the King's Lands",l=12,m=10,x=900,t=2,v=261,r=4294967373,g={0,-5833,-2603},e={0,-5833,-2603},o={0,-5806,-2927,0,-5845,-2846,0,-5937,-2865},gn="Mountaineer Cobbleflint"}
t[225]={n="The Weathered Grave",l=35,m=28,x=700,t=3,v=445,r=4294967373,g={0,-10240,355},e={0,-10574,-1127},gn="A Weathered Grave",en="Sirra Von'Indi"}
t[226]={n="Wolves at Our Heels",l=21,m=19,x=1300,t=4,v=213,r=4294967373,g={0,-10314,625},e={0,-10314,625},o={0,-10227,437,0,-10154,-74,0,-10137,-165},gn="Lars"}
t[227]={n="Morgan Ladimore",l=35,m=28,x=250,t=4,v=188,r=4294967373,p={225},g={0,-10574,-1127},e={0,-10560,-1152},gn="Sirra Von'Indi",en="Commander Althea Ebonlocke",f=32}
t[228]={n="Mor'Ladim",l=35,m=28,x=2100,t=3,v=365,r=4294967373,p={227},g={0,-10560,-1152},e={0,-10560,-1152},o={0,-10389,383},gn="Commander Althea Ebonlocke"}
t[229]={n="The Daughter Who Lived",l=35,m=28,x=250,t=4,v=125,r=4294967373,p={228},g={0,-10560,-1152},e={0,-10582,-1173},gn="Commander Althea Ebonlocke",en="Watcher Ladimore",f=32}
t[230]={n="Sven's Camp",l=25,m=20,x=1000,t=2,v=514,r=4294967373,p={95},g={0,-11116,-513},e={0,-10330,623},gn="Mound of loose dirt",en="Sven Yorgen"}
t[231]={n="A Daughter's Love",l=35,m=28,x=1400,t=3,v=512,r=4294967373,p={229},g={0,-10582,-1173},e={0,-10240,355},ga={{0,-10582,-1173,"Watcher Ladimore"},{0,-10240,355,"A Weathered Grave"}},gn="Watcher Ladimore",en="A Weathered Grave"}
t[232]={n="Errand for Apothecary Zinge",l=45,m=38,x=400,t=2,v=1578,r=8589934770,g={0,1443,392},e={0,1528,311},gn="Apothecary Zinge",en="Alessandro Luca"}
t[233]={n="Coldridge Valley Mail Delivery",l=3,m=1,x=200,t=1,v=295,r=4294967373,p={179},g={0,-6215,328},e={0,-6222,689},gn="Sten Stoutarm",en="Talin Keeneye"}
t[234]={n="Coldridge Valley Mail Delivery",l=4,m=1,x=250,t=1,v=326,r=4294967373,p={233},g={0,-6222,689},e={0,-6363,567},gn="Talin Keeneye",en="Grelin Whitebeard"}
t[235]={n="The Ashenvale Hunt",l=20,m=20,x=150,t=1,v=845,r=8589934770,ex={742,6382},g={1,1569,-4207},e={1,2311,-2555},ga={{1,1569,-4207,"Warcaller Gorlach"},{1,1655,-4356,"Warcaller Gorlach"}},gn="Warcaller Gorlach",en="Senani Thunderheart"}
t[236]={n="Awaiting Word",l=21,m=17,x=1300,t=2,v=548,g={0,-10923,-385},e={0,-10071,-1379},gn="Watcher Dodds",en="Watcher Callahan"}
t[237]={n="In Defense of the King's Lands",l=15,m=10,x=1100,t=2,v=409,r=4294967373,p={224},g={0,-5893,-2643},e={0,-5893,-2643},o={0,-6062,-2962,0,-6060,-2794,0,-4877,-3320},gn="Mountaineer Gravelgaw"}
t[238]={n="Errand for Apothecary Zinge",l=45,m=38,x=400,t=1,v=2782,r=8589934770,p={232},g={0,1528,311},e={0,1443,392},gn="Alessandro Luca",en="Apothecary Zinge"}
t[239]={n="Westbrook Garrison Needs Help!",l=10,m=6,x=200,t=1,v=378,r=4294967373,p={76},g={0,-9466,74},e={0,-9663,694},gn="Marshal Dughan",en="Deputy Rainer"}
t[240]={n="Return to Jitters",l=20,m=17,x=800,t=3,v=300,r=4294967373,p={93},g={0,-10499,-1162},e={0,-10732,337},gn="Chef Grual",en="Jitters"}
t[243]={n="Into the Field",l=46,m=38,x=2000,t=3,v=897,r=8589934770,p={238},g={0,1443,392},e={1,-7187,-3839},gn="Apothecary Zinge",en="Chief Engineer Bilgewhizzle"}
t[244]={n="Encroaching Gnolls",l=16,m=11,x=300,t=1,v=1263,r=4294967373,g={0,-9610,-1902},e={0,-9444,-2238},gn="Guard Parker",en="Deputy Feldon"}
t[245]={n="Eight-Legged Menaces",l=21,m=17,x=1300,t=4,v=229,r=4294967373,g={0,-10923,-385},e={0,-10923,-385},o={0,-10743,555,0,-10640,542,0,-10857,553},gn="Watcher Dodds"}
t[246]={n="Assessing the Threat",l=17,m=11,x=950,t=4,v=149,r=4294967373,p={244},g={0,-9444,-2238},e={0,-9444,-2238},o={0,-9760,-2229,0,-9616,-2487,0,-9781,-2327},gn="Deputy Feldon"}
t[247]={n="The Hunt Completed",l=30,m=20,x=3100,t=2,v=477,r=8589934770,pg={2,23,24},g={1,2311,-2555},e={1,2311,-2555},gn="Senani Thunderheart",f=32}
t[248]={n="Looking Further",l=22,m=20,x=1300,t=1,v=2083,r=4294967373,p={94},g={0,-9253,-3405},e={0,-9297,-2944},ga={{0,-9253,-3405,"Old Lion Statue"},{0,-9297,-2944,"An Empty Jar"}},gn="Old Lion Statue",en="An Empty Jar"}
t[249]={n="Morganth",l=27,m=20,x=2800,t=3,v=290,r=4294967373,p={248},g={0,-9553,-728},e={0,-9553,-728},ga={{0,-9553,-728,"Theocritus"},{0,-9253,-3405,"Old Lion Statue"}},o={0,-9292,-3310},gn="Theocritus"}
t[250]={n="A Dark Threat Looms",l=18,m=16,x=700,t=1,v=1724,r=4294967373,g={0,-4738,-3264},e={0,-4731,-3540},gn="Chief Engineer Hinderweir VII",en="Suspicious Barrel"}
t[251]={n="Translate Abercrombie's Note",l=30,m=20,x=250,t=4,v=198,r=4294967373,p={160},g={0,-10552,-1109},e={0,-10574,-1127},gn="Lord Ello Ebonlocke",en="Sirra Von'Indi",f=32}
t[252]={n="Translation to Ello",l=30,m=20,x=250,t=4,v=266,r=4294967373,p={401},g={0,-10574,-1127},e={0,-10552,-1109},gn="Sirra Von'Indi",en="Lord Ello Ebonlocke",f=32}
t[253]={n="Bride of the Embalmer",l=30,m=20,x=3700,t=2,v=654,r=4294967373,p={252},g={0,-10552,-1109},e={0,-10552,-1109},o={0,-10273,56},gn="Lord Ello Ebonlocke"}
t[255]={n="Mercenaries",l=19,m=15,x=1800,t=4,v=147,r=4294967373,g={0,-5306,-2948},e={0,-5306,-2948},o={0,-4882,-3900,0,-4964,-4025,0,-4967,-3918},gn="Magistrate Bluntnose",f=2}
t[256]={n="WANTED: Chok'sul",l=22,m=17,x=1800,t=3,v=298,r=4294967373,g={0,-5343,-3023},e={0,-5306,-2948},o={0,-4757,-4190},gn="WANTED",en="Magistrate Bluntnose"}
t[257]={n="A Hunter's Boast",l=16,m=11,x=900,t=2,v=445,r=4294967373,g={0,-5692,-4296},e={0,-5692,-4296},o={0,-5834,-4110,0,-5558,-4143,0,-5676,-4159},gn="Daryl the Youngling"}
t[258]={n="A Hunter's Challenge",l=17,m=11,x=950,t=2,v=317,r=4294967373,p={257},g={0,-5692,-4296},e={0,-5692,-4296},o={0,-5220,-3791,0,-5210,-3683,0,-5214,-3875},gn="Daryl the Youngling"}
t[261]={n="Down the Scarlet Path",l=39,m=34,x=3000,t=3,v=483,r=4294967373,p={6141},g={1,215,1243},e={1,215,1243},o={1,-2223,1366,1,-2244,1508,1,-2298,1373},gn="Brother Anton"}
t[262]={n="The Shadowy Figure",l=25,m=20,x=500,t=4,v=219,r=4294967373,p={230},g={0,-10330,623},e={0,-10532,-1213},gn="Sven Yorgen",en="Madame Eva"}
t[263]={n="In Defense of the King's Lands",l=15,m=10,x=1100,t=2,v=343,r=4294967373,p={237},g={0,-5858,-2641},e={0,-5858,-2641},o={0,-6196,-2960,0,-4941,-3437,0,-4974,-3494},gn="Mountaineer Wallbang"}
t[264]={n="Until Death Do Us Part",l=15,m=12,x=550,t=4,v=117,r=8589934770,g={1,-1034,215},e={0,472,1594},gn="Clarice Foster",en="Yuriv's Tombstone"}
t[265]={n="The Shadowy Search Continues",l=25,m=20,x=200,t=2,v=708,r=4294967373,p={262},g={0,-10532,-1213},e={0,-10560,-1125},gn="Madame Eva",en="Clerk Daltry"}
t[266]={n="Inquire at the Inn",l=25,m=20,x=200,t=1,v=1123,r=4294967373,p={265},g={0,-10560,-1125},e={0,-10517,-1159},gn="Clerk Daltry",en="Tavernkeep Smitts"}
t[267]={n="The Trogg Threat",l=12,m=10,x=900,t=1,v=510,r=4294967373,g={0,-5843,-2635},e={0,-5843,-2635},o={0,-5697,-3926,0,-5602,-3894,0,-6181,-2955},gn="Captain Rugelfuss"}
t[268]={n="Return to Sven",l=25,m=20,x=500,t=1,v=1335,r=4294967373,p={453},g={0,-10732,337},e={0,-10330,623},gn="Jitters",en="Sven Yorgen"}
t[269]={n="Seeking Wisdom",l=29,m=20,x=600,t=2,v=474,r=4294967373,p={323},g={0,-10330,623},e={0,-8529,855},gn="Sven Yorgen",en="Bishop Farthing"}
t[270]={n="The Doomed Fleet",l=29,m=20,x=1200,t=4,v=288,r=4294967373,p={269},g={0,-8529,855},e={0,-3818,-827},gn="Bishop Farthing",en="Glorin Steelbrow"}
t[271]={n="Vyrin's Revenge",l=20,m=15,x=800,t=3,v=267,r=4294967373,p={258},g={0,-5667,-4248},e={0,-5692,-4296},o={0,-5677,-3165,0,-5653,-3040},gn="Vyrin Swiftwind",en="Daryl the Youngling"}
t[272]={n="Trial of the Sea Lion",l=16,m=16,x=900,t=2,v=323,r=4294967304,c=1024,p={29},g={1,7874,-2224},e={1,8020,-2679},o={1,7854,-2212},gn="Tajarri",en="Dendrite Starblaze",f=132}
t[273]={n="Resupplying the Excavation",l=15,m=10,x=250,t=4,v=49,r=4294967373,p={302},g={0,-5359,-3021},e={0,-5763,-3433},o={0,-5764,-3434,0,-5757,-3406},gn="Jern Hornhelm",en="Huldar"}
t[274]={n="A Dark Threat Looms",l=18,m=16,x=350,t=2,v=311,r=4294967373,p={161},g={0,-2649,-2459},e={0,-4738,-3264},gn="Ashlan Stonesmirk",en="Chief Engineer Hinderweir VII"}
t[275]={n="Blisters on The Land",l=26,m=20,x=2700,t=1,v=1147,r=4294967373,p={277},g={0,-3261,-2721},e={0,-3261,-2721},o={0,-2952,-1284,0,-3060,-2069,0,-3199,-1517},gn="Rethiel the Greenwarden"}
t[276]={n="Tramping Paws",l=21,m=20,x=1300,t=3,v=394,r=4294967373,p={463},g={0,-3261,-2721},e={0,-3261,-2721},o={0,-4146,-2930,0,-4050,-2970,0,-3898,-3044},gn="Rethiel the Greenwarden"}
t[277]={n="Fire Taboo",l=23,m=20,x=1900,t=1,v=898,r=4294967373,p={276},g={0,-3261,-2721},e={0,-3261,-2721},o={0,-2958,-1970,0,-2963,-1696,0,-2913,-1841},gn="Rethiel the Greenwarden"}
t[278]={n="A Dark Threat Looms",l=18,m=16,x=1400,t=3,v=206,r=4294967373,p={274},g={0,-4738,-3264},e={0,-4738,-3264},o={0,-4882,-3900,0,-4970,-4027,0,-4967,-3918},gn="Chief Engineer Hinderweir VII"}
t[279]={n="Claws from the Deep",l=22,m=20,x=1800,t=3,v=351,r=4294967373,g={0,-3762,-734},e={0,-3762,-734},o={0,-3277,-919,0,-3261,-1137,0,-3272,-1000},gn="Karl Boran"}
t[280]={n="A Dark Threat Looms",l=18,m=16,x=700,t=1,v=2000,r=4294967373,p={278},g={0,-4738,-3264},e={0,-4751,-3389},gn="Chief Engineer Hinderweir VII",en="Explosive Charge"}
t[281]={n="Reclaiming Goods",l=25,m=20,x=500,t=1,v=825,r=4294967373,p={279},g={0,-3762,-734},e={0,-3288,-949},gn="Karl Boran",en="Damaged Crate"}
t[282]={n="Senir's Observations",l=5,m=1,x=350,t=1,v=2663,r=4294967373,p={218},ex={287},g={0,-6363,567},e={0,-6236,153},gn="Grelin Whitebeard",en="Mountaineer Thalos"}
t[283]={n="A Dark Threat Looms",l=20,m=16,x=2000,t=1,v=2667,r=4294967373,p={280},g={0,-4751,-3389},e={0,-4738,-3264},gn="Explosive Charge",en="Chief Engineer Hinderweir VII"}
t[284]={n="The Search Continues",l=25,m=20,x=500,t=1,v=1849,r=4294967373,p={281},g={0,-3288,-949},e={0,-3201,-952},gn="Damaged Crate",en="Sealed Barrel"}
t[285]={n="Search More Hovels",l=25,m=20,x=1000,t=1,v=3049,r=4294967373,p={284},g={0,-3201,-952},e={0,-3107,-966},gn="Sealed Barrel",en="Half-buried Barrel"}
t[286]={n="Return the Statuette",l=25,m=20,x=1500,t=1,v=2217,r=4294967373,p={285},g={0,-3107,-966},e={0,-3762,-734},gn="Half-buried Barrel",en="Karl Boran"}
t[287]={n="Frostmane Hold",l=9,m=7,x=600,t=3,v=113,r=4294967373,g={0,-5644,-499},e={0,-5644,-499},o={0,-5562,657,0,-5564,546,0,-5562,760},gn="Senir Whitebeard"}
t[288]={n="The Third Fleet",l=27,m=22,x=200,t=4,v=118,r=4294967373,g={0,-3792,-841},e={0,-3792,-841},o={1,-4083,-2402},gn="First Mate Fitzsimmons"}
t[289]={n="The Cursed Crew",l=29,m=22,x=1800,t=4,v=275,r=4294967373,p={288},g={0,-3792,-841},e={0,-3792,-841},o={0,-2809,-998,0,-2963,-972,0,-2979,-948},gn="First Mate Fitzsimmons"}
t[290]={n="Lifting the Curse",l=30,m=22,x=1200,t=2,v=556,r=4294967373,p={289},g={0,-3792,-841},e={0,-2811,-984},o={0,-2799,-1028},gn="First Mate Fitzsimmons",en="Intrepid's Locked Strongbox"}
t[291]={n="The Reports",l=10,m=1,x=400,t=2,v=218,r=4294967373,pg={287,98323},g={0,-5644,-499},e={0,-4873,-1026},gn="Senir Whitebeard",en="Senator Barin Redstone"}
t[292]={n="The Eye of Paleth",l=30,m=22,x=1200,t=1,v=1125,r=4294967373,p={290},g={0,-2811,-984},e={0,-3818,-827},gn="Intrepid's Locked Strongbox",en="Glorin Steelbrow"}
t[293]={n="Cleansing the Eye",l=30,m=22,x=2500,t=3,v=327,r=4294967373,p={292},g={0,-3818,-827},e={0,-8523,849},gn="Glorin Steelbrow",en="Archbishop Benedictus"}
t[294]={n="Ormer's Revenge",l=24,m=22,x=2000,t=2,v=694,r=4294967373,g={0,-3551,-1968},e={0,-3551,-1968},o={0,-3554,-1374,0,-3396,-1619,0,-3668,-1350},gn="Ormer Ironbraid"}
t[295]={n="Ormer's Revenge",l=27,m=22,x=2200,t=1,v=830,r=4294967373,p={294},g={0,-3551,-1968},e={0,-3551,-1968},o={0,-3529,-1849,0,-3502,-1745,0,-3422,-1758},gn="Ormer Ironbraid"}
t[296]={n="Ormer's Revenge",l=29,m=22,x=3000,t=1,v=1066,r=4294967373,p={295},g={0,-3551,-1968},e={0,-3551,-1968},o={0,-3567,-1765},gn="Ormer Ironbraid"}
t[297]={n="Gathering Idols",l=18,m=13,x=1400,t=2,v=511,r=4294967373,p={436},g={0,-5714,-3784},e={0,-5714,-3784},o={0,-5697,-3926,0,-5603,-3894,0,-5701,-3990},gn="Magmar Fellhew"}
t[298]={n="Excavation Progress Report",l=15,m=10,x=250,t=2,v=306,r=4294967373,g={0,-5695,-3812},e={0,-5359,-3021},gn="Prospector Ironband",en="Jern Hornhelm"}
t[299]={n="Uncovering the Past",l=27,m=22,x=2300,t=2,v=599,r=4294967373,g={0,-3592,-1994},e={0,-3592,-1994},o={0,-3421,-1834,0,-3524,-1759,0,-3529,-1849},gn="Prospector Whelgar"}
t[301]={n="Report to Ironforge",l=15,m=10,x=550,t=2,v=229,r=4294967373,p={298},g={0,-5359,-3021},e={0,-4631,-1304},gn="Jern Hornhelm",en="Prospector Stormpike"}
t[302]={n="Powder to Ironband",l=15,m=10,x=250,t=4,v=138,r=4294967373,p={301},g={0,-4631,-1304},e={0,-5359,-3021},gn="Prospector Stormpike",en="Jern Hornhelm"}
t[303]={n="The Dark Iron War",l=30,m=22,x=2500,t=4,v=193,r=4294967373,g={0,-2650,-2443},e={0,-2650,-2443},o={0,-2598,-2351,0,-2852,-2932,0,-2935,-2966},gn="Motley Garmason",f=2}
t[304]={n="A Grim Task",l=34,m=26,x=3400,t=2,v=864,r=4294967373,g={0,-2651,-2449},e={0,-2651,-2449},o={0,-2931,-2974},gn="Longbraid the Grim"}
t[305]={n="In Search of The Excavation Team",l=24,m=21,x=950,t=2,v=542,r=4294967373,p={98461},g={0,-3586,-865},e={0,-3591,-1999},gn="Tarrel Rockweaver",en="Merrin Rockweaver"}
t[306]={n="In Search of The Excavation Team",l=24,m=21,x=500,t=4,v=236,r=4294967373,p={305},g={0,-3591,-1999},e={0,-3586,-865},gn="Merrin Rockweaver",en="Tarrel Rockweaver"}
t[307]={n="Filthy Paws",l=15,m=9,x=1400,t=1,v=561,r=4294967373,g={0,-4826,-2677},e={0,-4826,-2677},o={0,-4958,-2967,0,-4885,-2975,0,-4967,-3007},gn="Mountaineer Stormpike"}
t[309]={n="Protecting the Shipment",l=15,m=10,x=1100,t=1,v=611,r=4294967373,p={454},g={0,-5765,-3434},e={0,-5695,-3812},o={0,-5698,-3789},gn="Miran",en="Prospector Ironband"}
t[310]={n="Bitter Rivals",l=6,m=2,x=150,t=2,v=231,r=4294967373,g={0,-5372,315},e={0,-5607,-548},gn="Marleth Barleybrew",en="Unguarded Thunder Ale Barrel"}
t[311]={n="Return to Marleth",l=7,m=2,x=650,t=1,v=366,r=4294967373,p={310},g={0,-5607,-548},e={0,-5372,315},gn="Unguarded Thunder Ale Barrel",en="Marleth Barleybrew"}
t[312]={n="Tundra MacGrann's Stolen Stash",l=12,m=7,x=900,t=2,v=318,r=4294967373,g={0,-5573,99},e={0,-5573,99},o={0,-5648,-95},gn="Tundra MacGrann"}
t[313]={n="The Grizzled Den",l=7,m=4,x=650,t=2,v=195,r=4294967373,g={0,-5473,-642},e={0,-5473,-642},o={0,-5477,-293,0,-5447,-171,0,-5583,-282},gn="Pilot Stonegear"}
t[314]={n="Protecting the Herd",l=12,m=6,x=900,t=2,v=347,r=4294967373,g={0,-5514,-1305},e={0,-5514,-1305},o={0,-5389,-1282},gn="Rudra Amberstill"}
t[315]={n="The Perfect Stout",l=9,m=5,x=800,t=1,v=320,r=4294967373,g={0,-5378,315},e={0,-5378,315},o={0,-5337,-226,0,-5020,-266,0,-5062,-288},gn="Rejold Barleybrew"}
t[317]={n="Stocking Jetsteam",l=6,m=2,x=700,t=3,v=96,r=4294967373,g={0,-5467,-632},e={0,-5467,-632},o={0,-5103,-2935,0,-5592,-3663,0,-5553,-3766},gn="Pilot Bellowfiz"}
t[318]={n="Evershine",l=7,m=2,x=150,t=2,v=277,r=4294967373,p={317},g={0,-5467,-632},e={0,-5378,315},gn="Pilot Bellowfiz",en="Rejold Barleybrew"}
t[319]={n="A Favor for Evershine",l=8,m=2,x=550,t=2,v=157,r=4294967373,p={318},g={0,-5378,315},e={0,-5378,315},o={0,-5231,402,0,-5468,205,0,-5215,314},gn="Rejold Barleybrew"}
t[320]={n="Return to Bellowfiz",l=8,m=2,x=900,t=1,v=484,r=4294967373,p={319},g={0,-5378,315},e={0,-5467,-632},gn="Rejold Barleybrew",en="Pilot Bellowfiz"}
t[321]={n="Lightforge Iron",l=29,m=20,x=600,t=1,v=3601,r=4294967373,p={270},g={0,-3818,-827},e={0,-3917,-890},gn="Glorin Steelbrow",en="Waterlogged Chest"}
t[322]={n="Blessed Arm",l=29,m=20,x=1200,t=4,v=280,r=4294967373,p={324},g={0,-3818,-827},e={0,-8387,685},gn="Glorin Steelbrow",en="Grimand Elmore"}
t[323]={n="Proving Your Worth",l=28,m=20,x=2300,t=2,v=476,r=4294967373,p={268},g={0,-10330,623},e={0,-10330,623},o={0,-10375,402,0,-10285,398,0,-10366,347},gn="Sven Yorgen"}
t[324]={n="The Lost Ingots",l=29,m=20,x=1800,t=1,v=1381,r=4294967373,p={321},ex={526},g={0,-3917,-890},e={0,-3818,-827},o={0,-3928,-900,0,-4107,-781,0,-4018,-778},gn="Waterlogged Chest",en="Glorin Steelbrow"}
t[325]={n="Armed and Ready",l=29,m=20,x=600,t=2,v=659,r=4294967373,p={322},g={0,-8387,685},e={0,-10330,623},gn="Grimand Elmore",en="Sven Yorgen"}
t[328]={n="The Hidden Key",l=37,m=30,x=1400,t=1,v=2084,r=4294967373,p={200},g={0,-11568,-566},e={0,-11490,-945},gn="Bookie Herod's Records",en="Bookie Herod's Strongbox"}
t[329]={n="The Spy Revealed!",l=37,m=30,x=1400,t=2,v=1248,r=4294967373,p={328},g={0,-11490,-945},e={0,-11297,-207},gn="Bookie Herod's Strongbox",en="Lieutenant Doren"}
t[330]={n="Patrol Schedules",l=37,m=30,x=300,t=4,v=225,r=4294967373,p={329},g={0,-11297,-207},e={0,-11313,-183},gn="Lieutenant Doren",en="Corporal Sethman",f=32}
t[331]={n="Report to Doren",l=37,m=30,x=2900,t=3,v=446,r=4294967373,p={330},g={0,-11313,-183},e={0,-11297,-207},gn="Corporal Sethman",en="Lieutenant Doren",f=32}
t[332]={n="Wine Shop Advert",l=2,m=1,x=150,t=2,v=200,r=4294967373,g={0,-8848,615},e={0,-8885,676},gn="Renato Gallina",en="Suzetta Gallina"}
t[333]={n="Harlan Needs a Resupply",l=2,m=1,x=100,t=2,v=133,r=4294967373,g={0,-8783,640},e={0,-8778,713},gn="Harlan Bagley",en="Rema Schneider"}
t[334]={n="Package for Thurman",l=2,m=1,x=150,t=2,v=188,r=4294967373,g={0,-8778,713},e={0,-8962,809},gn="Rema Schneider",en="Thurman Schneider"}
t[335]={n="A Noble Brew",l=30,m=25,x=2500,t=3,v=304,r=4294967373,g={0,-8984,1025},e={0,-8984,1025},o={0,-10364,-1282,0,-4224,-3069},gn="Zardeth of the Black Claw"}
t[336]={n="A Noble Brew",l=30,m=25,x=2500,t=1,v=1613,r=4294967373,p={335},g={0,-8984,1025},e={0,-8563,370},gn="Zardeth of the Black Claw",en="Lord Baurles K. Wishock"}
t[337]={n="An Old History Book",l=25,m=20,x=1500,t=3,v=398,r=4294967373,e={0,-8346,384},en="Milton Sheaf",si="An Old History Book",f=32}
t[338]={n="The Green Hills of Stranglethorn",l=40,m=30,x=4700,t=3,v=723,p={583},g={0,-11617,-55},e={0,-11617,-55},gn="Barnil Stonepot"}
t[339]={n="Chapter I",l=40,m=30,x=800,t=4,v=19,g={0,-11617,-55},e={0,-11617,-55},o={0,-13529,-72,0,-11586,-682,0,-12194,647},gn="Barnil Stonepot"}
t[340]={n="Chapter II",l=40,m=30,x=800,t=4,v=22,g={0,-11617,-55},e={0,-11617,-55},o={0,-13529,-72,0,-11582,-640,0,-12207,628},gn="Barnil Stonepot"}
t[341]={n="Chapter III",l=40,m=30,x=800,t=4,v=18,g={0,-11617,-55},e={0,-11617,-55},o={0,-13529,-72,0,-11582,-640,0,-12162,-36},gn="Barnil Stonepot"}
t[342]={n="Chapter IV",l=40,m=30,x=800,t=4,v=26,g={0,-11617,-55},e={0,-11617,-55},o={0,-12160,-32,0,-12194,647,0,-13529,-72},gn="Barnil Stonepot"}
t[343]={n="Speaking of Fortitude",l=24,m=20,x=200,t=2,v=504,r=4294967373,g={0,-8623,767},e={0,-8346,384},gn="Brother Kristoff",en="Milton Sheaf"}
t[344]={n="Brother Paxton",l=24,m=20,x=500,t=2,v=608,r=4294967373,p={343},g={0,-8346,384},e={0,-8875,-186},gn="Milton Sheaf",en="Brother Paxton"}
t[345]={n="Ink Supplies",l=24,m=20,x=500,t=3,v=340,r=4294967373,p={344},g={0,-8875,-186},e={0,-9279,-2269},gn="Brother Paxton",en="Foreman Oslow"}
t[346]={n="Return to Kristoff",l=24,m=20,x=2000,t=1,v=1048,r=4294967373,p={347},g={0,-8875,-186},e={0,-8623,767},gn="Brother Paxton",en="Brother Kristoff"}
t[347]={n="Rethban Ore",l=24,m=20,x=950,t=3,v=309,r=4294967373,p={345},g={0,-9279,-2269},e={0,-8875,-186},o={0,-8820,-1974,0,-8928,-1990,0,-8831,-2053},gn="Foreman Oslow",en="Brother Paxton"}
t[348]={n="Stranglethorn Fever",l=45,m=40,x=5750,t=2,v=1255,g={0,-14433,459},e={0,-14433,459},o={0,-13760,-13},gn="Fin Fizracket"}
t[350]={n="Look to an Old Friend",l=31,m=16,x=250,t=2,v=718,r=4294967373,p={393},g={0,-8815,362},e={0,-8854,576},gn="Master Mathias Shaw",en="Elling Trias"}
t[351]={n="Find OOX-17/TN!",l=48,m=43,x=4400,t=2,v=1188,e={1,-8852,-4375},en="Homing Robot OOX-17/TN",si="OOX-17/TN Distress Beacon",f=32}
t[353]={n="Stormpike's Delivery",l=15,m=9,x=1100,t=3,v=147,r=4294967373,p={1097},g={0,-8387,685},e={0,-4826,-2677},gn="Grimand Elmore",en="Mountaineer Stormpike"}
t[354]={n="Deaths in the Family",l=11,m=7,x=875,t=4,v=134,r=8589934770,g={0,2262,244},e={0,2262,244},o={0,2870,1018,0,2937,919,0,2765,815},gn="Coleman Farthing"}
t[355]={n="Speak with Sevren",l=10,m=7,x=85,t=1,v=593,r=8589934770,pg={354,362},g={0,2262,244},e={0,2306,265},gn="Coleman Farthing",en="Magistrate Sevren"}
t[356]={n="Rear Guard Patrol",l=11,m=6,x=650,t=3,v=217,r=8589934770,g={0,2022,74},e={0,2022,74},o={0,1988,-422,0,2062,-408,0,1980,-337},gn="Deathguard Linnea"}
t[357]={n="The Lich's Identity",l=8,m=5,x=550,t=2,v=189,r=8589934770,p={405},g={0,1766,67},e={0,1766,67},o={0,2569,-38},gn="Bethor Iceshard"}
t[358]={n="Graverobbers",l=8,m=4,x=700,t=3,v=131,r=8589934770,g={0,2306,265},e={0,2306,265},o={0,2485,453,0,2578,516,0,2666,512},gn="Magistrate Sevren"}
t[359]={n="Forsaken Duties",l=9,m=6,x=200,t=1,v=360,r=8589934770,p={358},g={0,2306,265},e={0,2022,74},gn="Magistrate Sevren",en="Deathguard Linnea"}
t[360]={n="Return to the Magistrate",l=9,m=6,x=390,t=1,v=394,r=8589934770,p={359},g={0,2022,74},e={0,2306,265},gn="Deathguard Linnea",en="Magistrate Sevren"}
t[361]={n="A Letter Undelivered",l=7,m=4,x=450,t=4,v=69,r=8589934770,e={0,2253,251},en="Yvette Farthing",si="A Letter to Yvette",f=32}
t[362]={n="The Haunted Mills",l=10,m=7,x=420,t=2,v=138,r=8589934770,g={0,2262,244},e={0,2262,244},o={0,2602,891},gn="Coleman Farthing"}
t[363]={n="Rude Awakening",l=1,m=1,x=40,t=1,v=291,r=16,g={0,1679,1668},e={0,1843,1640},gn="Undertaker Mordo",en="Shadow Priest Sarvis",f=128}
t[364]={n="The Mindless Ones",l=2,m=1,x=170,t=2,v=101,r=8589934770,p={363},g={0,1843,1640},e={0,1843,1640},o={0,1910,1601,0,1916,1529},gn="Shadow Priest Sarvis",f=16}
t[365]={n="Fields of Grief",l=7,m=4,x=625,t=2,v=172,r=8589934770,g={0,2206,1185},e={0,2259,347},o={0,2322,1370,0,2265,1474},gn="Deathguard Simmer",en="Apothecary Johaan"}
t[366]={n="Return the Book",l=8,m=5,x=350,t=1,v=464,r=8589934770,p={357},g={0,1766,67},e={0,2575,-48},gn="Bethor Iceshard",en="Gunther Arcanus"}
t[367]={n="A New Plague",l=6,m=6,x=550,t=1,v=332,r=8589934770,g={0,2259,347},e={0,2259,347},o={0,2340,891,0,2265,566,0,2367,778},gn="Apothecary Johaan"}
t[368]={n="A New Plague",l=9,m=6,x=775,t=2,v=180,r=8589934770,p={367},g={0,2259,347},e={0,2259,347},o={0,2114,2322,0,2476,1700,0,2286,2333},gn="Apothecary Johaan"}
t[369]={n="A New Plague",l=11,m=6,x=200,t=4,v=89,r=8589934770,p={368},g={0,2259,347},e={0,2259,347},o={0,2221,-897,0,2212,-782,0,2336,-899},gn="Apothecary Johaan"}
t[370]={n="At War With The Scarlet Crusade",l=9,m=5,x=775,t=2,v=179,r=8589934770,p={427},g={0,2278,296},e={0,2278,296},o={0,1823,661,0,1840,769,0,2554,-899},gn="Executor Zygand"}
t[371]={n="At War With The Scarlet Crusade",l=10,m=5,x=850,t=2,v=197,r=8589934770,p={370},g={0,2278,296},e={0,2278,296},o={0,2546,-898,0,2144,-530,0,2501,-889},gn="Executor Zygand"}
t[372]={n="At War With The Scarlet Crusade",l=12,m=5,x=900,t=4,v=102,r=8589934770,p={371},g={0,2278,296},e={0,2278,296},o={0,3080,-558},gn="Executor Zygand"}
t[373]={n="The Unsent Letter",l=22,m=16,x=850,t=4,v=226,r=4294967373,e={0,-8550,720},en="Baros Alexston",si="An Unsent Letter",f=32}
t[374]={n="Proof of Demise",l=7,m=5,x=625,t=3,v=117,r=8589934770,p={427},g={0,2271,280},e={0,2271,280},o={0,2333,1578,0,2419,1578},gn="Deathguard Burgess"}
t[375]={n="The Chill of Death",l=8,m=7,x=700,t=2,v=181,r=8589934770,g={0,2249,237},e={0,2249,237},o={0,2461,894,0,2259,277,0,2346,914},gn="Gretchen Dedmar"}
t[376]={n="The Damned",l=2,m=2,x=170,t=1,v=234,r=8589934770,g={0,1848,1639},e={0,1848,1639},o={0,1843,1515,0,1952,1479,0,1897,1664},gn="Novice Elreth",f=16}
t[377]={n="Crime and Punishment",l=26,m=22,x=2100,t=5,v=940,r=4294967373,g={0,-10577,-1108},e={0,-10577,-1108},gn="Councilman Millstipe",f=1}
t[378]={n="The Fury Runs Deep",l=27,m=22,x=2800,t=5,v=1254,r=4294967373,p={303},g={0,-2650,-2443},e={0,-2650,-2443},gn="Motley Garmason",f=1}
t[379]={n="Slake That Thirst",l=46,m=38,x=3100,t=2,v=1264,r=8589934770,p={243},g={1,-7187,-3839},e={1,-7187,-3839},o={1,-7263,-4620,1,-7388,-4601,1,-6935,-4384},gn="Chief Engineer Bilgewhizzle"}
t[380]={n="Night Web's Hollow",l=4,m=2,x=360,t=2,v=165,r=8589934770,p={376},g={0,1849,1580},e={0,1849,1580},o={0,2027,1705,0,2054,1777,0,2042,1858},gn="Executor Arren",f=16}
t[381]={n="The Scarlet Crusade",l=4,m=2,x=360,t=1,v=715,r=8589934770,p={380},g={0,1849,1580},e={0,1849,1580},o={0,1759,1362,0,1836,1355,0,1764,1296},gn="Executor Arren"}
t[382]={n="The Red Messenger",l=5,m=2,x=650,t=1,v=1466,r=8589934770,p={381},g={0,1849,1580},e={0,1849,1580},o={0,1768,1382},gn="Executor Arren"}
t[383]={n="Vital Intelligence",l=5,m=2,x=350,t=2,v=144,r=8589934770,p={382},g={0,1849,1580},e={0,2278,296},gn="Executor Arren",en="Executor Zygand"}
t[384]={n="Beer Basted Boar Ribs",l=7,m=5,x=650,t=3,v=106,r=4294967373,g={0,-5596,-504},e={0,-5596,-504},o={0,-5945,-431,0,-5256,-426,0,-5696,69},gn="Ragnar Thunderbrew",sk={185,1},f=64}
t[385]={n="Crocolisk Hunting",l=15,m=10,x=1100,t=5,v=209,r=4294967373,g={0,-5622,-4249},e={0,-5622,-4249},o={0,-2928,-1859,1,-63,-3781,0,-5472,-3518},gn="Marek Ironheart",f=1}
t[386]={n="What Comes Around...",l=25,m=22,x=2000,t=5,v=896,r=4294967373,g={0,-9249,-2141},e={0,-9249,-2141},gn="Guard Berton",f=1}
t[387]={n="Quell The Uprising",l=26,m=22,x=2700,t=5,v=291,r=4294967373,g={0,-8800,828},e={0,-8800,828},gn="Warden Thelwater",f=3}
t[388]={n="The Color of Blood",l=26,m=22,x=2700,t=5,v=1596,r=4294967373,g={0,-8733,394},e={0,-8733,394},gn="Nikova Raskol",f=1}
t[389]={n="Bazil Thredd",l=22,m=16,x=450,t=1,v=1744,r=4294967373,p={373},g={0,-8550,720},e={0,-8800,828},gn="Baros Alexston",en="Warden Thelwater"}
t[391]={n="The Stockade Riots",l=29,m=16,x=2400,t=5,v=1696,r=4294967373,p={389},g={0,-8800,828},e={0,-8800,828},gn="Warden Thelwater",f=1}
t[392]={n="The Curious Visitor",l=29,m=16,x=600,t=1,v=1027,r=4294967373,p={391},g={0,-8800,828},e={0,-8550,720},gn="Warden Thelwater",en="Baros Alexston"}
t[393]={n="Shadow of the Past",l=29,m=16,x=600,t=2,v=731,r=4294967373,p={392},g={0,-8550,720},e={0,-8815,362},gn="Baros Alexston",en="Master Mathias Shaw"}
t[394]={n="The Head of the Beast",l=31,m=16,x=250,t=1,v=1379,r=4294967373,p={434},g={0,-8854,576},e={0,-8815,362},gn="Elling Trias",en="Master Mathias Shaw"}
t[395]={n="Brotherhood's End",l=31,m=16,x=650,t=1,v=1910,r=4294967373,p={394},g={0,-8815,362},e={0,-8550,720},gn="Master Mathias Shaw",en="Baros Alexston"}
t[396]={n="An Audience with the King",l=31,m=16,x=3800,t=1,v=3524,r=4294967373,p={395},g={0,-8550,720},e={0,-8438,331},gn="Baros Alexston",en="Lady Katrana Prestor"}
t[397]={n="You Have Served Us Well",l=30,m=25,x=250,t=4,v=38,r=65,c=256,p={336},g={0,-8984,1025},e={0,-8984,1024},gn="Zardeth of the Black Claw",en="Zggi",f=164}
t[398]={n="WANTED: Maggot Eye",l=10,m=6,x=850,t=2,v=212,r=8589934770,g={0,2286,289},e={0,2278,296},o={0,2898,390},gn="Wanted!",en="Executor Zygand"}
t[399]={n="Humble Beginnings",l=15,m=10,x=1100,t=4,v=123,r=4294967373,g={0,-8550,720},e={0,-8550,720},o={0,-10672,1748},gn="Baros Alexston"}
t[400]={n="Tools for Steelgrill",l=5,m=2,x=100,t=2,v=120,r=4294967373,g={0,-5574,-464},e={0,-5489,-682},gn="Tharek Blackstone",en="Beldin Steelgrill"}
t[401]={n="Wait for Sirra to Finish",l=30,m=20,x=1900,t=3,v=399,r=4294967373,p={251},g={0,-10574,-1127},e={0,-10574,-1127},gn="Sirra Von'Indi",f=32}
t[404]={n="A Putrid Task",l=6,m=4,x=410,t=2,v=276,r=8589934770,g={0,2288,403},e={0,2288,403},o={0,2286,584,0,2328,670,0,2208,769},gn="Deathguard Dillinger"}
t[405]={n="The Prodigal Lich",l=8,m=5,x=180,t=1,v=396,r=8589934770,p={358},g={0,2306,265},e={0,1766,67},gn="Magistrate Sevren",en="Bethor Iceshard"}
t[407]={n="Fields of Grief",l=7,m=4,x=160,t=2,v=213,r=8589934770,p={365},g={0,2259,347},e={0,2292,233},gn="Apothecary Johaan",en="Captured Scarlet Zealot"}
t[408]={n="The Family Crypt",l=13,m=7,x=900,t=4,v=97,r=8589934770,p={355},g={0,2306,265},e={0,2306,265},o={0,3040,669,0,2939,666,0,2938,570},gn="Magistrate Sevren"}
t[409]={n="Proving Allegiance",l=12,m=5,x=700,t=2,v=318,r=8589934770,p={366},g={0,2575,-48},e={0,2575,-48},o={0,2482,19},gn="Gunther Arcanus"}
t[411]={n="The Prodigal Lich Returns",l=12,m=5,x=900,t=1,v=540,r=8589934770,p={409},g={0,2575,-48},e={0,1766,67},gn="Gunther Arcanus",en="Bethor Iceshard"}
t[412]={n="Operation Recombobulation",l=10,m=7,x=850,t=3,v=121,r=4294967373,g={0,-5498,-456},e={0,-5498,-456},o={0,-5315,545,0,-5078,449,0,-5080,502},gn="Razzle Sprysprocket"}
t[413]={n="Shimmer Stout",l=10,m=8,x=400,t=2,v=148,r=4294967373,p={315},g={0,-5378,315},e={0,-5480,-2447},gn="Rejold Barleybrew",en="Mountaineer Barleybrew"}
t[414]={n="Stout to Kadrell",l=10,m=8,x=650,t=1,v=565,r=4294967373,p={413},g={0,-5480,-2447},e={0,-5402,-2895},gn="Mountaineer Barleybrew",en="Mountaineer Kadrell"}
t[415]={n="Rejold's New Brew",l=10,m=8,x=100,t=2,v=196,r=4294967373,p={315},g={0,-5467,-632},e={0,-5378,315},ga={{0,-5467,-632,"Pilot Bellowfiz"},{0,-5574,-464,"Tharek Blackstone"}},gn="Pilot Bellowfiz",en="Rejold Barleybrew"}
t[416]={n="Rat Catching",l=11,m=10,x=900,t=2,v=249,r=4294967373,g={0,-5402,-2895},e={0,-5402,-2895},o={0,-4877,-2980,0,-4962,-2971,0,-4742,-3065},gn="Mountaineer Kadrell"}
t[417]={n="A Pilot's Revenge",l=11,m=8,x=650,t=2,v=236,r=4294967373,p={419},g={0,-5065,-2122},e={0,-5164,-2330},o={0,-5117,-2056},gn="A Dwarven Corpse",en="Pilot Hammerfoot"}
t[418]={n="Thelsamar Blood Sausages",l=11,m=7,x=900,t=5,v=57,r=4294967373,g={0,-5394,-2954},e={0,-5394,-2954},o={0,-9164,-2713,1,2831,-3087,1,2804,-2455},gn="Vidra Hearthstove",f=1}
t[419]={n="The Lost Pilot",l=10,m=8,x=400,t=1,v=796,r=4294967373,g={0,-5164,-2330},e={0,-5065,-2122},gn="Pilot Hammerfoot",en="A Dwarven Corpse"}
t[420]={n="Senir's Observations",l=5,m=1,x=350,t=2,v=199,r=4294967373,p={282},g={0,-6236,153},e={0,-5644,-499},gn="Mountaineer Thalos",en="Senir Whitebeard"}
t[421]={n="Prove Your Worth",l=10,m=9,x=850,t=1,v=335,r=8589934770,g={0,552,1594},e={0,552,1594},o={0,1105,1116,0,906,1253,0,1019,1159},gn="Dalar Dawnweaver"}
t[422]={n="Arugal's Folly",l=11,m=9,x=900,t=1,v=459,r=8589934770,p={421},g={0,552,1594},e={0,552,1594},o={0,866,1231},gn="Dalar Dawnweaver"}
t[423]={n="Arugal's Folly",l=14,m=9,x=1000,t=2,v=391,r=8589934770,p={422},g={0,552,1594},e={0,552,1594},o={0,780,1620,0,895,1743,0,401,1031},gn="Dalar Dawnweaver"}
t[424]={n="Arugal's Folly",l=15,m=9,x=1100,t=1,v=551,r=8589934770,p={423},g={0,552,1594},e={0,552,1594},o={0,411,990},gn="Dalar Dawnweaver"}
t[425]={n="Ivar the Foul",l=12,m=10,x=700,t=2,v=284,r=8589934770,p={91921},g={0,1291,1205},e={0,1291,1205},o={0,1277,1286},gn="Rane Yorick"}
t[426]={n="The Mills Overrun",l=8,m=6,x=875,t=3,v=125,r=8589934770,p={404},g={0,2288,403},e={0,2288,403},o={0,2693,898,0,2563,959,0,2789,1050},gn="Deathguard Dillinger"}
t[427]={n="At War With The Scarlet Crusade",l=8,m=5,x=700,t=2,v=245,r=8589934770,g={0,2278,296},e={0,2278,296},o={0,2306,1628},gn="Executor Zygand"}
t[428]={n="Lost Deathstalkers",l=12,m=10,x=200,t=2,v=321,r=8589934770,g={0,522,1626},e={0,1291,1205},gn="High Executor Hadrec",en="Rane Yorick"}
t[429]={n="Wild Hearts",l=11,m=10,x=450,t=3,v=184,r=8589934770,p={428},g={0,1291,1205},e={0,522,1652},o={0,1496,536,0,1398,891,0,1394,1024},gn="Rane Yorick",en="Apothecary Renferrel"}
t[430]={n="Return to Quinn",l=11,m=10,x=650,t=1,v=658,r=8589934770,p={429},g={0,522,1652},e={0,1314,1206},gn="Apothecary Renferrel",en="Quinn Yorick"}
t[432]={n="Those Blasted Troggs!",l=9,m=5,x=600,t=2,v=254,r=4294967373,g={0,-5727,-1600},e={0,-5727,-1600},o={0,-5578,-1744,0,-5804,-1626,0,-5836,-1523},gn="Foreman Stonebrow"}
t[433]={n="The Public Servant",l=11,m=6,x=650,t=2,v=258,r=4294967373,g={0,-5715,-1580},e={0,-5715,-1580},o={0,-5578,-1734,0,-5675,-1711,0,-5818,-2079},gn="Senator Mehr Stonehallow"}
t[434]={n="The Attack!",l=31,m=16,x=1900,t=3,v=339,r=4294967373,p={2746},g={0,-8408,451},e={0,-8854,576},o={0,-8406,464,0,-8333,395},gn="Tyrion",en="Elling Trias"}
t[435]={n="Escorting Erland",l=11,m=10,x=900,t=1,v=750,r=8589934770,g={0,1410,1090},e={0,1291,1205},o={0,1291,1165},gn="Deathstalker Erland",en="Rane Yorick"}
t[436]={n="Ironband's Excavation",l=18,m=13,x=350,t=2,v=535,r=4294967373,g={0,-5359,-3021},e={0,-5714,-3784},gn="Jern Hornhelm",en="Magmar Fellhew"}
t[437]={n="The Dead Fields",l=14,m=10,x=1000,t=2,v=345,r=8589934770,g={0,522,1626},e={0,522,1626},o={0,1035,1488,0,1079,1581,0,1107,1560},gn="High Executor Hadrec"}
t[438]={n="The Decrepit Ferry",l=16,m=10,x=900,t=1,v=999,r=8589934770,p={437},g={0,522,1626},e={0,690,996},gn="High Executor Hadrec",en="Corpse Laden Boat"}
t[439]={n="Rot Hide Clues",l=16,m=10,x=300,t=1,v=937,r=8589934770,p={438},g={0,690,996},e={0,522,1626},gn="Corpse Laden Boat",en="High Executor Hadrec"}
t[440]={n="The Engraved Ring",l=16,m=10,x=600,t=3,v=296,r=8589934770,p={439},g={0,522,1626},e={0,2306,265},gn="High Executor Hadrec",en="Magistrate Sevren"}
t[441]={n="Raleigh and the Undercity",l=16,m=10,x=600,t=1,v=825,r=8589934770,p={440},g={0,2306,265},e={0,1604,278},gn="Magistrate Sevren",en="Raleigh Andrean"}
t[442]={n="Assault on Fenris Isle",l=24,m=10,x=2000,t=3,v=382,r=8589934770,p={448},g={0,522,1626},e={0,522,1626},o={0,1004,690},gn="High Executor Hadrec"}
t[443]={n="Rot Hide Ichor",l=17,m=10,x=1300,t=3,v=216,r=8589934770,p={439},g={0,522,1626},e={0,522,1652},o={0,991,681,0,924,680,0,1015,737},gn="High Executor Hadrec",en="Apothecary Renferrel"}
t[444]={n="Rot Hide Origins",l=17,m=10,x=300,t=3,v=191,r=8589934770,p={443},g={0,522,1652},e={0,1766,67},gn="Apothecary Renferrel",en="Bethor Iceshard"}
t[445]={n="Delivery to Silverpine Forest",l=10,m=9,x=650,t=2,v=180,r=8589934770,g={0,2259,347},e={0,522,1652},gn="Apothecary Johaan",en="Apothecary Renferrel"}
t[446]={n="Thule Ravenclaw",l=16,m=10,x=300,t=3,v=255,r=8589934770,p={444},g={0,1766,67},e={0,522,1652},gn="Bethor Iceshard",en="Apothecary Renferrel"}
t[447]={n="A Recipe For Death",l=12,m=9,x=900,t=2,v=265,r=8589934770,g={0,522,1652},e={0,1434,405},o={0,1398,1973,0,1265,1968,0,1234,1859},gn="Apothecary Renferrel",en="Master Apothecary Faranell"}
t[448]={n="Report to Hadrec",l=16,m=10,x=600,t=3,v=215,r=8589934770,p={446},g={0,522,1652},e={0,522,1626},gn="Apothecary Renferrel",en="High Executor Hadrec",f=32}
t[449]={n="The Deathstalkers' Report",l=11,m=10,x=450,t=2,v=329,r=8589934770,p={435},g={0,1291,1205},e={0,522,1626},gn="Rane Yorick",en="High Executor Hadrec"}
t[450]={n="A Recipe For Death",l=15,m=9,x=1400,t=2,v=391,r=8589934770,p={447},g={0,1434,405},e={0,522,1652},o={0,-382,1645},gn="Master Apothecary Faranell",en="Apothecary Renferrel"}
t[451]={n="A Recipe For Death",l=18,m=9,x=2100,t=4,v=120,r=8589934770,p={450},g={0,522,1652},e={0,1434,405},o={0,782,182,0,416,662,0,890,193},gn="Apothecary Renferrel",en="Master Apothecary Faranell"}
t[452]={n="Pyrewood Ambush",l=15,m=12,x=1400,t=4,v=34,r=8589934770,g={0,-416,1497},e={0,-416,1497},o={0,-406,1497},gn="Deathstalker Faerleia",f=2}
t[453]={n="Finding the Shadowy Figure",l=25,m=20,x=1000,t=2,v=616,r=4294967373,p={266},g={0,-10517,-1159},e={0,-10732,337},gn="Tavernkeep Smitts",en="Jitters"}
t[454]={n="After the Ambush",l=15,m=10,x=100,t=4,v=83,r=4294967373,p={273},g={0,-5763,-3433},e={0,-5765,-3434},gn="Huldar",en="Miran",f=32}
t[455]={n="The Algaz Gauntlet",l=21,m=19,x=1300,t=4,v=209,r=4294967373,p={468},g={0,-4678,-2695},e={0,-3716,-807},o={0,-4246,-2364,0,-4351,-2443,0,-4274,-2458},gn="Mountaineer Rockgar",en="Valstag Ironjaw"}
t[456]={n="The Balance of Nature",l=2,m=1,x=170,t=2,v=69,r=4294967373,g={1,10329,826},e={1,10329,826},o={1,10375,775},gn="Conservator Ilthalaine"}
t[457]={n="The Balance of Nature",l=3,m=1,x=250,t=3,v=40,r=4294967373,p={456},g={1,10329,826},e={1,10329,826},o={1,10634,762,1,10618,659,1,10522,650},gn="Conservator Ilthalaine"}
t[458]={n="The Woodland Protector",l=1,m=1,x=40,t=1,v=285,r=4294967373,g={1,10390,763},e={1,10297,870},gn="Melithar Staghelm",en="Tarindrella"}
t[459]={n="The Woodland Protector",l=3,m=1,x=250,t=2,v=124,r=4294967373,p={458},g={1,10297,870},e={1,10297,870},o={1,10507,1046,1,10353,1027,1,10282,985},gn="Tarindrella"}
t[460]={n="Resting in Pieces",l=17,m=12,x=650,t=3,v=185,r=8589934770,g={0,971,599},e={0,971,599},gn="Shallow Grave",f=32}
t[461]={n="The Hidden Niche",l=18,m=12,x=700,t=1,v=1840,r=8589934770,p={460},g={0,971,599},e={0,972,705},gn="Shallow Grave",en="Dusty Shelf"}
t[463]={n="The Greenwarden",l=21,m=20,x=850,t=2,v=619,r=4294967373,g={0,-3792,-841},e={0,-3261,-2721},gn="First Mate Fitzsimmons",en="Rethiel the Greenwarden"}
t[464]={n="War Banners",l=28,m=23,x=2300,t=2,v=604,r=4294967373,p={473},g={0,-3732,-797},e={0,-3732,-797},o={0,-3431,-2431,0,-3645,-2590,0,-3433,-2320},gn="Captain Stoutfist"}
t[465]={n="Nek'rosh's Gambit",l=31,m=23,x=1900,t=2,v=1265,r=4294967373,pg={464,98221},g={0,-3732,-797},e={0,-3444,-2352},gn="Captain Stoutfist",en="Dragonmaw Catapult"}
t[466]={n="Search for Incendicite",l=22,m=20,x=1800,t=4,v=203,r=4294967373,p={467},g={0,-5473,-642},e={0,-5473,-642},o={0,-3884,-2334,0,-3798,-2453,0,-3806,-2355},gn="Pilot Stonegear"}
t[467]={n="Stonegear's Search",l=23,m=20,x=450,t=3,v=315,r=4294967373,g={0,-5402,-2895},e={0,-5473,-642},ga={{0,-5402,-2895,"Mountaineer Kadrell"},{0,-5065,-1289,"Pilot Longbeard"}},gn="Mountaineer Kadrell",en="Pilot Stonegear"}
t[468]={n="Report to Mountaineer Rockgar",l=21,m=19,x=150,t=2,v=576,r=4294967373,g={0,-5402,-2895},e={0,-4678,-2695},gn="Mountaineer Kadrell",en="Mountaineer Rockgar"}
t[469]={n="Daily Delivery",l=21,m=18,x=850,t=3,v=281,r=4294967373,g={0,-3233,-2454},e={0,-3684,-743},gn="Einar Stonegrip",en="James Halloran"}
t[470]={n="Digging Through the Ooze",l=24,m=19,x=2400,t=4,v=158,r=4294967373,g={0,-3746,-877},e={0,-3746,-877},o={0,-2832,-2221,0,-3429,-3172,0,-3578,-3267},gn="Sida"}
t[471]={n="Apprentice's Duties",l=26,m=18,x=2100,t=1,v=876,r=4294967373,p={484},g={0,-3684,-743},e={0,-3684,-743},o={0,-2803,-1158,0,-2910,-1120,0,-2712,-1302},gn="James Halloran"}
t[472]={n="Fall of Dun Modr",l=30,m=25,x=1000,t=3,v=309,r=4294967373,g={0,-3689,-838},e={0,-2651,-2449},gn="Harlo Barnaby",en="Longbraid the Grim"}
t[473]={n="Report to Captain Stoutfist",l=28,m=23,x=250,t=4,v=266,r=4294967373,p={455},g={0,-3716,-807},e={0,-3732,-797},gn="Valstag Ironjaw",en="Captain Stoutfist",f=32}
t[474]={n="Defeat Nek'rosh",l=32,m=23,x=2600,t=2,v=852,r=4294967373,p={465},g={0,-3444,-2352},e={0,-3732,-797},o={0,-3654,-2601},gn="Dragonmaw Catapult",en="Captain Stoutfist"}
t[475]={n="A Troubling Breeze",l=6,m=4,x=250,t=1,v=539,r=4294967373,g={1,9888,966},e={1,9845,441},gn="Athridas Bearmantle",en="Gaerolas Talvethren"}
t[476]={n="Gnarlpine Corruption",l=6,m=4,x=550,t=1,v=848,r=4294967373,p={475},g={1,9845,441},e={1,9888,966},gn="Gaerolas Talvethren",en="Athridas Bearmantle"}
t[477]={n="Border Crossings",l=14,m=10,x=1000,t=1,v=1037,r=8589934770,g={0,521,1603},e={0,-22,1354},ga={{0,521,1603,"Shadow Priest Allister"},{0,-22,1354,"Dalaran Crate"}},gn="Shadow Priest Allister",en="Dalaran Crate"}
t[478]={n="Maps and Runes",l=14,m=10,x=750,t=1,v=814,r=8589934770,p={477},g={0,-22,1354},e={0,521,1603},gn="Dalaran Crate",en="Shadow Priest Allister"}
t[479]={n="Ambermill Investigations",l=16,m=10,x=1200,t=2,v=444,r=8589934770,p={482},g={0,521,1603},e={0,521,1603},o={0,-83,902,0,-177,1000,0,-181,914},gn="Shadow Priest Allister"}
t[480]={n="The Weaver",l=22,m=10,x=1800,t=3,v=345,r=8589934770,pg={479,95981},g={0,521,1603},e={0,521,1603},o={0,-133,787},gn="Shadow Priest Allister"}
t[481]={n="Dalar's Analysis",l=14,m=10,x=100,t=4,v=135,r=8589934770,p={478},g={0,521,1603},e={0,552,1594},gn="Shadow Priest Allister",en="Dalar Dawnweaver",f=32}
t[482]={n="Dalaran's Intentions",l=14,m=10,x=100,t=2,v=300,r=8589934770,p={481},g={0,552,1594},e={0,521,1603},gn="Dalar Dawnweaver",en="Shadow Priest Allister",f=32}
t[483]={n="The Relics of Wakening",l=9,m=4,x=800,t=2,v=143,r=4294967373,p={476},g={1,9888,966},e={1,9888,966},o={1,9882,1490,1,9754,1589,1,9712,1538},gn="Athridas Bearmantle"}
t[484]={n="Young Crocolisk Skins",l=22,m=18,x=1800,t=1,v=870,r=4294967373,g={0,-3684,-743},e={0,-3684,-743},o={0,-3307,-2595,0,-3554,-1135,0,-3195,-1602},gn="James Halloran"}
t[485]={n="Find OOX-09/HL!",l=48,m=43,x=4400,t=2,v=1188,e={0,500,-3475},en="Homing Robot OOX-09/HL",si="OOX-09/HL Distress Beacon",f=32}
t[486]={n="Ursal the Mauler",l=12,m=4,x=1200,t=3,v=190,r=4294967373,p={483},g={1,9888,966},e={1,9888,966},o={1,9123,1838},gn="Athridas Bearmantle"}
t[487]={n="The Road to Darnassus",l=8,m=5,x=700,t=2,v=205,r=4294967373,g={1,9837,966},e={1,9837,966},o={1,10020,1475,1,10009,1383,1,10092,1458},gn="Moon Priestess Amara"}
t[488]={n="Zenn's Bidding",l=5,m=4,x=450,t=2,v=139,r=4294967373,g={1,9926,737},e={1,9926,737},o={1,9794,1133,1,9900,1143,1,9700,1138},gn="Zenn Foulhoof"}
t[489]={n="Seek Redemption!",l=7,m=4,x=650,t=2,v=209,r=4294967373,p={488},g={1,9811,963},e={1,9926,737},ga={{1,9811,963,"Sentinel Kyra Starsong"},{1,10091,1665,"Sentinel Shayla Nightbreeze"}},o={1,9780,1145,1,9172,1376,1,9154,1516},gn="Sentinel Kyra Starsong",en="Zenn Foulhoof"}
t[490]={n="Bounty: Gnarlpine Furbolg",l=8,m=5,x=650,t=2,v=286,r=4294967373,g={1,10091,1665},e={1,10091,1665},o={1,10020,1475,1,10050,314,1,9154,1734},gn="Sentinel Shayla Nightbreeze"}
t[491]={n="Wand to Bethor",l=18,m=12,x=1700,t=1,v=870,r=8589934770,p={461},g={0,972,705},e={0,1766,67},gn="Dusty Shelf",en="Bethor Iceshard"}
t[492]={n="A New Plague",l=11,m=6,x=900,t=1,v=1200,r=8589934770,p={369},g={0,2259,347},e={0,2289,234},gn="Apothecary Johaan",en="Captured Mountaineer"}
t[493]={n="Journey to Hillsbrad Foothills",l=20,m=19,x=1200,t=3,v=284,r=8589934770,g={0,522,1652},e={0,-7,-899},gn="Apothecary Renferrel",en="Apothecary Lydon"}
t[494]={n="Time To Strike",l=20,m=19,x=800,t=2,v=311,r=8589934770,g={0,-611,401},e={0,-33,-928},gn="Deathstalker Lesh",en="High Executor Darthalia"}
t[495]={n="The Crown of Will",l=39,m=34,x=300,t=3,v=686,r=8589934770,g={0,1278,320},e={0,-40,-937},gn="Sharlindra",en="Melisara"}
t[496]={n="Elixir of Suffering",l=22,m=19,x=150,t=4,v=120,r=8589934770,g={0,-7,-899},e={0,-7,-899},o={0,55,72,0,-404,-923,0,-291,181},gn="Apothecary Lydon"}
t[498]={n="The Rescue",l=22,m=17,x=2200,t=1,v=848,r=8589934770,g={0,-41,-957},e={0,-41,-957},o={0,-485,-1344,0,-446,-1487},gn="Krusk"}
t[499]={n="Elixir of Suffering",l=22,m=19,x=1800,t=3,v=277,r=8589934770,p={496},g={0,-7,-899},e={0,-9,-902},gn="Apothecary Lydon",en="Umpi",f=32}
t[500]={n="Crushridge Bounty",l=36,m=30,x=3500,t=2,v=994,r=4294967373,g={0,-853,-516},e={0,-853,-516},o={0,528,-293,0,517,-219,0,430,-288},gn="Marshal Redpath"}
t[501]={n="Elixir of Pain",l=24,m=21,x=2000,t=2,v=704,r=8589934770,g={0,-7,-899},e={0,-7,-899},o={0,-188,-294,0,-65,-86,0,-408,-642},gn="Apothecary Lydon"}
t[502]={n="Elixir of Pain",l=24,m=21,x=1500,t=1,v=788,r=8589934770,p={501},g={0,-7,-899},e={0,-354,21},gn="Apothecary Lydon",en="Stanley"}
t[503]={n="Gol'dir",l=36,m=29,x=2800,t=3,v=700,r=8589934770,p={533},g={0,-41,-957},e={0,684,-895},o={0,683,-907,0,689,-985,0,750,-972},gn="Krusk",en="Gol'dir"}
t[504]={n="Crushridge Warmongers",l=40,m=30,x=4700,t=3,v=660,r=4294967373,p={500},g={0,-853,-516},e={0,-853,-516},o={0,509,-220,0,514,-284,0,420,-284},gn="Marshal Redpath",f=2}
t[505]={n="Syndicate Assassins",l=33,m=26,x=2000,t=3,v=326,r=4294967373,g={0,-861,-474},e={0,-861,-474},o={0,-29,-554,0,218,-860,0,270,-819},gn="Magistrate Henry Maleb"}
t[506]={n="Blackmoore's Legacy",l=36,m=29,x=2100,t=1,v=2887,r=8589934770,p={503},g={0,684,-895},e={0,-41,-957},gn="Gol'dir",en="Krusk"}
t[507]={n="Lord Aliden Perenolde",l=42,m=29,x=4300,t=2,v=1163,r=8589934770,p={506},g={0,-41,-957},e={0,1233,-317},o={0,1228,-317},gn="Krusk",en="Elysa"}
t[508]={n="Taretha's Gift",l=40,m=29,x=3900,t=1,v=1537,r=8589934770,p={507},g={0,1233,-317},e={0,-41,-957},gn="Elysa",en="Krusk"}
t[509]={n="Elixir of Agony",l=28,m=24,x=2300,t=2,v=715,r=8589934770,g={0,-7,-899},e={0,-7,-899},o={0,-908,-999,0,-916,-948},gn="Apothecary Lydon"}
t[510]={n="Foreboding Plans",l=34,m=26,x=1400,t=2,v=1172,r=4294967373,g={0,231,-849},e={0,-861,-474},ga={{0,231,-849,"Syndicate Documents"},{0,-33,-559,"Syndicate Documents"}},gn="Syndicate Documents",en="Magistrate Henry Maleb"}
t[511]={n="Encrypted Letter",l=34,m=30,x=1400,t=2,v=1161,r=4294967373,g={0,231,-849},e={0,-818,-552},ga={{0,231,-849,"Syndicate Documents"},{0,-33,-559,"Syndicate Documents"}},gn="Syndicate Documents",en="Loremaster Dibbs"}
t[512]={n="Noble Deaths",l=36,m=26,x=2800,t=3,v=405,r=4294967373,p={510},g={0,-861,-474},e={0,-861,-474},o={0,1227,-296,0,1139,-325,0,679,-929},gn="Magistrate Henry Maleb"}
t[513]={n="Elixir of Agony",l=28,m=24,x=1200,t=1,v=876,r=8589934770,p={509},g={0,-7,-899},e={0,1434,405},gn="Apothecary Lydon",en="Master Apothecary Faranell"}
t[514]={n="Letter to Stormpike",l=34,m=30,x=1400,t=3,v=408,r=4294967373,p={511},g={0,-818,-552},e={0,-4631,-1304},gn="Loremaster Dibbs",en="Prospector Stormpike"}
t[515]={n="Elixir of Agony",l=30,m=24,x=3100,t=3,v=430,r=8589934770,p={513},g={0,1434,405},e={0,-7,-899},o={0,-1149,50,0,-1119,283,0,-1285,-1025},gn="Master Apothecary Faranell",en="Apothecary Lydon"}
t[516]={n="Beren's Peril",l=21,m=16,x=1300,t=4,v=195,r=8589934770,g={0,521,1603},e={0,521,1603},o={0,-314,1017,0,-331,933,0,-388,909},gn="Shadow Priest Allister"}
t[517]={n="Elixir of Agony",l=30,m=24,x=1200,t=3,v=441,r=8589934770,p={515},g={0,-7,-899},e={0,-7,-899},o={0,-1329,-1230,0,-1309,-1242},gn="Apothecary Lydon"}
t[518]={n="The Crown of Will",l=39,m=34,x=2300,t=3,v=629,r=8589934770,p={495},g={0,-40,-937},e={0,-40,-937},o={0,643,-409,0,571,-423,0,626,-507},gn="Melisara",f=2}
t[519]={n="The Crown of Will",l=41,m=34,x=3300,t=3,v=705,r=8589934770,p={518},g={0,-40,-937},e={0,-40,-937},o={0,673,-311,0,513,-325},gn="Melisara"}
t[520]={n="The Crown of Will",l=43,m=34,x=4500,t=2,v=911,r=8589934770,p={519},g={0,-40,-937},e={0,-40,-937},o={0,487,-216},gn="Melisara"}
t[521]={n="The Crown of Will",l=43,m=34,x=3600,t=2,v=1161,r=8589934770,p={520},g={0,-40,-937},e={0,1278,320},gn="Melisara",en="Sharlindra"}
t[522]={n="Assassin's Contract",l=38,m=30,x=700,t=4,v=348,r=4294967373,e={0,-861,-474},en="Magistrate Henry Maleb",si="Assassin's Contract",f=32}
t[523]={n="Baron's Demise",l=40,m=30,x=3900,t=3,v=625,r=4294967373,p={522},g={0,-861,-474},e={0,-861,-474},o={0,1181,-556,0,695,-905,0,942,-845},gn="Magistrate Henry Maleb"}
t[524]={n="Elixir of Agony",l=30,m=24,x=3700,t=1,v=4933,r=8589934770,p={517},g={0,-7,-899},e={0,0,-943},gn="Apothecary Lydon",en="Dusty Rug"}
t[525]={n="Further Mysteries",l=34,m=30,x=1400,t=3,v=446,r=4294967373,p={514},g={0,-4631,-1304},e={0,-861,-474},gn="Prospector Stormpike",en="Magistrate Henry Maleb"}
t[526]={n="Lightforge Ingots",l=29,m=20,x=1800,t=1,v=1269,r=4294967373,p={321},ex={324},g={0,-3818,-827},e={0,-3818,-827},o={0,-3928,-900,0,-4107,-781,0,-4018,-778},gn="Glorin Steelbrow"}
t[527]={n="Battle of Hillsbrad",l=24,m=19,x=2000,t=3,v=376,r=8589934770,g={0,-33,-928},e={0,-33,-928},o={0,-438,-58,0,-409,77,0,-518,-52},gn="High Executor Darthalia"}
t[528]={n="Battle of Hillsbrad",l=25,m=19,x=2000,t=1,v=837,r=8589934770,p={527},g={0,-33,-928},e={0,-33,-928},o={0,-557,-64,0,-522,98,0,-605,-39},gn="High Executor Darthalia"}
t[529]={n="Battle of Hillsbrad",l=26,m=19,x=2100,t=3,v=340,r=8589934770,p={528},g={0,-33,-928},e={0,-33,-928},o={0,-570,44},gn="High Executor Darthalia"}
t[530]={n="A Husband's Revenge",l=20,m=10,x=1600,t=4,v=163,r=8589934770,p={441},g={0,1604,278},e={0,1604,278},o={0,-705,1575},gn="Raleigh Andrean"}
t[531]={n="Vyrin's Revenge",l=20,m=15,x=1600,t=1,v=2133,r=4294967373,p={271},g={0,-5692,-4296},e={0,-5667,-4248},gn="Daryl the Youngling",en="Vyrin Swiftwind"}
t[532]={n="Battle of Hillsbrad",l=26,m=19,x=2100,t=3,v=307,r=8589934770,p={529},g={0,-33,-928},e={0,-33,-928},o={0,-522,82,0,-503,122,0,-460,124},gn="High Executor Darthalia"}
t[533]={n="Infiltration",l=34,m=29,x=2700,t=2,v=1272,r=8589934770,p={498},g={0,-41,-957},e={0,-41,-957},o={0,-29,-554,0,218,-860,0,270,-819},gn="Krusk"}
t[535]={n="Valik",l=34,m=29,x=250,t=4,v=104,r=8589934770,g={0,202,-817},e={0,202,-817},o={0,250,-858,0,198,-877},gn="Henchman Valik"}
t[536]={n="Down the Coast",l=30,m=25,x=1900,t=2,v=682,r=4294967373,p={98219},g={0,-846,-580},e={0,-846,-580},o={0,-1028,-405,0,-1045,-325,0,-1121,-187},gn="Lieutenant Farren Orinelle"}
t[537]={n="Dark Council",l=40,m=30,x=3200,t=4,v=345,r=4294967373,p={525},g={0,-861,-474},e={0,-861,-474},o={0,662,-918,0,743,-961,0,684,-1000},gn="Magistrate Henry Maleb"}
t[538]={n="Southshore",l=38,m=20,x=700,t=4,v=240,r=4294967373,p={337},g={0,-8346,384},e={0,-818,-552},gn="Milton Sheaf",en="Loremaster Dibbs"}
t[539]={n="Battle of Hillsbrad",l=28,m=19,x=2300,t=2,v=508,r=8589934770,p={532},g={0,-33,-928},e={0,-33,-928},o={0,-772,79,0,-802,167,0,-853,75},gn="High Executor Darthalia"}
t[540]={n="Preserving Knowledge",l=38,m=20,x=3600,t=2,v=788,r=4294967373,p={538},g={0,-818,-552},e={0,-818,-552},o={0,528,-293,0,517,-219,0,430,-288},gn="Loremaster Dibbs"}
t[541]={n="Battle of Hillsbrad",l=30,m=19,x=2500,t=4,v=224,r=8589934770,p={539},g={0,-33,-928},e={0,-33,-928},o={0,-1292,-1230,0,-1264,-1172,0,-1332,-1246},gn="High Executor Darthalia",f=2}
t[542]={n="Return to Milton",l=38,m=20,x=3600,t=4,v=318,r=4294967373,p={540},g={0,-818,-552},e={0,-8346,384},gn="Loremaster Dibbs",en="Milton Sheaf"}
t[543]={n="The Perenolde Tiara",l=40,m=30,x=4700,t=4,v=250,r=4294967373,g={0,-8550,386},e={0,-8550,386},o={0,486,-208},gn="Count Remington Ridgewell"}
t[544]={n="Prison Break In",l=33,m=30,x=3400,t=3,v=510,r=8589934770,g={0,-45,-905},e={0,-45,-905},o={0,-97,219,0,-52,285},gn="Magus Wordeen Voidglare"}
t[545]={n="Dalaran Patrols",l=35,m=30,x=2100,t=2,v=713,r=8589934770,pg={544,93680},g={0,-45,-905},e={0,-45,-905},o={0,411,183,0,65,417,0,78,287},gn="Magus Wordeen Voidglare"}
t[546]={n="Souvenirs of Death",l=25,m=20,x=2600,t=3,v=346,r=8589934770,p={527},g={0,-20,-921},e={0,-20,-921},o={0,-1362,552,0,-1270,553,0,-1254,453},gn="Deathguard Samsa"}
t[547]={n="Humbert's Sword",l=30,m=26,x=3100,t=2,v=446,r=8589934770,g={0,-31,-941},e={0,-31,-941},o={0,-1291,-1229,0,-1264,-1173,0,-1335,-1250},gn="Deathguard Humbert"}
t[549]={n="WANTED: Syndicate Personnel",l=22,m=17,x=1800,t=2,v=426,r=8589934770,g={0,-43,-938},e={0,-33,-928},o={0,-544,-1502,0,-537,-1396,0,-453,-1378},gn="WANTED",en="High Executor Darthalia"}
t[550]={n="Battle of Hillsbrad",l=32,m=19,x=2600,t=2,v=836,r=8589934770,p={541},g={0,-33,-928},e={0,1288,334},gn="High Executor Darthalia",en="Varimathras"}
t[551]={n="The Ensorcelled Parchment",l=40,m=30,x=800,t=3,v=419,r=4294967373,g={0,1226,-314},e={0,-818,-552},gn="Worn Wooden Chest",en="Loremaster Dibbs"}
t[552]={n="Helcular's Revenge",l=33,m=29,x=2700,t=4,v=306,r=8589934770,g={0,-19,-977},e={0,-19,-977},o={0,-273,-307,0,-189,-338,0,-282,-405},gn="Novice Thaivand"}
t[553]={n="Helcular's Revenge",l=33,m=29,x=3300,t=3,v=543,r=8589934770,p={552},g={0,-19,-977},e={0,-739,-621},o={0,-182,-340,0,263,-268},gn="Novice Thaivand",en="Helcular's Grave"}
t[554]={n="Stormpike's Deciphering",l=40,m=28,x=1600,t=4,v=264,r=4294967373,p={551},g={0,-818,-552},e={0,-4631,-1304},gn="Loremaster Dibbs",en="Prospector Stormpike"}
t[555]={n="Soothing Turtle Bisque",l=31,m=28,x=2500,t=4,v=227,r=4294967373,ex={7321},g={0,-852,-594},e={0,-852,-594},o={0,-3771,-2475,1,-2575,-4125,1,-2312,-4165},gn="Chef Jessen"}
t[556]={n="Stone Tokens",l=33,m=30,x=2600,t=2,v=729,r=8589934770,g={0,-47,-901},e={0,-47,-901},o={0,66,416,0,400,185,0,85,282},gn="Keeper Bel'varil"}
t[557]={n="Bracers of Binding",l=33,m=30,x=2700,t=3,v=536,r=8589934770,p={556},g={0,-47,-901},e={0,-47,-901},o={0,412,178,0,59,298,0,75,418},gn="Keeper Bel'varil"}
t[559]={n="Farren's Proof",l=32,m=25,x=2600,t=3,v=495,r=4294967373,p={536},g={0,-846,-580},e={0,-846,-580},o={0,-1149,50,0,-1119,283,0,-998,311},gn="Lieutenant Farren Orinelle"}
t[560]={n="Farren's Proof",l=32,m=25,x=250,t=2,v=1166,r=4294967373,p={559},g={0,-846,-580},e={0,-853,-516},gn="Lieutenant Farren Orinelle",en="Marshal Redpath"}
t[561]={n="Farren's Proof",l=32,m=25,x=250,t=1,v=2083,r=4294967373,p={560},g={0,-853,-516},e={0,-846,-580},gn="Marshal Redpath",en="Lieutenant Farren Orinelle"}
t[562]={n="Stormwind Ho!",l=32,m=25,x=2000,t=2,v=770,r=4294967373,p={561},g={0,-846,-580},e={0,-846,-580},o={0,-1027,-780,0,-1136,-785,0,-1001,-669},gn="Lieutenant Farren Orinelle"}
t[563]={n="Reassignment",l=32,m=25,x=3200,t=4,v=280,r=4294967373,p={562},g={0,-846,-580},e={0,-8421,405},gn="Lieutenant Farren Orinelle",en="Major Samuelson"}
t[564]={n="Costly Menace",l=34,m=30,x=2700,t=3,v=362,r=4294967373,g={0,-794,-611},e={0,-794,-611},o={0,-188,-294,0,-65,-86,0,-67,-192},gn="Darren Malvew"}
t[565]={n="Bartolo's Yeti Fur Cloak",l=34,m=29,x=2700,t=5,v=155,r=4294967373,g={0,-785,-515},e={0,-785,-515},o={0,267,-301,0,532,-80,0,191,-204},gn="Bartolo Ginsetti",f=1}
t[566]={n="WANTED: Baron Vardus",l=40,m=35,x=3200,t=2,v=860,r=8589934770,p={549},g={0,-43,-938},e={0,-33,-928},o={0,1181,-556,0,695,-905,0,942,-845},gn="WANTED",en="High Executor Darthalia"}
t[567]={n="Dangerous!",l=28,m=19,x=2300,t=4,v=171,r=8589934770,g={0,-19,-935},e={0,-33,-928},o={0,-504,112,0,-505,122,0,-449,23},gn="Dangerous!",en="High Executor Darthalia"}
t[568]={n="The Defense of Grom'gol",l=36,m=33,x=2800,t=1,v=1833,r=8589934770,g={0,-12398,168},e={0,-12398,168},o={0,-12172,268,0,-12038,-209,0,-12182,160},gn="Commander Aggro'gosh"}
t[569]={n="The Defense of Grom'gol",l=37,m=33,x=2900,t=2,v=889,r=8589934770,p={568},g={0,-12398,168},e={0,-12398,168},o={0,-12458,-165,0,-12492,-159,0,-12509,-77},gn="Commander Aggro'gosh"}
t[570]={n="Mok'thardin's Enchantment",l=38,m=33,x=2200,t=3,v=515,r=8589934770,g={0,-12413,171},e={0,-12413,171},o={0,-12883,-306,0,-12796,-429,0,-12557,-298},gn="Far Seer Mok'thardin"}
t[571]={n="Mok'thardin's Enchantment",l=41,m=33,x=2500,t=4,v=283,r=8589934770,p={572},g={0,-12413,171},e={0,-12413,171},o={0,-13976,68,0,-13861,69,0,-13972,167},gn="Far Seer Mok'thardin"}
t[572]={n="Mok'thardin's Enchantment",l=41,m=33,x=2500,t=2,v=1248,r=8589934770,p={570},g={0,-12413,171},e={0,-12413,171},o={0,-13023,294,0,-13284,517,0,-13013,198},gn="Far Seer Mok'thardin"}
t[573]={n="Mok'thardin's Enchantment",l=44,m=33,x=4700,t=3,v=654,r=8589934770,p={571},g={0,-12413,171},e={0,-12413,171},o={0,-13741,532,0,-13848,517,0,-13861,424},gn="Far Seer Mok'thardin"}
t[574]={n="Special Forces",l=38,m=30,x=2900,t=2,v=953,r=4294967373,pg={203,204},g={0,-11310,-205},e={0,-11297,-207},o={0,-11480,-758,0,-11510,-684,0,-11532,-670},gn="Sergeant Yohwa",en="Lieutenant Doren"}
t[575]={n="Supply and Demand",l=31,m=26,x=1300,t=4,v=219,g={0,-14470,415},e={0,-14470,415},o={0,-11667,-312,0,-11596,32,0,-11518,-55},gn="Drizzlik"}
t[576]={n="Keep An Eye Out",l=42,m=37,x=2600,t=4,v=300,p={597},g={0,-14398,396},e={0,-14398,396},o={0,-14972,302,0,-14922,99,0,-15014,268},gn="Dizzy One-Eye"}
t[577]={n="Some Assembly Required",l=36,m=31,x=1400,t=4,v=244,p={575},g={0,-14470,415},e={0,-14470,415},o={0,-12415,-300,0,-12079,-421,0,-11938,-417},gn="Drizzlik"}
t[578]={n="The Stone of the Tides",l=37,m=32,x=2900,t=3,v=563,r=4294967373,p={616},g={0,-14439,483},e={0,-14439,483},o={0,-12156,894},gn="Baron Revilgaz"}
t[580]={n="Whiskey Slim's Lost Grog",l=50,m=40,x=4700,t=4,v=243,g={0,-14464,489},e={0,-14464,489},o={0,-34,-4653},gn="Whiskey Slim"}
t[581]={n="Hunt for Yenniku",l=34,m=30,x=2000,t=2,v=980,r=8589934770,g={0,-12348,169},e={0,-12348,169},o={0,-11568,577,0,-11695,644,0,-11684,552},gn="Nimboya"}
t[582]={n="Headhunting",l=37,m=30,x=2100,t=2,v=1093,r=8589934770,p={581},g={0,-12348,169},e={0,-12348,169},o={0,-11590,684,0,-11574,747,0,-11702,919},gn="Nimboya"}
t[583]={n="Welcome to the Jungle",l=30,m=28,x=250,t=2,v=777,g={0,-11617,-55},e={0,-11629,-55},gn="Barnil Stonepot",en="Hemet Nesingwary",f=32}
t[584]={n="Bloodscalp Clan Heads",l=41,m=30,x=3300,t=2,v=1016,r=8589934770,p={582},g={0,-12348,169},e={0,-12343,165},o={0,-11514,725,0,-11574,720},gn="Nimboya",en="Bubbling Cauldron"}
t[585]={n="Speaking with Nezzliok",l=40,m=30,x=2400,t=3,v=466,r=8589934770,p={584},g={0,-12343,165},e={0,-12343,165},o={0,-12544,-723,0,-12705,-473,0,-12851,-820},gn="Bubbling Cauldron"}
t[586]={n="Speaking with Gan'zulah",l=46,m=30,x=4100,t=3,v=569,r=8589934770,p={584},g={0,-12343,165},e={0,-12343,165},o={0,-13023,-795,0,-13004,-664,0,-12932,-650},gn="Bubbling Cauldron"}
t[587]={n="Up to Snuff",l=41,m=37,x=1700,t=3,v=521,p={597},g={0,-14459,503},e={0,-14459,503},o={0,-14972,302,0,-14922,99,0,-15014,268},gn="Deeg"}
t[588]={n="The Fate of Yenniku",l=45,m=30,x=400,t=4,v=474,r=8589934770,pg={585,586},g={0,-12343,165},e={0,-12347,161},gn="Bubbling Cauldron",en="Kin'weelay",f=32}
t[589]={n="The Singing Crystals",l=45,m=30,x=3900,t=2,v=1267,r=8589934770,p={588},g={0,-12347,161},e={0,-12347,161},o={0,-13232,-541,0,-13140,-548,0,-13171,-464},gn="Kin'weelay"}
t[590]={n="A Rogue's Deal",l=5,m=1,x=100,t=3,v=27,r=8589934770,p={8},g={0,2127,1306},e={0,2127,1306},o={0,2128,1307},gn="Calvin Montague"}
t[591]={n="The Mind's Eye",l=46,m=30,x=5000,t=2,v=1298,r=8589934770,p={589},g={0,-12347,161},e={0,-12347,161},o={0,-12343,-1157},gn="Kin'weelay"}
t[592]={n="Saving Yenniku",l=46,m=30,x=5000,t=3,v=671,r=8589934770,p={591},g={0,-12347,161},e={0,-12348,169},o={0,-13650,-270},gn="Kin'weelay",en="Nimboya"}
t[594]={n="Message in a Bottle",l=45,m=45,x=2900,t=2,v=1338,e={0,-14597,-238},en="Princess Poobah",si="Carefully Folded Note",f=32}
t[595]={n="The Bloodsail Buccaneers",l=41,m=37,x=2500,t=1,v=5112,g={0,-14411,428},e={0,-14126,480},gn="First Mate Crazz",en="Bloodsail Correspondence"}
t[596]={n="Bloody Bone Necklaces",l=37,m=30,x=2100,t=3,v=522,r=8589934770,g={0,-12347,161},e={0,-12347,161},o={0,-11568,577,0,-11695,644,0,-11684,552},gn="Kin'weelay"}
t[597]={n="The Bloodsail Buccaneers",l=41,m=37,x=2500,t=1,v=5941,p={595},g={0,-14126,480},e={0,-14411,428},gn="Bloodsail Correspondence",en="First Mate Crazz"}
t[598]={n="Split Bone Necklace",l=42,m=30,x=3500,t=3,v=501,r=8589934770,pg={596,629},g={0,-12347,161},e={0,-12347,161},o={0,-12995,-667,0,-12933,-649,0,-12989,-728},gn="Kin'weelay"}
t[599]={n="The Bloodsail Buccaneers",l=41,m=37,x=800,t=1,v=4032,p={597},g={0,-14411,428},e={0,-14445,487},gn="First Mate Crazz",en="Fleet Master Seahorn"}
t[600]={n="Venture Company Mining",l=41,m=30,x=3300,t=4,v=472,p={605},g={0,-14453,490},e={0,-14453,490},o={0,-13042,-442,0,-12940,-449,0,-13134,-465},gn="Crank Fizzlebub"}
t[601]={n="Water Elementals",l=37,m=32,x=2900,t=3,v=441,r=4294967373,p={578},g={0,-14439,483},e={0,-14439,483},o={0,-12183,899,0,-12102,906,0,-12172,812},gn="Baron Revilgaz"}
t[602]={n="Magical Analysis",l=37,m=32,x=1400,t=4,v=144,r=4294967373,p={601},g={0,-14439,483},e={0,35,256},gn="Baron Revilgaz",en="Archmage Ansirem Runeweaver"}
t[603]={n="Ansirem's Key",l=37,m=32,x=1400,t=4,v=161,r=4294967373,p={602},g={0,35,256},e={0,-14467,480},gn="Archmage Ansirem Runeweaver",en="Catelyn the Blade"}
t[604]={n="The Bloodsail Buccaneers",l=43,m=37,x=3600,t=3,v=777,p={599},g={0,-14445,487},e={0,-14445,487},o={0,-14697,501,0,-14616,318,0,-13486,676},gn="Fleet Master Seahorn"}
t[605]={n="Singing Blue Shards",l=35,m=30,x=2800,t=3,v=597,g={0,-14453,490},e={0,-14453,490},o={0,-13232,-541,0,-11904,668,0,-13140,-548},gn="Crank Fizzlebub"}
t[606]={n="Scaring Shaky",l=41,m=30,x=800,t=3,v=499,g={0,-14447,448},e={0,-14299,505},o={0,-13976,68,0,-13861,69,0,-13972,167},gn="\"Sea Wolf\" MacKinley",en="\"Shaky\" Phillipe"}
t[607]={n="Return to MacKinley",l=41,m=30,x=2500,t=1,v=6363,p={606},g={0,-14299,505},e={0,-14447,448},gn="\"Shaky\" Phillipe",en="\"Sea Wolf\" MacKinley"}
t[608]={n="The Bloodsail Buccaneers",l=45,m=37,x=4900,t=3,v=720,p={604},g={0,-14445,487},e={0,-14445,487},o={0,-15024,269,0,-14926,354,0,-14921,123},gn="Fleet Master Seahorn"}
t[609]={n="Voodoo Dues",l=44,m=30,x=3800,t=3,v=803,p={607},g={0,-14447,448},e={0,-14447,448},o={0,-13362,-18,0,-13646,-332},gn="\"Sea Wolf\" MacKinley"}
t[610]={n="\"Pretty Boy\" Duncan",l=39,m=32,x=2300,t=2,v=1112,r=4294967373,p={603},g={0,-14467,480},e={0,-14467,480},o={0,-14122,473},gn="Catelyn the Blade"}
t[611]={n="The Curse of the Tides",l=40,m=32,x=3200,t=4,v=366,r=4294967373,p={610},g={0,-14467,480},e={0,-14439,483},o={0,-12194,770},gn="Catelyn the Blade",en="Baron Revilgaz"}
t[613]={n="Cracking Maury's Foot",l=44,m=30,x=4700,t=3,v=492,p={609},g={0,-14447,448},e={0,-14447,448},o={0,-12337,-1030,0,-12333,-1122,0,-12438,-1016},gn="\"Sea Wolf\" MacKinley"}
t[614]={n="The Captain's Chest",l=51,m=35,x=3200,t=4,v=900,r=4294967373,ex={8551},g={0,-14300,517},e={0,-14300,517},o={0,-14135,-137},gn="Captain Hecklebury Smotts"}
t[615]={n="The Captain's Cutlass",l=51,m=35,x=450,t=4,v=500,p={8552},ex={8553},g={0,-14300,517},e={0,-14302,520},gn="Captain Hecklebury Smotts",en="Sprogger",f=32}
t[616]={n="The Haunted Isle",l=37,m=32,x=300,t=4,v=315,r=4294967373,g={0,-14453,501},e={0,-14439,483},gn="Krazek",en="Baron Revilgaz",f=32}
t[617]={n="Akiris by the Bundle",l=43,m=38,x=3600,t=2,v=1021,g={0,-14418,513},e={0,-14418,513},o={0,-13741,532,0,-13848,517,0,-13866,661},gn="Privateer Bloads"}
t[618]={n="Facing Negolash",l=50,m=40,x=7000,t=2,v=2295,ex={8554},g={0,-14302,520},e={0,-14300,517},o={0,-14640,153},gn="Sprogger",en="Captain Hecklebury Smotts"}
t[620]={n="The Monogrammed Sash",l=45,m=35,x=2400,t=4,v=369,e={0,-14300,517},en="Captain Hecklebury Smotts",f=32}
t[621]={n="Zanzil's Secret",l=44,m=35,x=3800,t=2,v=1019,g={0,-14453,490},e={0,-14453,490},o={0,-13648,-301,0,-13374,-8},gn="Crank Fizzlebub"}
t[622]={n="Return to Corporal Kaleb",l=37,m=32,x=2900,t=3,v=569,r=4294967373,p={627},g={0,-14453,501},e={0,-11309,-187},gn="Krazek",en="Corporal Kaleb"}
t[623]={n="Akiris by the Bundle",l=43,m=38,x=2700,t=3,v=574,r=4294967373,p={617},g={0,-14418,513},e={1,-3896,-4589},gn="Privateer Bloads",en="Privateer Groy"}
t[624]={n="Cortello's Riddle",l=43,m=35,x=3600,t=3,v=827,g={0,-15005,266},e={0,-10358,-2748},ga={{0,-14953,328,"Cortello's Riddle"},{0,-14924,82,"Cortello's Riddle"}},gn="Cortello's Riddle",en="A Soggy Scroll"}
t[625]={n="Cortello's Riddle",l=43,m=35,x=3600,t=1,v=1787,p={624},g={0,-10358,-2748},e={1,-4348,-2608},gn="A Soggy Scroll",en="Musty Scroll"}
t[626]={n="Cortello's Riddle",l=51,m=35,x=12000,t=2,v=2553,p={625},g={1,-4348,-2608},e={0,265,-4685},ga={{1,-4348,-2608,"Musty Scroll"},{0,265,-4685,"Cortello's Treasure"}},gn="Musty Scroll",en="Cortello's Treasure"}
t[627]={n="Favor for Krazek",l=37,m=32,x=2100,t=4,v=168,r=4294967373,p={210},g={0,-14453,501},e={0,-14453,501},o={0,-894,-3915,0,-887,-4012},gn="Krazek"}
t[628]={n="Excelsior",l=38,m=31,x=2900,t=4,v=334,p={577},g={0,-14470,415},e={0,-14470,415},o={0,-12119,350,0,-12253,317,0,-11987,603},gn="Drizzlik"}
t[629]={n="The Vile Reef",l=37,m=30,x=2900,t=1,v=3054,r=8589934770,g={0,-12347,161},e={0,-12347,161},o={0,-12144,639},gn="Kin'weelay"}
t[630]={n="Message in a Bottle",l=51,m=45,x=14500,t=2,v=5124,p={594},g={0,-14597,-238},e={0,-14597,-238},o={0,-14738,-392},gn="Princess Poobah"}
t[631]={n="The Thandol Span",l=31,m=26,x=2500,t=1,v=4359,r=4294967373,g={0,-2651,-2453},e={0,-2367,-2510},gn="Rhag Garmason",en="Ebenezer Rustlocke's Corpse"}
t[632]={n="The Thandol Span",l=31,m=26,x=2500,t=1,v=4058,r=4294967373,p={631},g={0,-2367,-2510},e={0,-2651,-2453},gn="Ebenezer Rustlocke's Corpse",en="Rhag Garmason"}
t[633]={n="The Thandol Span",l=31,m=26,x=2500,t=2,v=1005,r=4294967373,p={632},g={0,-2651,-2453},e={0,-2651,-2453},o={0,-2246,-2623},gn="Rhag Garmason"}
t[634]={n="Plea To The Alliance",l=31,m=28,x=1300,t=3,v=527,r=4294967373,p={633},g={0,-2651,-2453},e={0,-1275,-2517},gn="Rhag Garmason",en="Captain Nials"}
t[635]={n="Crystal in the Mountains",l=35,m=30,x=250,t=4,v=38,e={0,-943,-3117},en="Shards of Myzrael",si="Pendant of Myzrael",f=32}
t[636]={n="Legends of the Earth",l=35,m=30,x=250,t=4,v=38,f=32}
t[637]={n="Sully Balloo's Letter",l=30,m=25,x=2500,t=2,v=743,r=4294967373,g={0,-2362,-2461},e={0,-4924,-1216},gn="Waterlogged Letter",en="Sara Balloo"}
t[638]={n="Trollbane",l=37,m=32,x=700,t=4,v=141,r=8589934770,g={0,-12348,169},e={0,-948,-3523},gn="Nimboya",en="Zengu"}
t[639]={n="Sigil of Strom",l=37,m=32,x=2900,t=4,v=275,r=8589934770,p={638},g={0,-948,-3523},e={0,-948,-3523},o={0,-1630,-1868,0,-1706,-1857,0,-1694,-1789},gn="Zengu"}
t[640]={n="The Broken Sigil",l=40,m=32,x=3200,t=3,v=555,r=8589934770,p={639},g={0,-948,-3523},e={0,-1004,-3556},o={0,-1526,-1744,0,-1538,-1866,0,-1617,-1641},gn="Zengu",en="Tor'gan"}
t[641]={n="Sigil of Thoradin",l=40,m=32,x=300,t=1,v=3129,r=8589934770,p={640},g={0,-1004,-3556},e={0,-948,-3523},gn="Tor'gan",en="Zengu"}
t[642]={n="The Princess Trapped",l=37,m=30,x=2900,t=2,v=1192,g={0,-943,-3117},e={0,-876,-3902},o={0,-904,-3912,0,-995,-3686,0,-1157,-3643},gn="Shards of Myzrael",en="Iridescent Shards"}
t[643]={n="Sigil of Arathor",l=41,m=32,x=3300,t=3,v=780,r=8589934770,p={641},g={0,-948,-3523},e={0,-948,-3523},o={0,-1383,-2072},gn="Zengu"}
t[644]={n="Sigil of Trollbane",l=42,m=32,x=3500,t=3,v=632,r=8589934770,p={643},g={0,-948,-3523},e={0,-948,-3523},o={0,-1528,-1889},gn="Zengu"}
t[645]={n="Trol'kalar",l=42,m=32,x=875,t=3,v=875,r=8589934770,p={644},g={0,-948,-3523},e={0,-1564,-1906},ga={{0,-948,-3523,"Zengu"},{0,-1564,-1906,"Trollbane's Tomb"}},gn="Zengu",en="Trollbane's Tomb"}
t[646]={n="Trol'kalar",l=42,m=32,x=4312,t=2,v=1451,r=8589934770,p={645},g={0,-1564,-1906},e={0,-948,-3523},gn="Trollbane's Tomb",en="Zengu"}
t[647]={n="MacKreel's Moonshine",l=30,m=28,x=3100,t=2,v=800,r=4294967373,g={0,-2357,-2423},e={0,-853,-602},gn="Foggy MacKreel",en="Brewmeister Bilger"}
t[648]={n="Rescue OOX-17/TN!",l=48,m=43,x=5500,t=2,v=1005,p={351},g={1,-8852,-4375},e={0,-14417,411},o={1,-6942,-4849},gn="Homing Robot OOX-17/TN",en="Oglethorpe Obnoticus"}
t[649]={n="Ripple Recovery",l=48,m=42,x=450,t=4,v=492,r=8589934770,g={1,1932,-4515},e={1,1928,-4517},gn="Dran Droffers",en="Malton Droffers",f=32}
t[650]={n="Ripple Recovery",l=48,m=42,x=4400,t=2,v=1460,r=8589934770,p={649},g={1,1928,-4517},e={0,219,-2603},gn="Malton Droffers",en="Gilveradin Sunchaser"}
t[651]={n="Stones of Binding",l=38,m=30,x=2900,t=3,v=653,p={642},g={0,-876,-3902},e={0,-1510,-2171},o={0,-856,-1783,0,-847,-3268,0,-1351,-2740},gn="Iridescent Shards",en="Stone of Inner Binding"}
t[652]={n="Breaking the Keystone",l=42,m=30,x=3500,t=2,v=1165,p={651},g={0,-1510,-2171},e={0,-1528,-2165},o={0,-794,-3188,0,-1037,-3305},gn="Stone of Inner Binding",en="Keystone"}
t[653]={n="Myzrael's Allies",l=40,m=30,x=2400,t=2,v=782,r=4294967373,p={652},g={0,-1528,-2165},e={0,-4599,-1115},gn="Keystone",en="Gerrig Bonegrip"}
t[654]={n="Tanaris Field Sampling",l=46,m=38,x=4100,t=4,v=429,r=8589934770,p={379},e={1,-7187,-3839},o={0,1528,311},en="Chief Engineer Bilgewhizzle",si="Model 4711-FTZ Power Source"}
t[655]={n="Hammerfall",l=34,m=29,x=250,t=1,v=1947,r=8589934770,g={0,-948,-3482},e={0,-1004,-3556},gn="Gor'mul",en="Tor'gan"}
t[656]={n="Summoning the Princess",l=50,m=30,x=7000,t=3,v=629,p={692},g={0,-7164,-3357},e={0,-943,-3117},o={0,-938,-3115,0,-952,-3120},gn="Theldurin the Lost",en="Shards of Myzrael"}
t[657]={n="Hints of a New Plague?",l=36,m=30,x=4831,t=2,v=1010,r=4294967373,p={658},g={0,-1426,-3033},e={0,-1427,-3035},gn="Quae",en="Kinelory",f=40}
t[658]={n="Hints of a New Plague?",l=36,m=30,x=2800,t=1,v=2093,r=4294967373,p={659},g={0,-1426,-3033},e={0,-1426,-3033},o={0,-1552,-3035,0,-1610,-2756},gn="Quae"}
t[659]={n="Hints of a New Plague?",l=33,m=30,x=1300,t=2,v=837,r=4294967373,g={0,-860,-544},e={0,-1426,-3033},gn="Phin Odelic",en="Quae"}
t[660]={n="Hints of a New Plague?",l=37,m=30,x=2900,t=1,v=3439,r=4294967373,p={657},g={0,-1427,-3035},e={0,-1426,-3033},o={0,-1425,-3030},gn="Kinelory",en="Quae"}
t[661]={n="Hints of a New Plague?",l=37,m=30,x=3600,t=2,v=868,r=4294967373,p={660},g={0,-1426,-3033},e={0,-860,-544},gn="Quae",en="Phin Odelic"}
t[662]={n="Deep Sea Salvage",l=40,m=35,x=3200,t=4,v=379,p={663},g={0,-2089,-2047},e={0,-2089,-2047},o={0,-2168,-1702,0,-2182,-1606},gn="First Mate Nilzlix"}
t[663]={n="Land Ho!",l=35,m=35,x=700,t=2,v=823,g={0,-2118,-2011},e={0,-2086,-2029},gn="Lolo the Lookout",en="Shakes O'Breen",f=32}
t[664]={n="Drowned Sorrows",l=40,m=35,x=3200,t=3,v=484,p={663},g={0,-2072,-2091},e={0,-2072,-2091},o={0,-2205,-1725,0,-2202,-1626,0,-2299,-1741},gn="Captain Steelgut"}
t[665]={n="Sunken Treasure",l=40,m=35,x=3200,t=1,v=4212,p={663},g={0,-2066,-2086},e={0,-2064,-2085},o={0,-2068,-2087},gn="Professor Phizzlethorpe",en="Doctor Draxlegauge"}
t[666]={n="Sunken Treasure",l=40,m=35,x=3900,t=1,v=1601,p={665},g={0,-2064,-2085},e={0,-2064,-2085},o={0,-2233,-1730,0,-2308,-1622,0,-2194,-1590},gn="Doctor Draxlegauge"}
t[667]={n="Death From Below",l=44,m=35,x=4700,t=1,v=3670,p={670},g={0,-2086,-2029},e={0,-2086,-2029},o={0,-2084,-2019},gn="Shakes O'Breen"}
t[668]={n="Sunken Treasure",l=40,m=35,x=1600,t=1,v=4924,p={666},g={0,-2064,-2085},e={0,-2086,-2029},gn="Doctor Draxlegauge",en="Shakes O'Breen"}
t[669]={n="Sunken Treasure",l=40,m=35,x=3200,t=4,v=297,p={668},g={0,-2086,-2029},e={0,-14445,487},gn="Shakes O'Breen",en="Fleet Master Seahorn"}
t[670]={n="Sunken Treasure",l=40,m=35,x=3200,t=4,v=288,p={669},g={0,-14445,487},e={0,-2086,-2029},gn="Fleet Master Seahorn",en="Shakes O'Breen"}
t[671]={n="Foul Magics",l=33,m=30,x=2700,t=3,v=554,r=8589934770,g={0,-1004,-3556},e={0,-1004,-3556},o={0,-778,-1998,0,-878,-2082,0,-881,-2012},gn="Tor'gan"}
t[672]={n="Raising Spirits",l=34,m=29,x=2700,t=2,v=892,r=8589934770,p={655},g={0,-1004,-3556},e={0,-1004,-3556},o={0,-1500,-1992,0,-1026,-2205,0,-1120,-3200},gn="Tor'gan"}
t[673]={n="Foul Magics",l=40,m=35,x=3200,t=3,v=484,r=8589934770,p={671},g={0,-1004,-3556},e={0,-1004,-3556},o={0,-1645,-1933},gn="Tor'gan"}
t[674]={n="Raising Spirits",l=34,m=29,x=250,t=2,v=1210,r=8589934770,p={672},g={0,-1004,-3556},e={0,-948,-3482},gn="Tor'gan",en="Gor'mul"}
t[675]={n="Raising Spirits",l=34,m=29,x=250,t=1,v=2191,r=8589934770,p={674},g={0,-948,-3482},e={0,-1004,-3556},gn="Gor'mul",en="Tor'gan"}
t[676]={n="The Hammer May Fall",l=32,m=30,x=2600,t=3,v=460,r=8589934770,g={0,-18,-913},e={0,-947,-3539},o={0,-1246,-2080,0,-1149,-2100,0,-1237,-2009},gn="Tallow",en="Drum Fel"}
t[677]={n="Call to Arms",l=32,m=30,x=2600,t=3,v=595,r=8589934770,p={676},g={0,-947,-3539},e={0,-947,-3539},o={0,-2080,-3309,0,-1882,-3186,0,-1871,-3067},gn="Drum Fel"}
t[678]={n="Call to Arms",l=38,m=30,x=2900,t=2,v=801,r=8589934770,p={677},g={0,-947,-3539},e={0,-947,-3539},o={0,-1964,-2800,0,-1977,-2701,0,-1890,-2806},gn="Drum Fel"}
t[679]={n="Call to Arms",l=40,m=30,x=3200,t=4,v=259,r=8589934770,p={678},g={0,-947,-3539},e={0,-947,-3539},o={0,-1749,-1602,0,-1764,-1531},gn="Drum Fel",f=2}
t[680]={n="The Real Threat",l=40,m=30,x=3900,t=3,v=471,r=8589934770,p={678},g={0,-927,-3532},e={0,-927,-3532},o={0,-1753,-1582,0,-1722,-1536},gn="Korin Fel"}
t[681]={n="Northfold Manor",l=31,m=30,x=2500,t=2,v=727,r=4294967373,g={0,-1275,-2517},e={0,-1275,-2517},o={0,-771,-1997,0,-879,-2087,0,-796,-2096},gn="Captain Nials"}
t[682]={n="Stromgarde Badges",l=37,m=30,x=3600,t=2,v=946,r=4294967373,p={681},g={0,-1275,-2517},e={0,-1275,-2517},o={0,-1630,-1868,0,-1706,-1857,0,-1694,-1789},gn="Captain Nials"}
t[683]={n="Sara Balloo's Plea",l=30,m=25,x=1200,t=1,v=2843,r=4294967373,p={637},g={0,-4924,-1216},e={0,-4866,-1023},gn="Sara Balloo",en="King Magni Bronzebeard"}
t[684]={n="WANTED: Marez Cowl",l=39,m=30,x=3800,t=2,v=1054,r=4294967373,g={0,-1280,-2524},e={0,-1275,-2517},o={0,-1645,-1933},gn="Wanted Board",en="Captain Nials"}
t[685]={n="WANTED: Otto and Falconcrest",l=40,m=30,x=3900,t=3,v=614,r=4294967373,g={0,-1280,-2524},e={0,-1275,-2517},o={0,-1708,-1808},gn="Wanted Board",en="Captain Nials"}
t[686]={n="A King's Tribute",l=30,m=25,x=1200,t=1,v=3467,r=4294967373,p={683},g={0,-4866,-1023},e={0,-5034,-1022},gn="King Magni Bronzebeard",en="Grand Mason Marblesten"}
t[687]={n="Theldurin the Lost",l=40,m=30,x=1600,t=2,v=753,p={653,688},g={0,-4599,-1115},e={0,-7164,-3357},ga={{0,-4599,-1115,"Gerrig Bonegrip"},{0,-989,-3550,"Zaruk"}},gn="Gerrig Bonegrip",en="Theldurin the Lost"}
t[688]={n="Myzrael's Allies",l=40,m=30,x=2400,t=1,v=1531,r=8589934770,p={652},g={0,-1528,-2165},e={0,-989,-3550},gn="Keystone",en="Zaruk"}
t[689]={n="A King's Tribute",l=31,m=25,x=2500,t=4,v=219,r=4294967373,p={686},g={0,-5034,-1022},e={0,-5034,-1022},o={0,-274,-310,0,-192,-324,0,-170,-379},gn="Grand Mason Marblesten"}
t[690]={n="Malin's Request",l=32,m=30,x=2000,t=4,v=324,r=4294967373,g={0,-9009,845},e={0,-1262,-2546},gn="Archmage Malin",en="Skuerto"}
t[691]={n="Worth Its Weight in Gold",l=36,m=30,x=3500,t=3,v=589,r=4294967373,p={690},g={0,-1279,-2530},e={0,-1279,-2530},o={0,-2081,-3302,0,-2015,-3313,0,-2018,-3387},gn="Apprentice Kryten"}
t[692]={n="The Lost Fragments",l=41,m=30,x=3300,t=3,v=791,p={687},g={0,-7164,-3357},e={0,-7164,-3357},o={0,-7280,-3433,0,-7333,-3466,0,-7277,-3486},gn="Theldurin the Lost"}
t[693]={n="Wand over Fist",l=39,m=30,x=3000,t=2,v=953,r=4294967373,p={691},g={0,-1262,-2546},e={0,-1262,-2546},o={0,-2098,-2838},gn="Skuerto"}
t[694]={n="Trelane's Defenses",l=39,m=30,x=3000,t=3,v=428,r=4294967373,p={693},g={0,-1262,-2546},e={0,-1279,-2530},o={0,-1747,-1607,0,-1765,-1525},gn="Skuerto",en="Apprentice Kryten"}
t[695]={n="An Apprentice's Enchantment",l=39,m=30,x=300,t=4,v=324,r=4294967373,p={694},g={0,-1279,-2530},e={0,-1262,-2546},gn="Apprentice Kryten",en="Skuerto",f=32}
t[696]={n="Attack on the Tower",l=39,m=30,x=3000,t=3,v=504,r=4294967373,p={695},g={0,-1262,-2546},e={0,-1262,-2546},o={0,-1771,-1523},gn="Skuerto"}
t[697]={n="Malin's Request",l=39,m=30,x=3800,t=4,v=302,r=4294967373,p={696},g={0,-1262,-2546},e={0,-9009,845},gn="Skuerto",en="Archmage Malin"}
t[698]={n="Lack of Surplus",l=40,m=35,x=3200,t=1,v=1728,r=8589934770,g={0,-10496,-3248},e={0,-10859,-4088},o={0,-10130,-4122,0,-9884,-3913,0,-11130,-4027},gn="Dar",en="Tok'Kar"}
t[699]={n="Lack of Surplus",l=42,m=35,x=3500,t=1,v=2946,r=8589934770,p={698},g={0,-10859,-4088},e={0,-10859,-4088},o={0,-10130,-4122,0,-11130,-4027,0,-10023,-4024},gn="Tok'Kar"}
t[700]={n="A King's Tribute",l=31,m=25,x=2500,t=1,v=3333,r=4294967373,p={689},g={0,-5034,-1022},e={0,-4866,-1023},gn="Grand Mason Marblesten",en="King Magni Bronzebeard"}
t[701]={n="Guile of the Raptor",l=37,m=29,x=2900,t=3,v=653,r=8589934770,p={675},g={0,-1004,-3556},e={0,-1004,-3556},o={0,-1743,-2702,0,-1745,-2812,0,-1969,-2560},gn="Tor'gan"}
t[702]={n="Guile of the Raptor",l=37,m=29,x=300,t=1,v=1947,r=8589934770,p={701},g={0,-1004,-3556},e={0,-948,-3482},gn="Tor'gan",en="Gor'mul"}
t[703]={n="Barbecued Buzzard Wings",l=40,m=33,x=2400,t=4,v=224,g={0,-6767,-3134},e={0,-6767,-3134},o={1,-7724,-3278,1,-7526,-3635,1,-8816,-3060},gn="Rigglefuzz"}
t[704]={n="Agmond's Fate",l=38,m=30,x=2900,t=3,v=604,r=4294967373,p={739},g={0,-5695,-3812},e={0,-5695,-3812},o={0,-6166,-2930,0,-6183,-3056,0,-6262,-2947},gn="Prospector Ironband"}
t[705]={n="Pearl Diving",l=37,m=30,x=3600,t=4,v=186,g={0,-6767,-3134},e={0,-6767,-3134},o={0,-12172,532,0,-12175,450,0,-12439,538},gn="Rigglefuzz"}
t[706]={n="Fiery Blaze Enchantments",l=45,m=40,x=3900,t=4,v=297,r=4294967373,g={0,-6608,-3417},e={0,-6608,-3417},o={0,-6418,-4136,0,-6789,-4131,0,-6992,-3917},gn="Sigrun Ironhew"}
t[707]={n="Ironband Wants You!",l=37,m=30,x=700,t=3,v=466,r=4294967373,g={0,-4631,-1304},e={0,-5695,-3812},gn="Prospector Stormpike",en="Prospector Ironband"}
t[709]={n="Solution to Doom",l=40,m=30,x=3200,t=2,v=1156,g={0,-7164,-3357},e={0,-7164,-3357},o={0,-6202,-3058},gn="Theldurin the Lost"}
t[710]={n="Study of the Elements: Rock",l=37,m=35,x=2900,t=1,v=2115,g={0,-6634,-2725},e={0,-6634,-2725},o={0,-6639,-2592,0,-6545,-2465,0,-6662,-2657},gn="Lotwil Veriatus"}
t[711]={n="Study of the Elements: Rock",l=39,m=35,x=3000,t=1,v=2392,p={710},g={0,-6634,-2725},e={0,-6634,-2725},o={0,-7270,-3174,0,-7156,-3063,0,-6450,-2446},gn="Lotwil Veriatus"}
t[712]={n="Study of the Elements: Rock",l=42,m=35,x=3500,t=1,v=1882,p={711},g={0,-6634,-2725},e={0,-6634,-2725},o={0,-7361,-2449,0,-7241,-2203,0,-7156,-2214},gn="Lotwil Veriatus"}
t[713]={n="Coolant Heads Prevail",l=37,m=35,x=2900,t=4,v=299,g={0,-6634,-2725},e={0,-6634,-2725},o={1,3666,-1161,1,-6782,-1250,1,-6546,-1848},gn="Lotwil Veriatus"}
t[714]={n="Gyro... What?",l=37,m=35,x=2900,t=1,v=3119,p={713},g={0,-6634,-2725},e={0,-6634,-2725},gn="Lotwil Veriatus"}
t[715]={n="Liquid Stone",l=37,m=35,x=2100,t=4,v=162,p={714},g={0,-6623,-2721},e={0,-6623,-2721},o={1,-3420,-1910,1,-3380,-1954,1,-3818,-2216},gn="Lucien Tosselwrench"}
t[716]={n="Stone Is Better than Cloth",l=42,m=35,x=2600,t=2,v=1300,p={712},g={0,-6623,-2721},e={0,-6623,-2721},gn="Lucien Tosselwrench"}
t[717]={n="Tremors of the Earth",l=50,m=40,x=6000,t=2,v=1431,r=4294967373,p={732},g={0,-6789,-3620},e={0,-6789,-3620},o={0,-6714,-4118},gn="Garek"}
t[718]={n="Mirages",l=38,m=35,x=2200,t=1,v=1639,r=4294967373,g={0,-6608,-3417},e={0,-6608,-3417},o={0,-6260,-3739},gn="Sigrun Ironhew"}
t[719]={n="A Dwarf and His Tools",l=35,m=35,x=2800,t=3,v=355,r=4294967373,g={0,-6609,-3408},e={0,-6609,-3408},o={0,-6432,-3405,0,-6405,-3169,0,-6408,-3104},gn="Prospector Ryedol"}
t[720]={n="A Sign of Hope",l=35,m=35,x=1400,t=1,v=4357,r=4294967373,g={0,-6452,-3398},e={0,-6609,-3408},gn="Crumpled Map",en="Prospector Ryedol"}
t[721]={n="A Sign of Hope",l=35,m=35,x=2800,t=1,v=3242,r=4294967373,p={720},g={0,-6609,-3408},e={0,-6065,-3022},gn="Prospector Ryedol",en="Hammertoe Grez"}
t[722]={n="Amulet of Secrets",l=40,m=35,x=3200,t=1,v=1809,r=4294967373,p={721},g={0,-6065,-3022},e={0,-6065,-3022},o={0,-6216,-3052},gn="Hammertoe Grez"}
t[723]={n="Prospect of Faith",l=40,m=35,x=2400,t=1,v=2898,r=4294967373,p={722},g={0,-6065,-3022},e={0,-6609,-3408},gn="Hammertoe Grez",en="Prospector Ryedol"}
t[724]={n="Prospect of Faith",l=40,m=35,x=3200,t=2,v=1016,r=4294967373,p={723},g={0,-6609,-3408},e={0,-4632,-1327},gn="Prospector Ryedol",en="Historian Karnik"}
t[725]={n="Passing Word of a Threat",l=40,m=35,x=1600,t=3,v=566,r=4294967373,p={724},g={0,-4632,-1327},e={0,-4620,-1325},gn="Historian Karnik",en="Advisor Belgrum",f=32}
t[726]={n="Passing Word of a Threat",l=40,m=35,x=2400,t=2,v=800,r=4294967373,p={725},g={0,-4620,-1325},e={0,-4632,-1327},gn="Advisor Belgrum",en="Historian Karnik",f=32}
t[727]={n="To Ironforge for Yagyin's Digest",l=40,m=30,x=800,t=3,v=631,r=4294967373,p={709},g={0,-7164,-3357},e={0,-4599,-1115},gn="Theldurin the Lost",en="Gerrig Bonegrip"}
t[728]={n="To the Undercity for Yagyin's Digest",l=40,m=30,x=800,t=4,v=242,r=8589934770,p={709},g={0,-7164,-3357},e={0,1529,358},gn="Theldurin the Lost",en="Keeper Bel'dugur"}
t[729]={n="The Absent Minded Prospector",l=20,m=15,x=1200,t=1,v=756,r=4294967373,p={730},g={1,6506,489},e={1,4679,602},gn="Archaeologist Hollee",en="Prospector Remtravel"}
t[730]={n="Trouble In Darkshore?",l=14,m=14,x=500,t=2,v=240,r=4294967373,g={1,9642,2608},e={1,6506,489},gn="Chief Archaeologist Greywhisker",en="Archaeologist Hollee"}
t[731]={n="The Absent Minded Prospector",l=20,m=15,x=2000,t=1,v=740,r=4294967373,p={729},g={1,4679,602},e={1,6506,489},o={1,4665,603},gn="Prospector Remtravel",en="Archaeologist Hollee"}
t[732]={n="Tremors of the Earth",l=43,m=40,x=3600,t=2,v=1138,r=4294967373,p={718},g={0,-6789,-3620},e={0,-6789,-3620},o={0,-7142,-2393},gn="Garek"}
t[733]={n="Scrounging",l=40,m=35,x=3200,t=2,v=1054,r=4294967373,p={718},g={0,-6608,-3417},e={0,-6608,-3417},o={0,-7389,-2267,0,-7388,-2312,0,-6271,-3746},gn="Sigrun Ironhew"}
t[734]={n="This Is Going to Be Hard",l=42,m=35,x=6190,t=2,v=1454,pg={712,714},g={0,-6634,-2725},e={0,-6623,-2721},gn="Lotwil Veriatus",en="Lucien Tosselwrench",f=40}
t[735]={n="The Star, the Hand and the Heart",l=44,m=30,x=5500,t=3,v=526,r=4294967373,p={727},g={0,-4599,-1115},e={0,-4599,-1115},o={1,-2406,-4174,1,-2378,-4100,0,486,-208},gn="Gerrig Bonegrip"}
t[736]={n="The Star, the Hand and the Heart",l=44,m=30,x=5500,t=2,v=889,r=8589934770,p={728},g={0,1529,358},e={0,1529,358},o={1,-2406,-4174,1,-2378,-4100,0,486,-208},gn="Keeper Bel'dugur"}
t[737]={n="Forbidden Knowledge",l=40,m=30,x=2400,t=3,v=447,p={735,736},g={0,-4599,-1115},e={0,-7164,-3357},ga={{0,-4599,-1115,"Gerrig Bonegrip"},{0,1529,358,"Keeper Bel'dugur"}},gn="Gerrig Bonegrip",en="Theldurin the Lost"}
t[738]={n="Find Agmond",l=38,m=30,x=1500,t=2,v=1415,r=4294967373,p={707},g={0,-5695,-3812},e={0,-6924,-3345},gn="Prospector Ironband",en="Battered Dwarven Skeleton"}
t[739]={n="Murdaloc",l=42,m=30,x=3500,t=3,v=793,r=4294967373,p={738},g={0,-6924,-3345},e={0,-5695,-3812},o={0,-7024,-3322,0,-7083,-3315,0,-7017,-3382},gn="Battered Dwarven Skeleton",en="Prospector Ironband"}
t[741]={n="The Absent Minded Prospector",l=20,m=15,x=1200,t=2,v=377,r=4294967373,p={731},g={1,6506,489},e={1,9642,2608},gn="Archaeologist Hollee",en="Chief Archaeologist Greywhisker"}
t[742]={n="The Ashenvale Hunt",l=20,m=20,x=150,t=2,v=383,r=8589934770,ex={235,6382},g={1,-1259,54},e={1,2311,-2555},gn="Bluff Runner Windstrider",en="Senani Thunderheart"}
t[743]={n="Dangers of the Windfury",l=8,m=5,x=700,t=2,v=141,r=8589934770,g={1,-2397,-385},e={1,-2397,-385},o={1,-2686,-1394,1,-1733,309,1,-2696,-1256},gn="Ruul Eagletalon"}
t[744]={n="Preparation for Ceremony",l=11,m=7,x=900,t=3,v=160,r=8589934770,g={1,-1264,123},e={1,-1264,123},o={1,-1126,420,1,-1016,525,1,-1136,508},gn="Eyahn Eagletalon"}
t[745]={n="Sharing the Land",l=8,m=1,x=550,t=4,v=60,r=8589934770,g={1,-2334,-393},e={1,-2334,-393},o={1,-2356,426,1,-2731,-423,1,-2792,-684},gn="Baine Bloodhoof"}
t[746]={n="Dwarven Digging",l=8,m=6,x=700,t=3,v=90,r=8589934770,g={1,-2334,-393},e={1,-2334,-393},o={1,-1981,442},gn="Baine Bloodhoof"}
t[747]={n="The Hunt Begins",l=2,m=1,x=150,t=2,v=87,r=8589934770,g={1,-2913,-258},e={1,-2913,-258},o={1,-3160,-304,1,-3054,-319,1,-3068,-530},gn="Grull Hawkwind"}
t[748]={n="Poison Water",l=5,m=4,x=450,t=2,v=155,r=32,g={1,-2341,-445},e={1,-2341,-445},o={1,-2331,-1252,1,-192,-2708,1,-2828,195},gn="Mull Thunderhorn",f=128}
t[749]={n="The Ravaged Caravan",l=8,m=5,x=550,t=1,v=948,r=8589934770,g={1,-2313,-617},e={1,-1923,-713},ga={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},gn="Morin Cloudstalker",en="Sealed Supply Crate"}
t[750]={n="The Hunt Continues",l=3,m=1,x=250,t=2,v=122,r=8589934770,p={747},g={1,-2913,-258},e={1,-2913,-258},o={1,-3415,-284,1,-3321,-176,1,-3326,-289},gn="Grull Hawkwind"}
t[751]={n="The Ravaged Caravan",l=8,m=5,x=550,t=1,v=1090,r=8589934770,p={749},g={1,-1923,-713},e={1,-2313,-617},ea={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},gn="Sealed Supply Crate",en="Morin Cloudstalker"}
t[752]={n="A Humble Task",l=2,m=1,x=100,t=1,v=314,r=8589934770,g={1,-2878,-222},e={1,-3053,-522},gn="Chief Hawkwind",en="Greatmother Hawkwind"}
t[753]={n="A Humble Task",l=3,m=1,x=250,t=2,v=197,r=8589934770,p={752},g={1,-3053,-522},e={1,-2878,-222},o={1,-3063,-531},gn="Greatmother Hawkwind",en="Chief Hawkwind"}
t[754]={n="Winterhoof Cleansing",l=6,m=4,x=550,t=1,v=458,r=32,p={748},g={1,-2341,-445},e={1,-2341,-445},o={1,-2539,-709},gn="Mull Thunderhorn",f=128}
t[755]={n="Rites of the Earthmother",l=3,m=1,x=250,t=1,v=1276,r=8589934770,p={753},g={1,-2878,-222},e={1,-3430,-139},gn="Chief Hawkwind",en="Seer Graytongue"}
t[756]={n="Thunderhorn Totem",l=7,m=4,x=650,t=2,v=208,r=32,p={754},g={1,-2341,-445},e={1,-2341,-445},o={1,-1147,275,1,-1734,-546,1,-1489,166},gn="Mull Thunderhorn",f=128}
t[757]={n="Rite of Strength",l=4,m=1,x=450,t=1,v=725,r=8589934770,p={755},g={1,-3430,-139},e={1,-2878,-222},o={1,-2940,-1256,1,-2949,-1016,1,-3044,-1225},gn="Seer Graytongue",en="Chief Hawkwind"}
t[758]={n="Thunderhorn Cleansing",l=8,m=4,x=700,t=1,v=448,r=32,p={756},g={1,-2341,-445},e={1,-2341,-445},o={1,-1829,-241},gn="Mull Thunderhorn",f=128}
t[759]={n="Wildmane Totem",l=10,m=4,x=850,t=2,v=284,r=32,p={758},g={1,-2341,-445},e={1,-2341,-445},o={1,-2331,-1252,1,-2478,-1375,1,-2488,-1292},gn="Mull Thunderhorn",f=128}
t[760]={n="Wildmane Cleansing",l=10,m=4,x=1100,t=2,v=241,r=32,p={759},g={1,-2341,-445},e={1,-2341,-445},o={1,-759,-149},gn="Mull Thunderhorn",f=128}
t[761]={n="Swoop Hunting",l=6,m=4,x=700,t=2,v=139,r=8589934770,g={1,-2305,-455},e={1,-2305,-455},o={1,-1132,-702,1,-940,-650,1,-790,-635},gn="Harken Windtotem"}
t[762]={n="An Ambassador of Evil",l=44,m=35,x=4700,t=3,v=745,r=4294967373,p={726},g={0,-4632,-1327},e={0,-4620,-1325},o={0,-6369,-3126},gn="Historian Karnik",en="Advisor Belgrum"}
t[763]={n="Rites of the Earthmother",l=5,m=1,x=350,t=1,v=399,r=8589934770,p={757},g={1,-2878,-222},e={1,-2334,-393},gn="Chief Hawkwind",en="Baine Bloodhoof"}
t[764]={n="The Venture Co.",l=10,m=5,x=650,t=4,v=87,r=8589934770,p={751},g={1,-2313,-617},e={1,-2313,-617},ga={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},ea={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},o={1,-1724,-1140,1,-1628,-1155,1,-1865,-1134},gn="Morin Cloudstalker"}
t[765]={n="Supervisor Fizsprocket",l=12,m=5,x=900,t=3,v=191,r=8589934770,p={751},g={1,-2313,-617},e={1,-2313,-617},ga={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},ea={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},o={1,-1756,-1286},gn="Morin Cloudstalker"}
t[766]={n="Mazzranache",l=8,m=5,x=700,t=4,v=39,r=8589934770,g={1,-2228,-366},e={1,-2228,-366},o={1,-1743,-540,1,-2328,-1259,1,-2240,-1362},gn="Maur Raincaller"}
t[767]={n="Rite of Vision",l=6,m=3,x=50,t=1,v=596,r=8589934770,p={763},g={1,-2334,-393},e={1,-2243,-406},gn="Baine Bloodhoof",en="Zarlman Two-Moons"}
t[768]={n="Gathering Leather",l=8,m=4,x=900,t=4,v=77,r=8589934770,g={1,-1161,53},e={1,-1161,53},o={0,-5677,57,0,-5572,-43,0,-5435,-170},gn="Veren Tallstrider",sk={393,1},f=64}
t[769]={n="Kodo Hide Bag",l=10,m=4,x=400,t=4,v=31,r=8589934770,g={1,-1161,53},e={1,-1161,53},o={0,-5677,57,0,-5572,-43,0,-5435,-170},gn="Veren Tallstrider",sk={165,10},f=64}
t[770]={n="The Demon Scarred Cloak",l=12,m=6,x=900,t=4,v=138,r=8589934770,e={1,-2336,-354},en="Skorn Whitecloud",si="Demon Scarred Cloak",f=32}
t[771]={n="Rite of Vision",l=7,m=3,x=650,t=2,v=198,r=8589934770,p={767},g={1,-2243,-406},e={1,-2243,-406},o={1,-2550,-701,1,-752,-151,1,-1840,-215},gn="Zarlman Two-Moons"}
t[772]={n="Rite of Vision",l=7,m=3,x=450,t=1,v=463,r=8589934770,p={771},g={1,-2243,-406},e={1,-1509,367},gn="Zarlman Two-Moons",en="Seer Wiserunner"}
t[773]={n="Rite of Wisdom",l=10,m=3,x=850,t=1,v=446,r=8589934770,p={772},g={1,-1509,367},e={1,-993,-1109},gn="Seer Wiserunner",en="Ancestral Spirit"}
t[775]={n="Journey into Thunder Bluff",l=10,m=3,x=400,t=1,v=470,r=8589934770,p={773},g={1,-993,-1109},e={1,-1210,-113},gn="Ancestral Spirit",en="Cairne Bloodhoof"}
t[776]={n="Rites of the Earthmother",l=14,m=3,x=1300,t=2,v=302,r=8589934770,p={775},g={1,-1210,-113},e={1,-1210,-113},o={1,-751,-675},gn="Cairne Bloodhoof"}
t[777]={n="This Is Going to Be Hard",l=42,m=35,x=6190,t=2,v=1254,p={734},g={0,-6623,-2721},e={0,-6634,-2725},gn="Lucien Tosselwrench",en="Lotwil Veriatus",f=40}
t[778]={n="This Is Going to Be Hard",l=45,m=35,x=4900,t=1,v=2152,p={777},g={0,-6634,-2725},e={0,-6634,-2725},o={0,-6649,-2726},gn="Lotwil Veriatus"}
t[780]={n="The Battleboars",l=4,m=1,x=450,t=2,v=70,r=8589934770,p={750},g={1,-2913,-258},e={1,-2913,-258},o={1,-3057,-785,1,-3297,-902,1,-2921,-773},gn="Grull Hawkwind"}
t[781]={n="Attack on Camp Narache",l=4,m=1,x=350,t=2,v=181,r=8589934770,g={1,-3105,-1201},e={1,-2878,-222},gn="Dirt-stained Map",en="Chief Hawkwind"}
t[782]={n="Broken Alliances",l=43,m=40,x=3600,t=1,v=1874,r=8589934770,g={0,-6646,-2152},e={0,-6646,-2152},o={0,-7142,-2393},gn="Gorn"}
t[783]={n="A Threat Within",l=1,m=1,x=50,t=1,v=794,r=4294967373,g={0,-8934,-137},e={0,-8903,-163},gn="Deputy Willem",en="Marshal McBride"}
t[784]={n="Vanquish the Betrayers",l=7,m=3,x=650,t=3,v=135,r=8589934770,g={1,275,-4709},e={1,275,-4709},o={1,-267,-5110,1,-189,-5098,1,-172,-4999},gn="Gar'Thok"}
t[785]={n="A Strategic Alliance",l=8,m=5,x=350,t=4,v=54,f=32}
t[786]={n="Thwarting Kolkar Aggression",l=8,m=5,x=700,t=3,v=132,r=8589934770,g={1,-775,-4830},e={1,-775,-4830},o={1,-1057,-4596,1,-918,-4482,1,-974,-4407},gn="Lar Prowltusk"}
t[787]={n="The New Horde",l=1,m=1,x=50,t=2,v=78,r=8589934770,g={1,1906,-4161},e={1,-600,-4186},gn="Eitrigg",en="Gornek"}
t[788]={n="Cutting Teeth",l=2,m=1,x=150,t=2,v=188,r=8589934770,p={787,4641},g={1,-600,-4186},e={1,-600,-4186},o={1,-415,-4280,1,-329,-4261,1,-416,-4379},gn="Gornek"}
t[789]={n="Sting of the Scorpid",l=3,m=1,x=250,t=2,v=131,r=8589934770,p={788},g={1,-600,-4186},e={1,-600,-4186},o={1,-549,-4127,1,-422,-4118,1,-299,-4383},gn="Gornek"}
t[790]={n="Sarkoth",l=5,m=1,x=450,t=1,v=239,r=8589934770,g={1,-398,-4109},e={1,-398,-4109},o={1,-547,-4104},gn="Hana'zua"}
t[791]={n="Carry Your Weight",l=7,m=4,x=650,t=2,v=177,r=8589934770,g={1,385,-4600},e={1,385,-4600},o={1,-260,-5109,1,-182,-5105,1,-96,-5099},gn="Furl Scornbrow"}
t[792]={n="Vile Familiars",l=4,m=2,x=450,t=1,v=503,r=8589934770,c=1247,g={1,-629,-4228},e={1,-629,-4228},o={1,-80,-4264,1,-186,-4369,1,-165,-4288},gn="Zureetha Fargaze",f=4}
t[793]={n="Broken Alliances",l=50,m=40,x=6000,t=3,v=717,r=8589934770,p={782},g={0,-6646,-2152},e={0,-6646,-2152},o={0,-6714,-4118},gn="Gorn"}
t[794]={n="Burning Blade Medallion",l=5,m=1,x=650,t=1,v=833,r=8589934770,p={792,1499},g={1,-629,-4228},e={1,-629,-4228},o={1,-58,-4220},gn="Zureetha Fargaze"}
t[804]={n="Sarkoth",l=5,m=1,x=100,t=2,v=124,r=8589934770,p={790},g={1,-398,-4109},e={1,-600,-4186},gn="Hana'zua",en="Gornek"}
t[805]={n="Report to Sen'jin Village",l=5,m=1,x=200,t=2,v=131,r=8589934770,p={794},g={1,-629,-4228},e={1,-826,-4921},gn="Zureetha Fargaze",en="Master Gadrin"}
t[806]={n="Dark Storms",l=12,m=4,x=900,t=2,v=250,r=8589934770,p={823},g={1,287,-4725},e={1,287,-4725},o={1,869,-4189},gn="Orgnil Soulscar"}
t[808]={n="Minshina's Skull",l=9,m=4,x=800,t=2,v=181,r=8589934770,g={1,-826,-4921},e={1,-826,-4921},o={1,-1288,-5529},gn="Master Gadrin"}
t[809]={n="Ak'Zeloth",l=13,m=4,x=450,t=2,v=264,r=8589934770,p={829},g={1,1801,-4375},e={1,256,-3694},o={1,254,-3690},gn="Neeru Fireblade",en="Ak'Zeloth"}
t[812]={n="Need for a Cure",l=9,m=7,x=1000,t=2,v=143,r=8589934770,g={1,1153,-4159},e={1,1153,-4159},o={1,1773,-4343},gn="Rhinag"}
t[815]={n="Break a Few Eggs",l=8,m=6,x=700,t=3,v=118,r=8589934770,g={1,312,-4665},e={1,312,-4665},o={1,-1128,-5131,1,-794,-5346,1,-772,-5586},gn="Cook Torka"}
t[816]={n="Lost But Not Forgotten",l=11,m=8,x=900,t=4,v=82,r=8589934770,g={1,742,-4242},e={1,742,-4242},o={1,-63,-3781,1,896,-3796,1,186,-3752},gn="Misha Tor'kren"}
t[817]={n="Practical Prey",l=8,m=5,x=700,t=2,v=167,r=8589934770,g={1,-798,-4921},e={1,-798,-4921},o={1,-1381,-5204,1,-774,-5590,1,-1607,-5312},gn="Vel'rin Fang"}
t[818]={n="A Solvent Spirit",l=7,m=5,x=650,t=2,v=171,r=8589934770,g={1,-814,-4921},e={1,-814,-4921},o={1,-161,-5341,1,-1121,-4839,1,-1147,-4728},gn="Master Vornal"}
t[819]={n="Chen's Empty Keg",l=15,m=11,x=1100,t=2,v=426,r=8589934770,g={1,-2591,-1938},e={1,-981,-3686},ga={{1,-2591,-1938,"Chen's Empty Keg"},{1,-232,-3021,"Chen's Empty Keg"},{1,-1006,-1614,"Chen's Empty Keg"},{1,-1338,-3108,"Chen's Empty Keg"}},gn="Chen's Empty Keg",en="Brewmaster Drohn"}
t[821]={n="Chen's Empty Keg",l=15,m=11,x=1400,t=2,v=262,r=8589934770,p={819},g={1,-981,-3686},e={1,-981,-3686},o={1,-644,-1726,1,-2456,-2336,1,-633,-3664},gn="Brewmaster Drohn"}
t[823]={n="Report to Orgnil",l=7,m=4,x=300,t=1,v=352,r=8589934770,g={1,-826,-4921},e={1,287,-4725},gn="Master Gadrin",en="Orgnil Soulscar"}
t[824]={n="Je'neu of the Earthen Ring",l=27,m=23,x=2200,t=3,v=379,r=8589934770,p={1918},g={1,2366,-2548},e={1,3355,1033},gn="Mastok Wrilehiss",en="Je'neu Sancrea"}
t[825]={n="From The Wreckage....",l=8,m=3,x=700,t=2,v=185,r=8589934770,p={784},g={1,275,-4709},e={1,275,-4709},o={1,-72,-5361,1,185,-5245,1,-209,-5313},gn="Gar'Thok"}
t[826]={n="Zalazane",l=10,m=4,x=850,t=3,v=94,r=8589934770,g={1,-826,-4921},e={1,-826,-4921},o={1,-1129,-5566,1,-1263,-5500,1,-1145,-5473},gn="Master Gadrin"}
t[827]={n="Skull Rock",l=12,m=4,x=900,t=1,v=486,r=8589934770,p={828},g={1,1102,-4945},e={1,1102,-4945},o={1,1496,-4746,1,894,-4732,1,1481,-4834},gn="Margoz"}
t[828]={n="Margoz",l=12,m=4,x=100,t=2,v=348,r=8589934770,p={806},g={1,287,-4725},e={1,1102,-4945},gn="Orgnil Soulscar",en="Margoz"}
t[829]={n="Neeru Fireblade",l=12,m=4,x=450,t=1,v=469,r=8589934770,p={827},g={1,1102,-4945},e={1,1801,-4375},gn="Margoz",en="Neeru Fireblade"}
t[830]={n="The Admiral's Orders",l=7,m=1,x=650,t=2,v=140,r=8589934770,e={1,275,-4709},en="Gar'Thok",si="Aged Envelope",f=32}
t[831]={n="The Admiral's Orders",l=7,m=1,x=650,t=2,v=216,r=8589934770,p={830},g={1,275,-4709},e={1,1939,-4133},gn="Gar'Thok",en="Nazgrel"}
t[832]={n="Burning Shadows",l=12,m=4,x=700,t=4,v=108,r=8589934770,e={1,1801,-4375},en="Neeru Fireblade",si="Eye of Burning Shadow",f=32}
t[833]={n="A Sacred Burial",l=10,m=7,x=650,t=2,v=190,r=8589934770,g={1,-1150,-1027},e={1,-1150,-1027},o={1,-1011,-1121,1,-1006,-1059,1,-953,-1058},gn="Lorekeeper Raintotem"}
t[834]={n="Winds in the Desert",l=9,m=7,x=800,t=1,v=402,g={1,1000,-4414},e={1,1000,-4414},o={1,902,-4619,1,666,-4502,1,648,-4581},gn="Rezlak"}
t[835]={n="Securing the Lines",l=11,m=7,x=900,t=3,v=141,p={834},g={1,1000,-4414},e={1,1000,-4414},o={1,1012,-4730,1,905,-4816,1,1013,-4814},gn="Rezlak"}
t[836]={n="Rescue OOX-09/HL!",l=48,m=43,x=5500,t=4,v=451,p={485},g={0,500,-3475},e={0,-14417,411},o={0,-109,-4620},gn="Homing Robot OOX-09/HL",en="Oglethorpe Obnoticus"}
t[837]={n="Encroachment",l=10,m=6,x=650,t=4,v=57,r=8589934770,g={1,275,-4709},e={1,275,-4709},o={1,422,-4256,1,92,-4484,1,-76,-4017},gn="Gar'Thok"}
t[838]={n="Scholomance",l=55,m=55,x=5500,t=2,v=4268,r=8589934770,p={5098},g={0,1761,-723},e={0,1752,-730},gn="High Executor Derrington",en="Apothecary Dithers",f=32}
t[840]={n="Conscript of the Horde",l=12,m=10,x=450,t=2,v=431,r=8589934770,g={1,272,-4651},e={1,303,-3686},gn="Takrin Pathseeker",en="Kargal Battlescar"}
t[842]={n="Crossroads Conscription",l=12,m=10,x=900,t=2,v=386,r=8589934770,p={840},g={1,303,-3686},e={1,-482,-2670},gn="Kargal Battlescar",en="Sergra Darkthorn"}
t[843]={n="Gann's Reclamation",l=23,m=17,x=1900,t=3,v=355,r=8589934770,g={1,-3590,-2028},e={1,-3590,-2028},o={1,-4148,-2204,1,-4069,-2184,1,-4157,-2133},gn="Gann Stonespire"}
t[844]={n="Plainstrider Menace",l=12,m=10,x=900,t=1,v=620,r=8589934770,p={860},g={1,-482,-2670},e={1,-482,-2670},o={1,-192,-2708,1,-772,-2894,1,-757,-2546},gn="Sergra Darkthorn"}
t[845]={n="The Zhevra",l=13,m=10,x=900,t=2,v=355,r=8589934770,p={844},g={1,-482,-2670},e={1,-482,-2670},o={1,-902,-2692,1,-2588,-2078,1,-930,-2575},gn="Sergra Darkthorn"}
t[846]={n="Revenge of Gann",l=26,m=17,x=2100,t=3,v=385,r=8589934770,p={843},g={1,-3590,-2028},e={1,-3590,-2028},o={1,-4062,-2358,1,-4095,-2354,1,-4054,-2412},gn="Gann Stonespire"}
t[847]={n="Guile of the Raptor",l=37,m=29,x=2900,t=1,v=3867,r=8589934770,p={702},g={0,-948,-3482},e={0,-1004,-3556},gn="Gor'mul",en="Tor'gan"}
t[848]={n="Fungal Spores",l=15,m=10,x=1100,t=2,v=316,r=8589934770,g={1,-425,-2590},e={1,-425,-2590},o={1,68,-1972,1,-1246,-2977,1,55,-1900},gn="Apothecary Helbrim"}
t[849]={n="Revenge of Gann",l=26,m=17,x=2100,t=2,v=610,r=8589934770,p={846},g={1,-3590,-2028},e={1,-3590,-2028},o={1,-4173,-2137},gn="Gann Stonespire"}
t[850]={n="Kolkar Leaders",l=16,m=11,x=900,t=2,v=468,r=8589934770,g={1,-307,-1972},e={1,-307,-1972},o={1,23,-1716},gn="Regthar Deathgate"}
t[851]={n="Verog the Dervish",l=18,m=11,x=1000,t=2,v=349,r=8589934770,p={850},g={1,-307,-1972},e={1,-307,-1972},o={1,-1205,-2758},gn="Regthar Deathgate"}
t[852]={n="Hezrul Bloodmark",l=19,m=11,x=1100,t=2,v=404,r=8589934770,p={851},g={1,-307,-1972},e={1,-307,-1972},o={1,-1167,-2042},gn="Regthar Deathgate"}
t[853]={n="Apothecary Zamah",l=15,m=10,x=800,t=3,v=171,r=8589934770,p={848},g={1,-425,-2590},e={1,-995,279},gn="Apothecary Helbrim",en="Apothecary Zamah"}
t[854]={n="Journey to the Crossroads",l=12,m=9,x=200,t=4,v=60,r=32,ex={844},g={1,-2347,-1925},e={1,-473,-2596},gn="Kirge Sternhorn",en="Thork",f=128}
t[855]={n="Centaur Bracers",l=14,m=9,x=1300,t=1,v=695,r=8589934770,g={1,-307,-1972},e={1,-307,-1972},o={1,-275,-1893,1,-347,-2140,1,-1205,-2758},gn="Regthar Deathgate"}
t[857]={n="The Tear of the Moons",l=30,m=22,x=2500,t=1,v=951,r=8589934770,g={1,-4218,-2342},e={1,-4218,-2342},o={1,-4080,-2355},gn="Feegly the Exiled"}
t[858]={n="Ignition",l=18,m=13,x=1400,t=1,v=845,g={1,1109,-3104},e={1,1109,-3104},o={1,1033,-3079},gn="Wizzlecrank's Shredder"}
t[860]={n="Sergra Darkthorn",l=10,m=10,x=100,t=2,v=163,r=8589934770,p={861},g={1,-1413,-126},e={1,-482,-2670},gn="Melor Stonehoof",en="Sergra Darkthorn"}
t[861]={n="The Hunter's Way",l=10,m=10,x=850,t=2,v=174,r=8589934770,ex={844},g={1,-2336,-354},e={1,-1413,-126},o={1,-1012,-694,1,-670,-201,1,-880,-437},gn="Skorn Whitecloud",en="Melor Stonehoof"}
t[862]={n="Dig Rat Stew",l=23,m=15,x=1900,t=4,v=143,r=8589934770,g={1,-535,-2982},e={1,-535,-2982},o={1,-4057,-2360,1,-4125,-2340,1,-4158,-2211},gn="Grub",sk={185,15},f=64}
t[863]={n="The Escape",l=18,m=13,x=1700,t=2,v=381,p={858},g={1,1109,-3104},e={1,-902,-3759},o={1,1092,-2991},gn="Wizzlecrank's Shredder",en="Sputtervalve"}
t[864]={n="Return to Apothecary Zinge",l=46,m=38,x=5000,t=2,v=1064,r=8589934770,p={654},g={1,-7187,-3839},e={0,1443,392},gn="Chief Engineer Bilgewhizzle",en="Apothecary Zinge"}
t[865]={n="Raptor Horns",l=18,m=13,x=1400,t=2,v=394,g={1,-929,-3697},e={1,-929,-3697},o={1,-1511,-2704,1,-2009,-3181,1,-1336,-1852},gn="Mebok Mizzyrix"}
end)()
;(function() local t = ns.Lib
t[866]={n="Root Samples",l=16,m=9,x=1200,t=4,v=121,g={1,-929,-3697},e={1,-929,-3697},o={1,-3388,-2249,1,-3069,-2210,1,-3029,-1855},gn="Mebok Mizzyrix",sk={182,1},f=64}
t[867]={n="Harpy Raiders",l=15,m=12,x=1100,t=2,v=307,r=8589934770,g={1,-475,-2608},e={1,-475,-2608},o={1,537,-1251,1,764,-1285,1,666,-1266},gn="Darsok Swiftdagger"}
t[868]={n="Egg Hunt",l=22,m=17,x=1800,t=4,v=187,r=8589934770,g={1,-389,-2552},e={1,-389,-2552},o={1,-3174,-1743,1,-3166,-2215,1,-3099,-1731},gn="Korran"}
t[869]={n="Raptor Thieves",l=13,m=9,x=900,t=2,v=276,r=8589934770,g={1,-436,-2639},e={1,-436,-2639},o={1,-1511,-2704,1,-2009,-3181,1,-1488,-2455},gn="Gazrog"}
t[870]={n="The Forgotten Pools",l=13,m=10,x=700,t=2,v=365,r=8589934770,p={886},g={1,-545,-2673},e={1,-545,-2673},o={1,92,-1947},gn="Tonga Runetotem"}
t[871]={n="Disrupt the Attacks",l=12,m=9,x=900,t=3,v=201,r=8589934770,g={1,-473,-2596},e={1,-473,-2596},o={1,-186,-3021,1,-198,-2957,1,-91,-2845},gn="Thork"}
t[872]={n="The Disruption Ends",l=15,m=9,x=1100,t=3,v=161,r=8589934770,p={871},g={1,-473,-2596},e={1,-473,-2596},o={1,-81,-3163,1,-42,-3385,1,-201,-3325},gn="Thork"}
t[873]={n="Isha Awak",l=27,m=10,x=2800,t=2,v=655,r=8589934770,p={874},g={1,-1351,-4048},e={1,-1351,-4048},o={1,-2026,-3815},gn="Mahren Skyseer"}
t[874]={n="Mahren Skyseer",l=27,m=9,x=550,t=3,v=431,r=8589934770,p={913},g={1,-2383,-1923},e={1,-1351,-4048},gn="Jorn Skyseer",en="Mahren Skyseer"}
t[875]={n="Harpy Lieutenants",l=16,m=12,x=1200,t=2,v=323,r=8589934770,p={867},g={1,-475,-2608},e={1,-475,-2608},o={1,667,-1260,1,552,-1262,1,547,-1397},gn="Darsok Swiftdagger"}
t[876]={n="Serena Bloodfeather",l=20,m=12,x=2000,t=2,v=360,r=8589934770,p={875},g={1,-475,-2608},e={1,-475,-2608},o={1,790,-1346},gn="Darsok Swiftdagger"}
t[877]={n="The Stagnant Oasis",l=16,m=10,x=1200,t=2,v=485,r=8589934770,p={870},g={1,-545,-2673},e={1,-545,-2673},o={1,-1276,-3012},gn="Tonga Runetotem"}
t[878]={n="Tribes at War",l=21,m=14,x=1700,t=3,v=361,r=8589934770,g={1,-2392,-1891},e={1,-2392,-1891},o={1,-1980,-2718,1,-2253,-2570,1,-2101,-2573},gn="Mangletooth"}
t[879]={n="Betrayal from Within",l=25,m=17,x=1500,t=3,v=282,r=8589934770,p={5052},g={1,-2392,-1891},e={1,-2392,-1891},o={1,-3829,-1446,1,-4013,-1811,1,-3797,-1950},gn="Mangletooth"}
t[880]={n="Altered Beings",l=16,m=10,x=1200,t=2,v=432,r=8589934770,p={877},g={1,-545,-2673},e={1,-545,-2673},o={1,-1040,-2082,1,-1275,-3036,1,-1258,-2973},gn="Tonga Runetotem"}
t[881]={n="Echeyakee",l=16,m=10,x=1500,t=2,v=434,r=8589934770,p={903},g={1,-482,-2670},e={1,-482,-2670},o={1,450,-3042},gn="Sergra Darkthorn"}
t[882]={n="Ishamuhale",l=19,m=10,x=1800,t=2,v=355,r=8589934770,p={3261},g={1,-2383,-1923},e={1,-2383,-1923},o={1,-455,-3437},gn="Jorn Skyseer"}
t[883]={n="Lakota'mani",l=22,m=10,x=1300,t=4,v=200,r=8589934770,e={1,-2383,-1923},en="Jorn Skyseer",si="Hoof of Lakota'mani",f=32}
t[884]={n="Owatanka",l=24,m=10,x=1500,t=4,v=231,r=8589934770,e={1,-2383,-1923},en="Jorn Skyseer",si="Owatanka's Tailspike",f=32}
t[885]={n="Washte Pawne",l=25,m=10,x=1500,t=4,v=231,r=8589934770,e={1,-2383,-1923},en="Jorn Skyseer",si="Washte Pawne's Feather",f=32}
t[886]={n="The Barrens Oases",l=10,m=10,x=100,t=2,v=173,r=8589934770,g={1,-1049,-304},e={1,-545,-2673},gn="Arch Druid Hamuul Runetotem",en="Tonga Runetotem"}
t[887]={n="Southsea Freebooters",l=14,m=9,x=750,t=4,v=125,g={1,-836,-3729},e={1,-836,-3729},o={1,-1735,-3780,1,-1364,-3884,1,-1596,-3882},gn="Gazlowe"}
t[888]={n="Stolen Booty",l=16,m=9,x=1200,t=3,v=184,p={892},g={1,-836,-3729},e={1,-836,-3729},o={1,-1728,-3772},gn="Gazlowe"}
t[890]={n="The Missing Shipment",l=14,m=9,x=100,t=2,v=443,p={887},g={1,-836,-3729},e={1,-986,-3797},gn="Gazlowe",en="Wharfmaster Dizzywig"}
t[891]={n="The Guns of Northwatch",l=20,m=13,x=1600,t=4,v=124,r=8589934770,g={1,-1025,-3689},e={1,-1025,-3689},o={1,-2084,-3652,1,-2111,-3520,1,-2216,-3777},gn="Captain Thalo'thas Brightsun"}
t[892]={n="The Missing Shipment",l=14,m=9,x=100,t=1,v=773,p={890},g={1,-986,-3797},e={1,-836,-3729},gn="Wharfmaster Dizzywig",en="Gazlowe"}
t[893]={n="Weapons of Choice",l=24,m=17,x=2000,t=4,v=89,r=8589934770,g={1,-2285,-1947},e={1,-2285,-1947},o={1,-3899,-1619,1,-3998,-1741,1,-4014,-1853},gn="Tatternack Steelforge"}
t[894]={n="Samophlange",l=14,m=10,x=750,t=2,v=341,g={1,-902,-3759},e={1,826,-2687},gn="Sputtervalve",en="Control Console"}
t[895]={n="WANTED: Baron Longshore",l=16,m=11,x=1200,t=3,v=281,g={1,-919,-3720},e={1,-836,-3729},o={1,-1728,-3770,1,-1571,-3884},gn="WANTED",en="Gazlowe"}
t[896]={n="Miner's Fortune",l=18,m=13,x=1700,t=4,v=71,g={1,-986,-3797},e={1,-986,-3797},o={1,1379,-3441,1,1353,-3520,1,1360,-3651},gn="Wharfmaster Dizzywig"}
t[897]={n="The Harvester",l=24,m=10,x=2400,t=3,v=369,r=8589934770,e={1,-2383,-1923},en="Jorn Skyseer",si="Harvester's Head",f=32}
t[898]={n="Free From the Hold",l=20,m=13,x=2000,t=1,v=717,r=8589934770,g={1,-2101,-3656},e={1,-1025,-3689},o={1,-1029,-3690},gn="Gilthares Firebough",en="Captain Thalo'thas Brightsun"}
t[899]={n="Consumed by Hatred",l=20,m=14,x=2000,t=2,v=341,r=8589934770,g={1,-521,-2641},e={1,-521,-2641},o={1,-1980,-2718,1,-2253,-2570,1,-2101,-2573},gn="Mankrik"}
t[900]={n="Samophlange",l=14,m=10,x=500,t=2,v=246,p={894},g={1,826,-2687},e={1,826,-2687},o={1,841,-2682,1,831,-2680},gn="Control Console"}
t[901]={n="Samophlange",l=14,m=10,x=750,t=1,v=555,p={900},g={1,826,-2687},e={1,826,-2687},o={1,910,-2732},gn="Control Console"}
t[902]={n="Samophlange",l=16,m=10,x=1200,t=2,v=483,p={901},g={1,826,-2687},e={1,-902,-3759},gn="Control Console",en="Sputtervalve"}
t[903]={n="Prowlers of the Barrens",l=15,m=10,x=1100,t=2,v=443,r=8589934770,p={845},g={1,-482,-2670},e={1,-482,-2670},o={1,-644,-1726,1,190,-1511,1,556,-2788},gn="Sergra Darkthorn"}
t[905]={n="The Angry Scytheclaws",l=17,m=10,x=1300,t=3,v=254,r=8589934770,p={881},g={1,-482,-2670},e={1,-482,-2670},o={1,-1521,-2683},gn="Sergra Darkthorn"}
t[906]={n="Betrayal from Within",l=25,m=17,x=3100,t=1,v=906,r=8589934770,p={879},g={1,-2392,-1891},e={1,-473,-2596},gn="Mangletooth",en="Thork"}
t[907]={n="Enraged Thunder Lizards",l=18,m=10,x=1700,t=1,v=969,r=8589934770,p={882},g={1,-2383,-1923},e={1,-2383,-1923},o={1,-2445,-2326,1,-2576,-2344,1,-3536,-2315},gn="Jorn Skyseer"}
t[908]={n="Amongst the Ruins",l=27,m=21,x=2800,t=3,v=431,g={1,3355,1033},gn="Je'neu Sancrea",f=32}
t[909]={n="Baron Aquanis",l=30,m=25,x=3100,t=2,v=477,e={1,3355,1033},en="Je'neu Sancrea",f=32}
t[912]={n="Stonesplinter Trogg Disguise",l=12,m=10,x=200,t=4,v=31,f=32}
t[913]={n="Cry of the Thunderhawk",l=20,m=10,x=2000,t=2,v=515,r=8589934770,p={907},g={1,-2383,-1923},e={1,-2383,-1923},o={1,-3527,-1874,1,-3691,-1847,1,-3389,-2147},gn="Jorn Skyseer"}
t[914]={n="Leaders of the Fang",l=22,m=11,x=2200,t=5,v=296,r=8589934770,p={1490},g={1,-1070,-273},e={1,-1070,-273},gn="Nara Wildmane",f=1}
t[916]={n="Webwood Venom",l=4,m=3,x=350,t=1,v=238,r=4294967373,g={1,10418,871},e={1,10418,871},o={1,10858,909,1,10728,909,1,10951,915},gn="Gilshalan Windwalker"}
t[917]={n="Webwood Egg",l=5,m=1,x=550,t=2,v=185,r=4294967373,p={916},g={1,10418,871},e={1,10418,871},o={1,10930,918},gn="Gilshalan Windwalker"}
t[918]={n="Timberling Seeds",l=7,m=4,x=650,t=2,v=289,r=4294967373,g={1,9507,714},e={1,9507,714},o={1,10853,1603,1,10626,1622,1,10717,1631},gn="Denalan"}
t[919]={n="Timberling Sprouts",l=7,m=4,x=800,t=1,v=338,r=4294967373,g={1,9507,714},e={1,9507,714},o={1,9421,770,1,9628,877,1,9532,675},gn="Denalan"}
t[920]={n="Tenaron's Summons",l=5,m=1,x=50,t=1,v=1680,r=4294967373,p={917},g={1,10418,871},e={1,10492,807},gn="Gilshalan Windwalker",en="Tenaron Stormgrip"}
t[921]={n="Crown of the Earth",l=5,m=1,x=350,t=1,v=524,r=4294967373,p={920},g={1,10492,807},e={1,10492,807},o={1,10710,762},gn="Tenaron Stormgrip"}
t[922]={n="Rellian Greenspyre",l=7,m=4,x=300,t=2,v=242,r=4294967373,p={918},g={1,9507,714},e={1,10086,2534},gn="Denalan",en="Rellian Greenspyre"}
t[923]={n="Tumors",l=9,m=4,x=1000,t=2,v=240,r=4294967373,p={922},g={1,10086,2534},e={1,10086,2534},o={1,10862,1608,1,10626,1622,1,10480,1617},gn="Rellian Greenspyre"}
t[924]={n="The Demon Seed",l=14,m=9,x=1300,t=3,v=220,r=8589934770,p={809},g={1,256,-3694},e={1,256,-3694},ga={{1,256,-3694,"Ak'Zeloth"},{1,324,-2239,"The Altar of Fire"}},o={1,324,-2239},gn="Ak'Zeloth"}
t[927]={n="The Moss-twined Heart",l=12,m=5,x=450,t=4,v=125,r=4294967373,e={1,9507,714},en="Denalan",si="Moss-twined Heart",f=32}
t[928]={n="Crown of the Earth",l=5,m=1,x=200,t=1,v=336,r=4294967373,p={921},g={1,10492,807},e={1,9737,956},gn="Tenaron Stormgrip",en="Corithras Moonrage"}
t[929]={n="Crown of the Earth",l=5,m=1,x=350,t=2,v=138,r=4294967373,p={928},g={1,9737,956},e={1,9737,956},o={1,9860,587},gn="Corithras Moonrage"}
t[930]={n="The Glowing Fruit",l=10,m=4,x=850,t=1,v=452,r=4294967373,p={918},g={1,9246,1645},e={1,9507,714},gn="Strange Fruited Plant",en="Denalan"}
t[931]={n="The Shimmering Frond",l=10,m=4,x=850,t=2,v=277,r=4294967373,p={918},g={1,10855,2052},e={1,9507,714},gn="Strange Fronded Plant",en="Denalan"}
t[932]={n="Twisted Hatred",l=8,m=4,x=650,t=1,v=347,r=4294967373,g={1,9899,985},e={1,9899,985},o={1,10118,1204,1,10126,1125},gn="Tallonkai Swiftroot"}
t[933]={n="Crown of the Earth",l=9,m=1,x=800,t=2,v=182,r=4294967373,p={929},g={1,9737,956},e={1,9737,956},o={1,9555,1655},gn="Corithras Moonrage"}
t[934]={n="Crown of the Earth",l=11,m=1,x=650,t=3,v=160,r=4294967373,ex={7383},g={1,9737,956},e={1,9737,956},o={1,9634,2524},gn="Corithras Moonrage"}
t[935]={n="Crown of the Earth",l=11,m=1,x=1100,t=1,v=550,r=4294967373,p={7383},g={1,9737,956},e={1,10173,2570},gn="Corithras Moonrage",en="Arch Druid Fandral Staghelm"}
t[936]={n="Assisting Arch Druid Runetotem",l=50,m=47,x=450,t=4,v=358,r=8589934770,ex={3762,3784},g={1,1634,-4439},e={1,-1049,-304},gn="Innkeeper Gryshka",en="Arch Druid Hamuul Runetotem"}
t[937]={n="The Enchanted Glade",l=11,m=6,x=450,t=2,v=268,r=4294967373,g={1,10665,1864},e={1,10665,1864},o={1,10518,1972,1,10387,1895,1,10646,2069},gn="Sentinel Arynia Cloudsbreak"}
t[938]={n="Mist",l=12,m=7,x=900,t=1,v=511,r=4294967373,g={1,10758,2209},e={1,10665,1864},o={1,10664,1864},gn="Mist",en="Sentinel Arynia Cloudsbreak"}
t[939]={n="Flute of Xavaric",l=54,m=49,x=43500,t=1,v=21312,r=4294967373,e={1,4009,-1311},o={1,4514,-509,1,6532,-808,1,6418,-777},en="Eridan Bluewind",si="Flute of Xavaric"}
t[940]={n="Teldrassil",l=11,m=6,x=450,t=1,v=487,r=4294967373,p={98398},g={1,10677,1931},e={1,10173,2570},gn="Oracle Tree Bark",en="Arch Druid Fandral Staghelm"}
t[941]={n="Planting the Heart",l=12,m=9,x=900,t=3,v=138,r=4294967373,p={927},g={1,9507,714},e={1,9502,721},gn="Denalan",en="Denalan's Planter",f=32}
t[942]={n="The Absent Minded Prospector",l=20,m=15,x=1600,t=2,v=545,r=4294967373,p={741},g={1,9642,2608},e={0,-3814,-838},gn="Chief Archaeologist Greywhisker",en="Archaeologist Flagongut"}
t[943]={n="The Absent Minded Prospector",l=24,m=15,x=2400,t=4,v=215,r=4294967373,p={942},g={0,-3814,-838},e={0,-3814,-838},o={0,-3529,-1849,0,-3502,-1745,0,-3674,-1350},gn="Archaeologist Flagongut"}
t[944]={n="The Master's Glaive",l=17,m=12,x=650,t=1,v=890,r=4294967373,p={948},g={1,5002,89},e={1,4569,413},ga={{1,5002,89,"Onu"},{1,4569,413,"Scrying Bowl"}},o={1,4561,420},gn="Onu",en="Scrying Bowl"}
t[945]={n="Therylune's Escape",l=18,m=10,x=1400,t=2,v=344,r=4294967373,g={1,4520,410},e={1,2677,394},o={1,4530,289},gn="Therylune",en="Therysil"}
t[947]={n="Cave Mushrooms",l=17,m=12,x=1300,t=3,v=241,r=4294967373,g={1,6428,497},e={1,6428,497},o={1,6778,-691,1,6808,-758,1,6864,-672},gn="Barithras Moonshade"}
t[948]={n="Onu",l=17,m=12,x=650,t=2,v=527,r=4294967373,p={947},g={1,6428,497},e={1,5002,89},gn="Barithras Moonshade",en="Onu"}
t[949]={n="The Twilight Camp",l=17,m=12,x=1300,t=2,v=453,r=4294967373,p={944},g={1,4569,413},e={1,4576,417},gn="Scrying Bowl",en="Twilight Tome",f=32}
t[950]={n="Return to Onu",l=17,m=12,x=950,t=1,v=2005,r=4294967373,p={949},g={1,4576,417},e={1,5002,89},gn="Twilight Tome",en="Onu"}
t[951]={n="Mathystra Relics",l=20,m=12,x=2000,t=3,v=216,r=4294967373,p={950},g={1,5002,89},e={1,5002,89},o={1,7252,-891,1,7501,-1037,1,7397,-888},gn="Onu"}
t[952]={n="Grove of the Ancients",l=17,m=6,x=900,t=4,v=104,r=4294967373,p={940},g={1,10173,2570},e={1,5002,89},gn="Arch Druid Fandral Staghelm",en="Onu"}
t[953]={n="The Fall of Ameth'Aran",l=12,m=9,x=900,t=2,v=252,r=4294967373,g={1,5725,302},e={1,5725,302},o={1,5771,106,1,5576,148},gn="Sentinel Tysha Moonblade"}
t[954]={n="Bashal'Aran",l=12,m=7,x=700,t=1,v=640,r=4294967373,g={1,6581,492},e={1,6749,49},o={1,6744,40},gn="Thundris Windweaver",en="Asterion"}
t[955]={n="Bashal'Aran",l=12,m=7,x=900,t=2,v=377,r=4294967373,p={954},g={1,6749,49},e={1,6749,49},o={1,6642,-64,1,6680,-153,1,6666,23},gn="Asterion"}
t[956]={n="Bashal'Aran",l=13,m=7,x=900,t=2,v=266,r=4294967373,p={955},g={1,6749,49},e={1,6749,49},o={1,6611,-74,1,6700,-178,1,6727,-165},gn="Asterion"}
t[957]={n="Bashal'Aran",l=13,m=7,x=700,t=3,v=141,r=4294967373,p={956},g={1,6749,49},e={1,6749,49},o={1,5634,166},gn="Asterion"}
t[958]={n="Tools of the Highborne",l=12,m=9,x=900,t=3,v=152,r=4294967373,g={1,6581,492},e={1,6581,492},o={1,5708,175,1,5607,173,1,5799,177},gn="Thundris Windweaver"}
t[959]={n="Trouble at the Docks",l=18,m=14,x=1400,t=3,v=191,g={1,-928,-3770},e={1,-928,-3770},o={1,-659,-2007},gn="Crane Operator Bigglefuzz"}
t[962]={n="Serpentbloom",l=18,m=14,x=1700,t=3,v=181,r=8589934770,g={1,-995,279},e={1,-995,279},o={1,-574,-2225,1,-576,-2321,1,-674,-2210},gn="Apothecary Zamah"}
t[963]={n="For Love Eternal",l=16,m=11,x=900,t=3,v=194,r=4294967373,g={1,6425,600},e={1,6425,600},o={1,5681,203},gn="Cerellean Whiteclaw"}
t[964]={n="Skeletal Fragments",l=57,m=55,x=45000,t=2,v=16193,r=8589934770,p={838},g={0,1752,-730},e={0,1752,-730},o={0,1393,-1528,0,1393,-1289,0,1275,-1379},gn="Apothecary Dithers"}
t[965]={n="The Tower of Althalaxx",l=18,m=13,x=700,t=1,v=661,r=4294967373,g={1,6432,384},e={1,7247,-659},gn="Sentinel Elissa Starbreeze",en="Balthule Shadowstrike"}
t[966]={n="The Tower of Althalaxx",l=18,m=13,x=1400,t=1,v=665,r=4294967373,p={965},g={1,7247,-659},e={1,7247,-659},o={1,7160,-771,1,7156,-688,1,7216,-748},gn="Balthule Shadowstrike"}
t[967]={n="The Tower of Althalaxx",l=18,m=13,x=1000,t=2,v=365,r=4294967373,p={966},g={1,7247,-659},e={1,3185,189},gn="Balthule Shadowstrike",en="Delgren the Purifier"}
t[968]={n="The Powers Below",l=18,m=10,x=2000,t=2,v=308,r=4294967373,e={0,-4599,-1115},en="Gerrig Bonegrip",si="Book: The Powers Below",f=32}
t[969]={n="Luck Be With You",l=60,m=55,x=66000,t=2,v=10680,p={6606},g={1,6721,-4713},e={1,6721,-4713},o={1,5335,-4873,1,5358,-4492,1,5123,-4850},gn="Witch Doctor Mau'ari"}
t[970]={n="The Tower of Althalaxx",l=21,m=13,x=1700,t=3,v=273,r=4294967373,p={967},g={1,3185,189},e={1,3185,189},o={1,3501,-95,1,3471,-130,1,3519,-143},gn="Delgren the Purifier"}
t[971]={n="Knowledge in the Deeps",l=23,m=18,x=2800,t=5,v=263,r=4294967373,g={0,-4599,-1115},e={0,-4599,-1115},o={1,-4922,-1832,1,-5185,-2164,1,-5140,-1919},gn="Gerrig Bonegrip",f=1}
t[973]={n="The Tower of Althalaxx",l=24,m=13,x=2000,t=1,v=944,r=4294967373,p={970},g={1,3185,189},e={1,3185,189},o={1,2340,242},gn="Delgren the Purifier"}
t[974]={n="Finding the Source",l=55,m=51,x=56500,t=1,v=23357,g={1,-7211,-611},e={1,-7211,-611},o={1,-7281,-1245,1,-7329,-1462,1,-7164,-1150},gn="Krakle"}
t[975]={n="Cache of Mau'ari",l=60,m=55,x=0,t=4,v=0,p={969},g={1,6721,-4713},e={1,6721,-4713},gn="Witch Doctor Mau'ari",f=32}
t[976]={n="Supplies to Auberdine",l=24,m=19,x=2900,t=2,v=778,r=4294967373,p={973},g={1,3179,189},e={1,3185,189},o={1,4027,-1},gn="Feero Ironhand",en="Delgren the Purifier"}
t[977]={n="Are We There, Yeti?",l=58,m=52,x=46500,t=2,v=15528,p={3783},g={1,6753,-4639},e={1,6753,-4639},o={1,6658,-5344,1,6569,-5222,1,6743,-5334},gn="Umi Rumplesnicker"}
t[978]={n="Moontouched Wildkin",l=55,m=52,x=56500,t=2,v=5220,r=4294967373,p={3661},g={1,8707,989},e={1,8707,989},o={1,6443,-3536,1,6369,-2953,1,6538,-3570},gn="Erelas Ambersky"}
t[979]={n="Find Ranshalla",l=57,m=52,x=30000,t=2,v=5999,r=4294967373,p={978},g={1,8707,989},e={1,5718,-4795},gn="Erelas Ambersky",en="Ranshalla"}
t[980]={n="The New Springs",l=55,m=51,x=28000,t=2,v=2902,p={974},g={1,-7211,-611},e={1,6396,-2537},gn="Krakle",en="Donova Snowden"}
t[981]={n="The Tower of Althalaxx",l=31,m=13,x=2500,t=3,v=389,r=4294967373,p={1143},g={1,7247,-659},e={1,3185,189},gn="Balthule Shadowstrike",en="Delgren the Purifier"}
t[982]={n="Deep Ocean, Vast Sea",l=17,m=13,x=1300,t=3,v=236,r=4294967373,p={97894},g={1,6536,446},e={1,6536,446},o={1,7076,437,1,7134,346},gn="Gorbold Steelhand"}
t[983]={n="Buzzbox 827",l=10,m=7,x=850,t=1,v=452,r=4294967373,g={1,6406,520},e={1,6313,542},o={1,7369,-424,1,5941,637,1,4380,1015},gn="Wizbang Cranktoggle",en="Buzzbox 827"}
t[984]={n="How Big a Threat?",l=14,m=10,x=750,t=1,v=705,r=4294967373,g={1,6435,363},e={1,6435,363},o={1,6818,-392,1,5980,328,1,4556,145},gn="Terenthis"}
t[985]={n="How Big a Threat?",l=14,m=10,x=1000,t=2,v=292,r=4294967373,p={984},g={1,6435,363},e={1,6435,363},o={1,5948,330,1,6023,374,1,5874,329},gn="Terenthis"}
t[986]={n="A Lost Master",l=20,m=10,x=1600,t=3,v=283,r=4294967373,p={985},g={1,6435,363},e={1,6435,363},o={1,4743,85,1,4379,539,1,7827,-1038},gn="Terenthis"}
t[990]={n="Trek to Ashenvale",l=19,m=15,x=350,t=4,v=60,r=4294967373,p={994,995},g={1,6434,368},e={1,2767,-412},gn="Sentinel Selarin",en="Raene Wolfrunner"}
t[991]={n="Raene's Cleansing",l=19,m=18,x=1500,t=1,v=1407,r=4294967373,g={1,2767,-412},e={1,3046,529},gn="Raene Wolfrunner",en="Teronis' Corpse"}
t[992]={n="Gadgetzan Water Survey",l=46,m=38,x=3100,t=3,v=694,g={1,-7139,-3683},e={1,-7139,-3683},o={1,-7219,-2912},gn="Senior Surveyor Fizzledowser"}
t[993]={n="A Lost Master",l=20,m=10,x=800,t=1,v=617,r=4294967373,p={986},g={1,6435,363},e={1,4608,-6},gn="Terenthis",en="Volcor"}
t[994]={n="Escape Through Force",l=22,m=10,x=1800,t=2,v=483,r=4294967373,p={993},ex={995},g={1,4608,-6},e={1,6435,363},o={1,4761,197},gn="Volcor",en="Terenthis"}
t[995]={n="Escape Through Stealth",l=20,m=10,x=800,t=3,v=239,r=4294967373,p={993},ex={994},g={1,4608,-6},e={1,6435,363},o={1,4622,20},gn="Volcor",en="Terenthis"}
t[997]={n="Denalan's Earth",l=5,m=4,x=200,t=2,v=177,r=4294967373,g={1,9872,959},e={1,9507,714},gn="Syral Bladeleaf",en="Denalan"}
t[999]={n="When Dreams Turn to Nightmares",l=25,m=10,x=2750,t=2,v=423,f=40}
t[1000]={n="The New Frontier",l=55,m=54,x=5500,t=1,v=18969,r=8589934770,ex={1004,1018},g={1,-1259,54},e={1,-1049,-304},gn="Bluff Runner Windstrider",en="Arch Druid Hamuul Runetotem"}
t[1001]={n="Buzzbox 411",l=12,m=7,x=1200,t=2,v=345,r=4294967373,p={983},g={1,6313,542},e={1,7084,193},o={1,5720,885,1,6768,784,1,5818,661},gn="Buzzbox 827",en="Buzzbox 411"}
t[1002]={n="Buzzbox 323",l=14,m=7,x=1000,t=3,v=184,r=4294967373,p={1001},g={1,7084,193},e={1,7260,-418},o={1,4743,85,1,6551,309,1,7754,-1030},gn="Buzzbox 411",en="Buzzbox 323"}
t[1003]={n="Buzzbox 525",l=16,m=7,x=1200,t=3,v=180,r=4294967373,p={1002},g={1,7260,-418},e={1,4815,231},o={1,4759,307,1,4755,410,1,4856,450},gn="Buzzbox 323",en="Buzzbox 525"}
t[1004]={n="The New Frontier",l=55,m=54,x=5500,t=2,v=4411,r=8589934770,ex={1000,1018},g={0,1570,215},e={1,-1049,-304},gn="Harbinger Balthazad",en="Arch Druid Hamuul Runetotem"}
t[1005]={n="What Lurks Beyond",l=20,m=10,x=1980,t=3,v=305,f=40}
t[1006]={n="What Lies Beyond",l=18,m=10,x=1702,t=3,v=262,f=40}
t[1007]={n="The Ancient Statuette",l=20,m=19,x=1200,t=1,v=657,r=4294967373,g={1,3470,847},e={1,3470,847},o={1,3880,881},gn="Talen"}
t[1008]={n="The Zoram Strand",l=19,m=14,x=1500,t=2,v=370,r=4294967373,g={1,2796,-299},e={1,2796,-299},o={1,4143,1257,1,3898,869,1,3532,1001},gn="Shindrell Swiftfire"}
t[1009]={n="Ruuzel",l=25,m=20,x=2600,t=1,v=873,r=4294967373,p={1007},g={1,3470,847},e={1,3470,847},o={1,4164,1278,1,3722,914,1,4122,1131},gn="Talen"}
t[1010]={n="Bathran's Hair",l=20,m=20,x=800,t=2,v=518,r=4294967373,g={1,3190,175},e={1,3190,175},o={1,3795,-161,1,3769,-71,1,3863,-169},gn="Orendil Broadleaf"}
t[1011]={n="Forsaken Diseases",l=29,m=24,x=2400,t=2,v=650,r=4294967373,g={1,2954,-3218},e={1,2954,-3218},o={1,1902,-2642},gn="Kayneth Stillwind"}
t[1012]={n="Insane Druids",l=32,m=24,x=3200,t=4,v=283,r=4294967373,p={1011},g={1,2954,-3218},e={1,2954,-3218},o={1,1818,-2620,1,1829,-2751,1,1877,-2796},gn="Kayneth Stillwind"}
t[1013]={n="The Book of Ur",l=26,m=16,x=2100,t=5,v=940,r=8589934770,g={0,1529,358},e={0,1529,358},gn="Keeper Bel'dugur",f=1}
t[1014]={n="Arugal Must Die",l=27,m=18,x=3300,t=5,v=1478,r=8589934770,g={0,552,1594},e={0,552,1594},gn="Dalar Dawnweaver",f=1}
t[1015]={n="The New Frontier",l=55,m=54,x=5500,t=2,v=2804,r=4294967373,ex={1047,1019},g={0,-8854,743},e={1,10173,2570},gn="Crier Goodman",en="Arch Druid Fandral Staghelm"}
t[1016]={n="Elemental Bracers",l=24,m=20,x=2000,t=1,v=1520,r=4294967373,g={1,2090,-1172},e={1,2090,-1172},gn="Sentinel Velene Starstrike"}
t[1017]={n="Mage Summoner",l=25,m=20,x=2600,t=3,v=318,r=4294967373,p={1016},g={1,2090,-1172},e={1,2090,-1172},o={1,319,-2264},gn="Sentinel Velene Starstrike"}
t[1018]={n="The New Frontier",l=55,m=54,x=5500,t=2,v=2874,r=8589934770,ex={1000,1004},g={1,1569,-4207},e={1,-1049,-304},ga={{1,1569,-4207,"Warcaller Gorlach"},{1,1655,-4356,"Warcaller Gorlach"}},gn="Warcaller Gorlach",en="Arch Druid Hamuul Runetotem"}
t[1019]={n="The New Frontier",l=55,m=54,x=5500,t=2,v=2804,r=4294967373,ex={1015,1047},g={0,-4999,-1156},e={1,10173,2570},gn="Courier Hammerfall",en="Arch Druid Fandral Staghelm"}
t[1020]={n="Orendil's Cure",l=20,m=20,x=2000,t=1,v=1946,r=4294967373,p={1010},g={1,3190,175},e={1,2682,-455},gn="Orendil Broadleaf",en="Pelturas Whitemoon"}
t[1021]={n="Vile Satyr! Dryads in Danger!",l=32,m=26,x=2600,t=2,v=782,r=4294967373,g={1,2622,447},e={1,2950,-2817},gn="Illiyana",en="Anilia"}
t[1022]={n="The Howling Vale",l=30,m=25,x=2500,t=3,v=440,r=4294967373,g={1,2636,418},e={1,2636,418},o={1,3169,-1212},gn="Sentinel Melyria Frostshadow"}
t[1023]={n="Raene's Cleansing",l=21,m=18,x=1300,t=4,v=250,r=4294967373,p={991},g={1,3046,529},e={1,2767,-412},o={1,3055,526,1,2969,534,1,3057,452},gn="Teronis' Corpse",en="Raene Wolfrunner"}
t[1024]={n="Raene's Cleansing",l=21,m=18,x=850,t=1,v=1162,r=4294967373,p={1023},g={1,2767,-412},e={1,2896,-1387},gn="Raene Wolfrunner",en="Shael'dryn"}
t[1025]={n="An Aggressive Defense",l=24,m=18,x=2000,t=4,v=154,r=4294967373,p={1023},g={1,2767,-412},e={1,2767,-412},o={1,2348,-1179,1,2229,-1397,1,2222,-1506},gn="Raene Wolfrunner"}
t[1026]={n="Raene's Cleansing",l=27,m=18,x=2200,t=1,v=995,r=4294967373,p={1024},g={1,2896,-1387},e={1,2896,-1387},o={1,3312,-1438},gn="Shael'dryn"}
t[1027]={n="Raene's Cleansing",l=28,m=18,x=2300,t=4,v=235,r=4294967373,p={1026},g={1,2896,-1387},e={1,2896,-1387},o={1,1737,-2587,1,1861,-2716,1,1845,-2819},gn="Shael'dryn"}
t[1028]={n="Raene's Cleansing",l=28,m=18,x=1700,t=1,v=2567,r=4294967373,p={1027},g={1,2896,-1387},e={1,2782,-1550},gn="Shael'dryn",en="Hidden Shrine"}
t[1029]={n="Raene's Cleansing",l=28,m=18,x=250,t=2,v=802,r=4294967373,p={1055},g={1,2896,-1387},e={1,2767,-412},gn="Shael'dryn",en="Raene Wolfrunner"}
t[1030]={n="Raene's Cleansing",l=28,m=18,x=1700,t=1,v=1374,r=4294967373,p={1029},g={1,2767,-412},e={1,1787,-1232},gn="Raene Wolfrunner",en="Krolg"}
t[1031]={n="The Branch of Cenarius",l=32,m=26,x=2600,t=3,v=571,r=4294967373,p={1021},g={1,2950,-2817},e={1,2622,447},o={1,3043,-2797,1,2808,-3003,1,2891,-2803},gn="Anilia",en="Illiyana"}
t[1032]={n="Satyr Slaying!",l=32,m=26,x=2600,t=4,v=217,r=4294967373,p={1031},g={1,2622,447},e={1,2622,447},o={1,2785,-2955,1,2731,-2950,1,2714,-3053},gn="Illiyana"}
t[1033]={n="Elune's Tear",l=22,m=20,x=1800,t=1,v=807,r=4294967373,p={1020},g={1,2682,-455},e={1,2682,-455},o={1,2899,-984,1,2888,-958,1,2870,-979},gn="Pelturas Whitemoon"}
t[1034]={n="The Ruins of Stardust",l=23,m=20,x=1900,t=2,v=779,r=4294967373,p={1033},g={1,2682,-455},e={1,2682,-455},o={1,2086,-211,1,2082,-262,1,2035,-218},gn="Pelturas Whitemoon"}
t[1035]={n="Fallen Sky Lake",l=30,m=20,x=3100,t=3,v=414,r=4294967373,p={1034},g={1,2682,-455},e={1,2682,-455},o={1,1515,-2144},gn="Pelturas Whitemoon"}
t[1036]={n="Avast Ye, Scallywag",l=60,m=55,x=6500,t=1,v=25424,g={0,-14122,473},e={0,-15024,269},gn="\"Pretty Boy\" Duncan",en="Fleet Master Firallon"}
t[1037]={n="Velinde Starsong",l=30,m=25,x=600,t=4,v=97,r=4294967373,p={1022},g={1,2636,418},e={1,9962,2285},gn="Sentinel Melyria Frostshadow",en="Thyn'tel Bladeweaver"}
t[1038]={n="Velinde's Effects",l=30,m=25,x=600,t=3,v=403,r=4294967373,p={1037},g={1,9962,2285},e={1,9962,2285},o={1,9651,2279},gn="Thyn'tel Bladeweaver"}
t[1039]={n="The Barrens Port",l=30,m=25,x=1200,t=4,v=97,r=4294967373,p={1038},g={1,9962,2285},e={1,-986,-3797},gn="Thyn'tel Bladeweaver",en="Wharfmaster Dizzywig"}
t[1040]={n="Passage to Booty Bay",l=30,m=25,x=600,t=3,v=289,r=4294967373,p={1039},g={1,-986,-3797},e={0,-14320,474},gn="Wharfmaster Dizzywig",en="Caravaneer Ruzzgot"}
t[1041]={n="The Caravan Road",l=30,m=25,x=1200,t=3,v=300,r=4294967373,p={1040},g={0,-14320,474},e={0,-10560,-1125},gn="Caravaneer Ruzzgot",en="Clerk Daltry"}
t[1042]={n="The Carevin Family",l=30,m=25,x=250,t=1,v=2328,r=4294967373,p={1041},g={0,-10560,-1125},e={0,-10599,-1200},gn="Clerk Daltry",en="Jonathan Carevin"}
t[1043]={n="The Scythe of Elune",l=30,m=25,x=2500,t=1,v=1132,r=4294967373,p={1042},g={0,-10599,-1200},e={0,-10599,-1200},o={0,-11141,-1152},gn="Jonathan Carevin"}
t[1044]={n="Answered Questions",l=30,m=25,x=3100,t=2,v=660,r=4294967373,p={1043},g={0,-10599,-1200},e={1,9962,2285},gn="Jonathan Carevin",en="Thyn'tel Bladeweaver"}
t[1045]={n="Raene's Cleansing",l=30,m=18,x=2500,t=2,v=681,r=4294967373,p={1030},g={1,1787,-1232},e={1,1787,-1232},o={1,1749,-1494,1,1624,-1460,1,1614,-1435},gn="Krolg"}
t[1046]={n="Raene's Cleansing",l=30,m=18,x=3100,t=2,v=810,r=4294967373,p={1045},g={1,1787,-1232},e={1,2767,-412},gn="Krolg",en="Raene Wolfrunner"}
t[1047]={n="The New Frontier",l=55,m=54,x=5500,t=1,v=10468,r=4294967373,ex={1015,1019},g={1,9660,2432},e={1,10173,2570},gn="Herald Moonstalker",en="Arch Druid Fandral Staghelm"}
t[1048]={n="Into The Scarlet Monastery",l=42,m=33,x=5250,t=5,v=430,r=8589934770,g={0,1288,334},e={0,1288,334},gn="Varimathras",f=3}
t[1049]={n="Compendium of the Fallen",l=38,m=28,x=3600,t=5,v=1612,r=8589934754,g={1,-1176,158},e={1,-1176,158},gn="Sage Truthseeker",f=129}
t[1050]={n="Mythology of the Titans",l=38,m=28,x=3600,t=5,v=1612,r=4294967373,g={0,-4635,-1306},e={0,-4635,-1306},gn="Librarian Mae Paledust",f=1}
t[1051]={n="Vorrel's Revenge",l=33,m=25,x=3300,t=2,v=764,r=8589934770,e={0,-3,-939},o={0,888,-122},gn="Vorrel Sengutz",en="Monika Sengutz"}
t[1052]={n="Down the Scarlet Path",l=40,m=34,x=1600,t=3,v=740,r=4294967373,p={261},g={1,215,1243},e={0,-845,-580},gn="Brother Anton",en="Raleigh the Devout"}
t[1053]={n="In the Name of the Light",l=40,m=34,x=4700,t=5,v=385,r=4294967373,p={1052},g={0,-845,-580},e={0,-845,-580},gn="Raleigh the Devout",f=3}
t[1054]={n="Culling the Threat",l=25,m=18,x=2000,t=2,v=531,r=4294967373,g={1,2767,-412},e={1,2767,-412},o={1,3278,-578,1,3338,-476},gn="Raene Wolfrunner"}
t[1055]={n="Raene's Cleansing",l=28,m=18,x=250,t=1,v=1098,r=4294967373,p={1028},g={1,2782,-1550},e={1,2896,-1387},gn="Hidden Shrine",en="Shael'dryn"}
t[1056]={n="Journey to Stonetalon Peak",l=18,m=18,x=700,t=1,v=629,r=4294967373,g={1,2785,-362},e={1,2653,1434},gn="Faldreas Goeth'Shael",en="Keeper Albagorm"}
t[1057]={n="Reclaiming the Charred Vale",l=27,m=20,x=2200,t=4,v=255,r=4294967373,p={1056},g={1,2653,1434},e={1,2653,1434},o={1,669,1499,1,898,1749,1,648,1854},gn="Keeper Albagorm"}
t[1058]={n="Jin'Zil's Forest Magic",l=26,m=20,x=2100,t=4,v=123,r=8589934770,g={1,-272,-394},e={1,-272,-394},o={1,2586,1624,1,2347,1525,1,2479,1293},gn="Witch Doctor Jin'Zil"}
t[1059]={n="Reclaiming the Charred Vale",l=27,m=20,x=2200,t=4,v=196,r=4294967373,p={1057},g={1,2653,1434},e={1,-4524,-788},gn="Keeper Albagorm",en="Falfindel Waywarder"}
t[1060]={n="Letter to Jin'Zil",l=20,m=15,x=1600,t=2,v=435,r=8589934770,p={876},g={1,-475,-2608},e={1,-272,-394},gn="Darsok Swiftdagger",en="Witch Doctor Jin'Zil"}
t[1061]={n="The Spirits of Stonetalon",l=17,m=13,x=300,t=3,v=224,r=8589934770,g={1,1915,-4227},e={1,-271,-950},gn="Zor Lonetree",en="Seereth Stonebreak"}
t[1062]={n="Goblin Invaders",l=19,m=13,x=1500,t=2,v=417,r=8589934770,p={1061},g={1,-271,-950},e={1,-271,-950},o={1,1389,87,1,1142,-311,1,1267,30},gn="Seereth Stonebreak"}
t[1063]={n="The Elder Crone",l=18,m=13,x=700,t=1,v=596,r=8589934770,p={1062},g={1,-271,-950},e={1,-1065,-212},gn="Seereth Stonebreak",en="Magatha Grimtotem"}
t[1064]={n="Forsaken Aid",l=18,m=13,x=350,t=1,v=1127,r=8589934770,p={1063},g={1,-1065,-212},e={1,-995,279},gn="Magatha Grimtotem",en="Apothecary Zamah"}
t[1065]={n="Journey to Tarren Mill",l=18,m=13,x=1400,t=2,v=539,r=8589934770,p={1064},g={1,-995,279},e={0,-7,-899},gn="Apothecary Zamah",en="Apothecary Lydon"}
t[1066]={n="Blood of Innocents",l=23,m=13,x=1900,t=2,v=671,r=8589934770,p={1065},g={0,-7,-899},e={0,-7,-899},o={0,-540,-1500,0,-504,-1373,0,-447,-1390},gn="Apothecary Lydon"}
t[1067]={n="Return to Thunder Bluff",l=23,m=13,x=1400,t=2,v=494,r=8589934770,p={1066},g={0,-7,-899},e={1,-995,279},gn="Apothecary Lydon",en="Apothecary Zamah"}
t[1068]={n="Shredding Machines",l=23,m=13,x=1900,t=4,v=183,r=8589934770,p={1062},g={1,-271,-950},e={1,-271,-950},o={1,1407,114,1,1222,199,1,1073,116},gn="Seereth Stonebreak"}
t[1069]={n="Deepmoss Spider Eggs",l=20,m=15,x=2000,t=4,v=146,g={1,-929,-3697},e={1,-929,-3697},o={1,522,660,1,1480,-533,1,545,582},gn="Mebok Mizzyrix"}
t[1070]={n="On Guard in Stonetalon",l=21,m=17,x=850,t=3,v=391,r=4294967373,g={1,2759,-312},e={1,740,321},gn="Sentinel Thenysil",en="Kaela Shadowspear"}
t[1071]={n="A Gnome's Respite",l=21,m=17,x=1700,t=2,v=590,r=4294967373,p={1085},g={1,730,340},e={1,730,340},o={1,1389,87,1,1142,-311,1,1267,30},gn="Gaxim Rustfizzle"}
t[1072]={n="An Old Colleague",l=21,m=17,x=850,t=3,v=416,r=4294967373,p={1071},g={1,730,340},e={0,-4843,-1284},gn="Gaxim Rustfizzle",en="Lomac Gearstrip"}
t[1073]={n="Ineptitude + Chemicals = Fun",l=21,m=17,x=1700,t=4,v=246,r=4294967373,p={1072},g={0,-4843,-1284},e={0,-4843,-1284},o={1,-2666,-1981,1,-2348,-2386,1,-207,-2748},gn="Lomac Gearstrip"}
t[1074]={n="Ineptitude + Chemicals = Fun",l=21,m=17,x=850,t=2,v=704,r=4294967373,p={1073},g={0,-4843,-1284},e={1,730,340},gn="Lomac Gearstrip",en="Gaxim Rustfizzle"}
t[1075]={n="A Scroll from Mauren",l=21,m=17,x=850,t=3,v=416,r=4294967373,p={1071},g={1,730,340},e={0,-8999,802},gn="Gaxim Rustfizzle",en="Collin Mauren"}
t[1076]={n="Devils in Westfall",l=21,m=17,x=1700,t=4,v=253,r=4294967373,p={1075},g={0,-8999,802},e={0,-8999,802},o={0,-10557,1845,0,-10212,1771,0,-10561,1387},gn="Collin Mauren"}
t[1077]={n="Special Delivery for Gaxim",l=21,m=17,x=850,t=2,v=704,r=4294967373,p={1076},g={0,-8999,802},e={1,730,340},gn="Collin Mauren",en="Gaxim Rustfizzle"}
t[1078]={n="Retrieval for Mauren",l=26,m=17,x=2100,t=4,v=148,r=4294967373,g={0,-8999,802},e={0,-8999,802},o={1,543,1618,1,1489,1027,1,784,1852},gn="Collin Mauren"}
t[1079]={n="Covert Ops - Alpha",l=22,m=17,x=2200,t=1,v=870,r=4294967373,pg={1077,1074},g={1,730,340},e={1,730,340},o={1,1245,18,1,1167,51},gn="Gaxim Rustfizzle"}
t[1080]={n="Covert Ops - Beta",l=22,m=17,x=2200,t=2,v=714,r=4294967373,pg={1077,1074},g={1,730,340},e={1,730,340},o={1,1018,-416},gn="Gaxim Rustfizzle"}
t[1081]={n="Reception from Tyrande",l=28,m=17,x=3400,t=3,v=305,r=4294967373,p={1082},g={1,2759,-312},e={1,9663,2525},gn="Sentinel Thenysil",en="Tyrande Whisperwind"}
t[1082]={n="Update for Sentinel Thenysil",l=22,m=17,x=850,t=2,v=627,r=4294967373,pg={1083,1084},g={1,740,321},e={1,2759,-312},gn="Kaela Shadowspear",en="Sentinel Thenysil"}
t[1083]={n="Enraged Spirits",l=26,m=20,x=2100,t=4,v=230,r=4294967373,p={1091},g={1,740,321},e={1,740,321},o={1,542,1494,1,515,1754,1,760,1755},gn="Kaela Shadowspear"}
t[1084]={n="Wounded Ancients",l=28,m=22,x=2300,t=3,v=290,r=4294967373,p={1091},g={1,740,321},e={1,740,321},o={1,855,1642,1,809,1737,1,716,1578},gn="Kaela Shadowspear"}
t[1085]={n="On Guard in Stonetalon",l=21,m=17,x=150,t=4,v=210,r=4294967373,p={1070},g={1,740,321},e={1,730,340},gn="Kaela Shadowspear",en="Gaxim Rustfizzle",f=32}
t[1086]={n="The Flying Machine Airport",l=23,m=13,x=2300,t=4,v=242,r=8589934770,p={1067},g={1,-995,279},e={1,-995,279},o={1,1436,-2,1,1435,3},gn="Apothecary Zamah"}
t[1087]={n="Cenarius' Legacy",l=25,m=20,x=1500,t=4,v=234,r=8589934770,g={1,949,1002},e={1,949,1002},o={1,2461,1489,1,2546,1502,1,2495,1407},gn="Braelyn Firehand"}
t[1088]={n="Ordanus",l=29,m=20,x=2400,t=3,v=303,r=8589934770,p={1087},g={1,949,1002},e={1,949,1002},o={1,2699,-1878},gn="Braelyn Firehand"}
t[1089]={n="The Den",l=29,m=20,x=3000,t=3,v=358,r=8589934770,p={1088},g={1,949,1002},e={1,2563,1947},ga={{1,949,1002,"Braelyn Firehand"},{1,2563,1947,"Talon Den Hoard"}},o={1,2434,1842,1,2547,1998},gn="Braelyn Firehand",en="Talon Den Hoard"}
t[1090]={n="Gerenzo's Orders",l=22,m=17,x=2200,t=1,v=907,g={1,963,-264},e={1,963,-264},o={1,963,-264},gn="Piznik"}
t[1091]={n="Kaela's Update",l=22,m=17,x=150,t=3,v=403,r=4294967373,pg={1079,1080},g={1,730,340},e={1,740,321},gn="Gaxim Rustfizzle",en="Kaela Shadowspear",f=32}
t[1092]={n="Gerenzo's Orders",l=22,m=17,x=1300,t=1,v=924,p={1090},g={1,963,-264},e={1,878,365},gn="Piznik",en="Ziz Fizziks"}
t[1093]={n="Super Reaper 6000",l=21,m=16,x=1700,t=3,v=268,p={1483},g={1,878,365},e={1,878,365},o={1,1299,-273,1,1123,-395,1,1234,28},gn="Ziz Fizziks"}
t[1094]={n="Further Instructions",l=21,m=16,x=850,t=4,v=237,p={1093},g={1,878,365},e={1,-902,-3759},gn="Ziz Fizziks",en="Sputtervalve"}
t[1095]={n="Further Instructions",l=27,m=16,x=1100,t=4,v=286,p={1094},g={1,-902,-3759},e={1,878,365},gn="Sputtervalve",en="Ziz Fizziks"}
t[1096]={n="Gerenzo Wrenchwhistle",l=27,m=16,x=2200,t=2,v=502,p={1095},g={1,878,365},e={1,878,365},o={1,1606,97,1,1608,185},gn="Ziz Fizziks"}
t[1097]={n="Elmore's Task",l=15,m=9,x=100,t=4,v=111,r=4294967373,g={0,-9259,-2243},e={0,-8387,685},ga={{0,-9259,-2243,"Verner Osgood"},{0,-9457,88,"Smith Argus"}},gn="Verner Osgood",en="Grimand Elmore"}
t[1098]={n="Deathstalkers in Shadowfang",l=25,m=18,x=2000,t=5,v=308,r=8589934770,g={0,522,1626},gn="High Executor Hadrec",en="Deathstalker Vincent",f=33}
t[1099]={n="Goblins Win!",l=1,m=1,x=0,t=4,v=0,f=32}
t[1100]={n="Lonebrow's Journal",l=34,m=29,x=1400,t=1,v=1421,r=4294967373,g={1,-4681,-1785},e={1,-4524,-788},gn="Henrig Lonebrow's Journal",en="Falfindel Waywarder"}
t[1101]={n="The Crone of the Kraul",l=34,m=29,x=3400,t=5,v=2090,r=4294967373,p={1100},g={1,-4524,-788},e={1,-4524,-788},gn="Falfindel Waywarder",f=1}
t[1102]={n="A Vengeful Fate",l=34,m=29,x=4100,t=5,v=2520,r=8589934770,g={1,-1267,141},e={1,-1267,141},gn="Auld Stonespire",f=1}
t[1104]={n="Salt Flat Venom",l=30,m=28,x=1900,t=2,v=779,g={1,-6229,-3868},e={1,-6229,-3868},o={1,-6108,-3564,1,-6162,-3577,1,-5929,-3521},gn="Fizzle Brassbolts"}
t[1105]={n="Hardened Shells",l=30,m=28,x=2500,t=1,v=840,g={1,-6229,-3872},e={1,-6229,-3872},o={1,-5572,-4049,1,-5582,-4108,1,-5729,-4237},gn="Wizzle Brassbolts"}
t[1106]={n="Martek the Exiled",l=35,m=26,x=1400,t=2,v=637,pg={1104,1105},g={1,-6229,-3868},e={0,-6763,-3129},gn="Fizzle Brassbolts",en="Martek the Exiled"}
t[1107]={n="Encrusted Tail Fins",l=35,m=28,x=3500,t=3,v=329,pg={1104,1105},g={1,-6229,-3872},e={1,-6229,-3872},o={0,-12199,649,0,-12246,681,0,-12255,728},gn="Wizzle Brassbolts"}
t[1108]={n="Indurium",l=39,m=28,x=3000,t=2,v=1262,p={1106},g={0,-6763,-3129},e={0,-6763,-3129},o={0,-6172,-2934,0,-6259,-2949,0,-6174,-3014},gn="Martek the Exiled"}
t[1109]={n="Going, Going, Guano!",l=33,m=30,x=3300,t=5,v=1980,r=8589934770,g={0,1434,405},e={0,1434,405},gn="Master Apothecary Faranell",f=1}
t[1110]={n="Rocket Car Parts",l=31,m=28,x=2500,t=2,v=807,g={1,-6233,-3856},e={1,-6233,-3856},o={1,-6166,-4276,1,-6538,-4030,1,-6282,-3557},gn="Kravel Koalbeard"}
t[1111]={n="Wharfmaster Dizzywig",l=36,m=30,x=1400,t=4,v=282,g={1,-6233,-3856},e={1,-986,-3797},gn="Kravel Koalbeard",en="Wharfmaster Dizzywig"}
t[1112]={n="Parts for Kravel",l=36,m=30,x=1400,t=4,v=277,p={1111},g={1,-986,-3797},e={1,-6233,-3856},gn="Wharfmaster Dizzywig",en="Kravel Koalbeard"}
t[1113]={n="Hearts of Zeal",l=33,m=30,x=3300,t=5,v=1478,r=8589934770,p={1109},g={0,1434,405},e={0,1434,405},gn="Master Apothecary Faranell",f=1}
t[1114]={n="Delivery to the Gnomes",l=36,m=30,x=700,t=4,v=318,p={1112},g={1,-6233,-3856},e={1,-6229,-3868},gn="Kravel Koalbeard",en="Fizzle Brassbolts",f=32}
t[1115]={n="The Rumormonger",l=36,m=30,x=1400,t=2,v=748,p={1114},g={1,-6233,-3856},e={0,-14453,501},gn="Kravel Koalbeard",en="Krazek"}
t[1116]={n="Dream Dust in the Swamp",l=36,m=30,x=3500,t=4,v=278,p={1115},g={0,-14453,501},e={0,-14453,501},o={0,-10258,-3652,0,-10371,-4149,0,-10652,-3994},gn="Krazek"}
t[1117]={n="Rumors for Kravel",l=36,m=30,x=3500,t=2,v=981,p={1116},g={0,-14453,501},e={1,-6233,-3856},gn="Krazek",en="Kravel Koalbeard"}
t[1118]={n="Back to Booty Bay",l=43,m=35,x=900,t=3,v=590,p={1117},g={1,-6233,-3856},e={0,-14453,490},gn="Kravel Koalbeard",en="Crank Fizzlebub"}
t[1119]={n="Zanzil's Mixture and a Fool's Stout",l=44,m=35,x=3800,t=2,v=997,pg={621,1118},g={0,-14453,490},e={1,-6233,-3856},gn="Crank Fizzlebub",en="Kravel Koalbeard"}
t[1120]={n="Get the Gnomes Drunk",l=44,m=35,x=350,t=4,v=171,p={1119},ex={1121},g={1,-6233,-3856},e={1,-6224,-3846},gn="Kravel Koalbeard",en="Gnome Pit Boss",f=32}
t[1121]={n="Get the Goblins Drunk",l=44,m=35,x=350,t=2,v=1480,p={1119},ex={1120},g={1,-6233,-3856},e={1,-6218,-3949},gn="Kravel Koalbeard",en="Goblin Pit Boss"}
t[1122]={n="Report Back to Fizzlebub",l=44,m=35,x=1900,t=4,v=404,p={1120,1121},g={1,-6233,-3856},e={0,-14453,490},gn="Kravel Koalbeard",en="Crank Fizzlebub"}
t[1123]={n="Rabine Saturna",l=55,m=54,x=14000,t=2,v=2868,r=8589934770,p={1000,1004,1018},g={1,-1049,-304},e={1,7797,-2574},gn="Arch Druid Hamuul Runetotem",en="Rabine Saturna"}
t[1124]={n="Wasteland",l=55,m=54,x=28000,t=2,v=3631,p={1123,6762},g={1,7797,-2574},e={1,-6398,-314},gn="Rabine Saturna",en="Layo Starstrike"}
t[1125]={n="The Spirits of Southwind",l=55,m=54,x=56500,t=1,v=10939,p={1124},g={1,-6398,-314},e={1,-6398,-314},o={1,-7142,330,1,-7254,413,1,-7256,325},gn="Layo Starstrike"}
t[1126]={n="Hive in the Tower",l=57,m=54,x=60000,t=2,v=18212,p={1125},g={1,-6398,-314},e={1,-6398,-314},o={1,-7176,441},gn="Layo Starstrike"}
t[1130]={n="Melor Sends Word",l=30,m=20,x=3630,t=1,v=1556,r=8589934770,g={1,-2383,-1923},e={1,-1413,-126},gn="Jorn Skyseer",en="Melor Stonehoof",f=8}
t[1131]={n="Steelsnap",l=30,m=20,x=2500,t=3,v=360,r=8589934770,p={1130},g={1,-1413,-126},e={1,-1413,-126},o={1,-4547,-1216},gn="Melor Stonehoof"}
t[1132]={n="Fiora Longears",l=30,m=30,x=800,t=4,v=219,r=4294967373,g={0,-3746,-802},e={1,-3613,-4464},gn="Red Jack Flint",en="Fiora Longears"}
t[1133]={n="Journey to Astranaar",l=20,m=18,x=575,t=4,v=50,r=4294967373,p={1132},g={1,-3613,-4464},e={1,2796,-299},gn="Fiora Longears",en="Shindrell Swiftfire"}
t[1134]={n="Pridewings of Stonetalon",l=21,m=18,x=1700,t=4,v=253,r=4294967373,p={1008},g={1,2796,-299},e={1,2796,-299},o={1,1731,634,1,1403,1009,1,1528,555},gn="Shindrell Swiftfire"}
t[1135]={n="Highperch Venom",l=30,m=25,x=3700,t=4,v=284,r=4294967373,g={1,-3613,-4464},e={1,-3613,-4464},o={1,-4979,-907,1,-5085,-1015,1,-5088,-929},gn="Fiora Longears"}
t[1136]={n="Frostmaw",l=37,m=26,x=4300,t=3,v=429,r=8589934770,p={1131},g={1,-1413,-126},e={1,-1413,-126},o={0,254,-267,0,234,-239},gn="Melor Stonehoof"}
t[1137]={n="News for Fizzle",l=38,m=28,x=1500,t=3,v=522,p={1108},g={0,-6763,-3129},e={1,-6229,-3868},gn="Martek the Exiled",en="Fizzle Brassbolts"}
t[1138]={n="Fruit of the Sea",l=17,m=15,x=1300,t=3,v=180,r=4294967373,g={1,6371,577},e={1,6371,577},o={1,7369,-424,1,7517,-546,1,7414,-203},gn="Gubber Blump"}
t[1139]={n="The Lost Tablets of Will",l=45,m=35,x=5750,t=5,v=2575,r=4294967373,p={762},g={0,-4620,-1325},e={0,-4620,-1325},gn="Advisor Belgrum",f=1}
t[1140]={n="The Tower of Althalaxx",l=28,m=13,x=2300,t=3,v=309,r=4294967373,p={973},g={1,3185,189},e={1,3185,189},o={1,2482,-2142,1,2806,-3005},gn="Delgren the Purifier"}
t[1141]={n="The Family and the Fishing Pole",l=14,m=10,x=1000,t=2,v=353,r=4294967373,g={1,6371,577},e={1,6371,577},o={1,6381,603},gn="Gubber Blump"}
t[1142]={n="Mortality Wanes",l=30,m=25,x=3100,t=5,v=421,r=4294967373,e={1,9760,2202},gn="Heralath Fallowbrook",en="Treshala Fallowbrook",f=1}
t[1143]={n="The Tower of Althalaxx",l=31,m=13,x=2500,t=1,v=1399,r=4294967373,p={1167},g={1,7247,-659},e={1,7247,-659},o={1,7183,-728},gn="Balthule Shadowstrike"}
t[1144]={n="Willix the Importer",l=30,m=23,x=3100,t=5,v=477,gn="Willix the Importer",f=33}
t[1145]={n="The Swarm Grows",l=33,m=29,x=1300,t=3,v=502,r=8589934770,g={1,-389,-2552},e={1,1954,-4736},gn="Korran",en="Belgrom Rockmaul"}
t[1146]={n="The Swarm Grows",l=33,m=29,x=2000,t=4,v=264,r=8589934770,p={1145},g={1,1954,-4736},e={1,-5842,-3407},gn="Belgrom Rockmaul",en="Moktar Krin"}
t[1147]={n="The Swarm Grows",l=35,m=29,x=2800,t=3,v=394,r=8589934770,p={1146},g={1,-5842,-3407},e={1,-5842,-3407},o={1,-6435,-3527,1,-6516,-3531,1,-6493,-3276},gn="Moktar Krin"}
t[1148]={n="Parts of the Swarm",l=35,m=28,x=2800,t=4,v=255,r=8589934770,e={1,-389,-2552},o={1,-6435,-3527,1,-6516,-3531,1,-6493,-3276},en="Korran",si="Cracked Silithid Carapace"}
t[1149]={n="Test of Faith",l=26,m=25,x=1100,t=3,v=419,r=8589934770,g={1,-5184,-2807},e={1,-5184,-2807},gn="Dorn Plainstalker",f=32}
t[1150]={n="Test of Endurance",l=30,m=25,x=2500,t=2,v=684,r=8589934770,p={1149},g={1,-5184,-2807},e={1,-5184,-2807},o={1,-5592,-1577},gn="Dorn Plainstalker"}
t[1151]={n="Test of Strength",l=30,m=25,x=3100,t=2,v=680,r=8589934770,p={1150},g={1,-5184,-2807},e={1,-5184,-2807},o={1,-5205,-1566},gn="Dorn Plainstalker"}
t[1152]={n="Test of Lore",l=30,m=25,x=1200,t=4,v=204,r=8589934770,p={1151},g={1,-5184,-2807},e={1,1429,-602},gn="Dorn Plainstalker",en="Braug Dimspirit"}
t[1153]={n="A New Ore Sample",l=29,m=25,x=2400,t=4,v=247,r=8589934770,p={893},g={1,-2285,-1947},e={1,-2285,-1947},o={1,-5699,-3402,1,-4621,-949,1,-4459,-1004},gn="Tatternack Steelforge"}
t[1154]={n="Test of Lore",l=30,m=25,x=1900,t=4,v=284,r=8589934770,p={1152},g={1,1429,-602},e={1,1429,-602},o={1,1814,-2658},gn="Braug Dimspirit"}
t[1159]={n="Test of Lore",l=30,m=25,x=1200,t=2,v=500,r=8589934770,p={6627},g={1,1429,-602},e={0,1459,319},gn="Braug Dimspirit",en="Parqual Fintallas"}
t[1160]={n="Test of Lore",l=36,m=25,x=2100,t=5,v=1286,r=8589934770,p={1159},g={0,1459,319},e={0,1459,319},gn="Parqual Fintallas",f=1}
t[1164]={n="To Steal From Thieves",l=36,m=27,x=2800,t=4,v=163,r=8589934770,g={0,1561,261},e={0,1561,261},o={0,-1030,-2899,0,-1048,-2817},gn="Genavie Callow"}
t[1166]={n="Overlord Mok'Morokk's Concern",l=43,m=38,x=4500,t=3,v=493,r=8589934770,g={1,-3133,-2880},e={1,-3133,-2880},o={1,-4345,-3313,1,-4328,-3005,1,-4468,-2899},gn="Overlord Mok'Morokk"}
t[1167]={n="The Tower of Althalaxx",l=28,m=13,x=550,t=3,v=303,r=4294967373,p={1140},g={1,3185,189},e={1,7247,-659},gn="Delgren the Purifier",en="Balthule Shadowstrike"}
t[1168]={n="Army of the Black Dragon",l=43,m=38,x=3600,t=4,v=405,r=8589934770,g={1,-3132,-2937},e={1,-3132,-2937},o={1,-4405,-2962,1,-4353,-3308,1,-4358,-3020},gn="Tharg"}
t[1169]={n="Identifying the Brood",l=43,m=38,x=5250,t=3,v=572,r=8589934770,g={1,-3191,-2926},e={1,-3191,-2926},o={1,-4613,-3044,1,-4611,-3150,1,-4746,-3160},gn="Draz'Zilb"}
t[1170]={n="The Brood of Onyxia",l=43,m=38,x=350,t=1,v=2117,r=8589934770,p={1169},g={1,-3191,-2926},e={1,-3133,-2880},gn="Draz'Zilb",en="Overlord Mok'Morokk"}
t[1171]={n="The Brood of Onyxia",l=43,m=38,x=350,t=1,v=4125,r=8589934770,p={1170},g={1,-3133,-2880},e={1,-3191,-2926},gn="Overlord Mok'Morokk",en="Draz'Zilb"}
t[1172]={n="The Brood of Onyxia",l=45,m=38,x=4900,t=2,v=1117,r=8589934770,p={1171},g={1,-3191,-2926},e={1,-3191,-2926},o={1,-4673,-3949,1,-4571,-3787,1,-4609,-3520},gn="Draz'Zilb"}
t[1173]={n="Challenge Overlord Mok'Morokk",l=45,m=38,x=4900,t=1,v=3603,r=8589934770,p={1172},g={1,-3133,-2880},e={1,-3191,-2926},o={1,-3132,-2886},gn="Overlord Mok'Morokk",en="Draz'Zilb"}
t[1174]={n="Gnomes Win!",l=1,m=1,x=0,t=4,v=0,f=32}
t[1175]={n="A Bump in the Road",l=33,m=28,x=2700,t=4,v=303,g={1,-6253,-4025},e={1,-6253,-4025},o={1,-6543,-3895,1,-6528,-3802,1,-5926,-3559},gn="Trackmaster Zherin"}
t[1176]={n="Load Lightening",l=30,m=29,x=1900,t=1,v=827,g={1,-6193,-3961},e={1,-6193,-3961},o={1,-6066,-4105,1,-6536,-3914,1,-5893,-4293},gn="Pozzik"}
t[1177]={n="Hungry!",l=36,m=32,x=2800,t=4,v=346,g={1,-3372,-2821},e={1,-3372,-2821},o={1,-2585,-4018,1,-2679,-4268,1,-2370,-4043},gn="Mudcrush Durtfeet"}
t[1178]={n="Goblin Sponsorship",l=37,m=29,x=700,t=4,v=151,p={1176},g={1,-6193,-3961},e={1,-836,-3729},gn="Pozzik",en="Gazlowe"}
t[1179]={n="The Brassbolts Brothers",l=30,m=28,x=2500,t=2,v=532,r=4294967373,g={0,-5065,-1289},e={1,-6229,-3872},gn="Pilot Longbeard",en="Wizzle Brassbolts"}
t[1180]={n="Goblin Sponsorship",l=37,m=29,x=700,t=4,v=284,p={1178},g={1,-836,-3729},e={0,-14298,540},gn="Gazlowe",en="Wharfmaster Lozgil"}
t[1181]={n="Goblin Sponsorship",l=37,m=29,x=300,t=1,v=2235,p={1180},g={0,-14298,540},e={0,-14439,483},gn="Wharfmaster Lozgil",en="Baron Revilgaz"}
t[1182]={n="Goblin Sponsorship",l=37,m=29,x=2900,t=4,v=357,p={1181},g={0,-14439,483},e={0,-14439,483},o={0,-12034,-544},gn="Baron Revilgaz"}
t[1183]={n="Goblin Sponsorship",l=37,m=29,x=700,t=4,v=303,p={1182},g={0,-14439,483},e={1,-6193,-3961},gn="Baron Revilgaz",en="Pozzik"}
t[1184]={n="Parts of the Swarm",l=35,m=28,x=1400,t=4,v=276,r=8589934770,p={1148},g={1,-389,-2552},e={1,1954,-4736},gn="Korran",en="Belgrom Rockmaul"}
t[1185]={n="Under the Chitin Was...",l=57,m=54,x=30000,t=3,v=4615,p={6845},g={1,7944,-2417},e={1,7944,-2417},gn="Umber",f=32}
t[1186]={n="The Eighteenth Pilot",l=37,m=29,x=300,t=4,v=278,p={1183},g={1,-6193,-3961},e={1,-6199,-3968},gn="Pozzik",en="Razzeric",f=32}
t[1187]={n="Razzeric's Tweaking",l=41,m=29,x=3312,t=4,v=443,p={1186},g={1,-6199,-3968},e={1,-6199,-3968},o={1,-4011,-3814},gn="Razzeric"}
t[1188]={n="Safety First",l=41,m=29,x=812,t=3,v=608,p={1187},g={1,-6199,-3968},e={1,-7128,-3735},gn="Razzeric",en="Shreev"}
t[1189]={n="Safety First",l=41,m=29,x=812,t=4,v=435,p={1188},g={1,-7128,-3735},e={1,-6199,-3968},gn="Shreev",en="Razzeric"}
t[1190]={n="Keeping Pace",l=41,m=29,x=1700,t=1,v=3173,p={1137},g={1,-6193,-3961},e={1,-6237,-3830},gn="Pozzik",en="Rizzle's Unguarded Plans"}
t[1194]={n="Rizzle's Schematics",l=41,m=29,x=1700,t=1,v=2267,p={1190},g={1,-6237,-3830},e={1,-6193,-3961},gn="Rizzle's Unguarded Plans",en="Pozzik"}
t[1195]={n="The Sacred Flame",l=25,m=20,x=2600,t=4,v=212,r=8589934770,g={1,-1208,-57},e={1,-1208,-57},o={1,1870,-1772},gn="Zangen Stonehoof"}
t[1196]={n="The Sacred Flame",l=29,m=20,x=600,t=4,v=208,r=8589934770,p={1195},g={1,-1208,-57},e={1,-5484,-2463},gn="Zangen Stonehoof",en="Rau Cliffrunner"}
t[1197]={n="The Sacred Flame",l=29,m=20,x=2400,t=2,v=599,r=8589934770,p={1196},g={1,-5484,-2463},e={1,-5484,-2463},o={1,-4890,-2282},gn="Rau Cliffrunner"}
t[1198]={n="In Search of Thaelrid",l=24,m=18,x=2400,t=5,v=572,g={1,10062,2352},gn="Dawnwatcher Shaedlass",en="Argent Guard Thaelrid",f=33}
t[1199]={n="Twilight Falls",l=25,m=20,x=2600,t=5,v=1114,r=4294967373,g={1,10069,2354},e={1,10069,2354},gn="Argent Guard Manados",f=1}
t[1200]={n="Blackfathom Villainy",l=27,m=18,x=3300,t=5,v=1663,r=4294967373,p={1198},e={1,10066,2344},gn="Argent Guard Thaelrid",en="Dawnwatcher Selgorm",f=1}
t[1201]={n="Theramore Spies",l=35,m=30,x=2800,t=2,v=1070,r=8589934770,g={1,-3106,-2824},e={1,-3106,-2824},o={1,-2938,-3160,1,-2826,-3032,1,-3310,-2934},gn="Nazeer Bloodpike"}
t[1202]={n="The Theramore Docks",l=35,m=30,x=2800,t=3,v=348,r=8589934770,p={1201},g={1,-3106,-2824},e={1,-3106,-2824},o={1,-3825,-4730},gn="Nazeer Bloodpike"}
t[1203]={n="Jarl Needs a Blade",l=35,m=30,x=3500,t=1,v=1750,p={1206},ex={81570},g={1,-2953,-3885},e={1,-2953,-3885},gn="\"Swamp Eye\" Jarl"}
t[1204]={n="Mudrock Soup and Bugs",l=38,m=33,x=2900,t=3,v=686,r=4294967373,p={1260},g={1,-3625,-4458},e={1,-3625,-4458},o={1,-3910,-4152,1,-4044,-4121,1,-4228,-4020},gn="Morgan Stern"}
t[1205]={n="Deadmire",l=45,m=35,x=3900,t=3,v=497,r=8589934770,g={1,-1413,-126},e={1,-1413,-126},o={1,-4019,-3537},gn="Melor Stonehoof"}
t[1206]={n="Jarl Needs Eyes",l=35,m=30,x=2800,t=2,v=767,p={1218},g={1,-2953,-3885},e={1,-2953,-3885},o={1,-2817,-2794,1,-2811,-2695,1,-2802,-2606},gn="\"Swamp Eye\" Jarl"}
t[1218]={n="Soothing Spices",l=35,m=30,x=1400,t=1,v=1540,g={1,-2953,-3885},e={1,-2953,-3885},gn="\"Swamp Eye\" Jarl"}
t[1219]={n="The Orc Report",l=35,m=30,x=700,t=2,v=1021,r=4294967373,g={1,-2941,-3886},e={1,-3683,-4391},ea={{1,-3683,-4391,"Theramore Lieutenant"},{1,-3720,-4552,"Theramore Lieutenant"},{1,-3896,-4496,"Theramore Lieutenant"}},gn="Loose Dirt",en="Theramore Lieutenant"}
t[1220]={n="Captain Vimes",l=35,m=30,x=2800,t=1,v=3733,r=4294967373,p={1219},g={1,-3683,-4391},e={1,-3735,-4556},ga={{1,-3683,-4391,"Theramore Lieutenant"},{1,-3720,-4552,"Theramore Lieutenant"},{1,-3896,-4496,"Theramore Lieutenant"}},gn="Theramore Lieutenant",en="Captain Garran Vimes"}
t[1221]={n="Blueleaf Tubers",l=26,m=20,x=2100,t=5,v=282,g={1,-929,-3697},e={1,-929,-3697},o={1,-929,-3693},gn="Mebok Mizzyrix",f=1}
t[1222]={n="Stinky's Escape",l=37,m=30,x=2900,t=2,v=876,r=4294967373,g={1,-2646,-3436},e={1,-3625,-4458},o={1,-2894,-3542},gn="\"Stinky\" Ignatz",en="Morgan Stern"}
t[1238]={n="The Lost Report",l=35,m=30,x=2100,t=1,v=1805,r=8589934770,g={1,-2941,-3886},e={1,-3106,-2824},gn="Loose Dirt",en="Nazeer Bloodpike"}
t[1239]={n="The Severed Head",l=35,m=30,x=2100,t=1,v=1954,r=8589934770,p={1238},g={1,-2941,-3886},e={1,-3106,-2824},gn="Loose Dirt",en="Nazeer Bloodpike"}
t[1240]={n="The Troll Witchdoctor",l=35,m=30,x=2800,t=2,v=999,r=8589934770,p={1239},g={1,-3106,-2824},e={0,-12347,161},gn="Nazeer Bloodpike",en="Kin'weelay"}
t[1241]={n="The Missing Diplomat",l=28,m=28,x=250,t=2,v=469,r=4294967373,p={1274},g={0,-8506,329},e={0,-8982,397},gn="Bishop DeLavey",en="Jorgen"}
t[1242]={n="The Missing Diplomat",l=28,m=28,x=250,t=1,v=948,r=4294967373,p={1241},g={0,-8982,397},e={0,-8854,576},gn="Jorgen",en="Elling Trias"}
t[1243]={n="The Missing Diplomat",l=28,m=28,x=250,t=3,v=360,r=4294967373,p={1242},g={0,-8854,576},e={0,-10331,-1123},ea={{0,-10331,-1123,"Watcher Backus"},{0,-10513,-1187,"Watcher Backus"}},gn="Elling Trias",en="Watcher Backus"}
t[1244]={n="The Missing Diplomat",l=30,m=28,x=2500,t=3,v=423,r=4294967373,p={1243},g={0,-10331,-1123},e={0,-10331,-1123},ga={{0,-10331,-1123,"Watcher Backus"},{0,-10513,-1187,"Watcher Backus"}},ea={{0,-10331,-1123,"Watcher Backus"},{0,-10513,-1187,"Watcher Backus"}},o={0,-11014,187},gn="Watcher Backus"}
t[1245]={n="The Missing Diplomat",l=30,m=28,x=250,t=4,v=159,r=4294967373,p={1244},g={0,-10331,-1123},e={0,-8854,576},ga={{0,-10331,-1123,"Watcher Backus"},{0,-10513,-1187,"Watcher Backus"}},gn="Watcher Backus",en="Elling Trias"}
t[1246]={n="The Missing Diplomat",l=31,m=28,x=250,t=2,v=1078,r=4294967373,p={1245},g={0,-8854,576},e={0,-8681,433},gn="Elling Trias",en="Dashel Stonefist"}
t[1247]={n="The Missing Diplomat",l=31,m=28,x=250,t=2,v=935,r=4294967373,p={1447},g={0,-8681,433},e={0,-8854,576},gn="Dashel Stonefist",en="Elling Trias"}
t[1248]={n="The Missing Diplomat",l=33,m=28,x=650,t=4,v=163,r=4294967373,p={1247},g={0,-8854,576},e={0,-3823,-828},gn="Elling Trias",en="Mikhail"}
t[1249]={n="The Missing Diplomat",l=33,m=28,x=1300,t=3,v=540,r=4294967373,p={1248},g={0,-3823,-828},e={0,-3823,-828},o={0,-3809,-826},gn="Mikhail"}
t[1250]={n="The Missing Diplomat",l=33,m=28,x=250,t=4,v=140,r=4294967373,p={1249},g={0,-3809,-826},e={0,-3823,-828},gn="Tapoke \"Slim\" Jahn",en="Mikhail",f=32}
t[1251]={n="The Black Shield",l=35,m=30,x=700,t=2,v=939,r=8589934770,g={1,-3735,-2531},e={1,-3149,-2887},gn="Black Shield",en="Krog"}
t[1252]={n="Lieutenant Paval Reethe",l=40,m=30,x=800,t=4,v=363,r=4294967373,p={1302,1282},g={1,-3722,-2541},e={1,-3735,-4556},gn="Theramore Guard Badge",en="Captain Garran Vimes"}
t[1253]={n="The Black Shield",l=35,m=30,x=700,t=4,v=302,r=4294967373,p={1302,1282},g={1,-3735,-2531},e={1,-3735,-4556},gn="Black Shield",en="Captain Garran Vimes"}
t[1258]={n="... and Bugs",l=40,m=33,x=3200,t=4,v=317,r=4294967373,p={1204},g={1,-3625,-4458},e={1,-3625,-4458},o={0,-9685,-4002,0,-9796,-4125,0,-9914,-4262},gn="Morgan Stern"}
t[1259]={n="Lieutenant Paval Reethe",l=40,m=30,x=300,t=4,v=165,r=4294967373,p={1252},g={1,-3735,-4556},e={1,-3717,-4547},gn="Captain Garran Vimes",en="Adjutant Tesoran",f=32}
t[1260]={n="Morgan Stern",l=38,m=33,x=700,t=3,v=505,r=4294967373,g={0,-9080,823},e={1,-3625,-4458},gn="Angus Stern",en="Morgan Stern"}
t[1261]={n="Marg Speaks",l=40,m=30,x=3200,t=4,v=201,r=8589934770,p={1240},g={0,-12343,165},e={1,-3106,-2824},o={1,-4246,-3896,1,-4390,-4138,1,-4447,-4130},gn="Bubbling Cauldron",en="Nazeer Bloodpike"}
t[1262]={n="Report to Zor",l=40,m=30,x=3200,t=3,v=483,r=8589934770,p={1261},g={1,-3106,-2824},e={1,1915,-4227},gn="Nazeer Bloodpike",en="Zor Lonetree"}
t[1264]={n="The Missing Diplomat",l=33,m=28,x=1300,t=3,v=375,r=4294967373,p={1250},g={0,-3823,-828},e={1,-3738,-4546},gn="Mikhail",en="Commander Samaul"}
t[1265]={n="The Missing Diplomat",l=35,m=28,x=250,t=3,v=442,r=4294967373,p={1264},g={1,-3738,-4546},e={1,-3757,-4462},o={1,-3465,-4120},gn="Commander Samaul",en="Archmage Tervosh"}
t[1266]={n="The Missing Diplomat",l=36,m=28,x=700,t=2,v=904,r=4294967373,p={1265},g={1,-3757,-4462},e={1,-2896,-3350},gn="Archmage Tervosh",en="Private Hendel"}
t[1267]={n="The Missing Diplomat",l=38,m=28,x=4300,t=3,v=662,r=4294967373,p={1324},g={1,-3750,-4454},e={1,-3750,-4454},gn="Lady Jaina Proudmoore",f=32}
t[1268]={n="Suspicious Hoofprints",l=35,m=30,x=1400,t=2,v=975,r=8589934770,g={1,-3701,-2535},e={1,-3149,-2887},gn="Hoofprints",en="Krog"}
t[1269]={n="Lieutenant Paval Reethe",l=37,m=30,x=700,t=1,v=1623,r=8589934770,g={1,-3722,-2541},e={1,-3149,-2887},gn="Theramore Guard Badge",en="Krog"}
t[1270]={n="Stinky's Escape",l=37,m=30,x=2900,t=3,v=651,r=8589934770,g={1,-2646,-3436},e={1,-929,-3697},o={1,-2894,-3542},gn="\"Stinky\" Ignatz",en="Mebok Mizzyrix"}
t[1271]={n="Feast at the Blue Recluse",l=37,m=30,x=0,t=4,v=0,r=4294967373,p={1222},g={0,-9080,823},e={0,-9080,823},gn="Angus Stern",f=32}
t[1273]={n="Questioning Reethe",l=37,m=30,x=3600,t=2,v=936,r=8589934770,p={1269},g={1,-3318,-3125},e={1,-3149,-2887},o={1,-3366,-3210},gn="Ogron",en="Krog"}
t[1274]={n="The Missing Diplomat",l=28,m=28,x=250,t=3,v=373,r=4294967373,g={0,-8511,860},e={0,-8506,329},gn="Thomas",en="Bishop DeLavey"}
t[1275]={n="Researching the Corruption",l=24,m=18,x=2400,t=5,v=281,r=4294967373,p={3765},g={1,6454,431},e={1,6454,431},o={1,4232,755,1,4332,883,1,4306,887},gn="Gershala Nightwhisper",f=1}
t[1276]={n="The Black Shield",l=37,m=30,x=1400,t=4,v=266,r=8589934770,pg={1273,1323},g={1,-3149,-2887},e={1,-1412,-47},gn="Krog",en="Mosarn"}
t[1282]={n="They Call Him Smiling Jim",l=35,m=30,x=250,t=1,v=2241,r=4294967373,g={1,-3646,-4448},e={1,-3735,-4556},gn="Guard Byron",en="Captain Garran Vimes"}
t[1284]={n="Suspicious Hoofprints",l=35,m=30,x=1400,t=3,v=413,r=4294967373,p={1282,1302},g={1,-3701,-2535},e={1,-3735,-4556},gn="Hoofprints",en="Captain Garran Vimes"}
t[1285]={n="Daelin's Men",l=38,m=30,x=300,t=4,v=296,r=4294967373,p={1259},g={1,-3717,-4547},e={1,-3735,-4556},gn="Adjutant Tesoran",en="Captain Garran Vimes",f=32}
t[1286]={n="The Deserters",l=38,m=30,x=2900,t=2,v=1388,r=4294967373,p={1285},g={1,-3735,-4556},e={1,-3934,-2870},gn="Captain Garran Vimes",en="Balos Jacken"}
t[1287]={n="The Deserters",l=38,m=30,x=2900,t=2,v=991,r=4294967373,p={1286},g={1,-3934,-2870},e={1,-3735,-4556},gn="Balos Jacken",en="Captain Garran Vimes"}
t[1288]={n="Vimes's Report",l=38,m=30,x=300,t=3,v=400,g={1,-3735,-4556},e={1,-3750,-4454},gn="Captain Garran Vimes",en="Lady Jaina Proudmoore"}
t[1289]={n="Vimes's Report",l=38,m=30,x=290,t=4,v=45,f=32}
t[1301]={n="James Hyal",l=35,m=30,x=700,t=4,v=181,r=4294967373,g={0,-9102,835},e={0,-3813,-837},ea={{0,-3813,-837,"Vincent Hyal"},{0,-3850,-736,"Vincent Hyal"}},gn="Connor Rivers",en="Vincent Hyal"}
t[1302]={n="James Hyal",l=35,m=30,x=700,t=3,v=453,r=4294967373,p={1301},g={0,-3813,-837},e={1,-3722,-4539},ga={{0,-3813,-837,"Vincent Hyal"},{0,-3850,-736,"Vincent Hyal"}},gn="Vincent Hyal",en="Clerk Lendry"}
t[1318]={n="Unfinished Gordok Business",l=60,m=56,x=83000,t=5,v=41839,f=1}
t[1319]={n="The Black Shield",l=35,m=30,x=250,t=2,v=1047,r=4294967373,p={1253},g={1,-3735,-4556},e={1,-3798,-4375},gn="Captain Garran Vimes",en="Caz Twosprocket"}
t[1320]={n="The Black Shield",l=35,m=30,x=1400,t=1,v=1809,r=4294967373,p={1319},g={1,-3798,-4375},e={1,-3735,-4556},gn="Caz Twosprocket",en="Captain Garran Vimes"}
t[1321]={n="The Black Shield",l=35,m=30,x=250,t=4,v=265,r=8589934770,p={1251},g={1,-3149,-2887},e={1,-3111,-2893},gn="Krog",en="Do'gol",f=32}
t[1322]={n="The Black Shield",l=37,m=30,x=2900,t=3,v=526,r=8589934770,p={1321},g={1,-3111,-2893},e={1,-3111,-2893},o={1,-4001,-2934,1,-4162,-3770,1,-3801,-3155},gn="Do'gol"}
t[1323]={n="The Black Shield",l=37,m=30,x=1400,t=4,v=302,r=8589934770,p={1322},g={1,-3111,-2893},e={1,-3149,-2887},gn="Do'gol",en="Krog",f=32}
t[1324]={n="The Missing Diplomat",l=38,m=28,x=2200,t=2,v=783,r=4294967373,p={1266},g={1,-2896,-3350},e={1,-3757,-4462},o={1,-2896,-3350},gn="Private Hendel",en="Archmage Tervosh"}
t[1338]={n="Stormpike's Order",l=14,m=9,x=1000,t=4,v=134,r=4294967373,p={1339},g={0,-4826,-2677},e={0,-8427,600},gn="Mountaineer Stormpike",en="Furen Longbeard"}
t[1339]={n="Mountaineer Stormpike's Task",l=15,m=9,x=550,t=1,v=688,r=4294967373,g={0,-5402,-2895},e={0,-4826,-2677},gn="Mountaineer Kadrell",en="Mountaineer Stormpike"}
t[1358]={n="Sample for Helbrim",l=15,m=10,x=1100,t=2,v=234,r=8589934770,p={1359},g={0,1443,392},e={1,-425,-2590},gn="Apothecary Zinge",en="Apothecary Helbrim"}
t[1359]={n="Zinge's Delivery",l=15,m=10,x=100,t=3,v=198,r=8589934770,p={3221},g={0,522,1652},e={0,1443,392},gn="Apothecary Renferrel",en="Apothecary Zinge"}
t[1360]={n="Reclaimed Treasures",l=43,m=33,x=3600,t=4,v=402,r=4294967373,g={0,-4619,-1300},e={0,-4619,-1300},o={0,-6279,-2964},gn="Krom Stoutarm"}
t[1361]={n="Regthar Deathgate",l=32,m=30,x=650,t=4,v=194,r=8589934770,g={0,-41,-957},e={1,-307,-1972},ga={{0,-41,-957,"Krusk"},{1,1939,-4133,"Nazgrel"},{1,1954,-4736,"Belgrom Rockmaul"}},gn="Krusk",en="Regthar Deathgate"}
t[1362]={n="The Kolkar of Desolace",l=32,m=30,x=650,t=4,v=109,r=8589934770,p={1361},g={1,-307,-1972},e={1,-1334,1707},gn="Regthar Deathgate",en="Felgur Twocuts"}
t[1363]={n="Mazen's Behest",l=41,m=37,x=350,t=4,v=257,r=4294967373,g={0,-8856,823},e={0,-8851,830},gn="Mazen Mac'Nadir",en="Acolyte Dellis",f=32}
t[1364]={n="Mazen's Behest",l=41,m=37,x=3300,t=4,v=137,r=4294967373,p={1363},g={0,-8851,830},e={0,-10995,-3508},o={0,-10127,-2461,0,-10176,-2545,0,-10224,-2586},gn="Acolyte Dellis",en="Watcher Mahar Ba"}
t[1365]={n="Khan Dez'hepah",l=35,m=30,x=3500,t=2,v=1019,r=8589934770,g={1,-1334,1707},e={1,-1334,1707},o={1,-796,934},gn="Felgur Twocuts"}
t[1366]={n="Centaur Bounty",l=31,m=30,x=3800,t=2,v=909,r=8589934770,p={1365},g={1,-1334,1707},e={1,-1334,1707},o={1,-1111,2903,1,-1587,850},gn="Felgur Twocuts"}
t[1367]={n="Magram Alliance",l=33,m=30,x=650,t=2,v=1189,r=8589934770,g={1,-1337,1703},e={1,-1591,863},o={1,-2346,2453,1,-1975,2581,1,-2421,2467},gn="Gurda Wildmane",en="Warug"}
t[1368]={n="Gelkis Alliance",l=33,m=30,x=650,t=1,v=1619,r=8589934770,g={1,-1337,1703},e={1,-1924,2605},o={1,-2309,2628},gn="Gurda Wildmane",en="Uthek the Wise"}
t[1369]={n="Broken Tears",l=33,m=30,x=2700,t=1,v=1708,p={1367,1386},g={1,-1591,863},e={1,-1591,863},o={1,-2335,2462,1,-2422,2424,1,-2388,2398},gn="Warug"}
t[1370]={n="Stealing Supplies",l=35,m=30,x=1400,t=1,v=1749,p={1368,1384},g={1,-1924,2605},e={1,-1924,2605},o={1,-1759,924,1,-1968,1255,1,-1856,1012},gn="Uthek the Wise"}
t[1371]={n="Gizmo for Warug",l=35,m=30,x=2100,t=1,v=1974,p={1369},g={1,-1591,863},e={1,-1591,863},gn="Warug"}
t[1372]={n="Nothing But The Truth",l=42,m=37,x=350,t=4,v=353,r=8589934770,g={0,-10358,-1538},e={0,-10351,-1528},gn="Deathstalker Zraedus",en="Apothecary Faustin",f=32}
t[1373]={n="Ongeku",l=37,m=30,x=2900,t=2,v=899,p={1370},g={1,-1924,2605},e={1,-1924,2605},o={0,-9941,-3688,0,-9971,-3657},gn="Uthek the Wise"}
t[1374]={n="Khan Jehn",l=37,m=30,x=2900,t=2,v=763,p={1373},g={1,-1924,2605},e={1,-1924,2605},o={1,-1958,1268},gn="Uthek the Wise"}
t[1375]={n="Khan Shaka",l=37,m=30,x=2900,t=3,v=638,p={1371},g={1,-1591,863},e={1,-1591,863},o={1,-2411,2413},gn="Warug"}
t[1380]={n="Khan Hratha",l=42,m=30,x=4300,t=2,v=1063,p={1374},g={1,-1924,2605},e={1,-1924,2605},o={1,-1130,2899},gn="Uthek the Wise"}
t[1381]={n="Khan Hratha",l=42,m=30,x=4300,t=3,v=566,p={1375},g={1,-1591,863},e={1,-1591,863},o={1,-1130,2899},gn="Warug"}
t[1382]={n="Strange Alliance",l=35,m=30,x=2100,t=2,v=878,r=4294967373,g={1,124,1236},e={1,-1924,2605},o={1,-1854,1118,1,-1747,1135,1,-1743,944},gn="Captain Pentigast",en="Uthek the Wise"}
t[1383]={n="Nothing But The Truth",l=42,m=37,x=4300,t=4,v=385,r=8589934770,p={1372},g={0,-10351,-1528},e={0,-10351,-1528},o={0,-9786,-3848,0,-10138,-4246,0,-10523,-4145},gn="Apothecary Faustin"}
t[1384]={n="Raid on the Kolkar",l=32,m=30,x=2600,t=2,v=954,r=4294967373,p={1382},g={1,-1924,2605},e={1,-1924,2605},o={1,-1023,911,1,-894,1026,1,-790,1013},gn="Uthek the Wise"}
t[1385]={n="Brutal Politics",l=35,m=30,x=2100,t=2,v=743,r=4294967373,g={1,124,1236},e={1,-1591,863},o={1,-2346,2453,1,-1975,2581,1,-2421,2467},gn="Captain Pentigast",en="Warug"}
t[1386]={n="Assault on the Kolkar",l=32,m=30,x=2600,t=2,v=1031,r=4294967373,p={1385},g={1,-1591,863},e={1,-1591,863},o={1,-904,1122,1,-1024,1123,1,-784,1116},gn="Warug"}
t[1387]={n="Centaur Bounty",l=31,m=30,x=3800,t=3,v=572,r=4294967373,g={1,126,1233},e={1,126,1233},o={1,-1111,2903,1,-1587,850},gn="Corporal Melkins"}
t[1388]={n="Nothing But The Truth",l=42,m=37,x=350,t=4,v=214,r=8589934770,p={1383},g={0,-10351,-1528},e={0,-10358,-1538},gn="Apothecary Faustin",en="Deathstalker Zraedus",f=32}
t[1389]={n="Draenethyst Crystals",l=35,m=30,x=2800,t=1,v=1515,g={0,-10101,-2819},e={0,-10101,-2819},o={0,-9971,-3669,0,-10032,-3520,0,-9932,-3722},gn="Magtoor"}
t[1390]={n="Oops, We Killed Them Again.",l=60,m=60,x=100,t=4,v=15,f=32}
t[1391]={n="Nothing But The Truth",l=42,m=37,x=2600,t=3,v=887,r=8589934770,p={1388},g={0,-10358,-1538},e={0,-10422,-3239},gn="Deathstalker Zraedus",en="Infiltrator Marksen"}
t[1392]={n="Noboru the Cudgel",l=39,m=29,x=2300,t=4,v=354,e={0,-10101,-2819},en="Magtoor",si="Noboru's Cudgel",f=32}
t[1393]={n="Galen's Escape",l=38,m=30,x=2900,t=2,v=1444,g={0,-9899,-3725},e={0,-10229,-3319},ga={{0,-9899,-3725,"Galen Goodward"},{0,-10229,-3319,"Galen's Strongbox"}},o={0,-10073,-3441},gn="Galen Goodward",en="Galen's Strongbox"}
t[1394]={n="Final Passage",l=36,m=25,x=4200,t=2,v=894,r=8589934770,p={6628},g={0,1459,319},e={1,-5184,-2807},gn="Parqual Fintallas",en="Dorn Plainstalker"}
t[1395]={n="Supplies for Nethergarde",l=45,m=40,x=2900,t=3,v=763,r=4294967373,p={1477},g={0,-10548,-1213},e={0,-11044,-3470},gn="Watchmaster Sorigal",en="Quartermaster Lungertz"}
t[1396]={n="Encroaching Wildlife",l=37,m=30,x=2900,t=3,v=599,r=4294967373,g={0,-10536,-2836},e={0,-10536,-2836},o={0,-10137,-3066,0,-10250,-2817,0,-10367,-2818},gn="Watcher Biggs"}
t[1398]={n="Driftwood",l=42,m=30,x=3500,t=2,v=1075,r=4294967373,p={1421},g={0,-10536,-2836},e={0,-10536,-2836},o={0,-10992,-4141,0,-10635,-4357,0,-10008,-4294},gn="Watcher Biggs"}
t[1418]={n="Neeka Bloodscar",l=35,m=30,x=1400,t=3,v=385,r=8589934770,g={0,-10465,-3318},e={0,-6672,-2241},gn="Helgrum the Swift",en="Neeka Bloodscar"}
t[1419]={n="Coyote Thieves",l=40,m=30,x=3200,t=3,v=685,r=8589934770,g={0,-6672,-2241},e={0,-6672,-2241},o={0,-6777,-3554,0,-6543,-3299,0,-6782,-3430},gn="Neeka Bloodscar"}
t[1420]={n="Report to Helgrum",l=40,m=30,x=2400,t=3,v=391,r=8589934770,p={1418},g={0,-6672,-2241},e={0,-10465,-3318},gn="Neeka Bloodscar",en="Helgrum the Swift"}
t[1421]={n="The Lost Caravan",l=35,m=30,x=2800,t=2,v=1030,r=4294967373,p={1396},g={0,-10536,-2836},e={0,-10536,-2836},o={0,-9901,-3702},gn="Watcher Biggs"}
t[1422]={n="Threat From the Sea",l=45,m=35,x=6930,t=1,v=12741,r=8589934770,p={699},g={0,-10859,-4088},e={0,-10850,-4144},gn="Tok'Kar",en="Katar",f=8}
t[1424]={n="Pool of Tears",l=43,m=38,x=4500,t=1,v=2018,r=8589934770,g={0,-10458,-3322},e={0,-10458,-3322},o={0,-10359,-3749,0,-10518,-3800,0,-10376,-3705},gn="Fel'zerul",f=16}
t[1425]={n="Deliver the Shipment",l=42,m=30,x=2600,t=2,v=1566,r=4294967373,p={1398},g={0,-10536,-2836},e={0,-11044,-3470},gn="Watcher Biggs",en="Quartermaster Lungertz"}
t[1426]={n="Threat From the Sea",l=43,m=35,x=4500,t=2,v=1161,r=8589934770,p={1422},g={0,-10850,-4144},e={0,-10850,-4144},o={0,-10856,-4241,0,-10968,-3669,0,-10981,-4145},gn="Katar"}
t[1427]={n="Threat From the Sea",l=43,m=35,x=3600,t=1,v=6880,r=8589934770,p={1426},g={0,-10850,-4144},e={0,-10859,-4088},gn="Katar",en="Tok'Kar"}
t[1428]={n="Continued Threat",l=45,m=35,x=3900,t=3,v=687,r=8589934770,p={1427},g={0,-10850,-4144},e={0,-10850,-4144},o={0,-10969,-3666,0,-10886,-3650,0,-10844,-4249},gn="Katar"}
t[1429]={n="The Atal'ai Exile",l=44,m=38,x=9500,t=2,v=1014,r=8589934770,p={1424},g={0,-10458,-3322},e={0,-464,-2874},gn="Fel'zerul",en="Atal'ai Exile"}
t[1430]={n="Fresh Meat",l=44,m=35,x=3800,t=3,v=758,r=8589934770,g={0,-10496,-3248},e={0,-10496,-3248},o={0,-10146,-4363,0,-10730,-4388,0,-10331,-4412},gn="Dar"}
t[1431]={n="Alliance Relations",l=30,m=30,x=600,t=1,v=1817,r=8589934770,g={1,1844,-4400},e={1,1782,-3997},gn="Craven Drok",en="Keldran"}
t[1432]={n="Alliance Relations",l=30,m=30,x=1200,t=3,v=346,r=8589934770,p={1431},g={1,1782,-3997},e={1,-1178,1870},gn="Keldran",en="Takata Steelblade"}
t[1433]={n="Alliance Relations",l=33,m=30,x=250,t=4,v=271,r=8589934770,p={1432},g={1,-1178,1870},e={1,-1150,1884},gn="Takata Steelblade",en="Maurin Bonesplitter",f=32}
t[1434]={n="Befouled by Satyr",l=33,m=25,x=2700,t=3,v=351,r=8589934770,p={1432},g={1,-1178,1870},e={1,-1178,1870},o={1,-61,665,1,-174,899,1,-287,893},gn="Takata Steelblade"}
t[1435]={n="The Burning of Spirits",l=33,m=25,x=2700,t=2,v=665,r=8589934770,p={1433},g={1,-1150,1884},e={1,-1150,1884},o={1,-410,1740,1,-325,1742,1,-1880,628},gn="Maurin Bonesplitter"}
t[1436]={n="Alliance Relations",l=33,m=30,x=2700,t=4,v=273,r=8589934770,pg={1434,1435},g={1,-1178,1870},e={1,1782,-3997},gn="Takata Steelblade",en="Keldran"}
t[1437]={n="Vahlarriel's Search",l=33,m=30,x=2000,t=1,v=3505,r=4294967373,g={1,98,1246},e={1,-83,1692},gn="Vahlarriel Demonslayer",en="Malem Chest"}
t[1438]={n="Vahlarriel's Search",l=33,m=30,x=2700,t=1,v=2942,r=4294967373,p={1465},g={1,98,1246},e={1,-331,1767},gn="Vahlarriel Demonslayer",en="Dalinda Malem"}
t[1439]={n="Search for Tyranis",l=33,m=30,x=2700,t=1,v=1558,r=4294967373,p={1438},g={1,-331,1767},e={1,-331,1767},o={1,-420,1850},gn="Dalinda Malem"}
t[1440]={n="Return to Vahlarriel",l=33,m=30,x=3300,t=1,v=1309,r=4294967373,p={1439},g={1,-331,1767},e={1,98,1246},o={1,-474,1612},gn="Dalinda Malem",en="Vahlarriel Demonslayer"}
t[1444]={n="Return to Fel'Zerul",l=44,m=38,x=9500,t=2,v=929,r=8589934770,p={1429},g={0,-464,-2874},e={0,-10458,-3322},gn="Atal'ai Exile",en="Fel'zerul"}
t[1445]={n="The Temple of Atal'Hakkar",l=50,m=38,x=10600,t=5,v=6516,r=8589934770,p={1444},g={0,-10458,-3322},e={0,-10458,-3322},gn="Fel'zerul",f=1}
t[1446]={n="Jammal'an the Prophet",l=53,m=38,x=12750,t=5,v=5709,g={0,-464,-2874},e={0,-464,-2874},gn="Atal'ai Exile",f=1}
t[1447]={n="The Missing Diplomat",l=31,m=28,x=1300,t=3,v=531,r=4294967373,p={1246},g={0,-8681,433},e={0,-8681,433},o={0,-8681,433},gn="Dashel Stonefist"}
t[1448]={n="In Search of The Temple",l=43,m=38,x=3600,t=4,v=317,r=4294967373,g={0,-8464,516},e={0,-8464,516},o={0,-10396,-3932,0,-10530,-3792,0,-10312,-3833},gn="Brohann Caskbelly"}
t[1449]={n="To The Hinterlands",l=43,m=38,x=1800,t=4,v=204,r=4294967373,p={1448},g={0,-8464,516},e={0,267,-2030},gn="Brohann Caskbelly",en="Falstad Wildhammer"}
t[1450]={n="Gryphon Master Talonaxe",l=43,m=38,x=900,t=1,v=3397,r=4294967373,p={1449},g={0,267,-2030},e={0,325,-1950},gn="Falstad Wildhammer",en="Gryphon Master Talonaxe"}
t[1451]={n="Rhapsody Shindigger",l=43,m=38,x=1800,t=1,v=2827,r=4294967373,p={1450},g={0,325,-1950},e={0,220,-2612},gn="Gryphon Master Talonaxe",en="Rhapsody Shindigger"}
t[1452]={n="Rhapsody's Kalimdor Kocktail",l=43,m=38,x=3600,t=4,v=465,r=4294967373,p={1451},g={0,220,-2612},e={0,220,-2612},o={1,-7724,-3278,1,-3524,2218,1,-7526,-3635},gn="Rhapsody Shindigger"}
t[1453]={n="Reclaimers' Business in Desolace",l=33,m=30,x=1300,t=2,v=1022,r=4294967373,g={0,-4681,-1267},e={1,163,1257},gn="Roetten Stonehammer",en="Kreldig Ungor"}
t[1454]={n="The Karnitol Shipwreck",l=39,m=30,x=3000,t=1,v=1608,r=4294967373,p={1453},g={1,163,1257},e={1,-461,2610},gn="Kreldig Ungor",en="Karnitol's Chest"}
t[1455]={n="The Karnitol Shipwreck",l=39,m=30,x=1500,t=2,v=1167,r=4294967373,p={1454},g={1,-461,2610},e={1,163,1257},gn="Karnitol's Chest",en="Kreldig Ungor"}
t[1456]={n="The Karnitol Shipwreck",l=39,m=30,x=3000,t=3,v=430,r=4294967373,p={1455},g={1,163,1257},e={1,163,1257},o={1,168,2937,1,173,2704,1,165,2849},gn="Kreldig Ungor"}
t[1457]={n="The Karnitol Shipwreck",l=39,m=30,x=2300,t=3,v=489,r=4294967373,p={1456},g={1,163,1257},e={0,-4681,-1267},gn="Kreldig Ungor",en="Roetten Stonehammer"}
t[1458]={n="Reagents for Reclaimers Inc.",l=33,m=30,x=2700,t=2,v=1052,r=4294967373,p={1453},g={1,163,1257},e={1,163,1257},o={1,-302,791,1,-54,662,1,-181,894},gn="Kreldig Ungor"}
t[1459]={n="Reagents for Reclaimers Inc.",l=35,m=30,x=2800,t=2,v=889,r=4294967373,p={1458},g={1,163,1257},e={1,163,1257},o={1,-1249,1862,1,-583,1602,1,-766,2014},gn="Kreldig Ungor"}
t[1465]={n="Vahlarriel's Search",l=33,m=30,x=2000,t=1,v=4553,r=4294967373,p={1437},g={1,-83,1692},e={1,98,1246},gn="Malem Chest",en="Vahlarriel Demonslayer"}
t[1466]={n="Reagents for Reclaimers Inc.",l=40,m=30,x=3200,t=3,v=446,r=4294967373,p={1459},g={1,163,1257},e={1,163,1257},o={1,-2076,1886,1,-1869,1737,1,-2004,1957},gn="Kreldig Ungor"}
t[1467]={n="Reagents for Reclaimers Inc.",l=40,m=30,x=3200,t=3,v=681,r=4294967373,p={1466},g={1,163,1257},e={0,-4681,-1267},gn="Kreldig Ungor",en="Roetten Stonehammer"}
t[1469]={n="Rhapsody's Tale",l=43,m=38,x=2700,t=4,v=402,r=4294967373,p={1452},g={0,220,-2612},e={0,-8464,516},gn="Rhapsody Shindigger",en="Brohann Caskbelly"}
t[1470]={n="Piercing the Veil",l=3,m=1,x=200,t=2,v=174,r=8589934770,c=256,ex={1485},g={0,1837,1633},e={0,1837,1633},o={0,1979,1523,0,2002,1597,0,1887,1480},gn="Venya Marthand",f=4}
t[1471]={n="The Binding",l=10,m=10,x=650,t=2,v=299,r=16,c=256,p={1473},g={0,1712,57},e={0,1712,57},o={0,1705,42,0,-8972,1044,1,1806,-4372},gn="Carendin Halgar",f=132}
t[1473]={n="Creature of the Void",l=10,m=10,x=650,t=2,v=219,r=16,c=256,p={1478},g={0,1712,57},e={0,1712,57},o={0,1802,726},gn="Carendin Halgar",f=132}
t[1474]={n="The Binding",l=20,m=20,x=1600,t=1,v=736,r=8589934770,c=256,p={1476},ex={1507},g={0,1712,57},e={0,1712,57},o={0,1705,42,0,-8972,1044,1,1806,-4373},gn="Carendin Halgar",f=4}
t[1475]={n="Into The Temple of Atal'Hakkar",l=50,m=41,x=7000,t=4,v=440,r=4294967373,p={1469},g={0,-8464,516},e={0,-8464,516},o={0,-10372,-3979,0,-10350,-3908,0,-10303,-3903},gn="Brohann Caskbelly"}
t[1477]={n="Vital Supplies",l=45,m=40,x=950,t=3,v=502,r=4294967373,g={0,-9011,877},e={0,-10548,-1213},gn="High Sorcerer Andromath",en="Watchmaster Sorigal"}
t[1478]={n="Halgar's Summons",l=10,m=10,x=200,t=1,v=428,r=8589934770,c=256,g={0,2251,249},e={0,1712,57},gn="Ageron Kargal",en="Carendin Halgar",f=4}
t[1480]={n="The Corrupter",l=33,m=25,x=1300,t=3,v=453,r=8589934770,e={1,-1150,1884},en="Maurin Bonesplitter",si="Flayed Demon Skin (old2)",f=32}
t[1481]={n="The Corrupter",l=33,m=25,x=2700,t=3,v=611,r=8589934770,p={1480},g={1,-1150,1884},e={1,-1150,1884},o={1,-299,793,1,-53,657,1,-194,768},gn="Maurin Bonesplitter"}
t[1482]={n="The Corrupter",l=35,m=25,x=2800,t=3,v=384,r=8589934770,p={1481},g={1,-1150,1884},e={1,-1150,1884},o={1,199,2988,1,254,2949,1,-16,2814},gn="Maurin Bonesplitter"}
t[1483]={n="Ziz Fizziks",l=21,m=16,x=400,t=4,v=194,g={1,-902,-3759},e={1,878,365},gn="Sputtervalve",en="Ziz Fizziks"}
t[1484]={n="The Corrupter",l=35,m=25,x=250,t=4,v=278,r=8589934770,p={1482},g={1,-1150,1884},e={1,-1178,1870},gn="Maurin Bonesplitter",en="Takata Steelblade",f=32}
t[1485]={n="Vile Familiars",l=4,m=1,x=350,t=2,v=173,r=8589934770,c=256,ex={1470},g={1,-624,-4214},e={1,-624,-4214},o={1,-80,-4264,1,-186,-4369,1,-165,-4288},gn="Ruzan",f=4}
t[1486]={n="Deviate Hides",l=17,m=13,x=1600,t=5,v=686,g={1,-797,-2037},e={1,-797,-2037},gn="Nalpak",f=1}
t[1487]={n="Deviate Eradication",l=21,m=15,x=2100,t=5,v=114,g={1,-802,-2039},e={1,-802,-2039},gn="Ebru",f=3}
t[1488]={n="The Corrupter",l=40,m=25,x=3900,t=3,v=472,r=8589934770,p={1484},g={1,-1178,1870},e={1,-1178,1870},o={1,-1874,1710,1,-1819,1673},gn="Takata Steelblade",f=2}
t[1489]={n="Hamuul Runetotem",l=16,m=12,x=300,t=3,v=175,r=8589934770,p={880},g={1,-545,-2673},e={1,-1049,-304},gn="Tonga Runetotem",en="Arch Druid Hamuul Runetotem"}
t[1490]={n="Nara Wildmane",l=16,m=12,x=100,t=4,v=151,r=8589934770,p={1489},g={1,-1049,-304},e={1,-1070,-273},gn="Arch Druid Hamuul Runetotem",en="Nara Wildmane",f=32}
t[1491]={n="Smart Drinks",l=18,m=13,x=1400,t=3,v=225,p={865},g={1,-929,-3697},e={1,-929,-3697},o={1,-669,-2209,1,-658,-2362,1,-578,-2233},gn="Mebok Mizzyrix"}
t[1492]={n="Wharfmaster Dizzywig",l=11,m=9,x=450,t=3,v=187,r=8589934770,g={1,-425,-2590},e={1,-986,-3797},gn="Apothecary Helbrim",en="Wharfmaster Dizzywig"}
t[1498]={n="Path of Defense",l=10,m=10,x=650,t=1,v=365,r=8589934770,c=1,p={1505},ex={1819},g={1,186,-3597},e={1,186,-3597},o={1,953,-4133,1,951,-4242,1,924,-4031},gn="Uzzek",f=4}
t[1499]={n="Vile Familiars",l=4,m=1,x=50,t=2,v=206,r=8589934770,c=256,p={1470,1485},g={1,-624,-4214},e={1,-629,-4228},gn="Ruzan",en="Zureetha Fargaze",f=36}
t[1500]={n="Waking Naralex",l=25,m=10,x=2750,t=2,v=423,f=40}
t[1501]={n="Creature of the Void",l=11,m=10,x=900,t=2,v=314,r=2,c=256,p={1506},g={1,1850,-4357},e={1,1850,-4357},o={1,1464,-4692},gn="Gan'rul Bloodeye",f=132}
t[1502]={n="Thun'grim Firegaze",l=10,m=10,x=200,t=1,v=343,r=8589934770,c=1,p={1498,1819},g={1,186,-3597},e={1,-438,-3176},gn="Uzzek",en="Thun'grim Firegaze",f=4}
t[1503]={n="Forged Steel",l=10,m=10,x=850,t=2,v=267,r=8589934770,c=1,p={1502},g={1,-438,-3176},e={1,-438,-3176},o={1,-188,-2955},gn="Thun'grim Firegaze",f=4}
t[1504]={n="The Binding",l=11,m=10,x=650,t=2,v=288,r=2,c=256,p={1501},g={1,1850,-4357},e={1,1850,-4357},o={1,1806,-4373,0,-8972,1044,0,1704,42},gn="Gan'rul Bloodeye",f=132}
t[1505]={n="Veteran Uzzek",l=10,m=10,x=100,t=3,v=117,r=8589934770,c=1,ex={1819},g={1,-1458,-81},e={1,186,-3597},ga={{1,-1458,-81,"Torm Ragetotem"},{1,-2348,-496,"Krang Stonehoof"},{1,311,-4828,"Tarshaw Jaggedscar"},{1,1971,-4808,"Sorek"},{1,268,-4711,"Kaplak"}},gn="Torm Ragetotem",en="Uzzek",f=4}
t[1506]={n="Gan'rul's Summons",l=10,m=10,x=200,t=2,v=242,r=8589934770,c=256,g={1,353,-4837},e={1,1850,-4357},gn="Ophek",en="Gan'rul Bloodeye",f=4}
t[1509]={n="News of Dogran",l=20,m=20,x=400,t=3,v=247,r=8589934770,c=256,p={1508},ex={1472},g={1,1718,-4200},e={1,-436,-2639},gn="Zankaja",en="Gazrog",f=4}
t[1510]={n="News of Dogran",l=20,m=20,x=800,t=2,v=442,r=8589934770,c=256,p={1509},ex={1472},g={1,-436,-2639},e={1,-181,-331},gn="Gazrog",en="Ken'zigla",f=4}
t[1511]={n="Ken'zigla's Draught",l=20,m=20,x=1600,t=2,v=508,r=8589934770,c=256,p={1510},ex={1472},g={1,-181,-331},e={1,-2392,-1899},gn="Ken'zigla",en="Grunt Logmar",f=4}
t[1512]={n="Love's Gift",l=20,m=20,x=400,t=4,v=132,r=8589934770,c=256,p={1515},ex={1472},g={1,-1623,-1765},e={1,1850,-4357},gn="Grunt Dogran",en="Gan'rul Bloodeye",f=4}
t[1513]={n="The Binding",l=20,m=20,x=1200,t=2,v=531,r=8589934770,c=256,p={1512},ex={1472},g={1,1850,-4357},e={1,1850,-4357},o={1,1806,-4374,0,-8972,1044,0,1704,41},gn="Gan'rul Bloodeye",f=4}
t[1515]={n="Dogran's Captivity",l=20,m=20,x=1200,t=1,v=961,r=8589934770,c=256,p={1511},ex={1472},g={1,-2392,-1899},e={1,-1623,-1765},gn="Grunt Logmar",en="Grunt Dogran",f=4}
t[1516]={n="Call of Earth",l=4,m=4,x=250,t=1,v=266,r=8589934770,c=64,ex={1519,92466},g={1,-630,-4205},e={1,-630,-4205},o={1,-69,-4252,1,-74,-4332,1,-132,-4278},gn="Canaga Earthcaller",f=4}
t[1517]={n="Call of Earth",l=4,m=4,x=250,t=2,v=93,r=8589934770,c=64,p={1516,1519,92466,94373},ex={1520,92467,94374},g={1,-630,-4205},e={1,-3031,-721},ea={{1,-3031,-721,"Minor Manifestation of Earth"},{1,-878,-4290,"Minor Manifestation of Earth"}},gn="Canaga Earthcaller",en="Minor Manifestation of Earth",f=4}
t[1518]={n="Call of Earth",l=4,m=4,x=450,t=2,v=69,r=8589934770,c=64,p={1517,1520,92467,94374},ex={1521,92468,94375},g={1,-3031,-721},e={1,-630,-4205},ga={{1,-3031,-721,"Minor Manifestation of Earth"},{1,-878,-4290,"Minor Manifestation of Earth"}},gn="Minor Manifestation of Earth",en="Canaga Earthcaller",f=4}
t[1519]={n="Call of Earth",l=4,m=4,x=250,t=1,v=257,r=8589934770,c=64,ex={1516,92466},g={1,-2882,-250},e={1,-2882,-250},o={1,-3055,-1223,1,-2929,-1264,1,-2862,-1027},gn="Seer Ravenfeather",f=4}
t[1520]={n="Call of Earth",l=4,m=4,x=200,t=1,v=464,r=8589934770,c=64,p={1516,1519,92466,94373},ex={1517,92467,94374},g={1,-2882,-250},e={1,-3031,-721},ea={{1,-3031,-721,"Minor Manifestation of Earth"},{1,-878,-4290,"Minor Manifestation of Earth"}},gn="Seer Ravenfeather",en="Minor Manifestation of Earth",f=4}
t[1521]={n="Call of Earth",l=4,m=4,x=450,t=1,v=373,r=8589934770,c=64,p={1517,1520,92467,94374},ex={1518,92468,94375},g={1,-3031,-721},e={1,-2882,-250},ga={{1,-3031,-721,"Minor Manifestation of Earth"},{1,-878,-4290,"Minor Manifestation of Earth"}},gn="Minor Manifestation of Earth",en="Seer Ravenfeather",f=4}
t[1522]={n="Call of Fire",l=10,m=10,x=400,t=2,v=268,r=8589934770,c=64,ex={1523,2983,2984},g={1,1921,-4213},e={1,265,-3037},gn="Searn Firewarder",en="Kranal Fiss",f=4}
t[1523]={n="Call of Fire",l=10,m=10,x=400,t=2,v=165,r=8589934770,c=64,ex={1522,2983,2984},g={1,-993,254},e={1,265,-3037},gn="Xanis Flameweaver",en="Kranal Fiss",f=4}
t[1524]={n="Call of Fire",l=11,m=10,x=650,t=1,v=616,r=8589934770,c=64,p={1522,1523,2983,2984},ex={97243},g={1,265,-3037},e={1,-270,-4001},gn="Kranal Fiss",en="Telf Joolam",f=4}
t[1525]={n="Call of Fire",l=12,m=10,x=900,t=3,v=181,r=8589934770,c=64,p={1524},g={1,-270,-4001},e={1,-270,-4001},o={1,-78,-3158,1,-3906,-1613,1,908,-4732},gn="Telf Joolam",f=4}
t[1526]={n="Call of Fire",l=13,m=10,x=1200,t=1,v=1003,r=8589934770,c=64,p={1525},g={1,-270,-4001},e={1,-244,-4022},o={1,-247,-4018},gn="Telf Joolam",en="Brazier of the Dormant Flame",f=4}
t[1527]={n="Call of Fire",l=13,m=10,x=1200,t=1,v=576,r=8589934770,c=64,p={1526},g={1,-244,-4022},e={1,265,-3037},gn="Brazier of the Dormant Flame",en="Kranal Fiss",f=4}
t[1528]={n="Call of Water",l=20,m=20,x=800,t=3,v=239,r=8589934770,c=64,ex={1529,2985,2986},g={1,1921,-4213},e={1,-1345,-4048},gn="Searn Firewarder",en="Islen Waterseer",f=4}
t[1529]={n="Call of Water",l=20,m=20,x=800,t=3,v=185,r=8589934770,c=64,ex={1528,2985,2986},g={1,-993,254},e={1,-1345,-4048},gn="Xanis Flameweaver",en="Islen Waterseer",f=4}
t[1530]={n="Call of Water",l=22,m=20,x=450,t=4,v=216,r=8589934770,c=64,p={1528,1529,2985,2986},g={1,-1345,-4048},e={1,-3618,-1777},gn="Islen Waterseer",en="Brine",f=4}
t[1531]={n="Call of Air",l=30,m=30,x=2500,t=2,v=559,r=8589934770,c=64,ex={1532,96136},g={1,1921,-4213},e={1,-5218,-2789},gn="Searn Firewarder",en="Prate Cloudseer",f=4}
t[1532]={n="Call of Air",l=30,m=30,x=2500,t=2,v=767,r=8589934770,c=64,ex={1531,96136},g={1,-993,254},e={1,-5218,-2789},gn="Xanis Flameweaver",en="Prate Cloudseer",f=4}
t[1534]={n="Call of Water",l=23,m=20,x=1400,t=4,v=89,r=8589934770,c=64,p={1536},g={1,-3618,-1777},e={1,-3618,-1777},o={1,2079,-235},gn="Brine",f=4}
t[1535]={n="Call of Water",l=22,m=20,x=850,t=3,v=305,r=8589934770,c=64,p={1530},g={1,-3618,-1777},e={1,-3618,-1777},o={1,-3573,-1864},gn="Brine",f=4}
t[1536]={n="Call of Water",l=22,m=20,x=1300,t=4,v=151,r=8589934770,c=64,p={1535},g={1,-3618,-1777},e={1,-3618,-1777},o={0,-43,-923},gn="Brine",f=4}
t[1559]={n="Flash Bomb Recipe",l=37,m=30,x=0,t=4,v=0,p={705},g={0,-6767,-3134},e={0,-6767,-3134},gn="Rigglefuzz",sk={202,1},f=96}
t[1560]={n="Tooga's Quest",l=50,m=40,x=6000,t=3,v=781,g={1,-9286,-2413},e={1,-7056,-4813},o={1,-7056,-4813},gn="Tooga",en="Torta"}
t[1578]={n="Supplying the Front",l=12,m=1,x=900,t=3,v=146,r=4294967373,g={0,-4793,-1098},e={0,-5855,-2647},gn="Tormus Deepforge",en="Thorvald Deepforge",sk={164,25},f=64}
t[1579]={n="Gaffer Jacks",l=12,m=10,x=450,t=2,v=270,r=4294967373,g={1,6406,520},e={1,6406,520},o={1,6381,603},gn="Wizbang Cranktoggle",sk={356,30},f=64}
t[1580]={n="Electropellers",l=12,m=10,x=900,t=3,v=141,r=4294967373,p={1579},g={1,6406,520},e={1,6406,520},o={1,7294,-379,1,5119,322,1,5085,40},gn="Wizbang Cranktoggle",sk={356,30},f=64}
t[1581]={n="Elixirs for the Bladeleafs",l=8,m=4,x=700,t=2,v=200,r=4294967373,g={1,9872,959},e={1,9872,959},gn="Syral Bladeleaf",sk={171,20},f=64}
t[1582]={n="Moonglow Vest",l=18,m=8,x=1400,t=3,v=280,r=4294967373,g={1,10082,2257},e={1,10082,2257},gn="Lotherias",sk={165,90},f=64}
t[1598]={n="The Stolen Tome",l=4,m=1,x=350,t=2,v=120,r=4294967373,c=256,ex={1599},g={0,-8927,-196},e={0,-8927,-196},o={0,-8957,-433},gn="Drusilla La Salle",f=4}
t[1599]={n="Beginnings",l=4,m=1,x=350,t=2,v=113,r=4294967373,c=256,ex={1598},g={0,-6049,391},e={0,-6049,391},o={0,-6531,318,0,-6565,372,0,-6607,389},gn="Alamar Grimm",f=4}
t[1618]={n="Gearing Redridge",l=16,m=1,x=1200,t=4,v=119,r=4294967373,g={0,-4793,-1098},e={0,-9259,-2243},gn="Tormus Deepforge",en="Verner Osgood",sk={164,35},f=64}
t[1638]={n="A Warrior's Training",l=10,m=10,x=100,t=4,v=56,r=4294967373,c=1,ex={1678,1683,1639},g={0,-9462,109},e={0,-8613,383},ga={{0,-9462,109,"Lyria Du Lac"},{0,-8689,326,"Ilsa Corbin"}},gn="Lyria Du Lac",en="Harry Burlguard",f=4}
t[1639]={n="Bartleby the Drunk",l=10,m=10,x=100,t=2,v=198,r=4294967373,c=1,ex={1678,1683},g={0,-8613,383},e={0,-8604,389},gn="Harry Burlguard",en="Bartleby",f=36}
t[1640]={n="Beat Bartleby",l=10,m=10,x=200,t=2,v=159,r=4294967373,c=1,p={1639,1678,1683},g={0,-8604,389},e={0,-8604,389},o={0,-8604,389},gn="Bartleby",f=4}
t[1642]={n="The Tome of Divinity",l=12,m=12,x=100,t=4,v=72,r=1,c=2,p={1641,2998,3681},g={0,-8546,846},e={0,-8546,846},gn="Duthorian Rall",f=164}
t[1643]={n="The Tome of Divinity",l=12,m=12,x=450,t=1,v=914,r=1,c=2,p={1642},g={0,-8546,846},e={0,-8832,614},gn="Duthorian Rall",en="Stephanie Turner",f=132}
t[1644]={n="The Tome of Divinity",l=13,m=12,x=900,t=5,v=503,r=1,c=2,p={1643},g={0,-8832,614},e={0,-8832,614},o={0,-8990,858,0,-5576,-430,0,-3906,-609},gn="Stephanie Turner",f=133}
t[1646]={n="The Tome of Divinity",l=12,m=12,x=100,t=4,v=72,r=4,c=2,p={1645,2997,2999,3000},e={0,-4634,-932},en="Tiza Battleforge",si="Tome of Divinity",f=164}
t[1647]={n="The Tome of Divinity",l=12,m=12,x=450,t=1,v=1068,r=4,c=2,p={1646},g={0,-4634,-932},e={0,-4896,-898},gn="Tiza Battleforge",en="John Turner",f=132}
t[1648]={n="The Tome of Divinity",l=13,m=12,x=900,t=5,v=310,r=4,c=2,p={1647},g={0,-4896,-898},e={0,-4896,-898},o={0,-8990,858,0,-5576,-430,0,-3906,-609},gn="John Turner",f=133}
t[1649]={n="The Tome of Valor",l=20,m=20,x=400,t=3,v=232,r=5,c=2,p={1793,1794},g={0,-8546,846},e={0,-8546,846},gn="Duthorian Rall",f=164}
t[1650]={n="The Tome of Valor",l=23,m=20,x=1900,t=2,v=580,r=5,c=2,p={1649},g={0,-8546,846},e={0,-11482,1557},gn="Duthorian Rall",en="Daphne Stilwell",f=132}
t[1651]={n="The Tome of Valor",l=25,m=20,x=1000,t=1,v=1727,r=5,c=2,p={1650},g={0,-11482,1557},e={0,-11482,1557},o={0,-11463,1540},gn="Daphne Stilwell",f=132}
t[1652]={n="The Tome of Valor",l=25,m=20,x=2600,t=2,v=668,r=5,c=2,p={1651},g={0,-11482,1557},e={0,-8546,846},ga={{0,-11482,1557,"Daphne Stilwell"},{0,-8546,846,"Duthorian Rall"}},gn="Daphne Stilwell",en="Duthorian Rall",f=132}
t[1653]={n="The Test of Righteousness",l=21,m=20,x=850,t=4,v=259,r=5,c=2,p={1652},g={0,-8546,846},e={0,-5089,-783},gn="Duthorian Rall",en="Jordan Stilwell",f=132}
t[1654]={n="The Test of Righteousness",l=22,m=20,x=850,t=5,v=114,r=5,c=2,p={1653},g={0,-5089,-783},e={0,-5089,-783},o={0,-5314,-2986,1,6581,492},gn="Jordan Stilwell",f=133}
t[1656]={n="A Task Unfinished",l=5,m=1,x=100,t=3,v=60,r=8589934770,g={1,-3066,69},e={1,-2365,-347},gn="Antur Fallow",en="Innkeeper Kauth"}
t[1661]={n="The Tome of Nobility",l=40,m=40,x=5720,t=2,v=880,r=5,c=2,p={4485,4486},g={0,-8546,846},e={0,-8546,846},gn="Duthorian Rall",f=172}
t[1665]={n="Bartleby's Mug",l=10,m=10,x=400,t=3,v=107,r=4294967373,c=1,p={1640},g={0,-8604,389},e={0,-8613,383},gn="Bartleby",en="Harry Burlguard",f=36}
t[1666]={n="Marshal Haggard",l=10,m=10,x=400,t=2,v=219,r=4294967373,c=1,p={1665},g={0,-8613,383},e={0,-9545,-1401},gn="Harry Burlguard",en="Marshal Haggard",f=4}
t[1667]={n="Dead-tooth Jack",l=10,m=10,x=850,t=2,v=282,r=4294967373,c=1,p={1666},g={0,-9545,-1401},e={0,-9545,-1401},o={0,-9765,-1565},gn="Marshal Haggard",f=4}
t[1678]={n="Vejrek",l=11,m=10,x=1100,t=2,v=303,r=4294967373,c=1,p={1679},ex={1639,1683},g={0,-5046,-1273},e={0,-5046,-1273},o={0,-5780,431},gn="Muren Stormpike",f=4}
t[1679]={n="Muren Stormpike",l=10,m=10,x=100,t=1,v=550,r=4294967373,c=1,ex={1639,1683},g={0,-5606,-530},e={0,-5046,-1273},gn="Granis Swiftaxe",en="Muren Stormpike",f=4}
t[1680]={n="Tormus Deepforge",l=11,m=10,x=100,t=1,v=494,r=4294967373,c=1,p={1683,1678,1639},g={0,-5046,-1273},e={0,-4793,-1098},gn="Muren Stormpike",en="Tormus Deepforge",f=4}
t[1681]={n="Ironband's Compound",l=11,m=10,x=650,t=3,v=142,r=4294967373,c=1,p={1683,1678,1639},g={0,-4793,-1098},e={0,-4793,-1098},o={0,-5918,-2038},gn="Tormus Deepforge",f=4}
t[1682]={n="Grey Iron Weapons",l=10,m=10,x=650,t=3,v=100,r=4294967373,c=1,p={1681},g={0,-4793,-1098},e={0,-4793,-1098},gn="Tormus Deepforge",f=36}
t[1683]={n="Vorlus Vilehoof",l=10,m=10,x=850,t=1,v=405,r=4294967373,c=1,ex={1639,1678},g={1,9994,2332},e={1,9994,2332},o={1,9673,1409},gn="Elanaria",f=4}
t[1684]={n="Elanaria",l=10,m=10,x=100,t=4,v=41,r=4294967373,c=1,ex={1639,1678,1683},g={1,9837,966},e={1,9994,2332},ga={{1,9837,966,"Moon Priestess Amara"},{1,6432,384,"Sentinel Elissa Starbreeze"}},gn="Moon Priestess Amara",en="Elanaria",f=4}
t[1685]={n="Gakin's Summons",l=10,m=10,x=400,t=1,v=354,r=4294967373,c=256,g={0,-9473,-9},e={0,-8983,1042},gn="Remen Marcot",en="Gakin the Darkbinder",f=4}
t[1686]={n="The Shade of Elura",l=10,m=10,x=850,t=4,v=74,r=4294967373,c=1,p={1683,1678,1639},g={1,9994,2332},e={1,9994,2332},o={1,6425,783,1,6410,875,1,6323,769},gn="Elanaria",f=4}
t[1688]={n="Surena Caledon",l=10,m=10,x=650,t=3,v=118,r=4294967373,c=256,p={1685},g={0,-8983,1042},e={0,-8983,1042},o={0,-9809,-929},gn="Gakin the Darkbinder",f=4}
t[1689]={n="The Binding",l=10,m=10,x=650,t=2,v=302,r=4294967373,c=256,p={1688},g={0,-8983,1042},e={0,-8983,1042},o={0,-8973,1043,1,1806,-4372,0,1704,42},gn="Gakin the Darkbinder",f=4}
t[1690]={n="Wastewander Justice",l=43,m=40,x=3600,t=2,v=938,g={1,-7187,-3839},e={1,-7187,-3839},o={1,-7263,-4620,1,-7388,-4601,1,-6936,-4382},gn="Chief Engineer Bilgewhizzle"}
t[1691]={n="More Wastewander Justice",l=44,m=40,x=3800,t=3,v=535,p={1690},g={1,-7187,-3839},e={1,-7187,-3839},o={1,-7634,-4385,1,-7609,-4272,1,-7600,-4731},gn="Chief Engineer Bilgewhizzle"}
t[1692]={n="Smith Mathiel",l=10,m=10,x=400,t=1,v=880,r=4294967373,c=1,p={1686},g={1,9994,2332},e={1,9918,2309},gn="Elanaria",en="Mathiel",f=4}
t[1693]={n="Weapons of Elunite",l=10,m=10,x=650,t=3,v=100,r=4294967373,c=1,p={1692},g={1,9918,2309},e={1,9918,2309},gn="Mathiel",f=36}
t[1698]={n="Yorus Barleybrew",l=20,m=20,x=150,t=4,v=148,r=4294967373,c=1,g={0,-5048,-1270},e={0,-9223,-2148},ga={{0,-5048,-1270,"Kelv Sternhammer"},{0,-8689,323,"Wu Shen"},{1,9989,2315,"Darnath Bladesinger"}},gn="Kelv Sternhammer",en="Yorus Barleybrew",f=4}
t[1699]={n="The Rethban Gauntlet",l=22,m=20,x=1300,t=1,v=1035,r=4294967373,c=1,p={1698},g={0,-9223,-2148},e={0,-9223,-2148},o={0,-8933,-1985},gn="Yorus Barleybrew",f=4}
t[1700]={n="Grimand Elmore",l=28,m=20,x=550,t=1,v=2621,r=1,c=1,p={1782},g={0,-8427,600},e={0,-8387,685},gn="Furen Longbeard",en="Grimand Elmore",f=132}
t[1701]={n="Fire Hardened Mail",l=28,m=20,x=2300,t=5,v=300,r=4294967373,c=1,p={1702},g={0,-8427,600},e={0,-8427,600},o={0,-3897,-2703,0,-3877,-2332,0,-3799,-2462},gn="Furen Longbeard",f=5}
t[1702]={n="The Shieldsmith",l=22,m=20,x=450,t=2,v=618,r=4294967373,c=1,p={1699},g={0,-9223,-2148},e={0,-8427,600},gn="Yorus Barleybrew",en="Furen Longbeard",f=4}
t[1703]={n="Mathiel",l=28,m=20,x=1200,t=2,v=523,r=8,c=1,p={1782},g={0,-8427,600},e={1,9918,2309},gn="Furen Longbeard",en="Mathiel",f=132}
t[1704]={n="Klockmort Spannerspan",l=28,m=20,x=550,t=4,v=280,r=68,c=1,p={1782},g={0,-8427,600},e={0,-4812,-1251},gn="Furen Longbeard",en="Klockmort Spannerspan",f=132}
t[1705]={n="Burning Blood",l=28,m=20,x=2300,t=3,v=351,r=4294967373,c=1,p={1782},g={0,-8387,685},e={0,-8387,685},o={0,-10990,-1125,0,-11101,-1149,0,-10382,-900},gn="Grimand Elmore",f=4}
t[1706]={n="Grimand's Armor",l=30,m=20,x=3100,t=2,v=477,r=4294967373,c=1,p={1705},g={0,-8387,685},e={0,-8387,685},gn="Grimand Elmore",f=36}
t[1707]={n="Water Pouch Bounty",l=44,m=40,x=2800,t=3,v=640,g={1,-7183,-3840},e={1,-7183,-3840},o={1,-7263,-4620,1,-7388,-4601,1,-6935,-4384},gn="Spigot Operator Luglunket"}
t[1708]={n="Iron Coral",l=29,m=20,x=1800,t=2,v=644,r=4294967373,c=1,p={1782},g={0,-4812,-1251},e={0,-4812,-1251},o={0,-4013,-800,0,-4101,-751,0,-4131,-685},gn="Klockmort Spannerspan",f=4}
t[1709]={n="Klockmort's Creation",l=30,m=20,x=3100,t=2,v=477,r=4294967373,c=1,p={1708},g={0,-4812,-1251},e={0,-4812,-1251},gn="Klockmort Spannerspan",f=36}
t[1710]={n="Sunscorched Shells",l=30,m=20,x=1900,t=4,v=162,r=4294967373,c=1,p={1782},g={1,9918,2309},e={1,9918,2309},o={1,-4953,-904,1,-5100,-920,1,-5081,-1042},gn="Mathiel",f=4}
t[1711]={n="Mathiel's Armor",l=30,m=20,x=3100,t=2,v=477,r=4294967373,c=1,p={1710},g={1,9918,2309},e={1,9918,2309},gn="Mathiel",f=36}
t[1712]={n="Cyclonian",l=40,m=30,x=2400,t=5,v=190,c=1,p={1791},g={0,251,-1471},e={0,251,-1471},o={0,-11568,577,0,-11695,644,0,-11684,552},gn="Bath'rah the Windwatcher",f=5}
t[1713]={n="The Summoning",l=40,m=30,x=2400,t=1,v=1590,c=1,p={1712},g={0,251,-1471},e={0,251,-1471},o={0,341,-1465},gn="Bath'rah the Windwatcher",f=4}
t[1715]={n="The Slaughtered Lamb",l=10,m=10,x=400,t=4,v=54,r=4294967373,c=256,ex={1688},g={0,-4618,-1090},e={0,-8983,1042},gn="Lago Blackwrench",en="Gakin the Darkbinder",f=4}
t[1717]={n="Gakin's Summons",l=20,m=20,x=400,t=4,v=54,r=4294967373,c=256,ex={1716},g={0,-4618,-1090},e={0,-8983,1042},gn="Lago Blackwrench",en="Gakin the Darkbinder",f=4}
t[1718]={n="The Islander",l=30,m=30,x=600,t=4,v=282,c=1,g={1,-1458,-81},e={1,-1709,-4330},ga={{1,-1458,-81,"Torm Ragetotem"},{1,1971,-4808,"Sorek"},{0,1767,418,"Baltus Fowler"},{0,-5048,-1270,"Kelv Sternhammer"},{0,-8689,323,"Wu Shen"},{1,9989,2315,"Darnath Bladesinger"}},gn="Torm Ragetotem",en="Klannoc Macleod",f=4}
t[1719]={n="The Affray",l=30,m=30,x=2500,t=1,v=843,c=1,p={1718},g={1,-1709,-4330},e={1,-1709,-4330},o={1,-1678,-4329},gn="Klannoc Macleod",f=4}
t[1738]={n="Heartswood",l=20,m=20,x=1600,t=4,v=142,r=4294967373,c=256,p={1716},g={1,-2245,-2374},e={0,-8983,1042},o={1,3471,-130,1,3462,-110,1,3483,-106},gn="Takar the Seer",en="Gakin the Darkbinder",f=4}
t[1739]={n="The Binding",l=20,m=20,x=1200,t=2,v=557,r=4294967373,c=256,p={1738},g={0,-8983,1042},e={0,-8983,1042},o={0,-8973,1043,1,1806,-4373,0,1704,41},gn="Gakin the Darkbinder",f=4}
t[1740]={n="The Orb of Soran'ruk",l=25,m=20,x=2600,t=5,v=392,c=256,g={1,-2253,-2374},e={1,-2253,-2374},gn="Doan Karhan",f=5}
t[1758]={n="Tome of the Cabal",l=30,m=30,x=600,t=2,v=460,r=4294967373,c=256,p={1798},g={1,-786,-3723},e={0,-4619,-1300},gn="Strahad Farsan",en="Krom Stoutarm",f=4}
t[1778]={n="The Tome of Divinity",l=13,m=12,x=250,t=1,v=994,r=4,c=2,p={1648},g={0,-4896,-898},e={0,-4634,-932},gn="John Turner",en="Tiza Battleforge",f=132}
t[1779]={n="The Tome of Divinity",l=13,m=12,x=1086,t=2,v=239,r=4,c=2,p={1778},g={0,-4634,-932},e={0,-4613,-900},gn="Tiza Battleforge",en="Muiredon Battleforge",f=172}
t[1780]={n="The Tome of Divinity",l=13,m=12,x=250,t=1,v=850,r=1,c=2,p={1644},g={0,-8832,614},e={0,-8546,846},gn="Stephanie Turner",en="Duthorian Rall",f=132}
t[1781]={n="The Tome of Divinity",l=13,m=12,x=1086,t=2,v=239,r=1,c=2,p={1780},g={0,-8546,846},e={0,-8517,862},gn="Duthorian Rall",en="Gazin Tenorm",f=172}
t[1782]={n="Furen's Armor",l=28,m=20,x=3400,t=1,v=1502,r=4294967373,c=1,p={1701},g={0,-8427,600},e={0,-8427,600},gn="Furen Longbeard",f=36}
t[1783]={n="The Tome of Divinity",l=13,m=12,x=700,t=3,v=219,r=4,c=2,p={1779},g={0,-4613,-900},e={0,-5784,-2055},o={0,-5784,-2055},gn="Muiredon Battleforge",en="Narm Faulk",f=132}
t[1784]={n="The Tome of Divinity",l=13,m=12,x=700,t=2,v=287,r=4,c=2,p={1783},g={0,-5784,-2055},e={0,-4613,-900},o={0,-5852,-2000,0,-5913,-2006,0,-5896,-2044},gn="Narm Faulk",en="Muiredon Battleforge",f=132}
t[1785]={n="The Tome of Divinity",l=13,m=12,x=1200,t=3,v=185,r=4,c=2,p={1784},g={0,-4613,-900},e={0,-4634,-932},gn="Muiredon Battleforge",en="Tiza Battleforge",f=164}
t[1786]={n="The Tome of Divinity",l=13,m=12,x=700,t=3,v=203,r=1,c=2,p={1781},g={0,-8517,862},e={0,-9130,-984},o={0,-9130,-984},gn="Gazin Tenorm",en="Henze Faulk",f=132}
t[1787]={n="The Tome of Divinity",l=13,m=12,x=700,t=2,v=260,r=1,c=2,p={1786},g={0,-9130,-984},e={0,-8517,862},o={0,-9170,-1027,0,-9066,-1026,0,-9328,523},gn="Henze Faulk",en="Gazin Tenorm",f=132}
t[1788]={n="The Tome of Divinity",l=13,m=12,x=1200,t=3,v=185,r=1,c=2,p={1787},g={0,-8517,862},e={0,-8546,846},gn="Gazin Tenorm",en="Duthorian Rall",f=164}
t[1791]={n="The Windwatcher",l=30,m=30,x=250,t=3,v=392,c=1,p={1719},g={1,-1709,-4330},e={0,251,-1471},gn="Klannoc Macleod",en="Bath'rah the Windwatcher",f=4}
t[1792]={n="Whirlwind Weapon",l=40,m=30,x=3900,t=3,v=600,c=1,p={1713},g={0,251,-1471},e={0,251,-1471},gn="Bath'rah the Windwatcher",f=36}
t[1795]={n="The Binding",l=30,m=30,x=2500,t=2,v=821,c=256,p={1805,1804},g={1,-786,-3723},e={1,-786,-3723},o={1,-771,-3721,0,-769,-3722},gn="Strahad Farsan",f=4}
t[1796]={n="Components for the Enchanted Gold Bloodrobe",l=31,m=31,x=2500,t=1,v=1882,c=256,p={4736,4737,4738,4739},g={1,-783,-3711},e={1,-783,-3711},gn="Menara Voidrender",f=4}
t[1798]={n="Seeking Strahad",l=30,m=30,x=600,t=3,v=311,r=4294967373,c=256,g={0,-4618,-1090},e={1,-786,-3723},ga={{0,-4618,-1090,"Lago Blackwrench"},{0,-8983,1042,"Gakin the Darkbinder"}},gn="Lago Blackwrench",en="Strahad Farsan",f=4}
t[1799]={n="Fragments of the Orb of Orahil",l=40,m=35,x=3200,t=4,v=334,c=256,p={4965,4967,4968,4969},g={1,-783,-3711},e={1,-4032,-3393},o={1,-1858,613,1,-1978,1881,1,-1962,546},gn="Menara Voidrender",en="Tabetha",f=4}
t[1801]={n="Tome of the Cabal",l=30,m=30,x=600,t=3,v=298,r=8589934770,c=256,p={2996,3001},g={1,-786,-3723},e={0,1635,145},gn="Strahad Farsan",en="Jorah Annison",f=4}
t[1802]={n="Tome of the Cabal",l=30,m=30,x=2500,t=3,v=350,r=4294967373,c=256,p={1758},g={0,-4619,-1300},e={0,-4619,-1300},o={0,-1153,178,1,-4926,-2345},gn="Krom Stoutarm",f=4}
t[1803]={n="Tome of the Cabal",l=30,m=30,x=600,t=4,v=187,r=8589934770,c=256,p={1801},g={0,1635,145},e={0,1635,145},o={0,-1153,178,1,-4926,-2345},gn="Jorah Annison",f=4}
t[1804]={n="Tome of the Cabal",l=30,m=30,x=2500,t=3,v=431,r=4294967373,c=256,p={1802},g={0,-4619,-1300},e={1,-786,-3723},o={0,-3431,-2431,0,-3433,-2320,0,-3644,-2590},gn="Krom Stoutarm",en="Strahad Farsan",f=4}
t[1805]={n="Tome of the Cabal",l=30,m=30,x=2500,t=4,v=251,r=8589934770,c=256,p={1803},g={0,1635,145},e={1,-786,-3723},o={0,-3431,-2431,0,-3433,-2320,0,-3644,-2590},gn="Jorah Annison",en="Strahad Farsan",f=4}
t[1806]={n="The Test of Righteousness",l=22,m=20,x=2200,t=3,v=338,r=5,c=2,p={1654},g={0,-5089,-783},e={0,-5089,-783},gn="Jordan Stilwell",f=164}
t[1818]={n="Speak with Dillinger",l=10,m=10,x=100,t=1,v=1046,r=8589934770,c=1,ex={1498},g={0,2255,238},e={0,2288,403},ga={{0,2255,238,"Austil de Mon"},{0,1767,418,"Baltus Fowler"}},gn="Austil de Mon",en="Deathguard Dillinger",f=4}
t[1819]={n="Ulag the Cleaver",l=10,m=10,x=850,t=1,v=516,r=8589934770,c=1,p={1818},ex={1498},g={0,2288,403},e={0,2288,403},o={0,2382,345},gn="Deathguard Dillinger",f=4}
t[1820]={n="Speak with Coleman",l=10,m=10,x=200,t=1,v=805,r=8589934770,c=1,p={1498,1819},g={0,2288,403},e={0,2262,244},gn="Deathguard Dillinger",en="Coleman Farthing",f=4}
t[1821]={n="Agamand Heirlooms",l=11,m=10,x=650,t=4,v=101,r=8589934770,c=1,p={1498,1819},g={0,2262,244},e={0,2262,244},o={0,3035,673},gn="Coleman Farthing",f=4}
t[1822]={n="Heirloom Weapon",l=11,m=10,x=900,t=3,v=138,r=8589934770,c=1,p={1821},g={0,2262,244},e={0,2262,244},gn="Coleman Farthing",f=36}
t[1823]={n="Speak with Ruga",l=20,m=20,x=150,t=1,v=643,r=8589934770,c=1,g={1,-1458,-81},e={1,-2402,-1904},ga={{1,-1458,-81,"Torm Ragetotem"},{1,1971,-4808,"Sorek"},{0,1767,418,"Baltus Fowler"}},gn="Torm Ragetotem",en="Ruga Ragetotem",f=4}
t[1824]={n="Trial at the Field of Giants",l=20,m=20,x=1600,t=1,v=1519,r=8589934770,c=1,p={1823},g={1,-2402,-1904},e={1,-2402,-1904},o={1,-3168,-1737,1,-3096,-1736,1,-3172,-2222},gn="Ruga Ragetotem",f=4}
t[1825]={n="Speak with Thun'grim",l=20,m=20,x=800,t=1,v=904,r=8589934770,c=1,p={1824},g={1,-2402,-1904},e={1,-438,-3176},gn="Ruga Ragetotem",en="Thun'grim Firegaze",f=4}
t[1838]={n="Brutal Armor",l=30,m=20,x=3700,t=5,v=394,r=8589934770,c=1,p={1824},g={1,-438,-3176},e={1,-438,-3176},o={0,-770,80,1,926,-303,0,-802,167},gn="Thun'grim Firegaze",f=5}
t[1839]={n="Ula'elek and the Brutal Gauntlets",l=30,m=20,x=1200,t=2,v=645,r=8589934770,c=1,p={1848},g={1,-438,-3176},e={1,-812,-4940},gn="Thun'grim Firegaze",en="Ula'elek",f=4}
t[1840]={n="Orm Stonehoof and the Brutal Helm",l=30,m=20,x=1200,t=3,v=372,r=8589934770,c=1,p={1848},g={1,-438,-3176},e={1,-1240,111},gn="Thun'grim Firegaze",en="Orm Stonehoof",f=4}
t[1841]={n="Velora Nitely and the Brutal Legguards",l=30,m=20,x=1200,t=3,v=422,r=8589934770,c=1,p={1848},g={1,-438,-3176},e={0,1627,277},gn="Thun'grim Firegaze",en="Velora Nitely",f=4}
t[1842]={n="Satyr Hooves",l=30,m=20,x=1200,t=4,v=150,r=8589934770,c=1,p={1848},g={1,-812,-4940},e={1,-812,-4940},o={1,2785,-2961,1,2733,-2958,1,2706,-3047},gn="Ula'elek",f=4}
t[1843]={n="Brutal Gauntlets",l=30,m=20,x=1900,t=3,v=292,r=8589934770,c=1,p={1842},g={1,-812,-4940},e={1,-812,-4940},gn="Ula'elek",f=36}
t[1844]={n="Chimaeric Horn",l=30,m=20,x=1200,t=4,v=239,r=8589934770,c=1,p={1848},g={1,-1240,111},e={1,-1240,111},o={1,486,1603},gn="Orm Stonehoof",f=4}
t[1845]={n="Brutal Helm",l=30,m=20,x=1900,t=3,v=292,r=8589934770,c=1,p={1844},g={1,-1240,111},e={1,-1240,111},gn="Orm Stonehoof",f=36}
t[1846]={n="Dragonmaw Shinbones",l=30,m=20,x=1200,t=4,v=99,r=8589934770,c=1,p={1848},g={0,1627,277},e={0,1627,277},o={0,-3422,-2439,0,-3642,-2588,0,-3431,-2311},gn="Velora Nitely",f=4}
t[1847]={n="Brutal Legguards",l=30,m=20,x=1900,t=3,v=292,r=8589934770,c=1,p={1846},g={0,1627,277},e={0,1627,277},gn="Velora Nitely",f=36}
t[1848]={n="Brutal Hauberk",l=30,m=20,x=3100,t=1,v=1205,r=8589934770,c=1,p={1838},g={1,-438,-3176},e={1,-438,-3176},gn="Thun'grim Firegaze",f=36}
t[1858]={n="The Shattered Hand",l=13,m=10,x=450,t=3,v=225,r=130,c=8,p={1963},g={1,1773,-4280},e={1,1773,-4280},gn="Therzok",f=132}
t[1859]={n="Therzok",l=10,m=10,x=200,t=2,v=202,r=2,c=8,ex={1885},g={1,268,-4711},e={1,1773,-4280},gn="Kaplak",en="Therzok",f=132}
t[1860]={n="Speak with Jennea",l=10,m=10,x=400,t=1,v=396,r=65,c=128,ex={1880},g={0,-9472,34},e={0,-8990,862},gn="Zaldimar Wefhellt",en="Jennea Cannon",f=132}
t[1861]={n="Mirror Lake",l=10,m=10,x=850,t=3,v=130,r=4294967361,c=128,p={1860},ex={1880},g={0,-8990,862},e={0,-8990,862},o={0,-9361,544},gn="Jennea Cannon",f=132}
t[1879]={n="Speak with Bink",l=10,m=10,x=100,t=2,v=220,r=65,c=128,ex={1861},g={0,-5587,-537},e={0,-4613,-929},gn="Magis Sparkmantle",en="Bink",f=132}
t[1880]={n="Mage-tastic Gizmonitor",l=10,m=10,x=850,t=3,v=134,r=65,c=128,p={1879},ex={1861},g={0,-4613,-929},e={0,-4613,-929},o={0,-5073,437},gn="Bink",f=132}
t[1881]={n="Speak with Anastasia",l=10,m=10,x=100,t=1,v=372,r=144,c=128,ex={1884},g={0,2257,233},e={0,1814,56},gn="Cain Firesong",en="Anastasia Hartwell",f=132}
t[1882]={n="The Balnir Farmstead",l=10,m=10,x=850,t=2,v=223,r=144,c=128,p={1881},ex={1884},g={0,1814,56},e={0,1814,56},o={0,1977,-472},gn="Anastasia Hartwell",f=132}
t[1883]={n="Speak with Un'thuwa",l=10,m=10,x=100,t=4,v=56,c=128,ex={1882},g={1,-996,254},e={1,-839,-4940},ga={{1,-996,254,"Thurston Xane"},{1,1467,-4230,"Uthel'nay"}},gn="Thurston Xane",en="Un'Thuwa",f=4}
t[1884]={n="Ju-Ju Heaps",l=10,m=10,x=850,t=2,v=229,r=146,c=128,p={1883},ex={1882},g={1,-839,-4940},e={1,-839,-4940},o={1,-1122,-5564,1,-1262,-5508},gn="Un'Thuwa",f=132}
t[1885]={n="Mennet Carkad",l=10,m=10,x=200,t=1,v=325,r=16,c=8,ex={1859},g={0,2271,243},e={0,1436,72},gn="Marion Call",en="Mennet Carkad",f=132}
t[1886]={n="The Deathstalkers",l=13,m=10,x=700,t=3,v=140,r=16,c=8,p={1885},g={0,1436,72},e={0,1436,72},o={0,764,1362},gn="Mennet Carkad",f=132}
t[1898]={n="The Deathstalkers",l=13,m=10,x=250,t=1,v=550,r=16,c=8,p={1886},g={0,1436,72},e={0,1389,347},gn="Mennet Carkad",en="Andron Gant",f=132}
t[1899]={n="The Deathstalkers",l=13,m=10,x=250,t=2,v=231,r=16,c=8,p={1898},g={0,1389,347},e={0,1436,72},o={0,1385,342},gn="Andron Gant",en="Mennet Carkad",f=132}
t[1918]={n="The Befouled Element",l=27,m=23,x=550,t=4,v=220,r=8589934770,e={1,2366,-2548},en="Mastok Wrilehiss",si="Befouled Water Globe",f=32}
t[1919]={n="Report to Jennea",l=15,m=15,x=100,t=2,v=417,r=65,c=128,g={0,-9472,34},e={0,-8990,862},ga={{0,-9472,34,"Zaldimar Wefhellt"},{0,-5587,-537,"Magis Sparkmantle"},{0,-4614,-928,"Dink"}},gn="Zaldimar Wefhellt",en="Jennea Cannon",f=132}
t[1920]={n="Investigate the Blue Recluse",l=16,m=15,x=1200,t=2,v=436,r=4294967361,c=128,p={1919},g={0,-8990,862},e={0,-8990,862},o={0,1406,372,0,-9087,831,0,-8986,862},gn="Jennea Cannon",f=132}
t[1921]={n="Gathering Materials",l=15,m=15,x=800,t=5,v=439,r=4294967361,c=128,p={1920},g={0,-8990,862},e={0,-8963,822},o={0,-4958,-2967,0,-4885,-2975,0,-8990,858},gn="Jennea Cannon",en="Wynne Larson",f=133}
t[1938]={n="Ur's Treatise on Shadow Magic",l=28,m=26,x=2300,t=4,v=232,r=4294967361,c=128,p={1939},g={0,-9011,877},e={0,-9011,877},o={0,-9264,-3283},gn="High Sorcerer Andromath",f=132}
t[1939]={n="High Sorcerer Andromath",l=26,m=26,x=1100,t=3,v=331,r=65,c=128,g={0,-4613,-929},e={0,-9011,877},ga={{0,-4613,-929,"Bink"},{0,-8990,862,"Jennea Cannon"}},gn="Bink",en="High Sorcerer Andromath",f=132}
t[1940]={n="Pristine Spider Silk",l=26,m=26,x=1600,t=3,v=380,r=4294967361,c=128,p={1938},g={0,-9011,877},e={0,-8963,822},o={0,-10734,-56,0,-10631,57,0,-10377,-50},gn="High Sorcerer Andromath",en="Wynne Larson",f=132}
t[1941]={n="Manaweave Robe",l=15,m=15,x=1100,t=3,v=169,r=65,c=128,p={1921},g={0,-8963,822},e={0,-8963,822},gn="Wynne Larson",f=164}
t[1942]={n="Astral Knot Garment",l=26,m=26,x=2100,t=3,v=323,r=65,c=128,p={1940},g={0,-8963,822},e={0,-8963,822},gn="Wynne Larson",f=164}
t[1943]={n="Speak with Deino",l=26,m=26,x=200,t=3,v=304,r=144,c=128,g={0,1814,56},e={1,1468,-4220},gn="Anastasia Hartwell",en="Deino",f=132}
t[1944]={n="Waters of Xavian",l=26,m=26,x=2100,t=4,v=268,r=146,c=128,p={1943},g={1,1468,-4220},e={1,1468,-4220},o={1,3078,-2699},gn="Deino",f=132}
t[1945]={n="Laughing Sisters",l=26,m=26,x=1600,t=4,v=229,r=144,c=128,p={1944},g={1,1468,-4220},e={1,-529,-2667},o={1,2503,-1716,1,2566,-1747,1,2698,-1829},gn="Deino",en="Kil'hala",f=132}
t[1946]={n="Nether-lace Garment",l=26,m=26,x=2100,t=3,v=323,r=144,c=128,p={1945},g={1,-529,-2667},e={1,-529,-2667},gn="Kil'hala",f=164}
t[1947]={n="Journey to the Marsh",l=38,m=30,x=300,t=3,v=449,c=128,g={1,-949,248},e={1,-4032,-3393},ga={{1,-949,248,"Ursyn Ghull"},{0,1814,56,"Anastasia Hartwell"},{0,-4613,-929,"Bink"},{0,-8990,862,"Jennea Cannon"},{1,1468,-4220,"Deino"}},gn="Ursyn Ghull",en="Tabetha",f=4}
t[1948]={n="Items of Power",l=40,m=30,x=3200,t=4,v=281,c=128,p={1947},g={1,-4032,-3393},e={1,-4032,-3393},o={0,-1150,49,0,-1112,288,0,-1005,318},gn="Tabetha",f=4}
t[1949]={n="Hidden Secrets",l=38,m=30,x=1500,t=2,v=814,c=128,p={1947},g={1,-4032,-3393},e={1,-6187,-3878},gn="Tabetha",en="Magus Tirth",f=4}
t[1950]={n="Get the Scoop",l=30,m=30,x=1900,t=1,v=1166,c=128,p={1949},g={1,-6187,-3878},e={1,-6187,-3878},o={1,-6185,-3936},gn="Magus Tirth",f=4}
t[1951]={n="Rituals of Power",l=40,m=30,x=3200,t=5,v=831,c=128,p={1950},g={1,-6187,-3878},e={1,-4032,-3393},gn="Magus Tirth",en="Tabetha",f=5}
t[1952]={n="Mage's Wand",l=40,m=30,x=3200,t=3,v=492,c=128,pg={1948,1951},g={1,-4032,-3393},e={1,-4032,-3393},gn="Tabetha",f=36}
t[1953]={n="Return to the Marsh",l=40,m=35,x=300,t=4,v=267,c=128,g={1,-949,248},e={1,-4032,-3393},ga={{1,-949,248,"Ursyn Ghull"},{0,1814,56,"Anastasia Hartwell"},{0,-4613,-929,"Bink"},{0,-8990,862,"Jennea Cannon"},{1,1468,-4220,"Deino"}},gn="Ursyn Ghull",en="Tabetha",f=4}
t[1954]={n="The Infernal Orb",l=40,m=35,x=2400,t=4,v=286,c=128,p={1953},g={1,-4032,-3393},e={1,-4032,-3393},o={1,-1858,613,1,-1978,1881,1,-1962,546},gn="Tabetha",f=4}
t[1955]={n="The Exorcism",l=40,m=35,x=2400,t=2,v=1044,c=128,p={1954},g={1,-4032,-3393},e={1,-4032,-3393},o={1,-4032,-3374},gn="Tabetha",f=6}
t[1956]={n="Power in Uldaman",l=40,m=35,x=3900,t=5,v=2405,c=128,p={1955},g={1,-4032,-3393},e={1,-4032,-3393},gn="Tabetha",f=5}
t[1957]={n="Mana Surges",l=40,m=35,x=2400,t=2,v=1209,c=128,p={1956},g={1,-4032,-3393},e={1,-4032,-3393},o={1,-4025,-3380},gn="Tabetha",f=4}
t[1958]={n="Celestial Power",l=40,m=35,x=3200,t=3,v=492,c=128,p={1957},g={1,-4032,-3393},e={1,-4032,-3393},gn="Tabetha",f=36}
t[1959]={n="Report to Anastasia",l=15,m=15,x=100,t=1,v=659,r=144,c=128,g={0,2257,233},e={0,1814,56},ga={{0,2257,233,"Cain Firesong"},{1,-996,254,"Thurston Xane"},{1,-839,-4940,"Un'Thuwa"},{1,1467,-4230,"Uthel'nay"}},gn="Cain Firesong",en="Anastasia Hartwell",f=132}
t[1960]={n="Investigate the Alchemist Shop",l=16,m=15,x=1200,t=2,v=317,r=146,c=128,p={1959},g={0,1814,56},e={0,1814,56},o={0,1406,372,0,-9087,831,0,-8986,862},gn="Anastasia Hartwell",f=132}
t[1961]={n="Gathering Materials",l=15,m=15,x=800,t=5,v=147,r=146,c=128,p={1960},g={0,1814,56},e={0,1681,194},o={0,-97,802,0,-171,800,0,-83,921},gn="Anastasia Hartwell",en="Josef Gregorian",f=133}
t[1962]={n="Spellfire Robes",l=15,m=15,x=1100,t=3,v=169,r=144,c=128,p={1961},g={0,1681,194},e={0,1681,194},gn="Josef Gregorian",f=164}
t[1963]={n="The Shattered Hand",l=13,m=10,x=700,t=4,v=77,r=130,c=8,p={1859},g={1,1773,-4280},e={1,1773,-4280},o={1,-1380,-3772,1,-1362,-3630},gn="Therzok",f=132}
t[1978]={n="The Deathstalkers",l=13,m=10,x=900,t=1,v=968,r=16,c=8,p={1899},g={0,1436,72},e={0,1288,334},gn="Mennet Carkad",en="Varimathras",f=132}
t[1998]={n="Fenwick Thatros",l=16,m=16,x=900,t=3,v=281,r=16,c=8,g={0,1436,72},e={0,1436,72},o={0,716,948},gn="Mennet Carkad",f=132}
t[1999]={n="Tools of the Trade",l=20,m=16,x=1600,t=1,v=659,r=16,c=8,p={1998},g={0,1436,72},e={0,1436,72},o={0,-160,774,0,1390,123},gn="Mennet Carkad",f=132}
t[2038]={n="Bingles' Missing Supplies",l=15,m=12,x=1100,t=4,v=123,r=4294967373,p={2039},g={0,-5369,-3747},e={0,-5369,-3747},o={0,-5041,-3338,0,-4865,-3328,0,-4931,-3422},gn="Bingles Blastenheimer"}
t[2039]={n="Find Bingles",l=15,m=12,x=250,t=3,v=167,r=4294967373,g={0,-4836,-1261},e={0,-5369,-3747},gn="Gnoarn",en="Bingles Blastenheimer"}
t[2040]={n="Underground Assault",l=20,m=15,x=1600,t=5,v=716,r=4294967373,p={2041},g={0,-8391,635},e={0,-8391,635},gn="Shoni the Shilent",f=1}
t[2041]={n="Speak with Shoni",l=15,m=15,x=250,t=3,v=142,r=4294967373,g={0,-4836,-1261},e={0,-8391,635},gn="Gnoarn",en="Shoni the Shilent"}
t[2078]={n="Gyromast's Revenge",l=20,m=14,x=1200,t=3,v=214,r=4294967373,p={2098},g={1,7745,-769},e={1,7745,-769},o={1,7535,-714},gn="Gelkak Gyromast",f=2}
t[2098]={n="Gyromast's Retrieval",l=20,m=14,x=1600,t=4,v=97,r=4294967373,g={1,7745,-769},e={1,7745,-769},o={1,4624,894,1,4504,895,1,7811,-654},gn="Gelkak Gyromast"}
t[2118]={n="Plagued Lands",l=14,m=10,x=1000,t=2,v=396,r=4294967373,g={1,6437,397},e={1,6437,397},o={1,5674,403,1,5014,302,1,5343,439},gn="Tharnariun Treetender"}
t[2138]={n="Cleansing of the Infected",l=16,m=10,x=1200,t=2,v=409,r=4294967373,p={2118},g={1,6437,397},e={1,6437,397},o={1,5674,403,1,5014,302,1,5343,439},gn="Tharnariun Treetender"}
t[2139]={n="Tharnariun's Hope",l=18,m=10,x=1400,t=2,v=306,r=4294967373,p={2138},g={1,6437,397},e={1,6437,397},o={1,6663,-430},gn="Tharnariun Treetender"}
t[2158]={n="Rest and Relaxation",l=5,m=1,x=100,t=2,v=91,r=4294967373,g={0,-9045,-46},e={0,-9463,16},gn="Falkhaan Isenstrider",en="Innkeeper Farley"}
t[2159]={n="Dolanaar Delivery",l=5,m=1,x=100,t=2,v=82,r=4294967373,g={1,10214,701},e={1,9802,983},gn="Porthannius",en="Innkeeper Keldamyr"}
t[2160]={n="Supplies to Tannok",l=5,m=1,x=100,t=3,v=55,r=4294967373,g={0,-6249,135},e={0,-5591,-523},gn="Hands Springsprocket",en="Tannok Frosthammer"}
t[2161]={n="A Peon's Burden",l=5,m=1,x=100,t=3,v=54,r=8589934770,g={1,-599,-4715},e={1,340,-4686},gn="Ukor",en="Innkeeper Grosk"}
t[2178]={n="Easy Strider Living",l=12,m=9,x=900,t=4,v=81,r=4294967373,g={1,6558,473},e={1,6558,473},o={2991,2817,2208,2991,3319,2122,2991,2844,2116},gn="Alanndarian Nightsong",sk={185,10},f=64}
t[2198]={n="The Shattered Necklace",l=41,m=37,x=3300,t=3,v=765,r=4294967373,e={0,-4588,-1001},en="Talvash del Kissel",si="Shattered Necklace",f=32}
t[2199]={n="Lore for a Price",l=41,m=37,x=2500,t=4,v=217,r=4294967373,p={2198},g={0,-4588,-1001},e={0,-4588,-1001},o={1,896,-4772,1,10530,1984,1,9794,1529},gn="Talvash del Kissel"}
t[2200]={n="Back to Uldaman",l=42,m=37,x=2600,t=5,v=699,r=4294967373,p={2199},g={0,-4588,-1001},gn="Talvash del Kissel",en="Remains of a Paladin",f=33}
t[2201]={n="Find the Gems",l=43,m=37,x=3600,t=5,v=1147,r=4294967373,p={2200},e={0,-4588,-1001},gn="Remains of a Paladin",en="Talvash del Kissel",si="Bloodstained Journal",f=1}
t[2202]={n="Uldaman Reagent Run",l=42,m=36,x=3500,t=2,v=1139,r=8589934770,p={2258},g={0,-6653,-2139},e={0,-6653,-2139},o={0,-6151,-3048,0,-6063,-3056,0,-6108,-2946},gn="Jarkal Mossmeld"}
t[2203]={n="Badlands Reagent Run II",l=44,m=40,x=3800,t=4,v=425,r=8589934770,p={2202},g={0,-6653,-2139},e={0,-6653,-2139},o={0,-6789,-4131,0,-6681,-4098,0,-6766,-4028},gn="Jarkal Mossmeld",sk={171,210},f=64}
t[2204]={n="Restoring the Necklace",l=44,m=37,x=950,t=5,v=1936,r=4294967373,p={2201},g={0,-4588,-1001},e={0,-4588,-1001},gn="Talvash del Kissel",f=1}
t[2205]={n="Seek out SI: 7",l=10,m=10,x=200,t=1,v=347,r=4294967373,c=8,g={0,-9466,13},e={0,-8815,362},gn="Keryn Sylvius",en="Master Mathias Shaw",f=4}
t[2206]={n="Snatch and Grab",l=10,m=10,x=850,t=2,v=147,r=4294967373,c=8,p={2205},g={0,-8815,362},e={0,-8815,362},o={0,-9959,-132},gn="Master Mathias Shaw",f=4}
t[2218]={n="Road to Salvation",l=10,m=10,x=400,t=1,v=417,r=4294967373,c=8,g={0,-5604,-540},e={0,-4648,-1124},gn="Hogral Bakkan",en="Hulfdan Blackbeard",f=4}
t[2238]={n="Simple Subterfugin'",l=10,m=10,x=850,t=1,v=383,r=4294967373,c=8,p={2218},g={0,-4648,-1124},e={0,-5337,563},gn="Hulfdan Blackbeard",en="Onin MacHammar",f=4}
t[2239]={n="Onin's Report",l=10,m=10,x=850,t=2,v=274,r=4294967373,c=8,p={2238},g={0,-5337,563},e={0,-4648,-1124},gn="Onin MacHammar",en="Hulfdan Blackbeard",f=4}
t[2240]={n="The Hidden Chamber",l=40,m=35,x=3900,t=3,v=600,r=4294967373,p={2398},e={0,-4631,-1304},gn="Baelog",en="Prospector Stormpike",f=32}
t[2241]={n="The Apple Falls",l=10,m=10,x=400,t=2,v=262,r=4294967373,c=8,g={1,9790,944},e={1,10084,2547},gn="Jannok Breezesong",en="Syurna",f=4}
t[2242]={n="Destiny Calls",l=10,m=10,x=850,t=3,v=100,r=4294967373,c=8,p={2241},g={1,10084,2547},e={1,10084,2547},o={1,11056,1925},gn="Syurna",f=4}
t[2258]={n="Badlands Reagent Run",l=39,m=36,x=3000,t=2,v=966,r=8589934770,g={0,-6653,-2139},e={0,-6653,-2139},o={0,-6892,-2473,0,-7280,-3433,0,-7270,-3174},gn="Jarkal Mossmeld"}
t[2259]={n="Erion Shadewhisper",l=16,m=16,x=100,t=4,v=119,r=4294967373,c=8,g={1,9790,944},e={1,10055,2573},gn="Jannok Breezesong",en="Erion Shadewhisper",f=4}
t[2260]={n="Erion's Behest",l=16,m=16,x=600,t=4,v=128,r=4294967373,c=8,p={2259},g={1,10055,2573},e={0,-8820,363},gn="Erion Shadewhisper",en="Renzik \"The Shiv\"",f=4}
t[2278]={n="The Platinum Discs",l=47,m=40,x=4200,t=5,v=2629,gn="The Discs of Norgannon",f=1}
t[2279]={n="The Platinum Discs",l=47,m=40,x=5250,t=2,v=908,r=4294967373,p={2278},e={0,-4667,-1266},gn="The Discs of Norgannon",en="High Explorer Magellas",f=32}
t[2280]={n="The Platinum Discs",l=47,m=40,x=5250,t=2,v=908,r=8589934770,p={2278},e={1,-1176,158},gn="The Discs of Norgannon",en="Sage Truthseeker",f=32}
t[2281]={n="Redridge Rendezvous",l=16,m=16,x=100,t=3,v=176,r=4294967373,c=8,g={0,-8820,363},e={0,-9328,-2180},gn="Renzik \"The Shiv\"",en="Lucius",f=4}
t[2282]={n="Alther's Mill",l=20,m=16,x=1600,t=2,v=426,r=4294967373,c=8,p={2281},g={0,-9328,-2180},e={0,-9328,-2180},o={0,-9222,-2701},gn="Lucius",f=4}
t[2283]={n="Necklace Recovery",l=41,m=37,x=2500,t=5,v=290,r=8589934770,g={1,1932,-4515},e={1,1932,-4515},o={0,-6169,-2939,0,-6169,-3032,0,-6259,-2949},gn="Dran Droffers",f=1}
t[2284]={n="Necklace Recovery, Take 2",l=41,m=37,x=2500,t=5,v=654,r=8589934770,p={2283},g={1,1932,-4515},gn="Dran Droffers",en="Remains of a Paladin",f=33}
t[2298]={n="Kingly Shakedown",l=16,m=16,x=100,t=4,v=15,r=4294967373,c=8,p={2299},g={0,-4648,-1124},e={0,-8820,363},gn="Hulfdan Blackbeard",en="Renzik \"The Shiv\"",f=4}
t[2299]={n="To Hulfdan!",l=16,m=16,x=100,t=4,v=67,r=4294967373,c=8,g={0,-5604,-540},e={0,-4648,-1124},gn="Hogral Bakkan",en="Hulfdan Blackbeard",f=4}
t[2300]={n="SI:7",l=16,m=16,x=100,t=4,v=65,r=4294967373,c=8,g={0,-9466,13},e={0,-8820,363},gn="Keryn Sylvius",en="Renzik \"The Shiv\"",f=4}
t[2318]={n="Translating the Journal",l=42,m=37,x=3500,t=3,v=694,r=8589934770,p={2284},e={0,-6653,-2139},gn="Remains of a Paladin",en="Jarkal Mossmeld",si="Untranslated Journal",f=32}
t[2338]={n="Translating the Journal",l=42,m=37,x=350,t=4,v=389,r=8589934770,p={2318},g={0,-6653,-2139},e={0,-6653,-2139},gn="Jarkal Mossmeld",f=32}
t[2339]={n="Find the Gems and Power Source",l=44,m=37,x=3800,t=5,v=1087,r=8589934770,p={2338},g={0,-6653,-2139},e={0,-6653,-2139},gn="Jarkal Mossmeld",f=1}
t[2340]={n="Deliver the Gems",l=44,m=37,x=1900,t=3,v=872,r=8589934770,p={2339},g={0,-6653,-2139},e={1,1932,-4515},gn="Jarkal Mossmeld",en="Dran Droffers"}
t[2341]={n="Necklace Recovery, Take 3",l=44,m=40,x=5500,t=2,v=1170,r=8589934770,p={2340},g={1,1932,-4515},e={0,-6653,-2139},gn="Dran Droffers",en="Jarkal Mossmeld"}
t[2342]={n="Reclaimed Treasures",l=43,m=33,x=3600,t=4,v=186,r=8589934770,g={0,1567,275},e={0,1567,275},o={0,-6199,-2930},gn="Patrick Garrett"}
t[2358]={n="Horns of Nez'ra",l=22,m=16,x=1800,t=3,v=400,r=4294967373,c=8,g={0,-9333,-2180},e={0,-9333,-2180},o={0,-9393,-3074},gn="Arantir",f=4}
t[2359]={n="Klaven's Tower",l=24,m=20,x=2000,t=3,v=389,r=4294967373,c=8,p={2360},g={0,-11035,619},e={0,-8815,362},o={0,-11126,568},gn="Agent Kearnen",en="Master Mathias Shaw",f=4}
t[2360]={n="Mathias and the Defias",l=20,m=20,x=400,t=2,v=422,r=4294967373,c=8,g={0,-8815,362},e={0,-11035,619},gn="Master Mathias Shaw",en="Agent Kearnen",f=4}
t[2361]={n="Restoring the Necklace",l=44,m=37,x=5500,t=3,v=846,r=4294967373,p={2204},g={0,-4588,-1001},e={0,-4588,-1001},gn="Talvash del Kissel",f=32}
t[2378]={n="Find the Shattered Hand",l=16,m=16,x=100,t=4,v=21,r=8589934770,c=8,ex={2380},g={0,1436,72},e={1,1771,-4284},gn="Mennet Carkad",en="Shenthul",f=4}
t[2379]={n="Zando'zan",l=16,m=16,x=1443,t=3,v=263,r=8589934770,c=8,g={1,1771,-4284},e={1,1779,-4280},gn="Shenthul",en="Zando'zan",f=44}
t[2380]={n="To Orgrimmar!",l=16,m=16,x=100,t=4,v=37,r=8589934770,c=8,ex={2378},g={1,268,-4711},e={1,1771,-4284},gn="Kaplak",en="Shenthul",f=4}
t[2381]={n="Plundering the Plunderers",l=18,m=16,x=1400,t=2,v=343,r=8589934770,c=8,p={2382},g={1,-841,-3768},e={1,-841,-3768},o={1,-1461,-3947},gn="Wrenix the Wretched",f=4}
t[2382]={n="Wrenix of Ratchet",l=16,m=16,x=100,t=4,v=153,r=8589934770,c=8,p={2379},g={1,1779,-4280},e={1,-841,-3768},gn="Zando'zan",en="Wrenix the Wretched",f=4}
t[2383]={n="Simple Parchment",l=1,m=1,x=50,t=3,v=67,r=2,c=1,p={788},g={1,-600,-4186},e={1,-639,-4230},gn="Gornek",en="Frang",f=132}
t[2398]={n="The Lost Dwarves",l=40,m=35,x=300,t=5,v=286,r=4294967373,g={0,-4631,-1304},gn="Prospector Stormpike",en="Baelog",f=33}
t[2399]={n="The Sprouted Fronds",l=10,m=4,x=100,t=4,v=15,r=4294967373,p={931},g={1,9504,721},e={1,9504,721},gn="Sprouted Frond",f=32}
t[2418]={n="Power Stones",l=36,m=30,x=3500,t=5,v=745,g={0,-6767,-3134},e={0,-6767,-3134},gn="Rigglefuzz",f=1}
t[2438]={n="The Emerald Dreamcatcher",l=6,m=1,x=400,t=2,v=187,r=4294967373,g={1,9899,985},e={1,9899,985},o={1,9807,351},gn="Tallonkai Swiftroot"}
t[2439]={n="The Platinum Discs",l=47,m=40,x=400,t=2,v=1627,r=4294967373,p={2279},g={0,-4667,-1266},e={0,-4887,-978},gn="High Explorer Magellas",en="Dinita Stonemantle"}
t[2440]={n="The Platinum Discs",l=47,m=40,x=400,t=2,v=2208,r=8589934770,p={2280},g={1,-1176,158},e={1,-1081,30},gn="Sage Truthseeker",en="Bena Winterhoof"}
t[2458]={n="Deep Cover",l=20,m=20,x=1200,t=1,v=877,r=8589934770,c=8,p={2460},g={1,1771,-4284},e={1,1237,-2995},gn="Shenthul",en="Taskmaster Fizzule",f=4}
t[2459]={n="Ferocitas the Dream Eater",l=8,m=1,x=900,t=2,v=178,r=4294967373,p={2438},g={1,9899,985},e={1,9899,985},o={1,10050,314,1,9958,267},gn="Tallonkai Swiftroot"}
t[2460]={n="The Shattered Salute",l=20,m=20,x=150,t=2,v=341,r=8589934770,c=8,g={1,1771,-4284},e={1,1771,-4284},o={1,1771,-4284},gn="Shenthul",f=4}
t[2478]={n="Mission: Possible But Not Probable",l=24,m=20,x=2000,t=4,v=134,r=8589934770,c=8,p={2458},g={1,1237,-2995},e={1,1771,-4284},o={1,1227,-2924},gn="Taskmaster Fizzule",en="Shenthul",f=4}
t[2479]={n="Hinott's Assistance",l=26,m=20,x=1100,t=4,v=247,r=8589934770,c=8,p={2478},g={1,1771,-4284},e={0,-9,-905},gn="Shenthul",en="Serge Hinott",f=4}
t[2480]={n="Hinott's Assistance",l=20,m=20,x=150,t=4,v=120,r=8589934770,c=8,p={2479},g={0,-9,-905},e={0,-9,-905},o={0,-10,-905},gn="Serge Hinott",f=4}
t[2498]={n="Return to Denalan",l=9,m=4,x=100,t=2,v=155,r=4294967373,p={923},g={1,10086,2534},e={1,9507,714},gn="Rellian Greenspyre",en="Denalan"}
t[2499]={n="Oakenscowl",l=9,m=4,x=1000,t=1,v=351,r=4294967373,p={2498},g={1,9507,714},e={1,9507,714},o={1,9282,1077},gn="Denalan"}
t[2500]={n="Badlands Reagent Run",l=39,m=36,x=3000,t=2,v=763,r=4294967373,g={0,-5396,-3016},e={0,-5396,-3016},o={0,-6892,-2473,0,-7280,-3433,0,-7270,-3174},gn="Ghak Healtouch"}
t[2501]={n="Badlands Reagent Run II",l=44,m=40,x=3800,t=4,v=456,r=4294967373,pg={2500,17},g={0,-5396,-3016},e={0,-5396,-3016},o={0,-6789,-4131,0,-6681,-4098,0,-6766,-4028},gn="Ghak Healtouch",sk={171,210},f=64}
t[2518]={n="Tears of the Moon",l=12,m=5,x=1200,t=2,v=231,r=4294967373,p={2519},g={1,9632,2550},e={1,9632,2550},o={1,10965,1382,1,10980,1715},gn="Priestess A'moora"}
t[2519]={n="The Temple of the Moon",l=10,m=5,x=100,t=1,v=786,r=4294967373,p={98391},g={1,9915,2632},e={1,9632,2550},gn="Sister Aquinne",en="Priestess A'moora"}
t[2520]={n="Sathrah's Sacrifice",l=12,m=5,x=900,t=1,v=649,r=4294967373,p={2518},g={1,9632,2550},e={1,9632,2550},o={1,9634,2524},gn="Priestess A'moora"}
t[2521]={n="To Serve Kum'isha",l=55,m=45,x=84500,t=1,v=44400,g={0,-11363,-2983},e={0,-11363,-2983},o={0,-11452,-3021,0,-11686,-2955},gn="Kum'isha the Collector"}
t[2541]={n="The Sleeping Druid",l=8,m=3,x=700,t=2,v=151,r=4294967373,g={1,9741,1526},e={1,9741,1526},o={1,9774,1589,1,9189,1389,1,9798,1521},gn="Oben Rageclaw"}
t[2561]={n="Druid of the Claw",l=10,m=3,x=1100,t=1,v=333,r=4294967373,p={2541},g={1,9741,1526},e={1,9741,1526},o={1,9843,1496},gn="Oben Rageclaw"}
t[2581]={n="Snickerfang Jowls",l=50,m=45,x=4700,t=3,v=693,g={0,-10884,-2935},e={0,-10884,-2935},o={0,-10990,-2825,0,-11359,-3203,0,-11473,-3052},gn="Bloodmage Drazial"}
t[2583]={n="A Boar's Vitality",l=50,m=45,x=4700,t=3,v=624,g={0,-10884,-2935},e={0,-10884,-2935},o={0,-11213,-3183,0,-11205,-3312,0,-11820,-2968},gn="Bloodmage Drazial"}
t[2585]={n="The Decisive Striker",l=50,m=45,x=4700,t=3,v=632,g={0,-10884,-2935},e={0,-10884,-2935},o={0,-11212,-3184,0,-11354,-3197,0,-11228,-3092},gn="Bloodmage Drazial"}
t[2601]={n="The Basilisk's Bite",l=50,m=45,x=4700,t=3,v=884,g={0,-10886,-2938},e={0,-10886,-2938},o={0,-11814,-2960,0,-11208,-3308,0,-11132,-2732},gn="Bloodmage Lynnore"}
t[2603]={n="Vulture's Vigor",l=50,m=45,x=4700,t=2,v=970,g={0,-10886,-2938},e={0,-10886,-2938},o={0,-10990,-2822,0,-11368,-2801,0,-11109,-2730},gn="Bloodmage Lynnore"}
t[2605]={n="The Thirsty Goblin",l=49,m=44,x=4600,t=4,v=331,g={1,-7193,-3793},e={1,-7193,-3793},o={1,-8930,-2216,1,-8844,-2345,1,-8963,-2309},gn="Marin Noggenfogger"}
t[2606]={n="In Good Taste",l=49,m=44,x=450,t=1,v=3149,p={2605},g={1,-7193,-3793},e={1,-7111,-3742},gn="Marin Noggenfogger",en="Sprinkle"}
t[2607]={n="The Touch of Zanzil",l=20,m=20,x=1980,t=2,v=343,r=4294967373,c=8,p={2359},g={0,-8815,362},e={0,-8806,332},gn="Master Mathias Shaw",en="Doc Mixilpixil",f=44}
t[2608]={n="The Touch of Zanzil",l=20,m=20,x=150,t=2,v=502,r=4294967373,c=8,p={2607},g={0,-8806,332},e={0,-8806,332},o={0,-8808,331},gn="Doc Mixilpixil",f=4}
t[2609]={n="The Touch of Zanzil",l=20,m=20,x=1200,t=4,v=79,r=4294967373,c=8,p={2608},g={0,-8806,332},e={0,-8806,332},o={1,-4158,-2196,0,-8986,753,0,-8812,342},gn="Doc Mixilpixil",f=4}
t[2621]={n="The Disgraced One",l=50,m=45,x=1200,t=1,v=12962,r=8589934770,p={2784},g={0,-10632,-3009},e={0,-10461,-3319},gn="Fallen Hero of the Horde",en="Dispatch Commander Ruag"}
t[2622]={n="The Missing Orders",l=50,m=45,x=1200,t=1,v=40480,r=8589934770,p={2621},g={0,-10461,-3319},e={0,-10498,-3254},gn="Dispatch Commander Ruag",en="Bengor"}
t[2623]={n="The Swamp Talker",l=55,m=45,x=56500,t=1,v=17872,r=8589934770,p={2622},g={0,-10498,-3254},e={0,-10632,-3009},o={0,-10968,-3659},gn="Bengor",en="Fallen Hero of the Horde"}
t[2641]={n="Sprinkle's Secret Ingredient",l=49,m=44,x=4600,t=4,v=450,p={2606},g={1,-7111,-3742},e={1,-7111,-3742},o={0,-61,-3156,0,-72,-3107},gn="Sprinkle"}
t[2661]={n="Delivery for Marin",l=49,m=44,x=450,t=3,v=600,p={2641},g={1,-7111,-3742},e={1,-7193,-3793},gn="Sprinkle",en="Marin Noggenfogger"}
t[2662]={n="Noggenfogger Elixir",l=49,m=44,x=0,t=4,v=0,p={2661},g={1,-7193,-3793},e={1,-7193,-3793},gn="Marin Noggenfogger",f=32}
t[2681]={n="The Stones That Bind Us",l=57,m=45,x=75500,t=2,v=10182,p={2801},g={0,-10632,-3009},e={0,-10632,-3009},o={0,-11682,-3086,0,-11830,-3353,0,-11704,-3296},gn="Fallen Hero of the Horde"}
t[2701]={n="Heroes of Old",l=57,m=45,x=60000,t=2,v=14532,p={2702},g={0,-10630,-2991},e={0,-10633,-2986},gn="Corporal Thund Splithoof",en="Spectral Lockbox",f=32}
t[2702]={n="Heroes of Old",l=57,m=45,x=30000,t=2,v=10419,p={2681},g={0,-10632,-3009},e={0,-10630,-2991},gn="Fallen Hero of the Horde",en="Corporal Thund Splithoof",f=32}
t[2721]={n="Kirith",l=58,m=45,x=62000,t=1,v=51681,p={2701},g={0,-10632,-3009},e={0,-11261,-3546},gn="Fallen Hero of the Horde",en="Spirit of Kirith"}
t[2741]={n="The Super Egg-O-Matic",l=60,m=42,x=4200,t=4,v=240,g={1,-7115,-3833},e={1,-7115,-3833},o={1,-5932,1504,1,-5905,1394,1,-5866,1368},gn="Egg-O-Matic"}
t[2742]={n="Rin'ji is Trapped!",l=47,m=42,x=4200,t=2,v=1269,r=8589934770,g={0,263,-2758},e={0,-48,-4898},o={0,22,-2907},gn="Rin'ji",en="Rin'ji's Secret"}
t[2743]={n="The Cover of Darkness",l=60,m=45,x=33000,t=1,v=38005,p={2721},g={0,-11261,-3546},e={0,-10632,-3009},gn="Spirit of Kirith",en="Fallen Hero of the Horde"}
t[2744]={n="The Demon Hunter",l=60,m=45,x=66000,t=2,v=12477,p={2743},g={0,-10632,-3009},e={1,3098,-6361},o={1,3098,-6361},gn="Fallen Hero of the Horde",en="Loramus Thalipedes"}
t[2745]={n="Infiltrating the Castle",l=31,m=16,x=250,t=2,v=729,r=4294967373,p={350},g={0,-8854,576},e={0,-8408,451},gn="Elling Trias",en="Tyrion"}
t[2746]={n="Items of Some Consequence",l=31,m=16,x=650,t=4,v=119,r=4294967373,p={2745},g={0,-8408,451},e={0,-8408,451},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Tyrion"}
t[2751]={n="Barbaric Battlements",l=32,m=32,x=2600,t=3,v=342,r=8589934770,g={1,2064,-4792},e={1,2064,-4792},o={0,-3654,-2601},gn="Orokk Omosh",sk={164,140},f=64}
t[2752]={n="On Iron Pauldrons",l=32,m=32,x=2600,t=2,v=1196,r=8589934770,p={2751},g={1,2064,-4792},e={1,2064,-4792},gn="Orokk Omosh",sk={164,1},f=64}
t[2753]={n="Trampled Under Foot",l=36,m=32,x=2800,t=2,v=794,r=8589934770,p={2752},g={1,2064,-4792},e={1,2064,-4792},gn="Orokk Omosh",sk={164,1},f=64}
t[2754]={n="Horns of Frenzy",l=36,m=32,x=2800,t=3,v=584,r=8589934770,p={2753},g={1,2064,-4792},e={1,2064,-4792},gn="Orokk Omosh",sk={164,1},f=64}
t[2755]={n="Joys of Omosh",l=36,m=32,x=300,t=4,v=100,r=8589934770,p={2754},g={1,2064,-4792},e={1,2064,-4792},o={1,2064,-4792},gn="Orokk Omosh",sk={164,1},f=64}
t[2756]={n="The Old Ways",l=40,m=40,x=3200,t=1,v=1564,r=8589934770,g={1,2056,-4816},e={1,2056,-4816},gn="Aturk the Anvil",sk={164,210},f=64}
t[2757]={n="Booty Bay or Bust!",l=40,m=40,x=1600,t=2,v=1274,r=8589934770,p={2756},g={1,2054,-4809},e={0,-14377,378},gn="Ox",en="McGavan",sk={164,210},f=64}
t[2758]={n="The Origins of Smithing",l=40,m=40,x=3200,t=1,v=2737,r=4294967373,ex={80241},g={0,-8422,631},e={0,-8422,631},gn="Hank the Hammer",sk={164,210},f=64}
t[2759]={n="In Search of Galvan",l=40,m=40,x=1600,t=3,v=664,r=4294967373,p={2758},g={0,-8422,631},e={0,-14377,378},gn="Hank the Hammer",en="McGavan",sk={164,210},f=64}
t[2760]={n="The Mithril Order",l=40,m=40,x=3200,t=1,v=2625,p={2757,2759},g={0,-14377,378},e={0,-12040,-1009},gn="McGavan",en="Galvan the Ancient",sk={164,210},f=64}
t[2761]={n="Smelt On, Smelt Off",l=45,m=40,x=3900,t=1,v=2810,p={2760},g={0,-12040,-1009},e={0,-12040,-1009},gn="Galvan the Ancient",sk={164,210},f=64}
t[2762]={n="The Great Silver Deceiver",l=45,m=40,x=3900,t=4,v=491,p={2760},g={0,-12040,-1009},e={0,-12040,-1009},o={1,6788,-5099,0,3004,-4886,0,3191,-4640},gn="Galvan the Ancient",sk={164,210},f=64}
t[2763]={n="The Art of the Imbue",l=45,m=40,x=3900,t=5,v=166,p={2760},g={0,-12040,-1009},e={0,-12040,-1009},o={0,-2076,-3300,0,-2030,-3318,0,-1896,-3200},gn="Galvan the Ancient",sk={164,210},f=65}
t[2764]={n="Galvan's Finest Pupil",l=45,m=40,x=2900,t=1,v=2328,p={2761},g={0,-12040,-1009},e={1,-7198,-3766},gn="Galvan the Ancient",en="Trenton Lighthammer",sk={164,210},f=64}
t[2765]={n="Expert Blacksmith!",l=45,m=40,x=3900,t=2,v=1300,pg={2761,2762,2763},g={0,-12040,-1009},e={0,-12040,-1009},o={0,-12040,-1009},gn="Galvan the Ancient",sk={164,210},f=64}
t[2766]={n="Find OOX-22/FE!",l=45,m=40,x=3900,t=2,v=1074,e={1,-4947,1734},en="Homing Robot OOX-22/FE",si="OOX-22/FE Distress Beacon",f=32}
t[2767]={n="Rescue OOX-22/FE!",l=45,m=40,x=4900,t=2,v=1172,p={2766},g={1,-4947,1734},e={0,-14417,411},o={1,-4378,2272},gn="Homing Robot OOX-22/FE",en="Oglethorpe Obnoticus"}
t[2768]={n="Divino-matic Rod",l=47,m=40,x=12978,t=5,v=7787,g={1,-7187,-3839},e={1,-7187,-3839},gn="Chief Engineer Bilgewhizzle",f=17}
t[2769]={n="The Brassbolts Brothers",l=46,m=40,x=400,t=2,v=1330,r=4294967373,g={0,-4812,-1251},e={1,-6229,-3872},gn="Klockmort Spannerspan",en="Wizzle Brassbolts"}
t[2770]={n="Gahz'rilla",l=50,m=40,x=14626,t=1,v=2925,p={2769},g={1,-6229,-3872},e={1,-6229,-3872},o={1,-7195,-3946},gn="Wizzle Brassbolts"}
t[2771]={n="A Good Head On Your Shoulders",l=45,m=40,x=3900,t=1,v=1914,p={2764},g={1,-7198,-3766},e={1,-7198,-3766},gn="Trenton Lighthammer",sk={164,210},f=64}
t[2772]={n="The World At Your Feet",l=45,m=40,x=3900,t=1,v=1914,p={2764},g={1,-7198,-3766},e={1,-7198,-3766},gn="Trenton Lighthammer",sk={164,210},f=64}
t[2773]={n="The Mithril Kid",l=45,m=40,x=3900,t=1,v=1914,p={2764},g={1,-7198,-3766},e={1,-7198,-3766},gn="Trenton Lighthammer",sk={164,210},f=64}
t[2781]={n="WANTED: Caliph Scorpidsting",l=46,m=39,x=5000,t=2,v=1110,g={1,-6900,-4829},e={1,-7187,-3839},ga={{1,-6900,-4829,"Wanted Poster"},{1,-7119,-3795,"Wanted Poster"}},o={1,-7631,-4481},gn="Wanted Poster",en="Chief Engineer Bilgewhizzle"}
t[2782]={n="Rin'ji's Secret",l=47,m=42,x=2100,t=4,v=464,r=8589934770,p={2742},g={0,-48,-4898},e={0,1668,172},gn="Rin'ji's Secret",en="Oran Snakewrithe"}
t[2783]={n="Petty Squabbles",l=57,m=50,x=45000,t=1,v=45586,r=4294967373,g={0,-10998,-3505},e={0,-10632,-3009},gn="Ambassador Ardalan",en="Fallen Hero of the Horde"}
t[2784]={n="Fall From Grace",l=50,m=45,x=450,t=2,v=1631,r=8589934770,g={0,-10632,-3009},e={0,-10632,-3009},o={0,-10632,-3009},gn="Fallen Hero of the Horde"}
t[2801]={n="A Tale of Sorrow",l=57,m=45,x=6000,t=2,v=15476,p={2623,2783},g={0,-10632,-3009},e={0,-10632,-3009},o={0,-10632,-3009},gn="Fallen Hero of the Horde"}
t[2821]={n="The Mark of Quality",l=46,m=40,x=4100,t=2,v=917,r=4294967373,g={1,-4345,3313},e={1,-4345,3313},o={1,-5101,1853,1,-5186,1827,1,-5127,1774},gn="Pratt McGrubben"}
t[2822]={n="The Mark of Quality",l=46,m=40,x=4100,t=3,v=898,r=8589934770,g={1,-4355,269},e={1,-4355,269},o={1,-5101,1853,1,-5186,1827,1,-5127,1774},gn="Jangdor Swiftstrider"}
t[2841]={n="Rig Wars",l=35,m=25,x=2800,t=5,v=1017,r=8589934770,g={1,2036,-4746},e={1,2036,-4746},gn="Nogg",f=1}
t[2842]={n="Chief Engineer Scooty",l=35,m=20,x=250,t=4,v=53,r=8589934770,g={1,2037,-4739},e={0,-14465,460},gn="Sovik",en="Scooty"}
t[2843]={n="Gnomer-gooooone!",l=35,m=20,x=0,t=4,v=0,r=8589934770,p={2842},g={0,-14465,460},e={0,-14465,460},o={0,-14465,460},gn="Scooty"}
t[2844]={n="The Giant Guardian",l=49,m=44,x=3400,t=1,v=3804,r=4294967373,g={1,-3386,2496},e={1,-2844,2785},gn="Rockbiter",en="Shay Leafrunner"}
t[2845]={n="Wandering Shay",l=49,m=44,x=4600,t=2,v=1191,r=4294967373,p={2844},g={1,-2844,2785},e={1,-3386,2496},o={1,-2844,2783,1,-3377,2502},gn="Shay Leafrunner",en="Rockbiter"}
t[2846]={n="Tiara of the Deep",l=46,m=40,x=12100,t=5,v=12517,p={2861},g={1,-4032,-3393},e={1,-4032,-3393},gn="Tabetha",f=17}
t[2847]={n="Wild Leather Armor",l=45,m=30,x=2000,t=5,v=823,r=4294967373,g={1,-4345,3313},e={1,-4345,3313},o={1,-7746,-1732,1,-7754,-1960,1,-7486,-1955},gn="Pratt McGrubben",sk={165,200},f=65}
end)()
;(function() local t = ns.Lib
t[2848]={n="Wild Leather Shoulders",l=45,m=30,x=2900,t=5,v=915,r=4294967373,p={2847},g={1,-4345,3313},e={1,-4345,3313},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Pratt McGrubben",sk={165,225},f=65}
t[2849]={n="Wild Leather Vest",l=45,m=30,x=2900,t=2,v=984,r=4294967373,p={2847},ex={82657},g={1,-4345,3313},e={1,-4345,3313},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Pratt McGrubben",sk={165,225},f=64}
t[2850]={n="Wild Leather Helmet",l=45,m=30,x=2900,t=2,v=984,r=4294967373,p={2847},g={1,-4345,3313},e={1,-4345,3313},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Pratt McGrubben",sk={165,225},f=64}
t[2851]={n="Wild Leather Boots",l=45,m=30,x=2900,t=2,v=929,r=4294967373,pg={2848,2849,2850},g={1,-4345,3313},e={1,-4345,3313},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Pratt McGrubben",sk={165,225},f=64}
t[2852]={n="Wild Leather Leggings",l=45,m=30,x=2900,t=2,v=929,r=4294967373,pg={2848,2849,2850},g={1,-4345,3313},e={1,-4345,3313},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Pratt McGrubben",sk={165,225},f=64}
t[2853]={n="Master of the Wild Leather",l=45,m=30,x=3900,t=2,v=1173,r=4294967373,pg={2851,2852},g={1,-4345,3313},e={1,10086,2256},gn="Pratt McGrubben",en="Telonis",sk={165,225},f=64}
t[2854]={n="Wild Leather Armor",l=45,m=30,x=2000,t=5,v=1199,r=8589934770,g={1,-4355,269},e={1,-4355,269},o={1,-7746,-1732,1,-7754,-1960,1,-7486,-1955},gn="Jangdor Swiftstrider",sk={165,200},f=65}
t[2855]={n="Wild Leather Shoulders",l=45,m=30,x=2900,t=5,v=915,r=8589934770,p={2854},g={1,-4355,269},e={1,-4355,269},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Jangdor Swiftstrider",sk={165,225},f=65}
t[2856]={n="Wild Leather Vest",l=45,m=30,x=2900,t=2,v=984,r=8589934770,p={2854},ex={82656},g={1,-4355,269},e={1,-4355,269},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Jangdor Swiftstrider",sk={165,225},f=64}
t[2857]={n="Wild Leather Helmet",l=45,m=30,x=2900,t=2,v=984,r=8589934770,p={2854},g={1,-4355,269},e={1,-4355,269},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Jangdor Swiftstrider",sk={165,225},f=64}
t[2858]={n="Wild Leather Boots",l=48,m=30,x=2900,t=2,v=929,r=8589934770,pg={2855,2856,2857},g={1,-4355,269},e={1,-4355,269},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Jangdor Swiftstrider",sk={165,225},f=64}
t[2859]={n="Wild Leather Leggings",l=45,m=30,x=2900,t=2,v=929,r=8589934770,pg={2855,2856,2857},g={1,-4355,269},e={1,-4355,269},o={0,-660,-3770,0,-561,-3867,0,-548,-3814},gn="Jangdor Swiftstrider",sk={165,225},f=64}
t[2860]={n="Master of the Wild Leather",l=45,m=30,x=3900,t=1,v=4065,r=8589934770,pg={2858,2859},g={1,-4355,269},e={1,-1146,83},gn="Jangdor Swiftstrider",en="Una",sk={165,225},f=64}
t[2861]={n="Tabetha's Task",l=46,m=40,x=410,t=2,v=1117,g={0,1814,56},e={1,-4032,-3393},ga={{0,1814,56,"Anastasia Hartwell"},{0,-4613,-929,"Bink"},{0,-8990,862,"Jennea Cannon"},{1,1468,-4220,"Deino"},{1,-949,248,"Ursyn Ghull"}},gn="Anastasia Hartwell",en="Tabetha"}
t[2862]={n="War on the Woodpaw",l=42,m=39,x=2600,t=2,v=1216,r=8589934770,g={1,-4334,236},e={1,-4334,236},o={1,-4988,407,1,-4963,645,1,-4992,71},gn="Hadoken Swiftstrider"}
t[2863]={n="Alpha Strike",l=43,m=39,x=2700,t=2,v=1168,r=8589934770,p={2862},g={1,-4334,236},e={1,-4334,236},o={1,-4988,407,1,-4889,659,1,-4961,653},gn="Hadoken Swiftstrider"}
t[2864]={n="Tran'rek",l=45,m=40,x=400,t=3,v=769,g={0,-14453,501},e={1,-7106,-3777},gn="Krazek",en="Tran'rek"}
t[2865]={n="Scarab Shells",l=45,m=40,x=8034,t=5,v=3597,p={2864},g={1,-7106,-3777},e={1,-7106,-3777},gn="Tran'rek",f=1}
t[2866]={n="The Ruins of Solarsal",l=43,m=40,x=2700,t=1,v=3487,r=4294967373,g={1,-4506,3337},e={1,-4792,3613},gn="Shandris Feathermoon",en="Solarsal Gazebo"}
t[2867]={n="Return to Feathermoon Stronghold",l=43,m=40,x=1800,t=1,v=2489,r=4294967373,p={2866},g={1,-4792,3613},e={1,-4506,3337},gn="Solarsal Gazebo",en="Shandris Feathermoon"}
t[2869]={n="Against the Hatecrest",l=43,m=40,x=2700,t=2,v=1605,r=4294967373,p={3130},g={1,-4506,3330},e={1,-4506,3330},o={1,-5573,3547,1,-4872,3552,1,-4842,3418},gn="Latronicus Moonspear"}
t[2870]={n="Against Lord Shalzaru",l=45,m=40,x=2900,t=2,v=917,r=4294967373,p={2869},g={1,-4506,3330},e={1,-4506,3330},o={1,-5631,3461},gn="Latronicus Moonspear"}
t[2871]={n="Delivering the Relic",l=45,m=40,x=3900,t=1,v=5200,r=4294967373,p={2870},g={1,-4506,3330},e={1,-4454,3351},gn="Latronicus Moonspear",en="Vestia Moonspear"}
t[2872]={n="Stoley's Debt",l=45,m=40,x=390,t=3,v=548,g={0,-14447,448},e={1,-6978,-4849},gn="\"Sea Wolf\" MacKinley",en="Stoley"}
t[2873]={n="Stoley's Shipment",l=45,m=40,x=3900,t=2,v=1013,p={2872},g={1,-6978,-4849},e={1,-6978,-4849},o={1,-8026,-5198},gn="Stoley"}
t[2874]={n="Deliver to MacKinley",l=45,m=40,x=3900,t=3,v=830,p={2873},g={1,-6978,-4849},e={0,-14447,448},gn="Stoley",en="\"Sea Wolf\" MacKinley"}
t[2875]={n="WANTED: Andre Firebeard",l=45,m=40,x=3900,t=3,v=775,g={1,-6900,-4829},e={1,-6974,-4846},ga={{1,-6900,-4829,"Wanted Poster"},{1,-7119,-3795,"Wanted Poster"}},o={1,-8043,-5281},gn="Wanted Poster",en="Security Chief Bilgewhizzle"}
t[2876]={n="Ship Schedules",l=45,m=40,x=4900,t=3,v=754,e={1,-6974,-4846},en="Security Chief Bilgewhizzle",si="Ship Schedule",f=32}
t[2877]={n="Skulk Rock Clean-up",l=48,m=40,x=4400,t=4,v=495,r=4294967373,g={0,323,-2146},e={0,323,-2146},o={0,404,-3784,0,329,-3780,0,410,-3327},gn="Fraggar Thundermantle"}
t[2879]={n="The Stave of Equinex",l=50,m=42,x=4700,t=3,v=887,r=4294967373,p={2943},g={1,-4475,3233},e={1,-2977,2743},o={1,-2977,2743},gn="Troyas Moonbreeze",en="Equinex Monolith"}
t[2880]={n="Troll Necklace Bounty",l=45,m=40,x=3900,t=4,v=477,r=4294967373,g={0,323,-2146},e={0,323,-2146},o={0,-208,-4158,0,-284,-4155,0,-307,-4218},gn="Fraggar Thundermantle"}
t[2902]={n="Woodpaw Investigation",l=43,m=39,x=1800,t=1,v=3633,r=8589934770,p={2863},g={1,-4334,236},e={1,-4958,463},gn="Hadoken Swiftstrider",en="Woodpaw Battle Map"}
t[2903]={n="The Battle Plans",l=43,m=39,x=3600,t=1,v=7090,r=8589934770,p={2902},g={1,-4958,463},e={1,-4334,236},gn="Woodpaw Battle Map",en="Hadoken Swiftstrider"}
t[2904]={n="A Fine Mess",l=30,m=24,x=2500,t=3,v=385,e={0,-14465,460},gn="Kernobee",en="Scooty",f=32}
t[2922]={n="Save Techbot's Brain!",l=26,m=20,x=2700,t=3,v=355,r=4294967373,p={2923},g={0,-4835,-1263},e={0,-4835,-1263},o={0,-4926,825},gn="Tinkmaster Overspark"}
t[2923]={n="Tinkmaster Overspark",l=26,m=20,x=200,t=4,v=194,r=4294967373,g={0,-8556,836},e={0,-4835,-1263},gn="Brother Sarno",en="Tinkmaster Overspark"}
t[2924]={n="Essential Artificials",l=30,m=24,x=3100,t=5,v=1388,r=4294967373,p={2925},g={0,-4812,-1251},e={0,-4812,-1251},gn="Klockmort Spannerspan",f=1}
t[2925]={n="Klockmort's Essentials",l=30,m=24,x=250,t=3,v=317,r=4294967373,g={1,9918,2309},e={0,-4812,-1251},gn="Mathiel",en="Klockmort Spannerspan"}
t[2926]={n="Gnogaine",l=27,m=20,x=2200,t=5,v=446,r=4294967373,p={2927},g={0,-5498,-458},e={0,-5498,-458},o={0,-5071,803,0,-4998,714,0,-5151,851},gn="Ozzie Togglevolt",f=1}
t[2927]={n="The Day After",l=27,m=20,x=200,t=2,v=745,r=4294967373,g={0,-4836,-1261},e={0,-5498,-458},gn="Gnoarn",en="Ozzie Togglevolt"}
t[2928]={n="Gyrodrillmatic Excavationators",l=30,m=20,x=2500,t=5,v=217,r=4294967373,g={0,-8391,635},e={0,-8391,635},o={0,-4926,825},gn="Shoni the Shilent",f=1}
t[2929]={n="The Grand Betrayal",l=35,m=25,x=2800,t=5,v=818,r=4294967373,g={0,-4828,-1257},e={0,-4828,-1257},gn="High Tinker Mekkatorque",f=3}
t[2930]={n="Data Rescue",l=30,m=25,x=3700,t=5,v=341,r=4294967373,p={2931},g={0,-4823,-1266},e={0,-4823,-1266},o={0,-4947,719,0,-4946,736,0,-4894,723},gn="Master Mechanic Castpipe",f=1}
t[2931]={n="Castpipe's Task",l=28,m=25,x=250,t=3,v=368,r=4294967373,g={1,730,340},e={0,-4823,-1266},gn="Gaxim Rustfizzle",en="Master Mechanic Castpipe"}
t[2932]={n="Grim Message",l=42,m=35,x=3500,t=4,v=190,r=8589934770,g={0,-12348,169},e={0,-12348,169},o={0,-25,-2476},gn="Nimboya"}
t[2933]={n="Venom Bottles",l=43,m=40,x=3600,t=1,v=2347,r=8589934770,g={0,-43,-2481},e={0,-7,-899},ga={{0,-43,-2481,"Venom Bottle"},{0,-15,-2790,"Venom Bottle"}},gn="Venom Bottle",en="Apothecary Lydon"}
t[2934]={n="Undamaged Venom Sac",l=45,m=40,x=3900,t=2,v=1160,r=8589934770,p={2933},g={0,-7,-899},e={0,-7,-899},o={0,-425,-2888,0,-428,-2788},gn="Apothecary Lydon",f=16}
t[2935]={n="Consult Master Gadrin",l=45,m=40,x=2900,t=1,v=1870,r=8589934770,p={2934},g={0,-7,-899},e={1,-826,-4921},gn="Apothecary Lydon",en="Master Gadrin"}
t[2936]={n="The Spider God",l=45,m=40,x=9991,t=5,v=800,r=8589934770,p={2935},g={1,-826,-4921},e={1,-826,-4921},o={1,-6790,-2889},gn="Master Gadrin",f=1}
t[2937]={n="Summoning Shadra",l=55,m=40,x=8450,t=3,v=1490,r=8589934770,p={2936},g={1,-826,-4921},e={0,-7,-899},o={0,-386,-2849},gn="Master Gadrin",en="Apothecary Lydon",f=16}
t[2938]={n="Venom to the Undercity",l=55,m=40,x=8450,t=2,v=2579,r=8589934770,p={2937},g={0,-7,-899},e={0,1434,405},gn="Apothecary Lydon",en="Master Apothecary Faranell"}
t[2939]={n="In Search of Knowledge",l=47,m=42,x=400,t=4,v=62,r=4294967373,g={1,-4475,3233},e={1,8701,993},gn="Troyas Moonbreeze",en="Daryn Lightwind"}
t[2940]={n="Feralas: A History",l=47,m=42,x=400,t=4,v=289,r=4294967373,p={2939},g={1,8727,1003},e={1,8701,993},gn="Feralas: A History",en="Daryn Lightwind",f=32}
t[2941]={n="The Borrower",l=48,m=42,x=1100,t=4,v=216,r=4294967373,p={2940},g={1,8701,993},e={1,-7113,-3831},gn="Daryn Lightwind",en="Curgle Cranklehop"}
t[2942]={n="The Morrow Stone",l=50,m=42,x=4700,t=2,v=1105,r=4294967373,p={2879},g={1,-2977,2743},e={1,-4475,3233},gn="Equinex Monolith",en="Troyas Moonbreeze"}
t[2943]={n="Return to Troyas",l=48,m=42,x=3300,t=4,v=336,r=4294967373,p={2944},g={1,8701,993},e={1,-4475,3233},gn="Daryn Lightwind",en="Troyas Moonbreeze"}
t[2944]={n="The Super Snapper FX",l=48,m=42,x=4400,t=3,v=568,r=4294967373,p={2941},g={1,-7113,-3831},e={1,8701,993},o={0,-28,-4670},gn="Curgle Cranklehop",en="Daryn Lightwind"}
t[2945]={n="Grime-Encrusted Ring",l=34,m=28,x=2700,t=5,v=748,en="The Sparklematic 5200",si="Grime-Encrusted Ring",f=33}
t[2946]={n="Seeing What Happens",l=50,m=45,x=4700,t=2,v=1559,r=4294967373,p={2963},g={0,-4632,-1327},e={1,-9619,-2815},gn="Historian Karnik",en="Uldum Pedestal"}
t[2947]={n="Return of the Ring",l=34,m=28,x=2700,t=3,v=415,r=4294967373,p={2945},e={0,-4588,-1001},gn="The Sparklematic 5200",en="Talvash del Kissel",f=32}
t[2948]={n="Gnome Improvement",l=35,m=28,x=0,t=5,v=0,r=4294967373,p={2947},g={0,-4588,-1001},e={0,-4588,-1001},o={1,896,-4772,1,10530,1984,1,9794,1529},gn="Talvash del Kissel",f=1}
t[2949]={n="Return of the Ring",l=34,m=28,x=2700,t=3,v=415,r=8589934770,p={2945},e={1,2036,-4746},gn="The Sparklematic 5200",en="Nogg",f=32}
t[2950]={n="Nogg's Ring Redo",l=35,m=28,x=0,t=5,v=0,r=8589934770,p={2949},g={1,2036,-4746},e={1,2036,-4746},o={1,896,-4772,1,10530,1984,1,9794,1529},gn="Nogg",f=1}
t[2951]={n="The Sparklematic 5200!",l=30,m=25,x=3630,t=5,v=1165,ex={4601,4602},o={0,-5125,-1695},gn="The Sparklematic 5200",f=9}
t[2952]={n="The Sparklematic 5200!",l=30,m=25,x=2500,t=5,v=385,p={2951,4601,4602},ex={4605,4606},gn="The Sparklematic 5200",f=33}
t[2954]={n="The Stone Watcher",l=50,m=45,x=4700,t=2,v=2186,p={2946,2966},g={1,-9619,-2813},e={1,-9619,-2815},o={1,-9619,-2813},gn="Stone Watcher of Norgannon",en="Uldum Pedestal"}
t[2962]={n="The Only Cure is More Green Glow",l=30,m=20,x=2500,t=5,v=484,r=4294967373,p={2926},g={0,-5498,-458},e={0,-5498,-458},gn="Ozzie Togglevolt",f=1}
t[2963]={n="Portents of Uldum",l=50,m=45,x=450,t=1,v=4507,r=4294967373,p={2439},g={0,-4667,-1266},e={0,-4632,-1327},gn="High Explorer Magellas",en="Historian Karnik"}
t[2964]={n="A Future Task",l=50,m=45,x=4700,t=1,v=6267,r=4294967373,p={2977},g={0,-4632,-1327},e={0,-4667,-1266},gn="Historian Karnik",en="High Explorer Magellas"}
t[2965]={n="Portents of Uldum",l=50,m=45,x=450,t=1,v=2981,r=8589934770,p={2440},g={1,-1176,158},e={1,-1070,-273},gn="Sage Truthseeker",en="Nara Wildmane"}
t[2966]={n="Seeing What Happens",l=50,m=45,x=4700,t=3,v=553,r=8589934770,p={2965},g={1,-1070,-273},e={1,-9619,-2815},gn="Nara Wildmane",en="Uldum Pedestal"}
t[2967]={n="Return to Thunder Bluff",l=50,m=45,x=450,t=4,v=176,r=8589934770,p={2954},g={1,-9619,-2815},e={1,-1070,-273},gn="Uldum Pedestal",en="Nara Wildmane"}
t[2968]={n="A Future Task",l=50,m=45,x=4700,t=1,v=4144,r=8589934770,p={2967},g={1,-1070,-273},e={1,-1176,158},ga={{1,-1070,-273,"Nara Wildmane"},{1,-1176,158,"Sage Truthseeker"}},gn="Nara Wildmane",en="Sage Truthseeker"}
t[2969]={n="Freedom for All Creatures",l=47,m=38,x=3200,t=1,v=3628,r=4294967373,g={1,-4482,859},e={1,-4482,859},o={1,-4532,787,0,-11600,-699},gn="Kindal Moonweaver"}
t[2970]={n="Doling Justice",l=47,m=38,x=3200,t=2,v=1018,r=4294967373,p={2969},g={1,-4480,858},e={1,-4480,858},o={1,-4164,801,1,-4521,785,1,-4170,635},gn="Jer'kai Moonweaver"}
t[2972]={n="Doling Justice",l=47,m=38,x=5250,t=4,v=363,r=4294967373,p={2970},g={1,-4480,858},e={1,9663,2525},gn="Jer'kai Moonweaver",en="Tyrande Whisperwind"}
t[2973]={n="A New Cloak's Sheen",l=45,m=38,x=3900,t=2,v=1039,r=8589934770,g={1,-4347,164},e={1,-4347,164},o={1,-4595,716,1,-4466,632,1,-4540,584},gn="Krueg Skullsplitter",f=16}
t[2974]={n="A Grim Discovery",l=45,m=38,x=3900,t=3,v=532,r=8589934770,p={2973},g={1,-4347,164},e={1,-4347,164},o={1,-4109,563,1,-4206,584},gn="Krueg Skullsplitter",f=16}
t[2975]={n="The Ogres of Feralas",l=43,m=38,x=2700,t=3,v=635,r=8589934770,p={2981},g={1,-4353,162},e={1,-4353,162},o={1,-3910,179,1,-3550,225,1,-3996,-152},gn="Rok Orhan"}
t[2976]={n="A Grim Discovery",l=45,m=37,x=4850,t=4,v=407,r=8589934770,p={2974},g={1,-4347,164},e={1,1954,-4736},gn="Krueg Skullsplitter",en="Belgrom Rockmaul"}
t[2977]={n="Return to Ironforge",l=50,m=45,x=450,t=4,v=496,r=4294967373,p={2954},g={1,-9619,-2815},e={0,-4632,-1327},gn="Uldum Pedestal",en="Historian Karnik"}
t[2978]={n="The Gordunni Scroll",l=43,m=38,x=1800,t=1,v=2748,r=8589934770,g={1,-3744,220},e={1,-4353,162},ga={{1,-3744,220,"Gordunni Scroll"},{1,-3955,-157,"Gordunni Scroll"}},gn="Gordunni Scroll",en="Rok Orhan"}
t[2979]={n="Dark Ceremony",l=46,m=38,x=4100,t=4,v=418,r=8589934770,p={2978},g={1,-4353,162},e={1,-4353,162},o={1,-5460,1254,1,-5570,1282,1,-5717,1360},gn="Rok Orhan"}
t[2980]={n="The Ogres of Feralas",l=44,m=38,x=3800,t=4,v=433,r=8589934770,p={2975},g={1,-4353,162},e={1,-4353,162},o={1,-4968,1181,1,-5458,1254,1,-5331,1289},gn="Rok Orhan"}
t[2981]={n="A Threat in Feralas",l=43,m=38,x=900,t=4,v=217,r=8589934770,g={1,1954,-4736},e={1,-4353,162},gn="Belgrom Rockmaul",en="Rok Orhan"}
t[2982]={n="The High Wilderness",l=44,m=39,x=3800,t=4,v=339,r=4294967373,g={1,-4480,3230},e={1,-4480,3230},o={1,-5458,1254,1,-5005,1262,1,-5564,1266},gn="Angelas Moonbreeze"}
t[2983]={n="Call of Fire",l=10,m=10,x=400,t=2,v=296,r=8589934770,c=64,ex={1522,1523,2984},g={1,307,-4840},e={1,265,-3037},gn="Swart",en="Kranal Fiss",f=4}
t[2984]={n="Call of Fire",l=10,m=10,x=400,t=2,v=159,r=8589934770,c=64,ex={1522,1523,2983},g={1,-2299,-438},e={1,265,-3037},gn="Narm Skychaser",en="Kranal Fiss",f=4}
t[2985]={n="Call of Water",l=20,m=20,x=800,t=2,v=396,r=8589934770,c=64,ex={1528,1529,2986},g={1,307,-4840},e={1,-1345,-4048},gn="Swart",en="Islen Waterseer",f=4}
t[2986]={n="Call of Water",l=20,m=20,x=800,t=3,v=212,r=8589934770,c=64,ex={1528,1529,2985},g={1,-2299,-438},e={1,-1345,-4048},gn="Narm Skychaser",en="Islen Waterseer",f=4}
t[2987]={n="Gordunni Cobalt",l=43,m=38,x=3600,t=2,v=967,r=8589934770,g={1,-4420,181},e={1,-4420,181},o={1,-3899,187,1,-3692,184,1,-4012,-188},gn="Orwin Gizzmick"}
t[2988]={n="Witherbark Cages",l=45,m=40,x=3900,t=2,v=1048,r=4294967373,g={0,325,-1950},e={0,325,-1950},o={0,-43,-2468,0,-4,-2806},gn="Gryphon Master Talonaxe"}
t[2989]={n="The Altar of Zul",l=48,m=40,x=4400,t=2,v=1048,r=4294967373,p={2988},g={0,325,-1950},e={0,325,-1950},o={0,-297,-3462},gn="Gryphon Master Talonaxe"}
t[2990]={n="Thadius Grimshade",l=47,m=40,x=2100,t=4,v=290,r=4294967373,p={2989},g={0,325,-1950},e={0,-11002,-3483},gn="Gryphon Master Talonaxe",en="Thadius Grimshade"}
t[2991]={n="Nekrum's Medallion",l=47,m=40,x=5250,t=1,v=4275,r=4294967373,p={2990},g={0,-11002,-3483},e={0,-11002,-3483},gn="Thadius Grimshade"}
t[2992]={n="The Divination",l=47,m=40,x=1100,t=2,v=1420,r=4294967373,p={2991},g={0,-11002,-3483},e={0,-11002,-3483},o={0,-11002,-3483},gn="Thadius Grimshade"}
t[2993]={n="Return to the Hinterlands",l=47,m=40,x=2100,t=4,v=469,r=4294967373,p={2992},g={0,-11002,-3483},e={0,325,-1950},gn="Thadius Grimshade",en="Gryphon Master Talonaxe"}
t[2994]={n="Saving Sharpbeak",l=51,m=40,x=14500,t=3,v=2123,r=4294967373,p={2993},g={0,325,-1950},e={0,325,-1950},o={0,-256,-3630},gn="Gryphon Master Talonaxe"}
t[2995]={n="Lines of Communication",l=47,m=42,x=3200,t=4,v=241,r=8589934770,g={0,1668,172},e={0,1668,172},o={0,265,-2807,0,218,-2716,0,285,-2675},gn="Oran Snakewrithe"}
t[2996]={n="Seeking Strahad",l=30,m=30,x=600,t=4,v=265,r=8589934770,c=256,g={1,1850,-4357},e={1,-786,-3723},gn="Gan'rul Bloodeye",en="Strahad Farsan",f=4}
t[2997]={n="Tome of Divinity",l=12,m=12,x=100,t=3,v=140,r=4,c=2,ex={2999,3000},g={0,-5587,-542},e={0,-4634,-932},gn="Azar Stronghammer",en="Tiza Battleforge",f=132}
t[2998]={n="Tome of Divinity",l=12,m=12,x=200,t=3,v=172,r=1,c=2,ex={3681},g={0,-9468,109},e={0,-8546,846},gn="Brother Wilhelm",en="Duthorian Rall",f=132}
t[2999]={n="Tome of Divinity",l=12,m=12,x=100,t=2,v=368,r=4,c=2,ex={2997,3000},g={0,-4602,-896},e={0,-4634,-932},gn="Brandur Ironhammer",en="Tiza Battleforge",f=132}
t[3000]={n="Tome of Divinity",l=12,m=12,x=200,t=4,v=56,r=4,c=2,ex={2997,2999},g={0,-8578,881},e={0,-4634,-932},gn="Lord Grayson Shadowbreaker",en="Tiza Battleforge",f=132}
t[3001]={n="Seeking Strahad",l=30,m=30,x=600,t=4,v=247,r=8589934770,c=256,g={0,1712,57},e={1,-786,-3723},gn="Carendin Halgar",en="Strahad Farsan",f=4}
t[3002]={n="The Gordunni Orb",l=47,m=38,x=2100,t=4,v=192,r=8589934770,p={2979},g={1,-4353,162},e={1,1467,-4230},gn="Rok Orhan",en="Uthel'nay"}
t[3022]={n="Handle With Care",l=47,m=42,x=2100,t=4,v=119,r=4294967373,g={1,-7113,-3831},e={1,8707,989},gn="Curgle Cranklehop",en="Erelas Ambersky"}
t[3042]={n="Troll Temper",l=45,m=40,x=8034,t=5,v=3945,g={1,-7198,-3766},e={1,-7198,-3766},gn="Trenton Lighthammer",f=1}
t[3062]={n="Dark Heart",l=50,m=45,x=6000,t=3,v=561,r=8589934770,g={1,-4398,147},e={1,-4398,147},o={1,-2765,2620},gn="Talo Thornhoof"}
t[3063]={n="Vengeance on the Northspring",l=50,m=45,x=3600,t=4,v=192,r=8589934770,g={1,-4398,147},e={1,-4398,147},o={1,-2927,2709,1,-3040,2698,1,-3070,2789},gn="Talo Thornhoof"}
t[3065]={n="Simple Tablet",l=1,m=1,x=50,t=3,v=67,r=128,c=1,p={788},g={1,-600,-4186},e={1,-639,-4230},gn="Gornek",en="Frang",f=132}
t[3082]={n="Etched Tablet",l=1,m=1,x=50,t=3,v=67,r=128,c=4,p={788},g={1,-600,-4186},e={1,-635,-4228},gn="Gornek",en="Jen'shan",f=132}
t[3083]={n="Encrypted Tablet",l=1,m=1,x=50,t=3,v=67,r=128,c=8,p={788},g={1,-600,-4186},e={1,-589,-4145},gn="Gornek",en="Rwag",f=132}
t[3084]={n="Rune-Inscribed Tablet",l=1,m=1,x=50,t=4,v=8,r=128,c=64,p={788},g={1,-600,-4186},e={1,-624,-4204},gn="Gornek",en="Shikrik",f=164}
t[3085]={n="Hallowed Tablet",l=1,m=1,x=50,t=4,v=8,r=128,c=16,p={788},g={1,-600,-4186},e={1,-617,-4202},gn="Gornek",en="Ken'jai",f=164}
t[3086]={n="Glyphic Tablet",l=1,m=1,x=50,t=4,v=8,r=128,c=128,p={788},g={1,-600,-4186},e={1,-625,-4210},gn="Gornek",en="Mai'ah",f=164}
t[3087]={n="Etched Parchment",l=1,m=1,x=50,t=3,v=67,r=2,c=4,p={788},g={1,-600,-4186},e={1,-635,-4228},gn="Gornek",en="Jen'shan",f=132}
t[3088]={n="Encrypted Parchment",l=1,m=1,x=50,t=3,v=67,r=2,c=8,p={788},g={1,-600,-4186},e={1,-589,-4145},gn="Gornek",en="Rwag",f=132}
t[3089]={n="Rune-Inscribed Parchment",l=1,m=1,x=50,t=4,v=8,r=2,c=64,p={788},g={1,-600,-4186},e={1,-624,-4204},gn="Gornek",en="Shikrik",f=164}
t[3090]={n="Tainted Parchment",l=1,m=1,x=50,t=3,v=67,r=2,c=256,p={788},g={1,-600,-4186},e={1,-607,-4112},gn="Gornek",en="Nartok",f=132}
t[3091]={n="Simple Note",l=1,m=1,x=50,t=3,v=67,r=32,c=1,p={747},g={1,-2913,-258},e={1,-2880,-213},gn="Grull Hawkwind",en="Harutt Thunderhorn",f=132}
t[3092]={n="Etched Note",l=1,m=1,x=50,t=3,v=67,r=32,c=4,p={747},g={1,-2913,-258},e={1,-2865,-226},gn="Grull Hawkwind",en="Lanka Farshot",f=132}
t[3093]={n="Rune-Inscribed Note",l=1,m=1,x=50,t=4,v=8,r=32,c=64,p={747},g={1,-2913,-258},e={1,-2874,-265},gn="Grull Hawkwind",en="Meela Dawnstrider",f=164}
t[3094]={n="Verdant Note",l=1,m=1,x=50,t=3,v=67,r=32,c=1024,p={747},g={1,-2913,-258},e={1,-2874,-269},gn="Grull Hawkwind",en="Gart Mistrunner",f=132}
t[3095]={n="Simple Scroll",l=1,m=1,x=50,t=3,v=67,r=16,c=1,p={364},g={0,1843,1640},e={0,1862,1556},gn="Shadow Priest Sarvis",en="Dannal Stern",f=132}
t[3096]={n="Encrypted Scroll",l=1,m=1,x=50,t=3,v=67,r=16,c=8,p={364},g={0,1843,1640},e={0,1860,1563},gn="Shadow Priest Sarvis",en="David Trias",f=132}
t[3097]={n="Hallowed Scroll",l=1,m=1,x=50,t=4,v=8,r=16,c=16,p={364},g={0,1843,1640},e={0,1848,1628},gn="Shadow Priest Sarvis",en="Dark Cleric Duesten",f=164}
t[3098]={n="Glyphic Scroll",l=1,m=1,x=40,t=4,v=6,r=16,c=128,p={364},g={0,1843,1640},e={0,1847,1636},gn="Shadow Priest Sarvis",en="Isabella",f=164}
t[3099]={n="Tainted Scroll",l=1,m=1,x=50,t=4,v=8,r=16,c=256,p={364},g={0,1843,1640},e={0,1839,1637},gn="Shadow Priest Sarvis",en="Maximillion",f=164}
t[3100]={n="Simple Letter",l=1,m=1,x=50,t=3,v=67,r=1,c=1,p={7},g={0,-8903,-163},e={0,-8918,-208},gn="Marshal McBride",en="Llane Beshere",f=132}
t[3101]={n="Consecrated Letter",l=1,m=1,x=50,t=3,v=67,r=1,c=2,p={7},g={0,-8903,-163},e={0,-8915,-215},gn="Marshal McBride",en="Brother Sammuel",f=132}
t[3102]={n="Encrypted Letter",l=1,m=1,x=50,t=3,v=67,r=1,c=8,p={7},g={0,-8903,-163},e={0,-8863,-211},gn="Marshal McBride",en="Jorik Kerridan",f=132}
t[3103]={n="Hallowed Letter",l=1,m=1,x=50,t=3,v=67,r=1,c=16,p={7},g={0,-8903,-163},e={0,-8854,-193},gn="Marshal McBride",en="Priestess Anetta",f=132}
t[3104]={n="Glyphic Letter",l=1,m=1,x=50,t=3,v=67,r=1,c=128,p={7},g={0,-8903,-163},e={0,-8852,-188},gn="Marshal McBride",en="Khelden Bremen",f=132}
t[3105]={n="Tainted Letter",l=1,m=1,x=50,t=3,v=67,r=1,c=256,p={7},g={0,-8903,-163},e={0,-8927,-196},gn="Marshal McBride",en="Drusilla La Salle",f=132}
t[3106]={n="Simple Rune",l=1,m=1,x=50,t=3,v=67,r=4,c=1,p={179},g={0,-6215,328},e={0,-6085,382},gn="Sten Stoutarm",en="Thran Khorman",f=132}
t[3107]={n="Consecrated Rune",l=1,m=1,x=50,t=3,v=67,r=4,c=2,p={179},g={0,-6215,328},e={0,-6121,382},gn="Sten Stoutarm",en="Bromos Grummner",f=132}
t[3108]={n="Etched Rune",l=1,m=1,x=50,t=3,v=67,r=4,c=4,p={179},g={0,-6215,328},e={0,-6092,365},gn="Sten Stoutarm",en="Thorgas Grimson",f=132}
t[3109]={n="Encrypted Rune",l=1,m=1,x=50,t=2,v=67,r=4,c=8,p={179},g={0,-6215,328},e={0,-6094,405},gn="Sten Stoutarm",en="Solm Hargrin",f=132}
t[3110]={n="Hallowed Rune",l=1,m=1,x=50,t=2,v=67,r=4,c=16,p={179},g={0,-6215,328},e={0,-6057,394},gn="Sten Stoutarm",en="Branstock Khalder",f=132}
t[3111]={n="Glyphic Rune",l=1,m=1,x=57,t=4,v=9,si="Glyphic Rune",f=40}
t[3112]={n="Simple Memorandum",l=1,m=1,x=50,t=2,v=67,r=64,c=1,p={179},g={0,-6215,328},e={0,-6085,382},gn="Sten Stoutarm",en="Thran Khorman",f=132}
t[3113]={n="Encrypted Memorandum",l=1,m=1,x=50,t=2,v=67,r=64,c=8,p={179},g={0,-6215,328},e={0,-6094,405},gn="Sten Stoutarm",en="Solm Hargrin",f=132}
t[3114]={n="Glyphic Memorandum",l=1,m=1,x=50,t=2,v=67,r=64,c=128,p={179},g={0,-6215,328},e={0,-6056,388},gn="Sten Stoutarm",en="Marryk Nurribit",f=132}
t[3115]={n="Tainted Memorandum",l=1,m=1,x=50,t=3,v=66,r=64,c=256,p={179},g={0,-6215,328},e={0,-6049,391},gn="Sten Stoutarm",en="Alamar Grimm",f=132}
t[3116]={n="Simple Sigil",l=1,m=1,x=50,t=3,v=63,r=8,c=1,p={456},g={1,10329,826},e={1,10527,778},gn="Conservator Ilthalaine",en="Alyissia",f=132}
t[3117]={n="Etched Sigil",l=1,m=1,x=50,t=2,v=67,r=8,c=4,p={456},g={1,10329,826},e={1,10458,828},gn="Conservator Ilthalaine",en="Ayanna Everstride",f=132}
t[3118]={n="Encrypted Sigil",l=1,m=1,x=50,t=3,v=64,r=8,c=8,p={456},g={1,10329,826},e={1,10519,778},gn="Conservator Ilthalaine",en="Frahun Shadewhisper",f=132}
t[3119]={n="Hallowed Sigil",l=1,m=1,x=50,t=2,v=67,r=8,c=16,p={456},g={1,10329,826},e={1,10459,802},gn="Conservator Ilthalaine",en="Shanda",f=132}
t[3120]={n="Verdant Sigil",l=1,m=1,x=50,t=2,v=67,r=8,c=1024,p={456},g={1,10329,826},e={1,10464,830},gn="Conservator Ilthalaine",en="Mardant Strongoak",f=132}
t[3121]={n="A Strange Request",l=45,m=40,x=1950,t=4,v=384,r=8589934770,g={1,-4376,270},e={1,1801,-4375},gn="Witch Doctor Uzer'i",en="Neeru Fireblade"}
t[3122]={n="Return to Witch Doctor Uzer'i",l=45,m=40,x=975,t=3,v=548,r=8589934770,p={3121},g={1,1801,-4375},e={1,-4376,270},gn="Neeru Fireblade",en="Witch Doctor Uzer'i"}
t[3123]={n="Testing the Vessel",l=47,m=40,x=4200,t=3,v=580,r=8589934770,p={3122},g={1,-4376,270},e={1,-4376,270},o={0,286,-3596},gn="Witch Doctor Uzer'i"}
t[3124]={n="Hippogryph Muisek",l=47,m=40,x=4200,t=3,v=779,r=8589934770,p={3123},g={1,-4376,270},e={1,-4376,270},o={1,-5696,1607,1,-5791,1514,1,-5816,1618},gn="Witch Doctor Uzer'i"}
t[3125]={n="Faerie Dragon Muisek",l=45,m=40,x=3900,t=2,v=1480,r=8589934770,p={3124},g={1,-4376,270},e={1,-4376,270},o={1,-4613,668,1,-4506,626,1,-4575,905},gn="Witch Doctor Uzer'i"}
t[3126]={n="Treant Muisek",l=50,m=40,x=4700,t=2,v=1402,r=8589934770,p={3125},g={1,-4376,270},e={1,-4376,270},o={1,-3432,2383,1,-4501,-310,1,-4593,1899},gn="Witch Doctor Uzer'i"}
t[3127]={n="Mountain Giant Muisek",l=50,m=40,x=4700,t=3,v=619,r=8589934770,p={3126},g={1,-4376,270},e={1,-4376,270},o={1,-3415,2724,1,-3521,2604,1,-3421,2809},gn="Witch Doctor Uzer'i"}
t[3128]={n="Natural Materials",l=50,m=40,x=4700,t=4,v=486,r=8589934770,p={3122},g={1,-4376,270},e={1,-4376,270},o={0,309,-3188,0,65,-3309,0,-58,-3025},gn="Witch Doctor Uzer'i"}
t[3129]={n="Weapons of Spirit",l=50,m=40,x=4700,t=3,v=723,r=8589934770,pg={3127,3128},g={1,-4376,270},e={1,-4376,270},gn="Witch Doctor Uzer'i",f=32}
t[3130]={n="Against the Hatecrest",l=43,m=40,x=350,t=4,v=330,r=4294967373,p={2867},g={1,-4506,3337},e={1,-4506,3330},gn="Shandris Feathermoon",en="Latronicus Moonspear",f=32}
t[3141]={n="Loramus",l=57,m=45,x=6000,t=2,v=15568,p={2744},g={1,3098,-6361},e={1,3098,-6361},o={1,3098,-6361},gn="Loramus Thalipedes"}
t[3161]={n="Gahz'ridian",l=48,m=43,x=4400,t=3,v=865,g={1,-7988,-3856},e={1,-7988,-3856},o={1,-9185,-3047,1,-8904,-3458,1,-9249,-2962},gn="Marvon Rivetseeker"}
t[3181]={n="The Horn of the Beast",l=48,m=40,x=5500,t=2,v=1225,r=4294967373,e={0,-6033,-2495},en="Mountaineer Pebblebitty",si="Margol's Horn",f=32}
t[3182]={n="Proof of Deed",l=48,m=40,x=4400,t=2,v=1972,r=4294967373,p={3181},g={0,-6033,-2495},e={0,-4654,-1282},gn="Mountaineer Pebblebitty",en="Curator Thorius"}
t[3201]={n="At Last!",l=48,m=40,x=4400,t=2,v=1409,r=4294967373,p={3182},g={0,-4654,-1282},e={0,-6033,-2495},gn="Curator Thorius",en="Mountaineer Pebblebitty"}
t[3221]={n="Speak with Renferrel",l=12,m=10,x=100,t=4,v=49,r=8589934770,p={449},g={0,522,1626},e={0,522,1652},gn="High Executor Hadrec",en="Apothecary Renferrel",f=32}
t[3261]={n="Jorn Skyseer",l=18,m=10,x=150,t=2,v=394,r=8589934770,p={905},g={1,-482,-2670},e={1,-2383,-1923},gn="Sergra Darkthorn",en="Jorn Skyseer"}
t[3281]={n="Stolen Silver",l=18,m=9,x=1400,t=3,v=197,r=8589934770,p={869},g={1,-436,-2639},e={1,-436,-2639},o={1,-2027,-3258},gn="Gazrog"}
t[3301]={n="Mura Runetotem",l=15,m=10,x=1100,t=2,v=234,r=8589934770,p={880},g={1,-545,-2673},e={0,491,1648},gn="Tonga Runetotem",en="Mura Runetotem"}
t[3321]={n="Did You Lose This?",l=50,m=40,x=7000,t=1,v=2333,pg={2771,2772,2773},g={1,-7198,-3766},e={1,-7198,-3766},o={1,-7198,-3766},gn="Trenton Lighthammer",sk={164,210},f=64}
t[3341]={n="Bring the End",l=42,m=37,x=4300,t=5,v=2643,r=8589934770,g={0,1665,163},e={0,1665,163},gn="Andrew Brownell",f=1}
t[3361]={n="A Refugee's Quandary",l=3,m=3,x=250,t=3,v=37,r=4294967373,g={0,-6098,396},e={0,-6098,396},o={0,-6375,774,0,-6504,680,0,-6480,505},gn="Felix Whindlebolt"}
t[3362]={n="Thistleshrub Valley",l=50,m=45,x=4700,t=4,v=394,g={1,-7106,-3777},e={1,-7106,-3777},o={1,-8930,-2226,1,-8931,-2342,1,-8737,-2232},gn="Tran'rek"}
t[3364]={n="Scalding Mornbrew Delivery",l=5,m=4,x=200,t=1,v=371,r=4294967373,g={0,-6371,572},e={0,-6056,385},gn="Nori Pridedrift",en="Durnan Furcutter"}
t[3365]={n="Bring Back the Mug",l=5,m=4,x=450,t=1,v=440,r=4294967373,p={3364},g={0,-6056,385},e={0,-6371,572},gn="Durnan Furcutter",en="Nori Pridedrift"}
t[3366]={n="The Glowing Shard",l=25,m=15,x=2600,t=3,v=400,e={1,-602,-2260},en="Falla Sagewind",f=32}
t[3367]={n="Suntara Stones",l=48,m=40,x=4400,t=1,v=7866,r=4294967373,g={0,-7007,-1749},e={0,-6387,-1984},o={0,-6389,-1985},gn="Dorius Stonetender",en="Singed Letter"}
t[3368]={n="Suntara Stones",l=48,m=40,x=4400,t=1,v=10164,r=4294967373,p={3367},g={0,-6387,-1984},e={0,-4654,-1282},gn="Singed Letter",en="Curator Thorius"}
t[3369]={n="In Nightmares",l=25,m=15,x=2000,t=2,v=594,r=8589934770,p={6981},g={1,-602,-2260},e={1,-1049,-304},gn="Falla Sagewind",en="Arch Druid Hamuul Runetotem"}
t[3370]={n="In Nightmares",l=25,m=15,x=2000,t=4,v=115,r=4294967373,p={6981},g={1,-602,-2260},e={1,10179,2564},gn="Falla Sagewind",en="Mathrengyl Bearwalker"}
t[3371]={n="Dwarven Justice",l=55,m=40,x=56500,t=1,v=22379,r=4294967373,p={3368},g={0,-4654,-1282},e={0,-6480,-1241},gn="Curator Thorius",en="Dying Archaeologist"}
t[3372]={n="Release Them",l=52,m=40,x=20500,t=1,v=10892,r=4294967373,p={3371},g={0,-6480,-1241},e={0,-6478,-1243},o={0,-6485,-973},gn="Dying Archaeologist",en="Altar of Suntara"}
t[3373]={n="The Essence of Eranikus",l=55,m=48,x=5450,t=5,v=2211,gn="Essence Font",si="Essence of Eranikus",f=33}
t[3374]={n="The Essence of Eranikus",l=55,m=48,x=5500,t=1,v=11150,p={3373},g={0,-10718,-2536},e={0,-10718,-2536},gn="Itharius"}
t[3376]={n="Break Sharptusk!",l=5,m=3,x=650,t=2,v=125,r=8589934770,g={1,-2893,-240},e={1,-2893,-240},o={1,-2933,-1276},gn="Brave Windfeather"}
t[3377]={n="Prayer to Elune",l=50,m=40,x=450,t=2,v=950,r=4294967373,g={0,-6491,-983},e={0,-6491,-983},o={0,-6491,-983},gn="Zamael Lunthistle"}
t[3378]={n="Prayer to Elune",l=50,m=40,x=6000,t=3,v=794,r=4294967373,p={3377},g={0,-6491,-983},e={1,9667,2533},o={0,-6648,-864,0,-6650,-765,0,-6491,-983},gn="Zamael Lunthistle",en="Astarii Starseeker"}
t[3379]={n="Shadoweaver",l=50,m=46,x=4700,t=2,v=1349,g={0,-7215,-1237},e={0,-7215,-1237},o={0,-6474,-1657},gn="Nilith Lokrav",sk={197,230},f=64}
t[3380]={n="The Sunken Temple",l=51,m=46,x=6550,t=3,v=1445,r=8589934770,g={1,-4376,270},e={1,-7988,-3856},gn="Witch Doctor Uzer'i",en="Marvon Rivetseeker"}
t[3381]={n="A Meeting with the Master",l=48,m=45,x=2200,t=1,v=2933,g={1,3777,-4619},e={1,3648,-4703},ga={{1,3777,-4619,"Nyrill"},{1,3648,-4703,"Sanath Lim-yo"}},gn="Nyrill",en="Sanath Lim-yo"}
t[3385]={n="The Undermarket",l=50,m=46,x=4700,t=4,v=481,p={3379},g={0,-7215,-1237},e={0,-7215,-1237},o={0,-6873,-1097},gn="Nilith Lokrav",sk={197,230},f=66}
t[3402]={n="The Undermarket",l=50,m=43,x=4700,t=2,v=1000,p={3385},g={0,-7215,-1237},e={1,-7134,-3739},gn="Nilith Lokrav",en="Vizzklick",sk={197,230},f=64}
t[3441]={n="Divine Retribution",l=48,m=40,x=450,t=2,v=942,g={0,-6680,-1194},e={0,-6680,-1194},o={0,-6680,-1194},gn="Kalaran Windblade",f=2}
t[3442]={n="The Flawless Flame",l=48,m=40,x=4400,t=2,v=1286,p={3441},g={0,-6680,-1194},e={0,-6680,-1194},o={0,-6774,-1588,0,-6707,-1150,0,-6888,-1504},gn="Kalaran Windblade"}
t[3443]={n="Forging the Shaft",l=48,m=40,x=4400,t=1,v=2459,p={3442},g={0,-6680,-1194},e={0,-6680,-1194},o={0,-6999,-1731,0,-6972,-1500,0,-7021,-1298},gn="Kalaran Windblade"}
t[3444]={n="The Stone Circle",l=51,m=46,x=4900,t=4,v=647,p={3380,3445},g={1,-7988,-3856},e={1,-7988,-3856},o={1,-989,-3710},gn="Marvon Rivetseeker",f=16}
t[3445]={n="The Sunken Temple",l=51,m=46,x=7250,t=4,v=1080,r=4294967373,g={1,-4480,3230},e={1,-7988,-3856},gn="Angelas Moonbreeze",en="Marvon Rivetseeker"}
t[3446]={n="Into the Depths",l=51,m=46,x=9836,t=5,v=1513,p={3444},g={1,-7988,-3856},gn="Marvon Rivetseeker",en="Altar of Hakkar",f=33}
t[3447]={n="Secret of the Circle",l=51,m=46,x=12257,t=5,v=1886,p={3444},g={1,-7988,-3856},gn="Marvon Rivetseeker",en="Idol of Hakkar",f=33}
t[3448]={n="Passing the Burden",l=52,m=45,x=2000,t=1,v=10565,r=4294967373,g={0,-4632,-1327},e={0,-4595,-958},gn="Historian Karnik",en="Tymor"}
t[3449]={n="Arcane Runes",l=52,m=45,x=10000,t=3,v=1488,r=4294967373,p={3448},g={0,-4595,-958},e={1,2251,-7222},o={1,3544,-5149,1,3642,-5283,1,3466,-5273},gn="Tymor",en="Pilot Xiggs Fuselighter"}
t[3450]={n="An Easy Pickup",l=52,m=45,x=2000,t=3,v=2133,r=4294967373,g={0,-4595,-958},e={0,-5068,-1274},gn="Tymor",en="Xiggs Fuselighter"}
t[3451]={n="Signal for Pickup",l=52,m=45,x=2000,t=4,v=308,r=4294967373,p={3450},g={0,-5068,-1274},e={0,-5068,-1274},gn="Xiggs Fuselighter",f=32}
t[3452]={n="The Flame's Casing",l=50,m=40,x=4700,t=2,v=1113,p={3443},g={0,-6680,-1194},e={0,-6680,-1194},o={0,-6648,-864,0,-6650,-765,0,-6491,-983},gn="Kalaran Windblade"}
t[3453]={n="The Torch of Retribution",l=50,m=40,x=450,t=2,v=1275,p={3452},g={0,-6680,-1194},e={0,-6680,-1194},o={0,-6680,-1194},gn="Kalaran Windblade",f=2}
t[3454]={n="The Torch of Retribution",l=50,m=40,x=4700,t=2,v=1677,p={3453},g={0,-6680,-1194},e={0,-6681,-1195},gn="Kalaran Windblade",en="Torch of Retribution",f=32}
t[3461]={n="Return to Tymor",l=52,m=45,x=30500,t=2,v=6489,r=4294967373,p={3449},g={1,2251,-7222},e={0,-4595,-958},gn="Pilot Xiggs Fuselighter",en="Tymor"}
t[3462]={n="Squire Maltrake",l=50,m=40,x=450,t=1,v=2630,p={3454},g={0,-6680,-1194},e={0,-6680,-1197},gn="Kalaran Windblade",en="Squire Maltrake",f=32}
t[3463]={n="Set Them Ablaze!",l=52,m=40,x=30500,t=2,v=6451,p={3462},g={0,-6680,-1197},e={0,-6680,-1197},o={0,-7003,-1119,0,-7006,-1305,0,-6914,-1440},gn="Squire Maltrake"}
t[3481]={n="Trinkets...",l=50,m=40,x=450,t=1,v=4272,p={3463},g={0,-6680,-1190},e={0,-6680,-1190},gn="Hoard of the Black Dragonflight",f=32}
t[3501]={n="Everything Counts In Large Amounts",l=55,m=45,x=56500,t=2,v=3187,g={0,-11363,-2983},e={0,-11363,-2983},o={0,-11232,-2836},gn="Kum'isha the Collector"}
t[3504]={n="Betrayed",l=53,m=44,x=16000,t=1,v=11174,r=8589934770,g={1,1954,-4736},e={1,3601,-4406},gn="Belgrom Rockmaul",en="Ag'tor Bloodfist"}
t[3505]={n="Betrayed",l=53,m=44,x=3950,t=2,v=3031,r=8589934770,p={3504},g={1,3601,-4406},e={1,4283,-6295},o={1,4456,-6081,1,4351,-6086},gn="Ag'tor Bloodfist",en="Kaldorei Tome of Summoning",f=16}
t[3506]={n="Betrayed",l=56,m=44,x=43500,t=2,v=16164,r=8589934770,p={3505},g={1,4283,-6295},e={1,3601,-4406},o={1,4280,-6294},gn="Kaldorei Tome of Summoning",en="Ag'tor Bloodfist"}
t[3507]={n="Betrayed",l=56,m=44,x=73000,t=1,v=25176,r=8589934770,p={3506},g={1,3601,-4406},e={1,1954,-4736},gn="Ag'tor Bloodfist",en="Belgrom Rockmaul"}
t[3508]={n="Breaking the Ward",l=58,m=45,x=31000,t=2,v=10721,p={3141},g={1,3098,-6361},e={1,3098,-6361},gn="Loramus Thalipedes",f=32}
t[3509]={n="The Name of the Beast",l=58,m=45,x=62000,t=1,v=45736,p={3508},g={1,3098,-6361},e={1,3895,-7188},gn="Loramus Thalipedes",en="Lord Arkkoroc"}
t[3510]={n="The Name of the Beast",l=58,m=45,x=62000,t=2,v=10384,p={3509},g={1,3895,-7188},e={1,3895,-7188},o={1,3827,-6154},gn="Lord Arkkoroc"}
t[3511]={n="The Name of the Beast",l=58,m=45,x=31000,t=1,v=32809,p={3510},g={1,3895,-7188},e={1,3098,-6361},gn="Lord Arkkoroc",en="Loramus Thalipedes"}
t[3512]={n="In Eranikus' Own Words",l=55,m=48,x=42000,t=2,v=8936,p={3374},g={0,-10718,-2536},e={1,7235,-5131},gn="Itharius",en="Umbranse the Spiritspeaker"}
t[3513]={n="The Runed Scroll",l=25,m=15,x=2600,t=2,v=585,r=8589934770,e={1,1246,-2253},en="Kadrak",si="Runed Scroll",f=32}
t[3514]={n="Horde Presence",l=29,m=15,x=3000,t=4,v=176,r=8589934770,p={3513},g={1,1246,-2253},e={1,1246,-2253},o={1,2366,1795},gn="Kadrak",f=2}
t[3517]={n="Stealing Knowledge",l=52,m=45,x=5100,t=3,v=1944,r=8589934770,g={1,3603,-4421},e={1,3603,-4421},o={1,3539,-5042,1,3610,-5103,1,3499,-5234},gn="Jediga",f=16}
t[3518]={n="Delivery to Magatha Grimtotem",l=52,m=45,x=2626,t=4,v=553,r=8589934770,p={3517},g={1,3603,-4421},e={1,-1065,-212},gn="Jediga",en="Magatha Grimtotem"}
t[3519]={n="A Friend in Need",l=4,m=2,x=100,t=1,v=275,r=4294967373,p={4495},g={1,10712,1035},e={1,10407,714},gn="Iverron",en="Dirania Silvershine"}
t[3520]={n="Screecher Spirits",l=44,m=40,x=3750,t=3,v=562,g={1,-6903,-4841},e={1,-6903,-4841},o={1,-4669,1230,1,-5128,1445,1,-5244,1299},gn="Yeh'kinya",f=16}
t[3521]={n="Iverron's Antidote",l=4,m=2,x=350,t=2,v=112,r=4294967373,p={3519},g={1,10407,714},e={1,10407,714},o={1,10506,1049,1,10858,909,1,10609,892},gn="Dirania Silvershine"}
t[3522]={n="Iverron's Antidote",l=4,m=2,x=450,t=1,v=397,r=4294967373,p={3521},g={1,10407,714},e={1,10712,1035},gn="Dirania Silvershine",en="Iverron"}
t[3523]={n="Scourge of the Downs",l=37,m=32,x=300,t=5,v=311,gn="Belnistrasz",si="Belnistrasz's Oathstone",f=33}
t[3524]={n="Washed Ashore",l=13,m=11,x=700,t=1,v=1069,r=4294967373,g={1,6342,543},e={1,6342,543},o={1,6110,560},gn="Gwennyth Bly'Leggonde"}
t[3525]={n="Extinguishing the Idol",l=37,m=32,x=4300,t=5,v=2189,p={3523},o={1,-4664,-2535},gn="Belnistrasz",en="Belnistrasz's Brazier",f=1}
t[3526]={n="Goblin Engineering",l=47,m=30,x=400,t=4,v=228,r=8589934770,ex={3629,3633,4181,3640,3642},g={0,1410,150},e={1,-7132,-3840},gn="Graham Van Talen",en="Nixx Sprocketspring",sk={202,200},f=64}
t[3527]={n="The Prophecy of Mosh'aru",l=47,m=40,x=10815,t=5,v=9281,p={3520},g={1,-6903,-4841},e={1,-6903,-4841},gn="Yeh'kinya",f=17}
t[3528]={n="The God Hakkar",l=53,m=40,x=15400,t=1,v=26060,p={4787},g={1,-6903,-4841},e={1,-6903,-4841},gn="Yeh'kinya",f=16}
t[3541]={n="Delivery to Jes'rimon",l=52,m=45,x=2550,t=3,v=1783,r=8589934770,p={3517},g={1,3603,-4421},e={1,1955,-4459},gn="Jediga",en="Jes'rimon"}
t[3542]={n="Delivery to Andron Gant",l=52,m=45,x=2626,t=4,v=1115,r=8589934770,p={3517},g={1,3603,-4421},e={0,1389,347},gn="Jediga",en="Andron Gant"}
t[3561]={n="Delivery to Archmage Xylem",l=52,m=45,x=2550,t=2,v=3319,r=8589934770,p={3517},g={1,3603,-4421},e={1,3982,-4760},gn="Jediga",en="Archmage Xylem"}
t[3562]={n="Magatha's Payment to Jediga",l=52,m=45,x=6540,t=4,v=690,r=8589934770,p={3518},g={1,-1065,-212},e={1,3603,-4421},gn="Magatha Grimtotem",en="Jediga"}
t[3563]={n="Jes'rimon's Payment to Jediga",l=52,m=45,x=6350,t=3,v=2224,r=8589934770,p={3541},g={1,1955,-4459},e={1,3603,-4421},gn="Jes'rimon",en="Jediga"}
t[3564]={n="Andron's Payment to Jediga",l=52,m=45,x=6540,t=3,v=1391,r=8589934770,p={3542},g={0,1389,347},e={1,3603,-4421},gn="Andron Gant",en="Jediga"}
t[3565]={n="Xylem's Payment to Jediga",l=52,m=45,x=3800,t=2,v=3098,r=8589934770,p={3561},g={1,3982,-4760},e={1,3603,-4421},gn="Archmage Xylem",en="Jediga"}
t[3566]={n="Rise, Obsidion!",l=52,m=45,x=30500,t=2,v=4635,r=4294967373,p={3372},g={0,-6480,-1241},e={0,-4654,-1282},o={0,-6471,-1250},gn="Dying Archaeologist",en="Curator Thorius"}
t[3568]={n="Seeping Corruption",l=52,m=45,x=2626,t=4,v=347,r=8589934770,g={0,1421,406},e={0,1421,406},o={1,3654,-5724,1,3279,-5711,1,3776,-5686},gn="Chemist Cuely",f=16}
t[3569]={n="Seeping Corruption",l=52,m=45,x=515,t=4,v=402,r=8589934770,p={3568},g={0,1421,406},e={0,1425,403},gn="Chemist Cuely",en="Thersa Windsong",f=32}
t[3570]={n="Seeping Corruption",l=52,m=45,x=5253,t=4,v=808,r=8589934770,p={3569},g={0,1421,406},e={0,1421,406},gn="Chemist Cuely",f=32}
t[3581]={n="Plainsrunning",l=60,m=45,x=11220,t=4,v=1726,f=40}
t[3601]={n="Kim'jael Indeed!",l=53,m=47,x=6550,t=2,v=3709,g={1,4604,-5988},e={1,4604,-5988},o={1,4337,-6137},gn="Kim'jael",f=16}
t[3602]={n="Azsharite",l=58,m=45,x=77500,t=1,v=24743,p={3511},g={1,3098,-6361},e={1,3098,-6361},o={1,2464,-6318,1,2474,-5931,1,2466,-6445},gn="Loramus Thalipedes"}
t[3621]={n="The Formation of Felbane",l=58,m=45,x=46500,t=2,v=12625,p={3602},g={1,3098,-6361},e={0,-12040,-1009},gn="Loramus Thalipedes",en="Galvan the Ancient"}
t[3625]={n="Enchanted Azsharite Fel Weaponry",l=58,m=45,x=6250,t=2,v=10699,p={3621},g={0,-12040,-1009},e={0,-12040,-1009},o={0,-12040,-1009},gn="Galvan the Ancient"}
t[3626]={n="Return to the Blasted Lands",l=58,m=45,x=15500,t=2,v=16179,p={3625},g={0,-12040,-1009},e={0,-10632,-3009},gn="Galvan the Ancient",en="Fallen Hero of the Horde"}
t[3627]={n="Uniting the Shattered Amulet",l=60,m=45,x=83000,t=2,v=17882,p={3626},g={0,-10632,-3009},e={0,-10632,-3009},o={0,-10857,-2668,0,-11236,-2607,0,-11220,-3476},gn="Fallen Hero of the Horde"}
t[3628]={n="You Are Rakh'likh, Demon",l=60,m=45,x=99500,t=1,v=27712,p={3627},g={0,-10632,-3009},e={0,-10632,-3009},o={0,-11240,-2834,0,-11082,-2856,0,-11337,-2849},gn="Fallen Hero of the Horde"}
t[3629]={n="Goblin Engineering",l=47,m=30,x=400,t=4,v=228,r=4294967373,ex={3526,3633,4181,3640,3642},g={0,-4799,-1255},e={1,-7132,-3840},ga={{0,-4799,-1255,"Springspindle Fizzlegear"},{0,-8347,644,"Lilliam Sparkspindle"}},gn="Springspindle Fizzlegear",en="Nixx Sprocketspring",sk={202,200},f=64}
t[3630]={n="Gnome Engineering",l=47,m=30,x=400,t=4,v=173,r=4294967373,ex={3632,3634,3635,3637,3638,3642},g={0,-8347,644},e={0,-4835,-1263},gn="Lilliam Sparkspindle",en="Tinkmaster Overspark",sk={202,200},f=64}
t[3631]={n="Summon Felsteed",l=40,m=40,x=300,t=4,v=96,r=8589934770,c=256,ex={4487,4488,4489},g={1,1849,-4360},e={1,-786,-3723},gn="Zevrost",en="Strahad Farsan",f=4}
t[3632]={n="Gnome Engineering",l=47,m=30,x=400,t=4,v=165,r=4294967373,ex={3630,3634,3635,3637,3638,3642},g={0,-4799,-1255},e={0,-4835,-1263},gn="Springspindle Fizzlegear",en="Tinkmaster Overspark",sk={202,200},f=96}
t[3633]={n="Goblin Engineering",l=47,m=30,x=400,t=4,v=113,ex={3526,3629,4181,3640,3642},g={1,-841,-3727},e={1,-7132,-3840},gn="Tinkerwiz",en="Nixx Sprocketspring",sk={202,200},f=64}
t[3634]={n="Gnome Engineering",l=47,m=30,x=400,t=4,v=228,r=4294967373,ex={3630,3632,3635,3637,3638,3642},g={1,-841,-3727},e={0,-4835,-1263},gn="Tinkerwiz",en="Tinkmaster Overspark",sk={202,200},f=64}
t[3635]={n="Gnome Engineering",l=47,m=30,x=400,t=4,v=61,r=8589934770,ex={3630,3632,3634,3637,3638,3640},g={0,1410,150},e={0,-14417,411},gn="Graham Van Talen",en="Oglethorpe Obnoticus",sk={202,200},f=64}
t[3636]={n="Bring the Light",l=42,m=39,x=4300,t=5,v=1255,r=4294967373,g={0,-8523,849},e={0,-8523,849},gn="Archbishop Benedictus",f=3}
t[3637]={n="Gnome Engineering",l=47,m=30,x=400,t=4,v=228,r=8589934770,ex={3630,3632,3634,3635,3638,3640},g={1,-841,-3727},e={0,-14417,411},gn="Tinkerwiz",en="Oglethorpe Obnoticus",sk={202,200},f=64}
t[3638]={n="The Pledge of Secrecy",l=47,m=30,x=400,t=3,v=840,p={3526,3629,3633,4181},ex={3640,3642},g={1,-7132,-3840},e={1,-7132,-3840},gn="Nixx Sprocketspring",sk={202,200},f=64}
t[3639]={n="Show Your Work",l=47,m=30,x=3200,t=3,v=640,p={3638},ex={3640,3641,3642,3643},g={1,-7132,-3840},e={1,-7132,-3840},gn="Nixx Sprocketspring",sk={202,200},f=64}
t[3640]={n="The Pledge of Secrecy",l=47,m=30,x=400,t=3,v=840,r=4294967373,p={3630,3632,3634},ex={3638,3642},g={0,-4835,-1263},e={0,-4835,-1263},gn="Tinkmaster Overspark",sk={202,200},f=64}
t[3641]={n="Show Your Work",l=47,m=30,x=3200,t=3,v=640,r=4294967373,p={3640},ex={3638,3639,3643},g={0,-4835,-1263},e={0,-4835,-1263},gn="Tinkmaster Overspark",sk={202,200},f=64}
t[3642]={n="The Pledge of Secrecy",l=47,m=30,x=400,t=3,v=840,r=8589934770,p={3635,3637},ex={3638,3640},g={0,-14417,411},e={0,-14417,411},gn="Oglethorpe Obnoticus",sk={202,200},f=64}
t[3643]={n="Show Your Work",l=47,m=30,x=3200,t=3,v=640,r=8589934770,p={3642},ex={3638,3639,3641},g={0,-14417,411},e={0,-14417,411},gn="Oglethorpe Obnoticus",sk={202,200},f=64}
t[3661]={n="Favored of Elune?",l=47,m=42,x=4200,t=1,v=3405,r=4294967373,g={1,8707,989},e={1,8707,989},o={0,278,-3782,0,398,-3659,0,-38,-3547},gn="Erelas Ambersky"}
t[3681]={n="Tome of Divinity",l=12,m=12,x=200,t=4,v=56,r=1,c=2,ex={2998},g={0,-4602,-896},e={0,-8546,846},gn="Brandur Ironhammer",en="Duthorian Rall",f=132}
t[3701]={n="The Smoldering Ruins of Thaurissan",l=54,m=50,x=43500,t=2,v=7482,r=4294967373,p={3702},g={0,-4861,-1017},e={0,-4861,-1017},o={0,-7743,-2346,0,-7850,-2110,0,-7769,-1859},gn="Royal Historian Archesonus"}
t[3702]={n="The Smoldering Ruins of Thaurissan",l=54,m=50,x=4300,t=1,v=11534,r=4294967373,g={0,-4861,-1017},e={0,-4861,-1017},o={0,-4861,-1017},gn="Royal Historian Archesonus"}
t[3721]={n="An OOX of Your Own",l=50,m=45,x=7000,t=2,v=1077,pg={648,836,2767},g={0,-14417,411},e={0,-14417,411},gn="Oglethorpe Obnoticus",f=32}
t[3741]={n="Hilary's Necklace",l=15,m=12,x=1400,t=1,v=555,g={0,-9352,-2207},e={0,-9352,-2206},o={0,-9367,-2358,0,-9339,-2106,0,-9324,-1987},gn="Shawn",en="Hilary"}
t[3761]={n="Un'Goro Soil",l=50,m=47,x=4700,t=4,v=300,r=8589934770,p={936,3762,3784},g={1,-1049,-304},e={1,-1003,-292},o={1,-7992,-1126,1,-8077,-1246,1,-7981,-1280},gn="Arch Druid Hamuul Runetotem",en="Ghede"}
t[3762]={n="Assisting Arch Druid Runetotem",l=50,m=47,x=450,t=1,v=2444,r=8589934770,ex={936,3784},g={1,-1300,38},e={1,-1049,-304},gn="Innkeeper Pala",en="Arch Druid Hamuul Runetotem"}
t[3763]={n="Assisting Arch Druid Staghelm",l=50,m=47,x=450,t=1,v=3360,r=4294967373,ex={3789,3790},g={1,10128,2225},e={1,10173,2570},gn="Innkeeper Saelienne",en="Arch Druid Fandral Staghelm"}
t[3764]={n="Un'Goro Soil",l=50,m=47,x=4700,t=4,v=386,r=4294967373,p={3763,3789,3790},g={1,10173,2570},e={1,10180,2605},o={1,-7992,-1126,1,-8077,-1246,1,-7981,-1280},gn="Arch Druid Fandral Staghelm",en="Jenal"}
t[3765]={n="The Corruption Abroad",l=24,m=18,x=1500,t=2,v=523,r=4294967373,g={0,-8779,1093},e={1,6454,431},gn="Argos Nightwhisper",en="Gershala Nightwhisper"}
t[3781]={n="Morrowgrain Research",l=50,m=47,x=450,t=2,v=981,r=4294967373,p={3764},g={1,10173,2570},e={1,10179,2564},gn="Arch Druid Fandral Staghelm",en="Mathrengyl Bearwalker",f=32}
t[3782]={n="Morrowgrain Research",l=50,m=47,x=450,t=1,v=3107,r=8589934770,p={3761},g={1,-1049,-304},e={1,-1088,-225},gn="Arch Druid Hamuul Runetotem",en="Bashana Runetotem"}
t[3783]={n="Are We There, Yeti?",l=56,m=52,x=43500,t=2,v=18024,g={1,6753,-4639},e={1,6753,-4639},o={1,6660,-5341,1,6570,-5224,1,6546,-5084},gn="Umi Rumplesnicker"}
t[3784]={n="Assisting Arch Druid Runetotem",l=50,m=47,x=450,t=3,v=575,r=8589934770,ex={936,3762},g={0,1635,223},e={1,-1049,-304},gn="Innkeeper Norman",en="Arch Druid Hamuul Runetotem"}
t[3785]={n="Morrowgrain Research",l=50,m=47,x=4700,t=1,v=2350,r=4294967373,p={3781},g={1,10179,2564},e={1,10179,2564},gn="Mathrengyl Bearwalker"}
t[3786]={n="Morrowgrain Research",l=50,m=47,x=4700,t=1,v=2350,r=8589934770,p={3782},g={1,-1088,-225},e={1,-1088,-225},gn="Bashana Runetotem"}
t[3787]={n="Jonespyre's Request",l=50,m=47,x=1200,t=3,v=655,r=4294967373,p={3781},ex={3788},g={0,-8970,780},e={1,-4396,3187},gn="Tannysa",en="Quintis Jonespyre"}
t[3788]={n="Jonespyre's Request",l=50,m=47,x=450,t=1,v=3107,r=4294967373,p={3781},ex={3787},g={1,-4382,3289},e={1,-4396,3187},gn="Innkeeper Shyria",en="Quintis Jonespyre"}
t[3789]={n="Assisting Arch Druid Staghelm",l=50,m=47,x=450,t=3,v=713,r=4294967373,ex={3763,3790},g={0,-8868,674},e={1,10173,2570},gn="Innkeeper Allison",en="Arch Druid Fandral Staghelm"}
t[3790]={n="Assisting Arch Druid Staghelm",l=50,m=47,x=450,t=3,v=713,r=4294967373,ex={3763,3789},g={0,-4841,-857},e={1,10173,2570},gn="Innkeeper Firebrew",en="Arch Druid Fandral Staghelm"}
t[3791]={n="The Mystery of Morrowgrain",l=50,m=47,x=4700,t=1,v=2350,r=4294967373,p={3781},g={1,-4396,3187},e={1,-4396,3187},gn="Quintis Jonespyre"}
t[3801]={n="Dark Iron Legacy",l=52,m=48,x=2000,t=3,v=1569,g={0,-7596,-1115},e={0,-7596,-1115},gn="Franclorn Forgewright",f=32}
t[3802]={n="Dark Iron Legacy",l=52,m=48,x=20500,t=5,v=7914,p={3801},g={0,-7596,-1115},gn="Franclorn Forgewright",en="Monument of Franclorn Forgewright",f=1}
t[3821]={n="Dreadmaul Rock",l=52,m=48,x=5100,t=2,v=3064,r=8589934770,g={0,-6687,-2163},e={0,-7917,-2610},gn="Thal'trak Proudtusk",en="Sha'ni Proudtusk"}
t[3822]={n="Krom'Grul",l=53,m=48,x=5408,t=4,v=1353,r=8589934770,p={3821},g={0,-7917,-2610},e={0,-6687,-2163},o={0,-7857,-2619},gn="Sha'ni Proudtusk",en="Thal'trak Proudtusk",f=16}
t[3823]={n="Extinguish the Firegut",l=52,m=48,x=20500,t=2,v=4134,r=4294967373,g={0,-8372,-2743},e={0,-8372,-2743},o={0,-7875,-2588,0,-7866,-2677,0,-7946,-2690},gn="Oralius"}
t[3824]={n="Gor'tesh the Brute Lord",l=53,m=48,x=31500,t=2,v=7239,r=4294967373,p={3823},g={0,-8372,-2743},e={0,-8372,-2743},o={0,-8111,-1418},gn="Oralius"}
t[3825]={n="Ogre Head On A Stick = Party",l=53,m=48,x=31500,t=1,v=10480,r=4294967373,p={3824},g={0,-8372,-2743},e={0,-8372,-2743},o={0,-7945,-2639},gn="Oralius"}
t[3841]={n="An Orphan Looking For a Home",l=47,m=38,x=1100,t=4,v=376,r=4294967373,p={2972},g={1,-4482,859},e={1,-6159,-3881},gn="Kindal Moonweaver",en="Quentin"}
t[3842]={n="A Short Incubation",l=47,m=38,x=2100,t=2,v=2240,r=4294967373,p={3841},g={1,-6159,-3881},e={1,-6159,-3881},gn="Quentin"}
t[3843]={n="The Newest Member of the Family",l=47,m=38,x=4200,t=2,v=1266,r=4294967373,p={3842},g={1,-6159,-3881},e={0,347,-2120},gn="Quentin",en="Agnar Beastamer"}
t[3844]={n="It's a Secret to Everybody",l=52,m=47,x=1250,t=4,v=914,g={1,-7659,-1799},e={1,-7670,-1802},gn="A Wrecked Raft",en="A Small Pack",f=32}
t[3845]={n="It's a Secret to Everybody",l=52,m=47,x=5100,t=2,v=2873,p={3844},g={1,-7670,-1802},e={1,-6166,-1119},o={1,-6887,-1269},gn="A Small Pack",en="Linken",f=16}
t[3881]={n="Expedition Salvation",l=53,m=48,x=5407,t=4,v=1066,g={1,-6143,-1093},e={1,-6143,-1093},o={1,-6865,-2005,1,-7600,-884},gn="Williden Marshal",f=16}
t[3882]={n="Roll the Bones",l=51,m=49,x=5047,t=4,v=407,g={1,-6150,-1076},e={1,-6150,-1076},o={1,-6660,-2064,1,-7161,-1683,1,-7474,-1624},gn="Spark Nilminer",f=16}
t[3883]={n="Alien Ecology",l=52,m=48,x=5253,t=4,v=809,g={1,-6145,-1091},e={1,-6145,-1091},o={1,-8076,-1272},gn="Hol'anyee Marshal",f=16}
t[3884]={n="Williden's Journal",l=50,m=48,x=3550,t=3,v=546,e={1,-6143,-1093},en="Williden Marshal",si="A Mangled Journal",f=32}
t[3901]={n="Rattling the Rattlecages",l=3,m=1,x=250,t=3,v=57,r=8589934770,p={364},g={0,1843,1640},e={0,1843,1640},o={0,1955,1515,0,1864,1488,0,2009,1628},gn="Shadow Priest Sarvis",f=16}
t[3902]={n="Scavenging Deathknell",l=3,m=2,x=320,t=1,v=227,r=8589934770,p={376},g={0,1861,1605},e={0,1861,1605},o={0,1964,1544},gn="Deathguard Saltain",f=16}
t[3903]={n="Milly Osworth",l=4,m=2,x=50,t=1,v=248,r=4294967373,p={18},g={0,-8934,-137},e={0,-8850,-224},gn="Deputy Willem",en="Milly Osworth"}
t[3904]={n="Milly's Harvest",l=4,m=2,x=200,t=2,v=116,r=4294967373,p={18},g={0,-8850,-224},e={0,-8850,-224},o={0,-9070,-331,0,-9075,-370},gn="Milly Osworth"}
t[3905]={n="Grape Manifest",l=4,m=2,x=350,t=1,v=467,r=4294967373,p={3904},g={0,-8850,-224},e={0,-8902,-182},gn="Milly Osworth",en="Brother Neals"}
t[3906]={n="Disharmony of Flame",l=52,m=48,x=5253,t=2,v=6399,r=8589934770,g={0,-6690,-2162},e={0,-6690,-2162},o={0,-7198,-899},gn="Thunderheart",f=2}
t[3907]={n="Disharmony of Fire",l=56,m=48,x=13500,t=5,v=2476,r=8589934770,p={3906},g={0,-6690,-2162},e={0,-6690,-2162},gn="Thunderheart",f=3}
t[3908]={n="It's a Secret to Everybody",l=52,m=47,x=5100,t=4,v=1006,p={3845},g={1,-6166,-1119},e={1,6396,-2537},gn="Linken",en="Donova Snowden"}
t[3909]={n="The Videre Elixir",l=52,m=47,x=20500,t=3,v=1423,p={3908},g={1,6396,-2537},e={1,6396,-2537},o={1,-3551,2306,1,-2854,2341},gn="Donova Snowden"}
t[3911]={n="The Last Element",l=54,m=48,x=43500,t=2,v=6692,f=32}
t[3912]={n="Meet at the Grave",l=52,m=47,x=20500,t=3,v=1656,p={3909},g={1,6396,-2537},e={1,-6947,-3944},gn="Donova Snowden",en="Gaeriyan"}
t[3913]={n="A Grave Situation",l=52,m=47,x=10000,t=1,v=26051,p={3912},g={1,-6947,-3944},e={1,-7212,-3932},gn="Gaeriyan",en="A Conspicuous Gravestone"}
t[3914]={n="Linken's Sword",l=52,m=47,x=20500,t=2,v=6968,p={3913},g={1,-7212,-3932},e={1,-6166,-1119},gn="A Conspicuous Gravestone",en="Linken"}
t[3921]={n="Wenikee Boltbucket",l=14,m=10,x=500,t=2,v=299,r=8589934770,p={902},g={1,-902,-3759},e={1,858,-2348},gn="Sputtervalve",en="Wenikee Boltbucket"}
t[3922]={n="Nugget Slugs",l=15,m=10,x=1100,t=2,v=354,r=8589934770,p={3921},g={1,858,-2348},e={1,858,-2348},o={1,1027,-3056,1,1132,-3065,1,1023,-3150},gn="Wenikee Boltbucket"}
t[3923]={n="Rilli Greasygob",l=18,m=10,x=350,t=3,v=247,r=8589934770,p={3922},g={1,858,-2348},e={1,2046,-4754},gn="Wenikee Boltbucket",en="Rilli Greasygob"}
t[3924]={n="Samophlange Manual",l=19,m=10,x=1800,t=1,v=900,r=8589934770,p={3923},g={1,2046,-4754},e={1,2046,-4754},gn="Rilli Greasygob"}
t[3941]={n="A Gnome's Assistance",l=52,m=47,x=5000,t=1,v=43593,p={3914},g={1,-6166,-1119},e={1,-6033,-1018},gn="Linken",en="J.D. Collie"}
t[3942]={n="Linken's Memory",l=54,m=47,x=43500,t=2,v=4788,p={3941},g={1,-6033,-1018},e={1,4009,-1311},gn="J.D. Collie",en="Eridan Bluewind"}
t[3961]={n="Linken's Adventure",l=54,m=47,x=21500,t=1,v=67600,p={4005},g={1,-6033,-1018},e={1,-6166,-1119},gn="J.D. Collie",en="Linken"}
t[3962]={n="It's Dangerous to Go Alone",l=56,m=47,x=73000,t=2,v=8689,p={3961},g={1,-6166,-1119},e={1,-6166,-1119},o={1,-7183,-1295,1,-7199,-1327},gn="Linken",f=2}
t[3981]={n="Commander Gor'shak",l=52,m=48,x=20500,t=5,v=7532,r=8589934770,p={3906},g={0,-6681,-2227},gn="Galamav the Marksman",en="Commander Gor'shak",f=33}
t[3982]={n="What Is Going On?",l=54,m=48,x=43500,t=5,v=13755,r=8589934770,p={3981},gn="Commander Gor'shak",f=3}
t[4001]={n="What Is Going On?",l=54,m=48,x=54500,t=5,v=14087,r=8589934770,p={3982},e={1,1920,-4126},gn="Commander Gor'shak",en="Thrall",f=3}
t[4002]={n="The Eastern Kingdom",l=54,m=48,x=4300,t=2,v=8065,r=8589934770,p={4001},g={1,1920,-4126},e={1,1920,-4126},gn="Thrall",f=32}
t[4003]={n="The Royal Rescue",l=59,m=48,x=80500,t=5,v=31807,r=8589934770,p={4002},g={1,1920,-4126},gn="Thrall",en="Princess Moira Bronzebeard",f=3}
t[4004]={n="The Princess Saved?",l=60,m=48,x=99500,t=2,v=15308,r=8589934770,p={4003},e={1,1920,-4126},gn="Princess Moira Bronzebeard",en="Thrall",f=32}
t[4005]={n="Aquementas",l=54,m=47,x=43500,t=2,v=2859,p={4084},g={1,4009,-1311},e={1,-6033,-1018},o={1,-8170,-5076,1,-8180,-5173},gn="Eridan Bluewind",en="J.D. Collie"}
t[4021]={n="Counterattack!",l=20,m=11,x=2000,t=1,v=806,r=8589934770,p={852},g={1,-307,-1972},e={1,-307,-1972},o={1,-293,-1886,1,-347,-2140},gn="Regthar Deathgate"}
t[4022]={n="A Taste of Flame",l=54,m=52,x=43500,t=1,v=12457,p={3481},ex={4023},g={0,-7647,-3052},e={0,-7647,-3052},o={0,-7650,-3042},gn="Cyrus Therepentous",f=2}
t[4023]={n="A Taste of Flame",l=54,m=52,x=5450,t=1,v=17940,ex={4022},g={0,-7647,-3052},e={0,-7647,-3052},o={0,-7652,-3032},gn="Cyrus Therepentous"}
t[4024]={n="A Taste of Flame",l=58,m=52,x=62000,t=5,v=12000,p={4022,4023},g={0,-7647,-3052},e={0,-7647,-3052},gn="Cyrus Therepentous",f=1}
t[4061]={n="The Rise of the Machines",l=54,m=52,x=43500,t=1,v=10707,r=8589934770,g={0,-6682,-2154},e={0,-6682,-2154},o={0,-7761,-2241,0,-7840,-2089,0,-7738,-1959},gn="Hierophant Theodora Mulvadania"}
t[4062]={n="The Rise of the Machines",l=54,m=52,x=11000,t=1,v=27150,r=8589934770,p={4061},g={0,-6682,-2154},e={0,-6634,-2725},gn="Hierophant Theodora Mulvadania",en="Lotwil Veriatus"}
t[4063]={n="The Rise of the Machines",l=58,m=52,x=62000,t=5,v=21999,r=8589934770,p={4062},g={0,-6634,-2725},e={0,-6634,-2725},gn="Lotwil Veriatus",f=1}
t[4081]={n="KILL ON SIGHT: Dark Iron Dwarves",l=52,m=48,x=20500,t=5,v=3056,r=8589934770,g={0,-6676,-2172},e={0,-6678,-2224},o={0,-7391,-922,0,-7376,-1017,0,-7264,-882},gn="WANTED",en="Warlord Goretooth",f=3}
t[4082]={n="KILL ON SIGHT: High Ranking Dark Iron Officials",l=54,m=50,x=43500,t=5,v=6088,r=8589934770,p={4081},g={0,-6664,-2177},e={0,-6678,-2224},gn="KILL ON SIGHT",en="Warlord Goretooth",f=3}
t[4083]={n="The Spectral Chalice",l=55,m=40,x=56500,t=5,v=2758,o={0,-11840,-3186,0,-6334,-3097,0,-9975,-3660},gn="Spectral Chalice",sk={186,230},f=65}
t[4084]={n="Silver Heart",l=54,m=47,x=43500,t=1,v=12295,p={3942},g={1,4009,-1311},e={1,4009,-1311},o={1,5442,-550,1,4018,-769,1,4631,-888},gn="Eridan Bluewind"}
t[4101]={n="Cleansing Felwood",l=55,m=48,x=56500,t=1,v=15908,r=4294967373,g={1,3805,-1472},e={1,3805,-1472},o={1,6313,-1734,1,6411,-1719,1,6440,-1639},gn="Arathandris Silversky"}
t[4102]={n="Cleansing Felwood",l=55,m=48,x=56500,t=1,v=16211,r=8589934770,g={1,3947,-1046},e={1,3947,-1046},o={1,6313,-1734,1,6411,-1719,1,6440,-1639},gn="Maybess Riverbreeze"}
t[4120]={n="The Strength of Corruption",l=52,m=47,x=20500,t=4,v=981,r=8589934770,g={1,-4398,147},e={1,-4398,147},o={1,6651,-1255,1,6086,-1496,1,6199,-1516},gn="Talo Thornhoof"}
t[4121]={n="Precarious Predicament",l=58,m=52,x=77500,t=2,v=19649,r=8589934770,p={4122},g={0,-7700,-1444},e={0,-6679,-2225},o={0,-7560,-1019},gn="Grark Lorkrub",en="Lexlort"}
t[4122]={n="Grark Lorkrub",l=58,m=52,x=62000,t=1,v=45113,r=8589934770,p={4082},g={0,-6679,-2225},e={0,-7700,-1444},gn="Lexlort",en="Grark Lorkrub"}
t[4123]={n="The Heart of the Mountain",l=55,m=50,x=56500,t=5,v=25299,g={0,-7498,-2175},e={0,-7498,-2175},gn="Maxwort Uberglint",f=1}
t[4124]={n="The Missing Courier",l=43,m=40,x=350,t=1,v=2023,r=4294967373,g={1,-4506,3330},e={1,-4458,3227},gn="Latronicus Moonspear",en="Ginro Hearthkindle"}
t[4125]={n="The Missing Courier",l=43,m=40,x=2700,t=2,v=1255,r=4294967373,p={4124},g={1,-4458,3227},e={1,-5377,2283},gn="Ginro Hearthkindle",en="Wrecked Row Boat"}
t[4126]={n="Hurley Blackbreath",l=55,m=50,x=70500,t=1,v=43340,r=4294967373,p={4128},g={0,-5596,-504},e={0,-5596,-504},gn="Ragnar Thunderbrew"}
t[4127]={n="Boat Wreckage",l=44,m=40,x=350,t=4,v=368,r=4294967373,p={4125},g={1,-5377,2283},e={1,-4458,3227},gn="Wrecked Row Boat",en="Ginro Hearthkindle"}
t[4128]={n="Ragnar Thunderbrew",l=55,m=50,x=5500,t=2,v=3634,r=4294967373,g={0,-11027,-3373},e={0,-5596,-504},gn="Enohar Thunderbrew",en="Ragnar Thunderbrew"}
t[4129]={n="The Knife Revealed",l=44,m=40,x=350,t=1,v=1894,r=4294967373,p={4127},g={1,-4458,3227},e={1,-4396,3187},gn="Ginro Hearthkindle",en="Quintis Jonespyre"}
t[4130]={n="Psychometric Reading",l=44,m=40,x=350,t=1,v=3773,r=4294967373,p={4129},g={1,-4396,3187},e={1,-4458,3227},gn="Quintis Jonespyre",en="Ginro Hearthkindle"}
t[4131]={n="The Woodpaw Gnolls",l=44,m=40,x=2800,t=2,v=1326,r=4294967373,p={4130},g={1,-4458,3227},e={1,-4976,346},gn="Ginro Hearthkindle",en="Large Leather Backpacks"}
t[4132]={n="Operation: Death to Angerforge",l=58,m=52,x=77500,t=5,v=22628,r=8589934770,p={4121},g={0,-6678,-2224},e={0,-6678,-2224},gn="Warlord Goretooth",f=3}
t[4133]={n="Vivian Lagrave",l=55,m=50,x=5500,t=3,v=2219,r=8589934770,g={0,1443,392},e={0,-6682,-2151},gn="Apothecary Zinge",en="Shadowmage Vivian Lagrave"}
t[4134]={n="Lost Thunderbrew Recipe",l=55,m=50,x=56500,t=1,v=34734,r=8589934770,p={4133},g={0,-6682,-2151},e={0,-6682,-2151},gn="Shadowmage Vivian Lagrave"}
t[4135]={n="The Writhing Deep",l=46,m=40,x=3100,t=1,v=5694,r=4294967373,p={4131},g={1,-4976,346},e={1,-5319,433},gn="Large Leather Backpacks",en="Zukk'ash Pod"}
t[4136]={n="Ribbly Screwspigot",l=53,m=48,x=16000,t=5,v=7164,p={4324},g={0,-7460,-2202},e={0,-7460,-2202},gn="Yuka Screwspigot",f=1}
t[4141]={n="Muigin and Larion",l=52,m=47,x=20500,t=2,v=6797,r=4294967373,g={1,-6204,-1055},e={1,-6204,-1055},o={1,-6684,-1978,1,-6917,-2133,1,-6537,-2018},gn="Muigin"}
t[4142]={n="A Visit to Gregan",l=52,m=47,x=15000,t=2,v=4074,r=4294967373,p={4141},g={1,-6204,-1055},e={1,-3551,2306},gn="Muigin",en="Gregan Brewspewer"}
t[4143]={n="Haze of Evil",l=52,m=47,x=20500,t=5,v=3861,r=4294967373,p={4142},g={1,-3551,2306},e={1,-6204,-1055},gn="Gregan Brewspewer",en="Muigin",f=1}
t[4144]={n="Bloodpetal Sprouts",l=53,m=47,x=23500,t=2,v=5464,r=4294967373,p={4143},g={1,-6204,-1055},e={1,-6204,-1055},o={1,-7131,-925,1,-8220,-1591,1,-7102,-500},gn="Muigin"}
t[4145]={n="Larion and Muigin",l=52,m=47,x=5100,t=4,v=798,r=8589934770,g={1,-6182,-1152},e={1,-6182,-1152},o={1,-6904,-1627,1,-6485,-1213,1,-6559,-1146},gn="Larion",f=16}
t[4146]={n="Zapper Fuel",l=52,m=47,x=9200,t=5,v=2008,r=8589934770,p={4147},g={1,-1004,-3705},e={1,-6182,-1152},gn="Liv Rizzlefix",en="Larion",f=17}
t[4147]={n="Marvon's Workshop",l=52,m=47,x=2550,t=4,v=1142,r=8589934770,p={4145},g={1,-6182,-1152},e={1,-1004,-3705},gn="Larion",en="Liv Rizzlefix"}
t[4148]={n="Bloodpetal Zapper",l=53,m=47,x=23500,t=2,v=5323,r=8589934770,p={4146},g={1,-6182,-1152},e={1,-6182,-1152},ga={{1,-6182,-1152,"Larion"},{1,-6442,-1838,"Bloodpetal Sprout"},{1,-7524,-2194,"Bloodpetal Sprout"},{1,-7637,-1034,"Bloodpetal Sprout"},{1,-7164,-2186,"Bloodpetal Sprout"}},o={1,-7131,-925,1,-8220,-1591,1,-7102,-500},gn="Larion"}
t[4161]={n="Recipe of the Kaldorei",l=7,m=1,x=650,t=4,v=65,r=4294967373,g={1,9751,906},e={1,9751,906},o={0,1267,1964,0,-5204,-4116,0,-5437,-3910},gn="Zarrin",sk={185,1},f=64}
t[4181]={n="Goblin Engineering",l=47,m=30,x=400,t=4,v=228,r=4294967373,ex={3526,3629,3633,3640,3642},g={0,-8347,644},e={1,-7132,-3840},ga={{0,-8347,644,"Lilliam Sparkspindle"},{0,-4799,-1255,"Springspindle Fizzlegear"}},gn="Lilliam Sparkspindle",en="Nixx Sprocketspring",sk={202,200},f=64}
t[4182]={n="Dragonkin Menace",l=54,m=48,x=43500,t=2,v=3259,r=4294967373,g={0,-8377,-2780},e={0,-8377,-2780},o={0,-8093,-2948,0,-7738,-2857,0,-7751,-2935},gn="Helendis Riverhorn",f=2}
t[4183]={n="The True Masters",l=54,m=48,x=33000,t=1,v=25621,r=4294967373,p={4182},g={0,-8377,-2780},e={0,-9219,-2222},gn="Helendis Riverhorn",en="Magistrate Solomon"}
t[4184]={n="The True Masters",l=54,m=48,x=33000,t=2,v=9759,r=4294967373,p={4183},g={0,-9219,-2222},e={0,-8440,329},gn="Magistrate Solomon",en="Highlord Bolvar Fordragon"}
t[4185]={n="The True Masters",l=54,m=48,x=4300,t=2,v=7904,r=4294967373,p={4184},g={0,-8440,329},e={0,-8440,329},o={0,-8438,331},gn="Highlord Bolvar Fordragon"}
t[4186]={n="The True Masters",l=54,m=48,x=43500,t=1,v=11555,r=4294967373,p={4185},g={0,-8440,329},e={0,-9219,-2222},gn="Highlord Bolvar Fordragon",en="Magistrate Solomon"}
t[4201]={n="The Love Potion",l=54,m=50,x=43500,t=5,v=6625,o={1,2352,-6188,1,4922,-6891,1,2563,-6022},gn="Mistress Nagmara",f=1}
t[4223]={n="The True Masters",l=54,m=48,x=4300,t=2,v=9053,r=4294967373,p={4186},g={0,-9219,-2222},e={0,-8379,-2749},gn="Magistrate Solomon",en="Marshal Maxwell"}
t[4224]={n="The True Masters",l=54,m=48,x=4300,t=2,v=5686,r=4294967373,p={4223},g={0,-8379,-2749},e={0,-8379,-2749},o={0,-7495,-2171},gn="Marshal Maxwell"}
t[4241]={n="Marshal Windsor",l=54,m=48,x=43500,t=5,v=11811,r=4294967373,p={4224},g={0,-8379,-2749},gn="Marshal Maxwell",en="Marshal Windsor",f=33}
t[4242]={n="Abandoned Hope",l=54,m=48,x=43500,t=1,v=12823,r=4294967373,p={4241},e={0,-8379,-2749},gn="Marshal Windsor",en="Marshal Maxwell",f=32}
t[4243]={n="Chasing A-Me 01",l=53,m=48,x=16000,t=1,v=19456,g={1,-6298,-1183},e={1,-6380,-1970},gn="Karna Remtravel",en="A-Me 01"}
t[4244]={n="Chasing A-Me 01",l=53,m=48,x=23500,t=1,v=22557,p={4243},g={1,-6380,-1970},e={1,-6380,-1970},gn="A-Me 01"}
t[4245]={n="Chasing A-Me 01",l=53,m=48,x=39500,t=1,v=16517,p={4244},g={1,-6380,-1970},e={1,-6298,-1183},o={1,-6307,-1183},gn="A-Me 01",en="Karna Remtravel"}
t[4261]={n="Ancient Spirit",l=56,m=49,x=73000,t=2,v=9122,r=4294967373,p={4442},g={1,5999,-1210},e={1,2954,-3218},ga={{1,5999,-1210,"Arei"},{1,6581,-1199,"Arei"}},o={1,6577,-1199},gn="Arei",en="Kayneth Stillwind"}
t[4262]={n="Overmaster Pyron",l=52,m=48,x=20500,t=2,v=4500,r=4294967373,g={0,-8399,-2769},e={0,-8399,-2769},o={0,-7262,-886},gn="Jalinda Sprig",f=2}
t[4263]={n="Incendius!",l=56,m=48,x=58000,t=5,v=16934,r=4294967373,p={4262},g={0,-8399,-2769},e={0,-8399,-2769},gn="Jalinda Sprig",f=3}
t[4264]={n="A Crumpled Up Note",l=58,m=50,x=62000,t=5,v=15762,r=4294967373,p={4242},en="Marshal Windsor",si="A Crumpled Up Note",f=33}
t[4265]={n="Freed from the Hive",l=46,m=40,x=4100,t=2,v=1207,r=4294967373,p={4135},g={1,-5319,433},e={1,-4458,3227},o={1,-5323,431},gn="Zukk'ash Pod",en="Ginro Hearthkindle"}
t[4266]={n="A Hero's Welcome",l=46,m=40,x=6000,t=1,v=8213,r=4294967373,p={4265},g={1,-4458,3227},e={1,-4506,3337},gn="Ginro Hearthkindle",en="Shandris Feathermoon"}
t[4267]={n="Rise of the Silithid",l=46,m=40,x=400,t=4,v=23,r=4294967373,p={4266},g={1,-4506,3337},e={1,9634,2496},gn="Shandris Feathermoon",en="Gracina Spiritmight"}
t[4281]={n="Thalanaar Delivery",l=44,m=40,x=2800,t=4,v=431,r=4294967373,p={4131},e={1,-4524,-788},en="Falfindel Waywarder",si="Undelivered Parcel",f=32}
t[4282]={n="A Shred of Hope",l=58,m=50,x=62000,t=5,v=33055,r=4294967373,p={4264},gn="Marshal Windsor",f=1}
t[4283]={n="FIFTY! YEP!",l=56,m=50,x=58000,t=2,v=9025,r=4294967373,g={0,-8372,-2743},e={0,-8372,-2743},o={0,-8229,-1036,0,-8135,-1056,0,-8138,-1102},gn="Oralius"}
t[4284]={n="Crystals of Power",l=53,m=47,x=5407,t=2,v=2754,g={1,-6033,-1018},e={1,-6033,-1018},o={1,-6418,-1505,1,-6354,-1313,1,-6302,-1372},gn="J.D. Collie",f=16}
t[4285]={n="The Northern Pylon",l=53,m=47,x=23500,t=2,v=7200,p={4284},g={1,-6033,-1018},e={1,-6033,-1018},o={1,-6276,-1558},gn="J.D. Collie"}
t[4286]={n="The Good Stuff",l=56,m=50,x=58000,t=5,v=24857,r=4294967373,g={0,-8372,-2743},e={0,-8372,-2743},gn="Oralius",f=1}
t[4287]={n="The Eastern Pylon",l=53,m=47,x=23500,t=2,v=3671,p={4284},g={1,-6033,-1018},e={1,-6033,-1018},o={1,-7200,-2322},gn="J.D. Collie"}
t[4288]={n="The Western Pylon",l=53,m=47,x=23500,t=2,v=4018,p={4284},g={1,-6033,-1018},e={1,-6033,-1018},o={1,-7427,-350},gn="J.D. Collie"}
t[4289]={n="The Apes of Un'Goro",l=55,m=47,x=5819,t=4,v=884,g={1,-7840,-2117},e={1,-7840,-2117},o={1,-6384,-1705,1,-6384,-2005,1,-6371,-1894},gn="Torwa Pathfinder",f=16}
t[4290]={n="The Fare of Lar'korwi",l=53,m=48,x=5250,t=2,v=3467,g={1,-7840,-2117},e={1,-7840,-2117},o={1,-7378,-2009},gn="Torwa Pathfinder",f=16}
t[4291]={n="The Scent of Lar'korwi",l=53,m=48,x=5250,t=2,v=3440,p={4290},g={1,-7840,-2117},e={1,-7840,-2117},o={1,-7696,-1960,1,-7622,-1942},gn="Torwa Pathfinder",f=16}
t[4292]={n="The Bait for Lar'korwi",l=56,m=48,x=7300,t=3,v=2043,p={4291},g={1,-7840,-2117},e={1,-7840,-2117},o={1,-7197,-2420,1,-7202,-2356},gn="Torwa Pathfinder"}
t[4293]={n="A Sample of Slime...",l=52,m=48,x=5100,t=2,v=6431,r=8589934770,g={0,1408,418},e={0,1408,418},o={0,-4696,-1311,0,1408,414},gn="Chemist Fuely"}
t[4294]={n="... and a Batch of Ooze",l=56,m=48,x=5800,t=2,v=6569,r=8589934770,g={0,1408,418},e={0,1408,418},o={0,-4696,-1312,0,1407,415},gn="Chemist Fuely"}
t[4296]={n="Tablet of the Seven",l=50,m=50,x=2350,t=4,v=362,g={0,-7498,-2175},e={0,-7498,-2175},o={0,-7827,-1852},gn="Maxwort Uberglint"}
t[4297]={n="Food for Baby",l=47,m=38,x=4200,t=3,v=541,r=4294967373,p={3843},g={0,347,-2120},e={0,347,-2120},o={0,184,-4013,0,34,-4379,0,84,-4240},gn="Agnar Beastamer"}
t[4298]={n="Becoming a Parent",l=48,m=37,x=450,t=4,v=69,r=4294967373,p={4297},g={0,347,-2120},e={0,347,-2120},gn="Agnar Beastamer",f=32}
t[4300]={n="Bone-Bladed Weapons",l=52,m=48,x=5253,t=4,v=206,r=8589934770,g={1,1955,-4459},e={1,1955,-4459},o={1,-7360,-1992,1,-7480,-1985,1,-7484,-2105},gn="Jes'rimon",f=16}
t[4301]={n="The Mighty U'cha",l=55,m=50,x=5650,t=4,v=943,p={4289},g={1,-7840,-2117},e={1,-7840,-2117},o={1,-6268,-1997},gn="Torwa Pathfinder",f=16}
t[4321]={n="Making Sense of It",l=53,m=47,x=3200,t=4,v=492,pg={4285,4287,4288},g={1,-6033,-1018},e={1,-6033,-1018},gn="J.D. Collie",f=32}
t[4322]={n="Jail Break!",l=58,m=50,x=77500,t=2,v=16025,r=4294967373,p={4282},e={0,-8379,-2749},gn="Marshal Windsor",en="Marshal Maxwell",f=32}
t[4324]={n="Yuka Screwspigot",l=53,m=48,x=2650,t=3,v=1926,g={1,-6980,-4844},e={0,-7460,-2202},gn="Yorba Screwspigot",en="Yuka Screwspigot"}
t[4341]={n="Kharan Mighthammer",l=59,m=50,x=64000,t=5,v=13579,r=4294967373,p={3701},g={0,-4866,-1023},gn="King Magni Bronzebeard",en="Kharan Mighthammer",f=33}
t[4342]={n="Kharan's Tale",l=59,m=50,x=16000,t=5,v=11322,r=4294967373,p={4341},gn="Kharan Mighthammer",f=3}
t[4361]={n="The Bearer of Bad News",l=59,m=50,x=64000,t=2,v=17175,r=4294967373,p={4342},e={0,-4866,-1023},gn="Kharan Mighthammer",en="King Magni Bronzebeard",f=32}
t[4362]={n="The Fate of the Kingdom",l=59,m=50,x=80500,t=5,v=31490,r=4294967373,p={4361},g={0,-4866,-1023},gn="King Magni Bronzebeard",en="Princess Moira Bronzebeard",f=3}
t[4363]={n="The Princess's Surprise",l=59,m=50,x=96500,t=2,v=14846,r=4294967373,p={4362},e={0,-4866,-1023},gn="Princess Moira Bronzebeard",en="King Magni Bronzebeard",f=32}
t[4402]={n="Galgar's Cactus Apple Surprise",l=3,m=1,x=400,t=2,v=161,r=8589934770,p={788},g={1,-562,-4222},e={1,-562,-4222},o={1,-427,-4364,1,-505,-4290,1,-298,-4384},gn="Galgar"}
t[4421]={n="The Corruption of the Jadefire",l=54,m=49,x=43500,t=2,v=6287,r=4294967373,g={1,4009,-1311},e={1,4009,-1311},o={1,4505,-512,1,4584,-269,1,4588,-202},gn="Eridan Bluewind"}
t[4441]={n="Felbound Ancients",l=54,m=49,x=43500,t=2,v=3253,r=4294967373,p={939},g={1,4009,-1311},e={1,4009,-1311},o={1,9634,2524},gn="Eridan Bluewind"}
t[4442]={n="Purified!",l=54,m=49,x=43500,t=1,v=11185,r=4294967373,p={4441},g={1,4009,-1311},e={1,4009,-1311},gn="Eridan Bluewind",f=32}
t[4449]={n="Caught!",l=45,m=43,x=3900,t=2,v=1203,g={0,-7025,-1786},e={0,-7025,-1786},o={0,-7003,-1730,0,-8710,-2820,0,-8595,-2932},gn="Wooden Outhouse"}
t[4450]={n="Ledger from Tanaris",l=46,m=43,x=5000,t=4,v=420,p={4449},g={0,-7025,-1786},e={1,-7200,-3770},o={0,-6874,-1722,0,-7140,-1727,0,-6822,-1785},gn="Wooden Outhouse",en="Krinkle Goodsteel"}
t[4451]={n="The Key to Freedom",l=47,m=43,x=5250,t=3,v=808,g={0,-7025,-1786},e={0,-7025,-1786},gn="Wooden Outhouse",f=32}
t[4485]={n="The Tome of Nobility",l=40,m=40,x=300,t=3,v=390,r=5,c=2,ex={4486},g={0,-4634,-932},e={0,-8546,846},ga={{0,-4634,-932,"Tiza Battleforge"},{0,-8573,861,"Arthur the Faithful"}},gn="Tiza Battleforge",en="Duthorian Rall",f=132}
t[4486]={n="The Tome of Nobility",l=40,m=40,x=300,t=3,v=389,r=5,c=2,ex={4485},g={0,-4602,-896},e={0,-8546,846},gn="Brandur Ironhammer",en="Duthorian Rall",f=132}
t[4487]={n="Summon Felsteed",l=40,m=40,x=300,t=4,v=89,r=4294967373,c=256,ex={3631,4488,4489},g={0,-4599,-1112},e={1,-786,-3723},gn="Briarthorn",en="Strahad Farsan",f=4}
t[4488]={n="Summon Felsteed",l=40,m=40,x=300,t=4,v=89,r=4294967373,c=256,ex={3631,4487,4489},g={0,-8980,1041},e={1,-786,-3723},gn="Demisette Cloyce",en="Strahad Farsan",f=4}
t[4489]={n="Summon Felsteed",l=40,m=40,x=300,t=4,v=89,r=8589934770,c=256,ex={3631,4487,4488},g={0,1776,46},e={1,-786,-3723},gn="Kaal Soulreaper",en="Strahad Farsan",f=4}
t[4490]={n="Summon Felsteed",l=40,m=40,x=300,t=4,v=46,c=256,p={3631,4487,4488,4489},g={1,-786,-3723},e={1,-786,-3723},gn="Strahad Farsan",f=36}
t[4491]={n="A Little Help From My Friends",l=55,m=50,x=56500,t=1,v=20288,p={4492},g={1,-7196,-1387},e={1,-6176,-1080},o={1,-6171,-1084},gn="Ringo",en="Spraggle Frock"}
t[4492]={n="Lost!",l=55,m=50,x=2800,t=2,v=9121,g={1,-6176,-1080},e={1,-7196,-1387},o={1,-6171,-1084},gn="Spraggle Frock",en="Ringo"}
t[4493]={n="March of the Silithid",l=53,m=50,x=3200,t=3,v=1510,r=4294967373,p={162},g={1,9634,2496},e={1,-7115,-3730},gn="Gracina Spiritmight",en="Alchemist Pestlezugg"}
t[4494]={n="March of the Silithid",l=53,m=50,x=3200,t=3,v=1998,r=8589934770,p={32,7732},g={1,1837,-4470},e={1,-7115,-3730},gn="Zilzibin Drumlore",en="Alchemist Pestlezugg"}
t[4495]={n="A Good Friend",l=4,m=2,x=250,t=1,v=331,r=4294967373,g={1,10407,714},e={1,10712,1035},gn="Dirania Silvershine",en="Iverron"}
t[4496]={n="Bungle in the Jungle",l=53,m=50,x=31500,t=2,v=4271,p={4493,4494},g={1,-7115,-3730},e={1,-7115,-3730},o={1,-8078,-1245,1,-7995,-1128,1,-8093,-1172},gn="Alchemist Pestlezugg"}
t[4501]={n="Beware of Pterrordax",l=55,m=49,x=5650,t=4,v=1220,g={1,-6175,-1077},e={1,-6176,-1080},o={1,-6886,-1010,1,-6440,-921,1,-6680,-998},gn="Beware of Pterrordax",en="Spraggle Frock"}
t[4502]={n="Volcanic Activity",l=55,m=49,x=56500,t=2,v=3010,g={1,-1004,-3705},e={1,-1004,-3705},o={1,-7148,-1366,1,-7134,-1285,1,-7253,-1253},gn="Liv Rizzlefix"}
t[4503]={n="Shizzle's Flyer",l=51,m=49,x=9750,t=3,v=1912,g={1,-6252,-1103},e={1,-6252,-1103},o={1,-6883,-652,1,-7508,-1492,1,-7484,-1249},gn="Shizzle"}
t[4504]={n="Super Sticky",l=54,m=48,x=5450,t=4,v=437,g={1,-7106,-3777},e={1,-7106,-3777},o={1,-6462,-1006,1,-6680,-1280,1,-6751,-1287},gn="Tran'rek",f=16}
t[4505]={n="Well of Corruption",l=54,m=49,x=43500,t=2,v=9017,r=8589934770,p={6605},g={1,5127,-325},e={1,5127,-325},o={1,4582,-217},gn="Winna Hazzard"}
t[4506]={n="Corrupted Sabers",l=54,m=49,x=43500,t=1,v=34346,r=8589934770,p={4505},g={1,5127,-325},e={1,5127,-325},o={1,4582,-217,1,5128,-331},gn="Winna Hazzard"}
t[4507]={n="Pawn Captures Queen",l=54,m=50,x=43500,t=2,v=7081,p={4496},g={1,-7115,-3730},e={1,-7115,-3730},o={1,-7975,-1087,1,-7965,-1075},gn="Alchemist Pestlezugg"}
t[4508]={n="Calm Before the Storm",l=54,m=50,x=4300,t=3,v=1717,r=4294967373,p={4507},g={1,-7115,-3730},e={1,9634,2496},gn="Alchemist Pestlezugg",en="Gracina Spiritmight"}
t[4509]={n="Calm Before the Storm",l=54,m=50,x=4300,t=3,v=2273,r=8589934770,p={4507},g={1,-7115,-3730},e={1,1837,-4470},gn="Alchemist Pestlezugg",en="Zilzibin Drumlore"}
t[4510]={n="Calm Before the Storm",l=54,m=50,x=65000,t=1,v=69349,r=4294967373,p={4508},g={1,9634,2496},e={1,9939,2522},gn="Gracina Spiritmight",en="Idriana"}
t[4511]={n="Calm Before the Storm",l=54,m=50,x=65000,t=1,v=78438,r=8589934770,p={4509},g={1,1837,-4470},e={1,1627,-4376},gn="Zilzibin Drumlore",en="Karus"}
t[4512]={n="A Little Slime Goes a Long Way",l=52,m=48,x=25500,t=2,v=3160,r=4294967373,g={0,-4693,-1313},e={0,-4693,-1313},o={1,4388,-660,1,5012,-663,1,4863,-694},gn="Laris Geardawdle"}
t[4513]={n="A Little Slime Goes a Long Way",l=54,m=48,x=54500,t=2,v=4017,r=4294967373,p={4512},g={0,-4693,-1313},e={0,-4693,-1313},o={1,-6906,-905,1,-7475,-655,1,-6767,-885},gn="Laris Geardawdle"}
t[4521]={n="Wild Guardians",l=56,m=52,x=58000,t=2,v=7320,r=8589934770,g={1,5110,-355},e={1,5110,-355},o={1,7190,-4267,1,7121,-4641,1,6778,-3520},gn="Trull Failbane"}
t[4542]={n="Message to Freewind Post",l=25,m=23,x=500,t=1,v=849,r=8589934770,g={1,-4617,-1852},e={1,-5455,-2443},gn="Brave Moonhorn",en="Cliffwatcher Longhorn"}
t[4581]={n="Kayneth Stillwind",l=29,m=24,x=600,t=4,v=128,r=4294967373,g={1,2796,-299},e={1,2954,-3218},gn="Shindrell Swiftfire",en="Kayneth Stillwind"}
t[4601]={n="The Sparklematic 5200!",l=30,m=25,x=3630,t=5,v=1165,ex={2951,4602},o={0,-5125,-1695},gn="The Sparklematic 5200",f=9}
t[4602]={n="The Sparklematic 5200!",l=30,m=25,x=3630,t=5,v=1165,ex={2951,4601},o={0,-5125,-1695},gn="The Sparklematic 5200",f=9}
t[4605]={n="The Sparklematic 5200!",l=30,m=25,x=2500,t=5,v=385,p={2951,4601,4602},ex={2952,4606},gn="The Sparklematic 5200",f=33}
t[4606]={n="The Sparklematic 5200!",l=30,m=25,x=2500,t=5,v=385,p={2951,4601,4602},ex={2952,4605},gn="The Sparklematic 5200",f=33}
t[4621]={n="Avast Ye, Admiral!",l=60,m=55,x=99500,t=2,v=13679,p={1036},g={0,-15024,269},e={0,-15024,269},o={0,-14442,485},gn="Fleet Master Firallon"}
t[4641]={n="Your Place in the World",l=1,m=1,x=40,t=1,v=414,r=8589934770,g={1,-607,-4251},e={1,-600,-4186},gn="Kaltunk",en="Gornek"}
t[4642]={n="Melding of Influences",l=55,m=48,x=70500,t=2,v=6630,r=8589934770,pg={4293,4294},g={0,1408,418},e={0,1408,418},o={1,-6588,-1180,1,-7686,-1568,1,-6416,-1561},gn="Chemist Fuely"}
t[4681]={n="Washed Ashore",l=14,m=11,x=1000,t=1,v=1911,r=4294967373,p={3524},g={1,6342,543},e={1,6342,543},o={1,6311,857},gn="Gwennyth Bly'Leggonde"}
t[4701]={n="Put Her Down",l=59,m=55,x=64000,t=5,v=18686,r=4294967373,g={0,-8377,-2780},e={0,-8377,-2780},gn="Helendis Riverhorn",f=3}
t[4721]={n="Wild Guardians",l=59,m=52,x=64000,t=3,v=4535,r=8589934770,p={4741},g={1,5110,-355},e={1,5110,-355},o={1,7507,-4857,1,5711,-4507,1,5665,-4961},gn="Trull Failbane"}
t[4722]={n="Beached Sea Turtle",l=13,m=11,x=450,t=1,v=809,r=4294967373,p={4681},g={1,5618,512},e={1,6342,543},gn="Beached Sea Turtle",en="Gwennyth Bly'Leggonde"}
t[4723]={n="Beached Sea Creature",l=13,m=11,x=450,t=1,v=823,r=4294967373,p={4681},g={1,6956,195},e={1,6342,543},gn="Beached Sea Creature",en="Gwennyth Bly'Leggonde"}
t[4724]={n="The Pack Mistress",l=59,m=55,x=64000,t=5,v=18686,r=8589934770,g={0,-6681,-2227},e={0,-6681,-2227},gn="Galamav the Marksman",f=3}
t[4725]={n="Beached Sea Turtle",l=15,m=12,x=550,t=1,v=606,r=4294967373,p={4681},g={1,7434,47},e={1,6342,543},gn="Beached Sea Turtle",en="Gwennyth Bly'Leggonde"}
t[4726]={n="Broodling Essence",l=52,m=50,x=5100,t=3,v=2289,g={0,-7500,-2178},e={0,-7500,-2178},o={0,-7623,-2692,0,-7568,-2428,0,-7603,-2569},gn="Tinkee Steamboil",f=16}
t[4727]={n="Beached Sea Turtle",l=15,m=12,x=550,t=1,v=478,r=4294967373,p={4681},g={1,7544,-537},e={1,6342,543},gn="Beached Sea Turtle",en="Gwennyth Bly'Leggonde"}
t[4728]={n="Beached Sea Creature",l=14,m=12,x=500,t=1,v=622,r=4294967373,p={4681},g={1,5238,583},e={1,6342,543},gn="Beached Sea Creature",en="Gwennyth Bly'Leggonde"}
t[4729]={n="Kibler's Exotic Pets",l=59,m=55,x=64000,t=1,v=32000,g={0,-7459,-2197},e={0,-7459,-2197},gn="Kibler"}
t[4730]={n="Beached Sea Creature",l=16,m=12,x=600,t=2,v=511,r=4294967373,p={4681},g={1,4806,800},e={1,6342,543},gn="Beached Sea Creature",en="Gwennyth Bly'Leggonde"}
t[4731]={n="Beached Sea Turtle",l=19,m=13,x=750,t=2,v=528,r=4294967373,p={4681},g={1,4679,867},e={1,6342,543},gn="Beached Sea Turtle",en="Gwennyth Bly'Leggonde"}
t[4732]={n="Beached Sea Turtle",l=19,m=13,x=750,t=2,v=506,r=4294967373,p={4681},g={1,4596,896},e={1,6342,543},gn="Beached Sea Turtle",en="Gwennyth Bly'Leggonde"}
t[4733]={n="Beached Sea Creature",l=19,m=13,x=750,t=2,v=488,r=4294967373,p={4681},g={1,4515,894},e={1,6342,543},gn="Beached Sea Creature",en="Gwennyth Bly'Leggonde"}
t[4734]={n="Egg Freezing",l=60,m=57,x=83000,t=5,v=102341,p={4810},g={0,-7500,-2178},e={0,-7500,-2178},gn="Tinkee Steamboil",f=1}
t[4735]={n="Egg Collection",l=60,m=57,x=99500,t=5,v=97758,p={4734},g={0,-7500,-2178},e={0,-7500,-2178},gn="Tinkee Steamboil",f=1}
t[4736]={n="In Search of Menara Voidrender",l=31,m=31,x=650,t=3,v=454,r=4294967373,c=256,ex={4737,4738,4739},g={0,-4599,-1112},e={1,-783,-3711},gn="Briarthorn",en="Menara Voidrender",f=4}
t[4737]={n="In Search of Menara Voidrender",l=31,m=31,x=650,t=3,v=488,r=8589934770,c=256,ex={4736,4738,4739},g={1,1849,-4360},e={1,-783,-3711},gn="Zevrost",en="Menara Voidrender",f=4}
t[4738]={n="In Search of Menara Voidrender",l=31,m=31,x=650,t=3,v=454,r=4294967373,c=256,ex={4736,4737,4739},g={0,-8980,1041},e={1,-783,-3711},gn="Demisette Cloyce",en="Menara Voidrender",f=4}
t[4739]={n="In Search of Menara Voidrender",l=31,m=31,x=650,t=3,v=454,r=8589934770,c=256,ex={4736,4737,4738},g={0,1776,46},e={1,-783,-3711},gn="Kaal Soulreaper",en="Menara Voidrender",f=4}
t[4740]={n="WANTED: Murkdeep!",l=18,m=15,x=1700,t=3,v=240,r=4294967373,g={1,6402,504},e={1,6438,472},o={1,4993,557},gn="WANTED: Murkdeep!",en="Sentinel Glynda Nal'Shea"}
t[4741]={n="Wild Guardians",l=58,m=52,x=62000,t=2,v=7840,r=8589934770,p={4521},g={1,5110,-355},e={1,5110,-355},o={1,7507,-4857,1,5711,-4507,1,5665,-4961},gn="Trull Failbane"}
t[4742]={n="Seal of Ascension",l=60,m=57,x=83000,t=5,v=6762,gn="Scarshield Infiltrator",f=1}
t[4743]={n="Seal of Ascension",l=60,m=57,x=99500,t=5,v=33756,p={4742},o={1,-5105,-3941},gn="Scarshield Infiltrator",f=1}
t[4761]={n="Thundris Windweaver",l=15,m=11,x=100,t=1,v=889,r=4294967373,p={984},g={1,6435,363},e={1,6581,492},gn="Terenthis",en="Thundris Windweaver"}
t[4762]={n="The Cliffspring River",l=15,m=11,x=800,t=3,v=179,r=4294967373,p={4761},g={1,6581,492},e={1,6581,492},o={1,7214,-389},gn="Thundris Windweaver"}
t[4763]={n="The Blackwood Corrupted",l=18,m=15,x=1700,t=2,v=329,r=4294967373,p={4762},g={1,6581,492},e={1,6581,492},o={1,6875,-494},gn="Thundris Windweaver"}
t[4764]={n="Doomrigger's Clasp",l=60,m=57,x=16500,t=5,v=19209,r=4294967373,p={4766},g={0,-8381,-2752},e={0,-8381,-2752},gn="Mayara Brightwing",f=1}
t[4765]={n="Delivery to Ridgewell",l=60,m=57,x=66000,t=2,v=13228,r=4294967373,p={4764},g={0,-8381,-2752},e={0,-8550,386},gn="Mayara Brightwing",en="Count Remington Ridgewell"}
t[4766]={n="Mayara Brightwing",l=60,m=57,x=6500,t=3,v=4742,r=4294967373,g={0,-8550,386},e={0,-8381,-2752},gn="Count Remington Ridgewell",en="Mayara Brightwing"}
t[4767]={n="Wind Rider",l=29,m=25,x=1800,t=4,v=286,r=8589934770,g={1,-5402,-2410},e={1,-5402,-2410},o={1,-4968,-896,1,-5081,-904,1,-5083,-1022},gn="Elu"}
t[4768]={n="The Darkstone Tablet",l=60,m=57,x=83000,t=5,v=37164,r=8589934770,p={4769},g={0,-6682,-2151},e={0,-6682,-2151},gn="Shadowmage Vivian Lagrave",f=1}
t[4769]={n="Vivian Lagrave and the Darkstone Tablet",l=60,m=57,x=6500,t=3,v=3135,r=8589934770,g={0,1443,392},e={0,-6682,-2151},gn="Apothecary Zinge",en="Shadowmage Vivian Lagrave"}
t[4770]={n="Homeward Bound",l=29,m=25,x=2400,t=1,v=1186,r=8589934770,g={1,-5157,-1220},e={1,-4916,-1381},o={1,-4923,-1102},gn="Pao'ka Swiftmountain",en="Motega Firemane"}
t[4771]={n="Dawn's Gambit",l=60,m=57,x=99500,t=5,v=29051,p={5531},g={0,2260,-5339},e={0,2260,-5339},gn="Betina Bigglezink",f=3}
t[4781]={n="Components for the Enchanted Gold Bloodrobe",l=34,m=31,x=2000,t=4,v=115,c=256,p={1796},g={1,-783,-3711},e={0,-14440,389},o={0,-6334,-3097,0,-9975,-3660,0,-6425,-3406},gn="Menara Voidrender",en="Xizk Goodstitch",f=4}
t[4782]={n="Components for the Enchanted Gold Bloodrobe",l=34,m=31,x=1400,t=2,v=665,c=256,p={4781},g={0,-14440,389},e={1,-783,-3711},gn="Xizk Goodstitch",en="Menara Voidrender",f=4}
t[4783]={n="Components for the Enchanted Gold Bloodrobe",l=37,m=31,x=2900,t=4,v=279,c=256,p={4782},g={1,-783,-3711},e={1,-783,-3711},o={1,-302,791,1,-54,662,1,-181,894},gn="Menara Voidrender",f=4}
t[4784]={n="Components for the Enchanted Gold Bloodrobe",l=37,m=31,x=2100,t=4,v=209,c=256,p={4783},g={1,-783,-3711},e={1,-783,-3711},o={0,-878,-1770,0,-882,-1826,0,-824,-1760},gn="Menara Voidrender",f=4}
t[4786]={n="The Completed Robe",l=38,m=31,x=3600,t=1,v=1694,c=256,p={4784},g={1,-783,-3711},e={1,-783,-3711},o={1,-783,-3711},gn="Menara Voidrender",f=4}
t[4787]={n="The Ancient Egg",l=50,m=40,x=5900,t=1,v=2953,p={3527},g={1,-6903,-4841},e={1,-6903,-4841},o={0,-761,-3789},gn="Yeh'kinya",f=16}
t[4788]={n="The Final Tablets",l=58,m=40,x=77500,t=5,v=29541,p={5065},g={1,-6980,-4834},e={1,-6980,-4834},gn="Prospector Ironboot",f=1}
t[4808]={n="Felnok Steelspring",l=54,m=50,x=2700,t=2,v=7221,p={4726},g={0,-7500,-2178},e={1,6706,-4692},gn="Tinkee Steamboil",en="Felnok Steelspring"}
t[4809]={n="Chillwind Horns",l=54,m=50,x=43500,t=1,v=10449,p={4808},g={1,6706,-4692},e={1,6706,-4692},o={1,7511,-4600,1,7380,-4493,1,7485,-4396},gn="Felnok Steelspring"}
t[4810]={n="Return to Tinkee",l=54,m=50,x=21500,t=1,v=20793,p={4809},g={1,6706,-4692},e={0,-7500,-2178},gn="Felnok Steelspring",en="Tinkee Steamboil"}
t[4811]={n="The Red Crystal",l=14,m=12,x=500,t=3,v=195,r=4294967373,g={1,6438,472},e={1,6438,472},o={1,6207,-154},gn="Sentinel Glynda Nal'Shea"}
t[4812]={n="As Water Cascades",l=14,m=12,x=500,t=3,v=146,r=4294967373,p={4811},g={1,6438,472},e={1,6208,-158},o={1,6411,467},gn="Sentinel Glynda Nal'Shea",en="Mysterious Red Crystal"}
t[4813]={n="The Fragments Within",l=14,m=12,x=1000,t=1,v=686,r=4294967373,p={4812},g={1,6208,-158},e={1,6438,472},gn="Mysterious Red Crystal",en="Sentinel Glynda Nal'Shea"}
t[4821]={n="Alien Egg",l=26,m=24,x=2100,t=1,v=938,r=8589934770,g={1,-5442,-2397},e={1,-5442,-2397},o={1,-5587,-2736,1,-5445,-2913,1,-5613,-2089},gn="Hagar Lightninghoof"}
t[4841]={n="Pacify the Centaur",l=25,m=23,x=2000,t=3,v=323,r=8589934770,p={4542},g={1,-5455,-2443},e={1,-5455,-2443},o={1,-5108,-2342,1,-5077,-2226,1,-4998,-2213},gn="Cliffwatcher Longhorn"}
t[4842]={n="Strange Sources",l=56,m=51,x=58000,t=2,v=7035,p={980},g={1,6396,-2537},e={1,6396,-2537},o={1,5021,-4562},gn="Donova Snowden"}
t[4861]={n="Enraged Wildkin",l=59,m=53,x=32000,t=2,v=21140,r=4294967373,p={6604},g={1,7093,-4019},e={1,5703,-4505},gn="Jaron Stoneshaper",en="Damaged Crate"}
t[4862]={n="En-Ay-Es-Tee-Why",l=59,m=55,x=64000,t=5,v=28657,g={0,-7459,-2197},e={0,-7459,-2197},gn="Kibler",f=1}
t[4863]={n="Enraged Wildkin",l=59,m=53,x=32000,t=1,v=76220,r=4294967373,p={4861},g={1,5703,-4505},e={1,5661,-4679},gn="Damaged Crate",en="Jaron's Wagon"}
t[4864]={n="Enraged Wildkin",l=59,m=53,x=64000,t=2,v=12541,r=4294967373,p={4863},g={1,5661,-4679},e={1,7093,-4019},o={1,5712,-4506,1,7738,-4734,1,5659,-4969},gn="Jaron's Wagon",en="Jaron Stoneshaper"}
t[4865]={n="Serpent Wild",l=26,m=24,x=1100,t=1,v=1100,r=8589934770,p={4821},g={1,-5442,-2397},e={1,-4916,-1381},gn="Hagar Lightninghoof",en="Motega Firemane"}
t[4866]={n="Mother's Milk",l=60,m=55,x=99500,t=1,v=33167,g={0,-7495,-2171},e={0,-7495,-2171},o={0,-7495,-2171},gn="Ragged John"}
t[4867]={n="Urok Doomhowl",l=60,m=55,x=99500,t=5,v=38410,gn="Warosh",si="Warosh's Scroll",f=1}
t[4881]={n="Assassination Plot",l=28,m=23,x=2300,t=2,v=495,r=8589934770,e={1,-4907,-1368},en="Kanati Greycloud",si="Assassination Note",f=32}
t[4882]={n="Guarding Secrets",l=59,m=52,x=32000,t=2,v=8862,r=8589934770,p={4741},e={1,5110,-355},en="Trull Failbane",si="Blue-feathered Necklace",f=32}
t[4883]={n="Guarding Secrets",l=59,m=52,x=64000,t=2,v=6860,r=8589934770,p={4882},g={1,5110,-355},e={1,-1070,-273},gn="Trull Failbane",en="Nara Wildmane"}
t[4901]={n="Guardians of the Altar",l=59,m=52,x=48000,t=2,v=6505,r=4294967373,p={979},g={1,5718,-4795},e={1,8707,989},o={1,5516,-4918,1,5771,-4995,1,5608,-5028},gn="Ranshalla",en="Erelas Ambersky"}
t[4902]={n="Wildkin of Elune",l=57,m=52,x=60000,t=2,v=16759,r=4294967373,p={4901},g={1,8707,989},e={1,10173,2570},gn="Erelas Ambersky",en="Arch Druid Fandral Staghelm"}
t[4903]={n="Warlord's Command",l=60,m=55,x=83000,t=5,v=11199,r=8589934770,g={0,-6678,-2224},e={0,-6678,-2224},gn="Warlord Goretooth",f=3}
t[4904]={n="Free at Last",l=29,m=25,x=2400,t=2,v=799,r=8589934770,g={1,-4743,-2103},e={1,-5481,-2456},o={1,-5055,-1793},gn="Lakota Windsong",en="Thalia Amberhide"}
t[4906]={n="Further Corruption",l=54,m=49,x=43500,t=2,v=3095,r=4294967373,p={4421},g={1,4009,-1311},e={1,4009,-1311},o={1,6421,-781,1,6531,-809,1,6556,-874},gn="Eridan Bluewind"}
t[4907]={n="Tinkee Steamboil",l=60,m=57,x=6500,t=2,v=12598,p={4810},g={1,6706,-4692},e={0,-7500,-2178},gn="Felnok Steelspring",en="Tinkee Steamboil"}
t[4921]={n="Lost in Battle",l=20,m=14,x=1200,t=3,v=298,r=8589934770,g={1,-521,-2641},e={1,-521,-2641},o={1,-1787,-2376},gn="Mankrik"}
t[4941]={n="Eitrigg's Wisdom",l=60,m=55,x=66000,t=2,v=20036,r=8589934770,p={4903},g={0,-6678,-2224},e={1,1920,-4126},o={1,1906,-4159},gn="Warlord Goretooth",en="Thrall"}
t[4961]={n="Cleansing of the Orb of Orahil",l=40,m=35,x=2400,t=2,v=1238,c=256,pg={1799,4962},g={1,-4032,-3393},e={1,-4032,-3393},o={1,-4028,-3380},gn="Tabetha",f=6}
t[4962]={n="Shard of a Felhound",l=40,m=35,x=2400,t=4,v=209,c=256,ex={4963},g={1,-773,-3725},e={1,-783,-3711},o={1,-1587,1883},gn="Acolyte Wytula",en="Menara Voidrender",f=4}
t[4963]={n="Shard of an Infernal",l=40,m=35,x=2400,t=4,v=123,c=256,ex={4962},g={1,-768,-3717},e={1,-783,-3711},o={1,-1852,1990,1,-1952,1774,1,-1717,1786},gn="Acolyte Magaz",en="Menara Voidrender",f=4}
t[4964]={n="The Completed Orb of Dar'Orahil",l=40,m=35,x=3900,t=1,v=1835,c=256,pg={4976,-4962},ex={4963},g={1,-783,-3711},e={1,-783,-3711},o={1,-783,-3711},gn="Menara Voidrender",f=4}
t[4965]={n="Knowledge of the Orb of Orahil",l=35,m=35,x=1400,t=2,v=716,r=4294967373,c=256,ex={4967,4968,4969},g={0,-4599,-1112},e={1,-783,-3711},gn="Briarthorn",en="Menara Voidrender",f=4}
t[4966]={n="Protect Kanati Greycloud",l=28,m=23,x=2300,t=2,v=758,r=8589934770,p={4881},g={1,-4907,-1368},e={1,-4907,-1368},o={1,-4897,-1362},gn="Kanati Greycloud"}
t[4967]={n="Knowledge of the Orb of Orahil",l=35,m=35,x=1400,t=2,v=770,r=8589934770,c=256,ex={4965,4968,4969},g={1,1849,-4360},e={1,-783,-3711},gn="Zevrost",en="Menara Voidrender",f=4}
t[4968]={n="Knowledge of the Orb of Orahil",l=35,m=35,x=1400,t=2,v=716,r=4294967373,c=256,ex={4965,4967,4969},g={0,-8980,1041},e={1,-783,-3711},gn="Demisette Cloyce",en="Menara Voidrender",f=4}
t[4969]={n="Knowledge of the Orb of Orahil",l=35,m=35,x=1400,t=2,v=716,r=8589934770,c=256,ex={4965,4967,4968},g={0,1776,46},e={1,-783,-3711},gn="Kaal Soulreaper",en="Menara Voidrender",f=4}
t[4971]={n="A Matter of Time",l=56,m=53,x=58000,t=2,v=21400,g={0,1453,-1280},e={0,1453,-1280},o={0,1506,-1638,0,1462,-1738,0,1581,-1527},gn="Chromie"}
t[4972]={n="Counting Out Time",l=56,m=53,x=58000,t=2,v=22009,p={4971},g={0,1453,-1280},e={0,1453,-1280},o={0,1385,-1403,0,1264,-1499,0,1267,-1397},gn="Chromie"}
t[4974]={n="For The Horde!",l=60,m=55,x=99500,t=5,v=68999,r=8589934770,p={4941},g={1,1920,-4126},e={1,1920,-4126},gn="Thrall",f=1}
t[4975]={n="The Completed Orb of Noh'Orahil",l=40,m=35,x=3900,t=1,v=1835,c=256,pg={4976,-4963},ex={4962},g={1,-783,-3711},e={1,-783,-3711},o={1,-783,-3711},gn="Menara Voidrender",f=4}
t[4976]={n="Returning the Cleansed Orb",l=40,m=35,x=1600,t=2,v=914,c=256,p={4961},g={1,-4032,-3393},e={1,-783,-3711},gn="Tabetha",en="Menara Voidrender",f=4}
t[4981]={n="Operative Bijou",l=59,m=55,x=64000,t=5,v=15360,r=8589934770,g={0,-6679,-2225},gn="Lexlort",en="Bijou",f=33}
t[4982]={n="Bijou's Belongings",l=59,m=55,x=64000,t=5,v=45166,r=8589934770,p={4981},gn="Bijou",f=1}
t[4983]={n="Bijou's Reconnaissance Report",l=59,m=55,x=64000,t=2,v=9846,r=8589934770,p={4982},e={0,-6679,-2225},gn="Bijou",en="Lexlort",si="Bijou's Reconnaissance Report",f=32}
t[4984]={n="The Wildlife Suffers Too",l=54,m=51,x=33000,t=1,v=14167,g={0,1513,-1894},e={0,1513,-1894},o={0,2329,-1726,0,2090,-1523,0,2098,-1601},gn="Mulgris Deepriver"}
t[4985]={n="The Wildlife Suffers Too",l=56,m=51,x=43500,t=2,v=22096,p={4984},g={0,1513,-1894},e={0,1513,-1894},o={0,1874,-1990,0,1987,-2337,0,1978,-2465},gn="Mulgris Deepriver"}
t[4986]={n="Glyphed Oaken Branch",l=56,m=51,x=58000,t=2,v=12340,r=4294967373,p={4985},g={0,1513,-1894},e={1,10179,2564},gn="Mulgris Deepriver",en="Mathrengyl Bearwalker"}
t[4987]={n="Glyphed Oaken Branch",l=56,m=51,x=58000,t=2,v=12340,r=8589934770,p={4985},g={0,1513,-1894},e={1,-1070,-273},gn="Mulgris Deepriver",en="Nara Wildmane"}
t[5001]={n="Bijou's Belongings",l=59,m=55,x=64000,t=5,v=51860,r=4294967373,gn="Bijou",f=1}
t[5002]={n="Message to Maxwell",l=59,m=55,x=64000,t=2,v=14954,r=4294967373,p={5001},e={0,-8379,-2749},gn="Bijou",en="Marshal Maxwell",si="Bijou's Information",f=32}
t[5021]={n="Better Late Than Never",l=52,m=50,x=10000,t=2,v=4318,g={0,1817,-1235},e={0,1783,-1249},gn="Janice Felstone",en="Janice's Parcel",f=32}
t[5022]={n="Better Late Than Never",l=52,m=50,x=10000,t=3,v=1454,r=4294967373,p={5021},g={0,1783,-1249},e={0,-8553,729},gn="Janice's Parcel",en="Royal Factor Bathrilor"}
t[5023]={n="Better Late Than Never",l=52,m=50,x=10000,t=2,v=8714,r=8589934770,p={5021},g={0,1783,-1249},e={0,1602,204},gn="Janice's Parcel",en="Royal Overseer Bauhaus"}
t[5041]={n="Supplies for the Crossroads",l=14,m=9,x=1000,t=2,v=226,r=8589934770,g={1,-473,-2596},e={1,-473,-2596},o={1,-204,-3312,1,-54,-3392},gn="Thork"}
t[5047]={n="Pip Quickwit, At Your Service!",l=60,m=55,x=66000,t=2,v=10154,e={1,6698,-4647},gn="Pip Quickwit",en="Malyfous Darkhammer",si="Glowing Hunk of the Beast's Flesh",f=32}
t[5048]={n="Good Natured Emma",l=52,m=50,x=20500,t=1,v=41947,r=4294967373,p={5022},g={0,-8553,729},e={0,-8656,677},gn="Royal Factor Bathrilor",en="Ol' Emma"}
t[5049]={n="The Jeremiah Blues",l=52,m=50,x=20500,t=2,v=4840,r=8589934770,p={5023},g={0,1602,204},e={0,1595,225},gn="Royal Overseer Bauhaus",en="Jeremiah Payson",f=32}
t[5050]={n="Good Luck Charm",l=52,m=50,x=10000,t=3,v=1744,p={5048,5049},g={0,-8656,677},e={0,1817,-1235},ga={{0,-8656,677,"Ol' Emma"},{0,1595,225,"Jeremiah Payson"}},gn="Ol' Emma",en="Janice Felstone"}
t[5051]={n="Two Halves Become One",l=54,m=50,x=43500,t=1,v=21750,p={5050},g={0,1817,-1235},e={0,1817,-1235},gn="Janice Felstone"}
t[5052]={n="Blood Shards of Agamaggan",l=21,m=14,x=1300,t=1,v=784,r=8589934770,p={878},g={1,-2392,-1891},e={1,-2392,-1891},o={1,-2103,-2573,1,-1985,-2712,1,-2117,-1750},gn="Mangletooth"}
t[5054]={n="Ursius of the Shardtooth",l=56,m=53,x=58000,t=2,v=14086,r=8589934770,g={1,6717,-4714},e={1,6717,-4714},o={1,7391,-4861},gn="Storm Shadowhoof",f=2}
t[5055]={n="Brumeran of the Chillwind",l=58,m=53,x=62000,t=2,v=13147,r=8589934770,p={5054},g={1,6717,-4714},e={1,6717,-4714},o={1,5793,-4757},gn="Storm Shadowhoof",f=2}
t[5056]={n="Shy-Rotam",l=60,m=53,x=83000,t=2,v=10040,r=8589934770,p={5055},g={1,6717,-4714},e={1,6717,-4714},o={1,8069,-3852},gn="Storm Shadowhoof",f=2}
t[5057]={n="Past Endeavors",l=60,m=53,x=33000,t=3,v=5077,r=8589934770,p={5056},g={1,6717,-4714},e={1,6717,-4714},ea={{1,6717,-4714,"Storm Shadowhoof"},{1,-1413,-126,"Melor Stonehoof"}},gn="Storm Shadowhoof",f=32}
t[5058]={n="Mrs. Dalson's Diary",l=55,m=52,x=9680,t=3,v=1489,g={0,1914,-1639},e={0,1914,-1639},gn="Mrs. Dalson's Diary",f=40}
t[5060]={n="Locked Away",l=55,m=52,x=70500,t=1,v=30178,g={0,1944,-1620},e={0,1944,-1620},o={0,1942,-1656},gn="Locked Cabinet"}
t[5061]={n="Aquatic Form",l=16,m=16,x=1200,t=4,v=140,r=8,c=1024,p={272},g={1,8020,-2679},e={1,10179,2564},gn="Dendrite Starblaze",en="Mathrengyl Bearwalker",f=132}
t[5062]={n="Sacred Fire",l=27,m=24,x=2200,t=3,v=345,r=8589934770,p={4865},g={1,-4916,-1381},e={1,-1065,-212},o={1,-4984,-1999,1,-4952,-1904,1,-5097,-2068},gn="Motega Firemane",en="Magatha Grimtotem"}
t[5064]={n="Grimtotem Spying",l=28,m=24,x=2300,t=5,v=338,r=8589934770,p={4841},g={1,-5455,-2443},e={1,-5455,-2443},o={1,-5185,-2164,1,-4922,-1832,1,-5140,-1919},gn="Cliffwatcher Longhorn",f=1}
t[5065]={n="The Lost Tablets of Mosh'aru",l=58,m=40,x=77500,t=2,v=10057,p={3528},g={1,-6980,-4834},e={1,-6980,-4834},o={0,3433,-4992},gn="Prospector Ironboot"}
t[5066]={n="A Call to Arms: The Plaguelands!",l=50,m=50,x=450,t=2,v=1864,r=4294967373,ex={5090,5091},g={0,-8854,743},e={0,958,-1419},gn="Crier Goodman",en="Commander Ashlam Valorfist"}
t[5081]={n="Maxwell's Mission",l=60,m=55,x=83000,t=5,v=8949,r=4294967373,p={5002},g={0,-8379,-2749},e={0,-8379,-2749},gn="Marshal Maxwell",f=3}
t[5082]={n="Threat of the Winterfall",l=56,m=52,x=58000,t=2,v=8839,p={6603},g={1,6396,-2537},e={1,6396,-2537},o={1,6805,-2466,1,6793,-2683,1,6502,-3161},gn="Donova Snowden"}
t[5083]={n="Winterfall Firewater",l=56,m=52,x=29000,t=2,v=9017,e={1,6396,-2537},en="Donova Snowden",si="Empty Firewater Flask",f=32}
t[5084]={n="Falling to Corruption",l=56,m=52,x=43500,t=1,v=43467,p={5083},g={1,6396,-2537},e={1,6909,-1820},gn="Donova Snowden",en="Deadwood Cauldron"}
t[5085]={n="Mystery Goo",l=56,m=52,x=43500,t=1,v=47789,p={5084},g={1,6909,-1820},e={1,6396,-2537},gn="Deadwood Cauldron",en="Donova Snowden"}
t[5086]={n="Toxic Horrors",l=56,m=52,x=58000,t=2,v=16783,p={5085},g={1,6396,-2537},e={1,6396,-2537},o={1,6203,-1140,1,6192,-1254,1,6089,-1251},gn="Donova Snowden"}
t[5087]={n="Winterfall Runners",l=57,m=52,x=60000,t=1,v=28283,p={5086},g={1,6396,-2537},e={1,6396,-2537},o={1,6892,-4090,1,6913,-1822,1,6905,-2297},gn="Donova Snowden"}
t[5088]={n="Arikara",l=28,m=24,x=2300,t=4,v=213,r=8589934770,p={5062},g={1,-1065,-212},e={1,-4916,-1381},o={1,-5005,-2109},gn="Magatha Grimtotem",en="Motega Firemane"}
t[5089]={n="General Drakkisath's Command",l=60,m=55,x=66000,t=2,v=16277,r=4294967373,e={0,-8379,-2749},en="Marshal Maxwell",si="General Drakkisath's Command",f=32}
t[5090]={n="A Call to Arms: The Plaguelands!",l=50,m=50,x=450,t=1,v=3070,r=4294967373,ex={5066,5091},g={0,-4999,-1156},e={0,958,-1419},gn="Courier Hammerfall",en="Commander Ashlam Valorfist"}
t[5091]={n="A Call to Arms: The Plaguelands!",l=50,m=50,x=450,t=1,v=5890,r=4294967373,ex={5066,5090},g={1,9660,2432},e={0,958,-1419},gn="Herald Moonstalker",en="Commander Ashlam Valorfist"}
t[5092]={n="Clear the Way",l=52,m=50,x=20500,t=1,v=10840,r=4294967373,p={5066,5090,5091},g={0,958,-1419},e={0,958,-1419},o={0,1164,-1739,0,1046,-1727,0,1753,-1238},gn="Commander Ashlam Valorfist"}
t[5093]={n="A Call to Arms: The Plaguelands!",l=50,m=50,x=450,t=1,v=6826,r=8589934770,ex={5094,5095},g={1,1569,-4207},e={0,1761,-723},ga={{1,1569,-4207,"Warcaller Gorlach"},{1,1655,-4356,"Warcaller Gorlach"}},gn="Warcaller Gorlach",en="High Executor Derrington"}
t[5094]={n="A Call to Arms: The Plaguelands!",l=50,m=50,x=450,t=1,v=17180,r=8589934770,ex={5093,5095},g={0,1570,215},e={0,1761,-723},gn="Harbinger Balthazad",en="High Executor Derrington"}
t[5095]={n="A Call to Arms: The Plaguelands!",l=50,m=50,x=450,t=1,v=6826,r=8589934770,ex={5093,5094},g={1,-1259,54},e={0,1761,-723},gn="Bluff Runner Windstrider",en="High Executor Derrington"}
t[5096]={n="Scarlet Diversions",l=53,m=50,x=31500,t=1,v=26629,r=8589934770,p={5093,5094,5095},g={0,1761,-723},e={0,1761,-723},o={0,1876,-1333},gn="High Executor Derrington"}
t[5097]={n="All Along the Watchtowers",l=56,m=50,x=58000,t=2,v=12617,r=4294967373,p={5092},g={0,958,-1419},e={0,958,-1419},o={0,1314,-1305,0,1468,-1403,0,1553,-1488},gn="Commander Ashlam Valorfist"}
t[5098]={n="All Along the Watchtowers",l=56,m=50,x=58000,t=2,v=11190,r=8589934770,p={5096},g={0,1761,-723},e={0,1761,-723},o={0,1314,-1305,0,1468,-1403,0,1553,-1488},gn="High Executor Derrington"}
t[5101]={n="Lee's Ultimate Test Quest... of Doom!",l=5,m=1,x=450,t=2,v=69,f=32}
t[5102]={n="General Drakkisath's Demise",l=60,m=55,x=99500,t=5,v=29051,r=4294967373,p={5089},g={0,-8379,-2749},e={0,-8379,-2749},gn="Marshal Maxwell",f=3}
t[5103]={n="Hot Fiery Death",l=60,m=55,x=66000,t=2,v=15262,e={1,6698,-4647},gn="Human Remains",en="Malyfous Darkhammer",sk={164,270},f=96}
t[5121]={n="High Chief Winterfall",l=59,m=52,x=64000,t=3,v=4968,p={5087},g={1,6396,-2537},e={1,6396,-2537},o={1,6726,-5276},gn="Donova Snowden",f=2}
t[5123]={n="The Final Piece",l=59,m=52,x=32000,t=2,v=8862,p={5087},e={1,6396,-2537},en="Donova Snowden",si="Crudely-written Log",f=32}
t[5124]={n="Fiery Plate Gauntlets",l=60,m=55,x=83000,t=5,v=4036,p={5103},g={1,6698,-4647},e={1,6698,-4647},o={0,-11840,-3186,0,-12208,-2724,0,-12269,-2706},gn="Malyfous Darkhammer",sk={164,275},f=65}
t[5125]={n="Aurius' Reckoning",l=60,m=55,x=99500,t=5,v=15308,p={5122},gn="Aurius",f=33}
t[5126]={n="Lorax's Tale",l=60,m=55,x=6500,t=2,v=13233,g={1,5042,-4851},e={1,5042,-4851},o={1,5042,-4851},gn="Lorax",sk={164,270},f=64}
t[5127]={n="The Demon Forge",l=60,m=55,x=83000,t=5,v=12029,p={5126},g={1,5042,-4851},e={1,5042,-4851},gn="Lorax",sk={164,270},f=65}
t[5128]={n="Words of the High Chief",l=59,m=52,x=64000,t=2,v=14699,p={5123},g={1,6396,-2537},e={1,3999,-1299},gn="Donova Snowden",en="Kelek Skykeeper"}
t[5141]={n="Dragonscale Leatherworking",l=55,m=40,x=42000,t=5,v=1505,r=4294967373,ex={5143,5144},g={1,3130,-5183},e={1,3130,-5183},o={1,-2832,1760,1,-3106,1987,1,-2721,1875},gn="Peter Galen",sk={165,225},f=65}
t[5142]={n="Little Pamela",l=55,m=50,x=28000,t=1,v=17308,ex={5601},g={0,1114,-1697},e={0,1456,-3596},gn="Marlene Redpath",en="Pamela Redpath"}
t[5143]={n="Tribal Leatherworking",l=55,m=40,x=42000,t=1,v=12000,r=4294967373,p={2853},ex={5141,5144},g={1,-4524,-773},e={1,-4524,-773},gn="Caryssia Moonhunter",sk={165,225},f=64}
t[5144]={n="Elemental Leatherworking",l=55,m=40,x=42000,t=5,v=3015,r=4294967373,ex={5141,5143},g={0,-7230,-1741},e={0,-7230,-1741},o={1,-7006,1158,1,-6748,1646,1,-7898,1890},gn="Sarah Tanner",sk={165,225},f=65}
t[5145]={n="Dragonscale Leatherworking",l=55,m=40,x=42000,t=5,v=2191,r=8589934770,ex={5146,5148},g={0,-6842,-3639},e={0,-6842,-3639},o={1,-2832,1760,1,-3106,1987,1,-2721,1875},gn="Thorkaf Dragoneye",sk={165,225},f=65}
t[5146]={n="Elemental Leatherworking",l=55,m=40,x=42000,t=5,v=3015,r=8589934770,ex={5145,5148},g={0,-1215,-1884},e={0,-1215,-1884},o={1,-7006,1158,1,-6748,1646,1,-7898,1890},gn="Brumn Winterhoof",sk={165,225},f=65}
t[5147]={n="WANTED: Arnak Grimtotem",l=29,m=25,x=2400,t=2,v=538,r=8589934770,g={1,-5459,-2458},e={1,-5455,-2443},o={1,-4755,-2110},gn="Wanted Poster - Arnak Grimtotem",en="Cliffwatcher Longhorn"}
t[5148]={n="Tribal Leatherworking",l=55,m=40,x=42000,t=1,v=12000,r=8589934770,p={2860},ex={5145,5146},g={0,-12619,-111},e={0,-12619,-111},gn="Se'Jib",sk={165,225},f=64}
t[5149]={n="Pamela's Doll",l=55,m=50,x=28000,t=1,v=35827,p={5142,5601},g={0,1456,-3596},e={0,1456,-3596},gn="Pamela Redpath"}
t[5151]={n="Hypercapacitor Gizmo",l=30,m=24,x=3100,t=1,v=1062,r=8589934770,g={1,-4922,-1376},e={1,-4922,-1376},o={1,-4689,-1434},gn="Wizlo Bearingshiner"}
t[5152]={n="Auntie Marlene",l=56,m=50,x=29000,t=2,v=18596,p={5149},g={0,1456,-3596},e={0,1114,-1697},gn="Pamela Redpath",en="Marlene Redpath"}
t[5153]={n="A Strange Historian",l=56,m=50,x=43500,t=1,v=26842,p={5152},g={0,1114,-1697},e={0,1453,-1280},o={0,1166,-1720},gn="Marlene Redpath",en="Chromie"}
t[5154]={n="The Annals of Darrowshire",l=56,m=50,x=58000,t=1,v=35567,p={5153},g={0,1453,-1280},e={0,1453,-1280},o={0,1375,-1452},gn="Chromie"}
t[5155]={n="Forces of Jaedenar",l=51,m=48,x=9750,t=3,v=1482,g={1,3986,-1303},e={1,3986,-1303},o={1,4776,-551,1,4774,-420,1,4831,-388},gn="Greta Mosshoof"}
t[5156]={n="Verifying the Corruption",l=54,m=48,x=54500,t=2,v=5020,g={1,4005,-1284},e={1,4005,-1284},o={1,5573,-907,1,5562,-782,1,5591,-694},gn="Taronn Redfeather"}
t[5157]={n="Collection of the Corrupt Water",l=52,m=48,x=15000,t=2,v=3246,p={5155},g={1,3986,-1303},e={1,3986,-1303},o={1,4841,-381},gn="Greta Mosshoof"}
t[5158]={n="Seeking Spiritual Aid",l=52,m=48,x=10000,t=2,v=3705,p={5157},g={1,3986,-1303},e={1,-1345,-4048},gn="Greta Mosshoof",en="Islen Waterseer"}
t[5159]={n="Cleansed Water Returns to Felwood",l=54,m=48,x=21500,t=2,v=6506,p={5158},g={1,-1345,-4048},e={1,3986,-1303},gn="Islen Waterseer",en="Greta Mosshoof"}
t[5160]={n="The Matron Protectorate",l=60,m=57,x=66000,t=2,v=13026,e={1,6110,-4189},gn="Awbee",en="Haleh",si="Awbee's Scale",f=32}
t[5161]={n="Wrath of the Blue Flight",l=60,m=57,x=6500,t=2,v=7181,p={5160},g={1,6110,-4189},e={1,6110,-4189},gn="Haleh",f=32}
t[5162]={n="Wrath of the Blue Flight",l=60,m=57,x=66000,t=2,v=21370,p={5161},g={1,6110,-4189},e={0,1452,-1276},gn="Haleh",en="Jeziba"}
t[5163]={n="Are We There, Yeti?",l=58,m=52,x=77500,t=2,v=10011,p={977},g={1,6753,-4639},e={1,6753,-4639},o={1,-7111,-3742,1,-6198,-1082,1,6706,-4686},gn="Umi Rumplesnicker"}
t[5164]={n="Catalogue of the Wayward",l=60,m=57,x=6500,t=2,v=13246,p={5162},g={0,1452,-1276},e={0,1458,-1275},gn="Jeziba",en="Catalogue of the Wayward",f=32}
t[5165]={n="Dousing the Flames of Protection",l=55,m=48,x=56500,t=2,v=10099,p={5159},g={1,3986,-1303},e={1,3986,-1303},o={1,4996,-450,1,5114,-525,1,5092,-470},gn="Greta Mosshoof"}
t[5166]={n="Breastplate of the Chromatic Flight",l=60,m=57,x=99500,t=5,v=5008,p={5164},g={0,1458,-1275},e={0,1452,-1276},o={0,1735,-4869,0,1274,-2554,0,1400,-1616},gn="Catalogue of the Wayward",en="Jeziba",f=1}
t[5167]={n="Legplates of the Chromatic Defier",l=60,m=57,x=99500,t=5,v=5008,p={5164},g={0,1458,-1275},e={0,1452,-1276},o={0,1735,-4869,0,1274,-2554,0,1400,-1616},gn="Catalogue of the Wayward",en="Jeziba",f=1}
t[5168]={n="Heroes of Darrowshire",l=56,m=50,x=58000,t=2,v=7672,p={5210},g={0,2257,-5341},e={0,2257,-5341},o={0,2822,-1412,0,1727,-2326},gn="Carlin Redpath"}
t[5181]={n="Villains of Darrowshire",l=57,m=50,x=60000,t=2,v=14113,p={5210},g={0,2257,-5341},e={0,2257,-5341},o={0,2511,-4164,0,2102,-4272},gn="Carlin Redpath"}
t[5202]={n="A Strange Red Key",l=55,m=49,x=56500,t=1,v=14020,e={1,5007,-440},en="Captured Arko'narin",si="Blood Red Key",f=32}
t[5203]={n="Rescue From Jaedenar",l=55,m=49,x=56500,t=1,v=26452,p={5202},g={1,5007,-440},e={1,3990,-1311},o={1,4868,-394},gn="Captured Arko'narin",en="Jessir Moonbow"}
t[5204]={n="Retribution of the Light",l=57,m=49,x=45000,t=2,v=14921,p={5203},g={1,3990,-1311},e={1,5201,-572},o={1,5199,-565},gn="Jessir Moonbow",en="Remains of Trey Lightforge"}
t[5206]={n="Marauders of Darrowshire",l=60,m=50,x=66000,t=1,v=49424,pg={5168,5181},g={0,2257,-5341},e={0,2257,-5341},gn="Carlin Redpath"}
t[5210]={n="Brother Carlin",l=56,m=50,x=29000,t=2,v=16494,p={5154},g={0,1453,-1280},e={0,2257,-5341},gn="Chromie",en="Carlin Redpath"}
t[5211]={n="Defenders of Darrowshire",l=55,m=50,x=56500,t=1,v=10558,p={5241},g={0,2257,-5341},e={0,2257,-5341},o={0,2813,-4734,0,1993,-4506,0,2091,-4523},gn="Carlin Redpath"}
t[5212]={n="The Flesh Does Not Lie",l=60,m=55,x=66000,t=5,v=54621,g={0,2260,-5339},e={0,2260,-5339},gn="Betina Bigglezink",f=1}
t[5213]={n="The Active Agent",l=60,m=55,x=66000,t=5,v=29552,p={5212},g={0,2260,-5339},e={0,2260,-5339},gn="Betina Bigglezink",f=1}
t[5214]={n="The Great Ezra Grimm",l=60,m=55,x=83000,t=1,v=37164,g={0,2303,-5306},e={0,2303,-5306},gn="Smokey LaRue"}
t[5215]={n="The Scourge Cauldrons",l=53,m=50,x=3200,t=2,v=3491,r=4294967373,p={5092},g={0,958,-1419},e={0,944,-1431},gn="Commander Ashlam Valorfist",en="High Priestess MacDonnell",f=32}
t[5216]={n="Target: Felstone Field",l=53,m=50,x=31500,t=1,v=17724,r=4294967373,p={5215},g={0,944,-1431},e={0,1739,-1185},o={0,1721,-1170},gn="High Priestess MacDonnell",en="Scourge Cauldron"}
t[5217]={n="Return to Chillwind Camp",l=53,m=50,x=16000,t=1,v=28074,r=4294967373,p={5216},g={0,1739,-1185},e={0,944,-1431},gn="Scourge Cauldron",en="High Priestess MacDonnell"}
t[5219]={n="Target: Dalson's Tears",l=55,m=50,x=56500,t=1,v=26914,r=4294967373,p={5217},g={0,944,-1431},e={0,1879,-1569},o={0,1859,-1566},gn="High Priestess MacDonnell",en="Scourge Cauldron"}
t[5220]={n="Return to Chillwind Camp",l=55,m=50,x=28000,t=1,v=32344,r=4294967373,p={5219},g={0,1879,-1569},e={0,944,-1431},gn="Scourge Cauldron",en="High Priestess MacDonnell"}
t[5222]={n="Target: Writhing Haunt",l=55,m=50,x=56500,t=1,v=32225,r=4294967373,p={5220},g={0,944,-1431},e={0,1486,-1863},o={0,1472,-1858},gn="High Priestess MacDonnell",en="Scourge Cauldron"}
t[5223]={n="Return to Chillwind Camp",l=55,m=50,x=28000,t=1,v=46750,r=4294967373,p={5222},g={0,1486,-1863},e={0,944,-1431},gn="Scourge Cauldron",en="High Priestess MacDonnell"}
t[5225]={n="Target: Gahrron's Withering",l=58,m=50,x=62000,t=1,v=32208,r=4294967373,p={5223},g={0,944,-1431},e={0,1690,-2273},o={0,1672,-2258},gn="High Priestess MacDonnell",en="Scourge Cauldron"}
t[5226]={n="Return to Chillwind Camp",l=58,m=50,x=31000,t=1,v=50023,r=4294967373,p={5225},g={0,1690,-2273},e={0,944,-1431},gn="Scourge Cauldron",en="High Priestess MacDonnell"}
t[5228]={n="The Scourge Cauldrons",l=53,m=50,x=3200,t=1,v=30257,r=8589934770,p={5096},g={0,1761,-723},e={0,1671,-719},gn="High Executor Derrington",en="Shadow Priestess Vandis"}
t[5229]={n="Target: Felstone Field",l=53,m=50,x=31500,t=1,v=21739,r=8589934770,p={5228},g={0,1671,-719},e={0,1739,-1185},o={0,1721,-1170},gn="Shadow Priestess Vandis",en="Scourge Cauldron"}
t[5230]={n="Return to the Bulwark",l=53,m=50,x=16000,t=1,v=40428,r=8589934770,p={5229},g={0,1739,-1185},e={0,1671,-719},gn="Scourge Cauldron",en="Shadow Priestess Vandis"}
t[5231]={n="Target: Dalson's Tears",l=55,m=50,x=56500,t=1,v=27677,r=8589934770,p={5230},g={0,1671,-719},e={0,1879,-1569},o={0,1859,-1566},gn="Shadow Priestess Vandis",en="Scourge Cauldron"}
t[5232]={n="Return to the Bulwark",l=55,m=50,x=28000,t=1,v=34193,r=8589934770,p={5231},g={0,1879,-1569},e={0,1671,-719},gn="Scourge Cauldron",en="Shadow Priestess Vandis"}
t[5233]={n="Target: Writhing Haunt",l=55,m=50,x=56500,t=1,v=25565,r=8589934770,p={5232},g={0,1671,-719},e={0,1486,-1863},o={0,1472,-1858},gn="Shadow Priestess Vandis",en="Scourge Cauldron"}
t[5234]={n="Return to the Bulwark",l=55,m=50,x=28000,t=1,v=32319,r=8589934770,p={5233},g={0,1486,-1863},e={0,1671,-719},gn="Scourge Cauldron",en="Shadow Priestess Vandis"}
t[5235]={n="Target: Gahrron's Withering",l=58,m=50,x=62000,t=1,v=26997,r=8589934770,p={5234},g={0,1671,-719},e={0,1690,-2273},o={0,1672,-2258},gn="Shadow Priestess Vandis",en="Scourge Cauldron"}
t[5236]={n="Return to the Bulwark",l=58,m=50,x=31000,t=1,v=38748,r=8589934770,p={5235},g={0,1690,-2273},e={0,1671,-719},gn="Scourge Cauldron",en="Shadow Priestess Vandis"}
t[5237]={n="Mission Accomplished!",l=58,m=50,x=93000,t=2,v=14308,r=4294967373,p={5226},g={0,958,-1419},e={0,958,-1419},gn="Commander Ashlam Valorfist",f=32}
t[5238]={n="Mission Accomplished!",l=58,m=50,x=93000,t=2,v=14308,r=8589934770,p={5236},g={0,1761,-723},e={0,1761,-723},gn="High Executor Derrington",f=32}
t[5241]={n="Uncle Carlin",l=56,m=50,x=29000,t=2,v=15911,p={5149},g={0,1456,-3596},e={0,2257,-5341},gn="Pamela Redpath",en="Carlin Redpath"}
t[5242]={n="A Final Blow",l=58,m=48,x=93000,t=2,v=8013,p={5165},g={1,3986,-1303},e={1,3986,-1303},o={1,5340,-590},gn="Greta Mosshoof"}
t[5243]={n="Houses of the Holy",l=60,m=55,x=66000,t=5,v=40574,g={0,2307,-5349},e={0,2307,-5349},gn="Leonid Barthalomew the Revered",f=1}
t[5244]={n="The Ruins of Kel'Theril",l=56,m=53,x=5750,t=2,v=6655,r=4294967373,p={5249,5250},g={1,7095,-4007},e={1,7093,-4019},gn="Wynd Nightchaser",en="Jaron Stoneshaper",f=32}
t[5245]={n="Troubled Spirits of Kel'Theril",l=56,m=53,x=58000,t=2,v=7654,r=4294967373,p={5244},g={1,7093,-4019},e={0,3232,-4256},o={1,6499,-4231,1,6559,-3929,1,6477,-4102},gn="Jaron Stoneshaper",en="Aurora Skycaller"}
t[5246]={n="Fragments of the Past",l=56,m=53,x=58000,t=2,v=8840,r=4294967373,p={5245},g={0,3232,-4256},e={0,3232,-4256},o={1,3565,-5382},gn="Aurora Skycaller"}
t[5247]={n="Fragments of the Past",l=57,m=53,x=60000,t=3,v=5433,r=4294967373,p={5246},g={0,3232,-4256},e={0,3232,-4256},o={1,-4033,1346},gn="Aurora Skycaller"}
t[5248]={n="Tormented By the Past",l=58,m=53,x=46500,t=2,v=15962,r=4294967373,p={5247},g={0,3232,-4256},e={1,6434,-4302},gn="Aurora Skycaller",en="Remorseful Highborne"}
t[5249]={n="To Winterspring!",l=56,m=53,x=5750,t=3,v=3540,r=4294967373,ex={5250},g={1,4006,-1288},e={1,7095,-4007},gn="Ivy Leafrunner",en="Wynd Nightchaser"}
t[5250]={n="Starfall",l=56,m=53,x=5750,t=3,v=2821,r=4294967373,ex={5249},g={1,8701,993},e={1,7095,-4007},gn="Daryn Lightwind",en="Wynd Nightchaser"}
t[5251]={n="The Archivist",l=60,m=55,x=83000,t=5,v=27877,g={0,2256,-5338},e={0,2256,-5338},gn="Duke Nicholas Zverenhoff",f=3}
t[5252]={n="Remorseful Highborne",l=58,m=53,x=46500,t=1,v=46478,r=4294967373,p={5248},g={1,6434,-4302},e={1,7095,-4007},gn="Remorseful Highborne",en="Wynd Nightchaser"}
t[5253]={n="The Crystal of Zin-Malor",l=58,m=53,x=62000,t=2,v=5702,r=4294967373,p={5252},g={1,7095,-4007},e={1,10173,2570},gn="Wynd Nightchaser",en="Arch Druid Fandral Staghelm"}
t[5261]={n="Eagan Peltskinner",l=2,m=1,x=100,t=1,v=213,r=4294967373,p={783},g={0,-8934,-137},e={0,-8869,-163},gn="Deputy Willem",en="Eagan Peltskinner"}
t[5262]={n="The Truth Comes Crashing Down",l=60,m=55,x=83000,t=2,v=20481,p={5251},e={0,2256,-5338},en="Duke Nicholas Zverenhoff",si="Head of Balnazzar",f=32}
t[5263]={n="Above and Beyond",l=60,m=55,x=83000,t=5,v=77041,p={5262},g={0,2256,-5338},e={0,2256,-5338},gn="Duke Nicholas Zverenhoff",f=1}
t[5264]={n="Lord Maxwell Tyrosus",l=60,m=55,x=66000,t=1,v=141067,p={5263},g={0,2256,-5338},e={0,2304,-5350},gn="Duke Nicholas Zverenhoff",en="Lord Maxwell Tyrosus"}
t[5265]={n="The Argent Hold",l=60,m=55,x=99500,t=2,v=15308,p={5264},g={0,2304,-5350},e={0,2304,-5352},gn="Lord Maxwell Tyrosus",en="The Argent Hold",f=32}
t[5281]={n="The Restless Souls",l=60,m=55,x=66000,t=2,v=23247,g={0,2152,-5265},e={0,2929,-2745},gn="Caretaker Alen",en="Egan"}
t[5282]={n="The Restless Souls",l=60,m=55,x=83000,t=1,v=27667,p={5281},g={0,2929,-2745},e={0,2929,-2745},gn="Egan"}
t[5283]={n="The Art of the Armorsmith",l=40,m=40,x=3200,t=3,v=640,r=4294967373,ex={5284},g={0,-4795,-1109},e={0,-4795,-1109},gn="Grumnus Steelshaper",sk={164,200},f=64}
t[5284]={n="The Way of the Weaponsmith",l=40,m=40,x=3200,t=3,v=492,r=4294967373,ex={5283},g={0,-4799,-1111},e={0,-4799,-1111},gn="Ironus Coldsteel",sk={164,200},f=64}
t[5301]={n="The Art of the Armorsmith",l=40,m=40,x=3200,t=3,v=640,r=8589934770,ex={5302},g={1,2049,-4800},e={1,2049,-4800},gn="Okothos Ironrager",sk={164,200},f=64}
t[5302]={n="The Way of the Weaponsmith",l=40,m=40,x=3200,t=3,v=492,r=8589934770,ex={5301},g={1,2052,-4794},e={1,2052,-4794},gn="Borgosh Corebender",sk={164,200},f=64}
t[5305]={n="Sweet Serenity",l=60,m=50,x=83000,t=1,v=51025,ex={8869},g={1,6776,-4671},e={1,6776,-4671},gn="Lilith the Lithe",sk={164,250},f=64}
t[5306]={n="Snakestone of the Shadow Huntress",l=60,m=50,x=83000,t=5,v=51025,g={1,6779,-4669},e={1,6779,-4669},gn="Kilram",sk={164,250},f=65}
t[5307]={n="Corruption",l=60,m=50,x=83000,t=1,v=37164,g={1,6773,-4671},e={1,6773,-4671},gn="Seril Scourgebane",sk={164,250},f=64}
t[5321]={n="The Sleeper Has Awakened",l=20,m=17,x=1600,t=2,v=433,r=4294967373,g={1,4996,34},e={1,3305,128},o={1,4382,191},gn="Kerlonian Evershade",en="Liladris Moonriver"}
t[5341]={n="Barov Family Fortune",l=60,m=52,x=66000,t=5,v=19814,r=8589934770,g={0,1680,-720},e={0,1680,-720},gn="Alexi Barov",f=1}
t[5342]={n="The Last Barov",l=60,m=52,x=83000,t=2,v=16101,r=8589934770,p={5341},g={0,1680,-720},e={0,1680,-720},o={0,966,-1452},gn="Alexi Barov"}
t[5343]={n="Barov Family Fortune",l=60,m=52,x=66000,t=5,v=19814,r=4294967373,g={0,966,-1452},e={0,966,-1452},gn="Weldon Barov",f=1}
t[5344]={n="The Last Barov",l=60,m=52,x=83000,t=2,v=16101,r=4294967373,p={5343},g={0,966,-1452},e={0,966,-1452},o={0,1680,-720},gn="Weldon Barov"}
t[5361]={n="Family Tree",l=35,m=32,x=2100,t=4,v=233,r=8589934770,g={1,-5455,-2443},e={1,-1221,1742},gn="Cliffwatcher Longhorn",en="Nataka Longhorn"}
t[5381]={n="Hand of Iruxos",l=38,m=32,x=2900,t=3,v=586,r=8589934770,g={1,-1593,3073},e={1,-1593,3073},o={1,-345,1761},gn="Taiga Wisemane"}
t[5382]={n="Doctor Theolen Krastinov, the Butcher",l=60,m=55,x=66000,t=5,v=17507,g={0,1254,-2603},e={0,1254,-2603},gn="Eva Sarkhoff",f=3}
t[5383]={n="Krastinov's Bag of Horrors",l=60,m=55,x=66000,t=2,v=10154,f=32}
t[5384]={n="Kirtonos the Herald",l=60,m=55,x=83000,t=1,v=36108,p={5515},g={0,1254,-2603},e={0,1254,-2603},gn="Eva Sarkhoff",f=2}
t[5385]={n="The Remains of Trey Lightforge",l=57,m=49,x=75500,t=1,v=29881,p={5204},g={1,5201,-572},e={1,3990,-1311},gn="Remains of Trey Lightforge",en="Jessir Moonbow"}
t[5386]={n="Catch of the Day",l=37,m=32,x=2100,t=4,v=218,r=8589934770,g={1,-1221,1742},e={1,-1221,1742},o={1,-1740,3224},gn="Nataka Longhorn"}
t[5401]={n="Argent Dawn Commission",l=55,m=50,x=5500,t=4,v=846,ex={5405,5503},g={0,972,-1431},e={0,972,-1431},gn="Argent Officer Pureheart",f=32}
t[5405]={n="Argent Dawn Commission",l=55,m=50,x=550,t=4,v=85,ex={5401,5503},g={0,1775,-726},e={0,1775,-726},gn="Argent Officer Garush",f=32}
t[5441]={n="Lazy Peons",l=4,m=3,x=450,t=2,v=180,r=8589934770,g={1,-612,-4322},e={1,-612,-4322},o={1,-292,-4136,1,-221,-4250,1,-499,-4456},gn="Foreman Thazz'ril"}
t[5461]={n="The Human, Ras Frostwhisper",l=60,m=57,x=66000,t=2,v=9376,p={5384},g={0,1246,-2617},e={0,1246,-2617},o={0,-1760,-1520,0,-1680,-1563,0,-1719,-1857},gn="Magistrate Marduke"}
t[5462]={n="The Dying, Ras Frostwhisper",l=60,m=57,x=49500,t=2,v=20247,p={5461},g={0,1246,-2617},e={0,2307,-5349},gn="Magistrate Marduke",en="Leonid Barthalomew the Revered"}
t[5463]={n="Menethil's Gift",l=60,m=57,x=66000,t=5,v=17460,p={5462},g={0,2307,-5349},gn="Leonid Barthalomew the Revered",en="Menethil's Gift",f=33}
t[5464]={n="Menethil's Gift",l=60,m=57,x=83000,t=2,v=18265,p={5463},e={0,2307,-5349},gn="Menethil's Gift",en="Leonid Barthalomew the Revered",si="Soulbound Keepsake",f=32}
t[5465]={n="Soulbound Keepsake",l=60,m=57,x=49500,t=2,v=19053,p={5464},g={0,2307,-5349},e={0,1246,-2617},gn="Leonid Barthalomew the Revered",en="Magistrate Marduke"}
t[5466]={n="The Lich, Ras Frostwhisper",l=60,m=57,x=99500,t=5,v=61168,p={5465},g={0,1246,-2617},e={0,1246,-2617},gn="Magistrate Marduke",f=1}
t[5481]={n="Gordo's Task",l=5,m=5,x=230,t=2,v=183,r=8589934770,g={0,2190,1087},e={0,2366,438},o={0,2304,494,0,2304,923},gn="Gordo",en="Junior Apothecary Holland"}
t[5482]={n="Doom Weed",l=6,m=5,x=550,t=2,v=289,r=8589934770,p={5481},g={0,2366,438},e={0,2366,438},o={0,2666,512,0,2780,471},gn="Junior Apothecary Holland"}
t[5501]={n="Bone Collector",l=39,m=33,x=2300,t=3,v=541,g={1,-717,1431},e={1,-717,1431},o={1,-1284,1852,1,-1293,1995,1,-1348,1983},gn="Bibbly F'utzbuckle"}
t[5503]={n="Argent Dawn Commission",l=55,m=50,x=5500,t=4,v=846,ex={5401,5405},g={0,2256,-5338},e={0,2256,-5338},gn="Duke Nicholas Zverenhoff",f=32}
t[5504]={n="Mantles of the Dawn",l=60,m=55,x=66000,t=1,v=33000,r=8589934770,ex={5507,5513},g={0,1785,-729},e={0,1785,-729},gn="Argent Quartermaster Hasana"}
t[5505]={n="The Key to Scholomance",l=60,m=55,x=99500,t=2,v=15308,r=4294967373,p={5803},g={0,965,-1418},e={0,965,-1418},gn="Alchemist Arbington",f=32}
t[5507]={n="Mantles of the Dawn",l=60,m=55,x=66000,t=1,v=33000,r=4294967373,ex={5504,5513},g={0,967,-1425},e={0,967,-1425},gn="Argent Quartermaster Lightspark"}
t[5511]={n="The Key to Scholomance",l=60,m=55,x=99500,t=2,v=15308,r=8589934770,p={5804},g={0,1761,-723},e={0,1761,-723},gn="High Executor Derrington",f=32}
t[5513]={n="Mantles of the Dawn",l=60,m=55,x=66000,t=1,v=33000,ex={5504,5507},g={0,2251,-5345},e={0,2251,-5345},gn="Quartermaster Miranda Breechlock"}
t[5514]={n="Mold Rhymes With...",l=57,m=55,x=600,t=2,v=6997,r=8589934770,p={964},g={0,1752,-730},e={1,-7200,-3770},gn="Apothecary Dithers",en="Krinkle Goodsteel"}
t[5515]={n="Krastinov's Bag of Horrors",l=60,m=55,x=66000,t=5,v=70462,p={5382},g={0,1254,-2603},e={0,1254,-2603},gn="Eva Sarkhoff",f=1}
t[5517]={n="Chromatic Mantle of the Dawn",l=60,m=55,x=83000,t=1,v=41500,ex={5521,5524},g={0,2251,-5345},e={0,2251,-5345},gn="Quartermaster Miranda Breechlock"}
t[5518]={n="The Gordok Ogre Suit",l=60,m=56,x=66000,t=5,v=4390,gn="Knot Thimblejack",f=1}
t[5521]={n="Chromatic Mantle of the Dawn",l=60,m=55,x=83000,t=1,v=41500,r=4294967373,ex={5517,5524},g={0,967,-1425},e={0,967,-1425},gn="Argent Quartermaster Lightspark"}
t[5522]={n="Leonid Barthalomew",l=60,m=57,x=49500,t=3,v=4731,p={4735},g={0,-7500,-2178},e={0,2307,-5349},gn="Tinkee Steamboil",en="Leonid Barthalomew the Revered"}
t[5524]={n="Chromatic Mantle of the Dawn",l=60,m=55,x=83000,t=1,v=41500,r=8589934770,ex={5517,5521},g={0,1785,-729},e={0,1785,-729},gn="Argent Quartermaster Hasana"}
t[5525]={n="Free Knot!",l=60,m=57,x=66000,t=5,v=17532,gn="Knot Thimblejack",f=1}
t[5526]={n="Shards of the Felvine",l=60,m=56,x=83000,t=1,v=41500,p={5527},g={1,7797,-2574},e={1,7797,-2574},gn="Rabine Saturna"}
t[5527]={n="A Reliquary of Purity",l=60,m=56,x=66000,t=3,v=5120,g={1,7797,-2574},e={1,7797,-2574},o={1,-7244,335},gn="Rabine Saturna"}
t[5528]={n="The Gordok Taste Test",l=60,m=57,x=0,t=5,v=0,gn="Stomper Kreeg",f=33}
t[5529]={n="Plagued Hatchlings",l=58,m=55,x=62000,t=5,v=20667,g={0,2260,-5339},e={0,2260,-5339},gn="Betina Bigglezink",f=1}
t[5531]={n="Betina Bigglezink",l=60,m=57,x=16500,t=1,v=75067,p={5522},g={0,2307,-5349},e={0,2260,-5339},gn="Leonid Barthalomew the Revered",en="Betina Bigglezink"}
t[5533]={n="Scholomance",l=55,m=55,x=5500,t=2,v=4268,r=4294967373,p={5097},g={0,958,-1419},e={0,965,-1418},gn="Commander Ashlam Valorfist",en="Alchemist Arbington",f=32}
t[5534]={n="Kim'jael's \"Missing\" Equipment",l=53,m=47,x=6550,t=3,v=2115,p={3601},g={1,4604,-5988},e={1,4604,-5988},o={1,3857,-5645},gn="Kim'jael",f=16}
t[5535]={n="Spiritual Unrest",l=47,m=45,x=4200,t=3,v=553,g={1,2699,-3854},e={1,2699,-3854},o={1,2860,-4020,1,2943,-4149,1,3080,-4144},gn="Loh'atu",f=16}
t[5536]={n="A Land Filled with Hatred",l=47,m=45,x=4200,t=4,v=437,g={1,2699,-3854},e={1,2699,-3854},o={1,3188,-4235,1,3286,-4276},gn="Loh'atu",f=16}
t[5537]={n="Skeletal Fragments",l=57,m=55,x=45000,t=2,v=22497,r=4294967373,p={5533},g={0,965,-1418},e={0,965,-1418},o={0,1393,-1528,0,1393,-1289,0,1275,-1379},gn="Alchemist Arbington"}
t[5538]={n="Mold Rhymes With...",l=57,m=55,x=600,t=2,v=6997,r=4294967373,p={5537},g={0,965,-1418},e={1,-7200,-3770},gn="Alchemist Arbington",en="Krinkle Goodsteel"}
t[5541]={n="Ammo for Rumbleshot",l=6,m=5,x=550,t=2,v=170,r=4294967373,g={0,-5500,-665},e={0,-6016,-202},o={0,-5747,-371},gn="Loslor Rudge",en="Hegnar Rumbleshot"}
t[5542]={n="Demon Dogs",l=56,m=52,x=58000,t=2,v=7555,g={0,2672,-2478},e={0,2672,-2478},ga={{0,2672,-2478,"Tirion Fordring"},{0,2667,-1905,"Lord Tirion Fordring"}},o={0,3175,-2958,0,1750,-2811,0,2206,-4239},gn="Tirion Fordring"}
t[5543]={n="Blood Tinged Skies",l=56,m=52,x=58000,t=2,v=13008,g={0,2672,-2478},e={0,2672,-2478},ga={{0,2672,-2478,"Tirion Fordring"},{0,2667,-1905,"Lord Tirion Fordring"}},o={0,1750,-2811,0,1732,-2939,0,1513,-3174},gn="Tirion Fordring"}
t[5544]={n="Carrion Grubbage",l=56,m=52,x=58000,t=2,v=8915,g={0,2672,-2478},e={0,2672,-2478},ga={{0,2672,-2478,"Tirion Fordring"},{0,2667,-1905,"Lord Tirion Fordring"}},o={0,3085,-4726,0,2948,-4606,0,2568,-4898},gn="Tirion Fordring"}
t[5545]={n="A Bundle of Trouble",l=9,m=5,x=800,t=1,v=320,r=4294967373,g={0,-9470,-1289},e={0,-9470,-1289},o={0,-9319,-1251,0,-9381,-1262,0,-9392,-1137},gn="Supervisor Raelen"}
t[5561]={n="Kodo Roundup",l=34,m=30,x=2000,t=4,v=292,g={1,-1402,1497},e={1,-1402,1497},o={1,-1277,1968,1,-1260,1855,1,-1382,1844},gn="Smeed Scrabblescrew"}
t[5581]={n="Portals of the Legion",l=38,m=32,x=3600,t=3,v=684,r=8589934770,p={5381},g={1,-1593,3073},e={1,-1593,3073},o={1,-1951,1855,1,-1841,2003,1,-1739,1954},gn="Taiga Wisemane"}
t[5601]={n="Sister Pamela",l=55,m=50,x=5500,t=2,v=7205,ex={5142},g={1,6688,-4668},e={0,1456,-3596},gn="Jessica Redpath",en="Pamela Redpath"}
t[5621]={n="Garments of the Moon",l=4,m=5,x=250,t=2,v=68,r=8,c=16,p={5622},g={1,9905,985},e={1,9905,985},o={1,9676,900},gn="Laurna Morninglight",f=132}
t[5622]={n="In Favor of Elune",l=4,m=5,x=100,t=2,v=150,r=8,c=16,g={1,10459,802},e={1,9905,985},gn="Shanda",en="Laurna Morninglight",f=132}
t[5623]={n="In Favor of the Light",l=4,m=5,x=100,t=2,v=140,r=1,c=16,g={0,-8854,-193},e={0,-9461,33},gn="Priestess Anetta",en="Priestess Josetta",f=132}
t[5624]={n="Garments of the Light",l=4,m=5,x=250,t=2,v=71,r=1,c=16,p={5623},g={0,-9461,33},e={0,-9461,33},o={0,-9515,-136},gn="Priestess Josetta",f=132}
t[5625]={n="Garments of the Light",l=4,m=5,x=250,t=2,v=76,r=68,c=16,p={5626},g={0,-5591,-530},e={0,-5591,-530},o={0,-5669,-454},gn="Maxan Anvol",f=132}
t[5626]={n="In Favor of the Light",l=4,m=5,x=100,t=2,v=101,r=68,c=16,g={0,-6057,394},e={0,-5591,-530},gn="Branstock Khalder",en="Maxan Anvol",f=132}
t[5627]={n="Stars of Elune",l=10,m=10,x=770,t=3,v=118,r=8,c=16,p={5628,5629,5630,5631,5632,5633},ex={5628,5629,5630,5631,5632,5633},g={1,9665,2520},e={1,9665,2520},ga={{1,9665,2520,"Priestess Alathea"},{1,9905,985,"Laurna Morninglight"},{0,-5591,-530,"Maxan Anvol"},{0,-9461,33,"Priestess Josetta"},{0,-4618,-907,"Braenna Flintcrag"},{0,-8520,863,"Brother Joshua"},{0,-8728,1103,"Nara Meideros"}},gn="Priestess Alathea",f=172}
t[5628]={n="Returning Home",l=10,m=10,x=200,t=3,v=108,r=8,c=16,ex={5627,5629,5630,5631,5632,5633},g={0,-9461,33},e={1,9665,2520},gn="Priestess Josetta",en="Priestess Alathea",f=132}
t[5629]={n="Returning Home",l=10,m=10,x=200,t=2,v=187,r=8,c=16,ex={5627,5628,5630,5631,5632,5633},g={1,9905,985},e={1,9665,2520},gn="Laurna Morninglight",en="Priestess Alathea",f=132}
t[5630]={n="Returning Home",l=10,m=10,x=200,t=3,v=108,r=8,c=16,ex={5627,5628,5629,5631,5632,5633},g={0,-5591,-530},e={1,9665,2520},gn="Maxan Anvol",en="Priestess Alathea",f=132}
t[5631]={n="Returning Home",l=10,m=10,x=200,t=3,v=108,r=8,c=16,ex={5627,5628,5629,5630,5632,5633},g={0,-8512,862},e={1,9665,2520},gn="High Priestess Laurena",en="Priestess Alathea",f=132}
t[5632]={n="Returning Home",l=10,m=10,x=200,t=3,v=108,r=8,c=16,ex={5627,5628,5629,5630,5631,5633},g={0,-8728,1103},e={1,9665,2520},gn="Nara Meideros",en="Priestess Alathea",f=132}
t[5633]={n="Returning Home",l=10,m=10,x=200,t=3,v=108,r=8,c=16,ex={5627,5628,5629,5630,5631,5632},g={0,-4612,-909},e={1,9665,2520},gn="High Priest Rohan",en="Priestess Alathea",f=132}
t[5634]={n="Desperate Prayer",l=10,m=10,x=770,t=3,v=118,r=4,c=16,ex={5635,5636,5637,5638,5639,5640},g={0,-8512,862},e={0,-8512,862},ga={{0,-8512,862,"High Priestess Laurena"},{1,9612,2511,"Lariia"}},gn="High Priestess Laurena",f=172}
t[5635]={n="Desperate Prayer",l=10,m=10,x=200,t=4,v=87,r=4,c=16,ex={5634,5636,5637,5638,5639,5640},g={0,-9461,33},e={0,-8512,862},ga={{0,-9461,33,"Priestess Josetta"},{0,-5591,-530,"Maxan Anvol"}},gn="Priestess Josetta",en="High Priestess Laurena",f=132}
t[5636]={n="Desperate Prayer",l=10,m=10,x=200,t=4,v=43,r=4,c=16,ex={5634,5635,5637,5638,5639,5640},g={1,9905,985},e={0,-8512,862},gn="Laurna Morninglight",en="High Priestess Laurena",f=132}
t[5637]={n="Desperate Prayer",l=10,m=10,x=200,t=4,v=39,r=4,c=16,ex={5634,5635,5636,5638,5639,5640},g={0,-5591,-530},e={0,-8512,862},ga={{0,-5591,-530,"Maxan Anvol"},{0,-9461,33,"Priestess Josetta"}},gn="Maxan Anvol",en="High Priestess Laurena",f=132}
t[5638]={n="Desperate Prayer",l=10,m=10,x=200,t=2,v=208,r=4,c=16,ex={5634,5635,5636,5637,5639,5640},g={0,-8728,1103},e={0,-8512,862},gn="Nara Meideros",en="High Priestess Laurena",f=132}
t[5639]={n="Desperate Prayer",l=10,m=10,x=210,t=4,v=32,r=4,c=16,ex={5634,5635,5636,5637,5638,5640},g={0,-4612,-909},e={0,-8512,862},gn="High Priest Rohan",en="High Priestess Laurena",f=132}
t[5640]={n="Desperate Prayer",l=10,m=10,x=200,t=4,v=43,r=4,ex={5634,5635,5636,5637,5638,5639},g={1,9665,2520},e={0,-8512,862},gn="Priestess Alathea",en="High Priestess Laurena",f=128}
t[5641]={n="A Lack of Fear",l=20,m=20,x=1980,t=3,v=305,r=4,c=16,ex={5645,5647},g={0,-4612,-909},e={0,-4612,-909},ga={{0,-4612,-909,"High Priest Rohan"},{0,-8512,862,"High Priestess Laurena"}},gn="High Priest Rohan",f=172}
t[5642]={n="Shadowguard",l=20,m=20,x=400,t=4,v=52,r=128,c=16,ex={5643,5680},g={1,-956,252},e={1,1452,-4180},gn="Miles Welsh",en="Ur'kyo",f=132}
t[5643]={n="Shadowguard",l=20,m=20,x=400,t=4,v=85,r=128,c=16,ex={5642,5680},g={0,1761,403},e={1,1452,-4180},gn="Aelthalyste",en="Ur'kyo",f=132}
t[5644]={n="Dark Sacrifice",l=20,m=20,x=400,t=4,v=85,r=16,c=16,ex={5646,5679},g={1,-956,252},e={0,1761,403},ga={{1,-956,252,"Miles Welsh"},{1,1461,-4182,"Zayus"}},gn="Miles Welsh",en="Aelthalyste",f=132}
t[5645]={n="A Lack of Fear",l=20,m=20,x=400,t=4,v=60,r=4,c=16,ex={5641,5647},g={0,-8512,862},e={0,-4612,-909},ga={{0,-8512,862,"High Priestess Laurena"},{0,-4626,-913,"Toldren Deepiron"}},gn="High Priestess Laurena",en="High Priest Rohan",f=132}
t[5646]={n="Dark Sacrifice",l=20,m=20,x=400,t=4,v=85,r=16,c=16,ex={5644,5679},g={1,1452,-4180},e={0,1761,403},ga={{1,1452,-4180,"Ur'kyo"},{1,-994,249,"Father Cobb"}},gn="Ur'kyo",en="Aelthalyste",f=132}
t[5647]={n="A Lack of Fear",l=20,m=20,x=400,t=4,v=85,r=4,c=16,ex={5641,5645},g={1,9665,2520},e={0,-4612,-909},gn="Priestess Alathea",en="High Priest Rohan",f=132}
t[5648]={n="Garments of Spirituality",l=4,m=5,x=250,t=2,v=74,r=128,c=16,p={5649},g={1,295,-4831},e={1,295,-4831},o={1,171,-4770},gn="Tai'jin",f=132}
t[5649]={n="In Favor of Spirituality",l=4,m=5,x=100,t=2,v=96,r=128,c=16,g={1,-617,-4202},e={1,295,-4831},gn="Ken'jai",en="Tai'jin",f=132}
t[5650]={n="Garments of Darkness",l=4,m=5,x=250,t=2,v=70,r=16,c=16,p={5651},g={0,2265,251},e={0,2265,251},o={0,2437,359},gn="Dark Cleric Beryl",f=132}
t[5651]={n="In Favor of Darkness",l=4,m=5,x=100,t=2,v=78,r=16,c=16,g={0,1848,1628},e={0,2265,251},gn="Dark Cleric Duesten",en="Dark Cleric Beryl",f=132}
t[5652]={n="Hex of Weakness",l=10,m=10,x=770,t=3,v=118,r=128,c=16,ex={5654,5655,5656,5657},g={1,1452,-4180},e={1,1452,-4180},gn="Ur'kyo",f=172}
t[5654]={n="Hex of Weakness",l=10,m=10,x=200,t=4,v=83,r=128,c=16,ex={5652,5655,5656,5657},g={1,295,-4831},e={1,1452,-4180},ga={{1,295,-4831,"Tai'jin"},{1,-2288,-364,"Var'jun"}},gn="Tai'jin",en="Ur'kyo",f=132}
t[5655]={n="Hex of Weakness",l=10,m=10,x=200,t=4,v=25,r=128,c=16,ex={5652,5654,5656,5657},g={1,-2288,-364},e={1,1452,-4180},ga={{1,-2288,-364,"Var'jun"},{1,295,-4831,"Tai'jin"}},gn="Var'jun",en="Ur'kyo",f=132}
t[5656]={n="Hex of Weakness",l=10,m=10,x=200,t=4,v=26,r=128,c=16,ex={5652,5654,5655,5657},g={1,-956,252},e={1,1452,-4180},ga={{1,-956,252,"Miles Welsh"},{0,1776,400,"Father Lankester"}},gn="Miles Welsh",en="Ur'kyo",f=132}
t[5657]={n="Hex of Weakness",l=10,m=10,x=200,t=4,v=43,r=128,c=16,ex={5652,5654,5655,5656},g={0,1761,403},e={1,1452,-4180},ga={{0,1761,403,"Aelthalyste"},{1,-617,-4202,"Ken'jai"}},gn="Aelthalyste",en="Ur'kyo",f=132}
t[5658]={n="Touch of Weakness",l=10,m=10,x=770,t=3,v=118,r=16,c=16,ex={5660,5661,5662,5663},g={0,1761,403},e={0,1761,403},gn="Aelthalyste",f=172}
t[5659]={n="Touch of Weakness",l=10,m=10,x=200,t=4,v=31,f=32}
t[5660]={n="Touch of Weakness",l=10,m=10,x=200,t=4,v=43,r=16,c=16,ex={5658,5661,5662,5663},g={1,295,-4831},e={0,1761,403},gn="Tai'jin",en="Aelthalyste",f=132}
t[5661]={n="Touch of Weakness",l=10,m=10,x=200,t=4,v=43,r=16,c=16,ex={5658,5660,5662,5663},g={1,-2288,-364},e={0,1761,403},ga={{1,-2288,-364,"Var'jun"},{1,-956,252,"Miles Welsh"}},gn="Var'jun",en="Aelthalyste",f=132}
t[5662]={n="Touch of Weakness",l=10,m=10,x=200,t=4,v=43,r=16,c=16,ex={5658,5660,5661,5663},g={1,1452,-4180},e={0,1761,403},gn="Ur'kyo",en="Aelthalyste",f=132}
t[5663]={n="Touch of Weakness",l=10,m=10,x=200,t=4,v=43,r=16,c=16,ex={5658,5660,5661,5662},g={1,-956,252},e={0,1761,403},ga={{1,-956,252,"Miles Welsh"},{0,2265,251,"Dark Cleric Beryl"}},gn="Miles Welsh",en="Aelthalyste",f=132}
t[5672]={n="Elune's Grace",l=20,m=20,x=1980,t=3,v=305,r=8,c=16,ex={5673,5674,5675},g={1,9665,2520},e={1,9665,2520},ga={{1,9665,2520,"Priestess Alathea"},{1,9905,985,"Laurna Morninglight"}},gn="Priestess Alathea",f=172}
t[5673]={n="Elune's Grace",l=20,m=20,x=400,t=4,v=85,r=8,c=16,ex={5672,5674,5675},g={0,-8512,862},e={1,9665,2520},gn="High Priestess Laurena",en="Priestess Alathea",f=132}
t[5674]={n="Elune's Grace",l=20,m=20,x=400,t=4,v=85,r=8,c=16,ex={5672,5673,5675},g={0,-8728,1103},e={1,9665,2520},ga={{0,-8728,1103,"Nara Meideros"},{1,9905,985,"Laurna Morninglight"},{1,9667,2533,"Astarii Starseeker"}},gn="Nara Meideros",en="Priestess Alathea",f=132}
t[5675]={n="Elune's Grace",l=20,m=20,x=400,t=4,v=85,r=8,c=16,ex={5672,5673,5674},g={0,-4612,-909},e={1,9665,2520},gn="High Priest Rohan",en="Priestess Alathea",f=132}
t[5676]={n="Arcane Feedback",l=20,m=20,x=390,t=4,v=60,r=1,c=16,ex={5677,5678},g={0,-8512,862},e={0,-8512,862},gn="High Priestess Laurena",f=164}
t[5677]={n="Arcane Feedback",l=20,m=20,x=400,t=4,v=60,r=1,c=16,ex={5676,5678},g={0,-4612,-909},e={0,-8512,862},gn="High Priest Rohan",en="High Priestess Laurena",f=132}
t[5678]={n="Arcane Feedback",l=20,m=20,x=400,t=4,v=85,r=1,ex={5676,5677},g={1,9665,2520},e={0,-8512,862},gn="Priestess Alathea",en="High Priestess Laurena",f=128}
t[5679]={n="Dark Sacrifice",l=20,m=20,x=1980,t=3,v=305,r=16,c=16,ex={5644,5646},g={0,1761,403},e={0,1761,403},gn="Aelthalyste",f=172}
t[5680]={n="Shadowguard",l=20,m=20,x=1980,t=3,v=305,r=128,c=16,ex={5642,5643},g={1,1452,-4180},e={1,1452,-4180},gn="Ur'kyo",f=172}
t[5713]={n="One Shot.  One Kill.",l=15,m=10,x=1100,t=2,v=380,r=4294967373,g={1,4391,-67},e={1,3261,166},o={1,4386,-65},gn="Sentinel Aynasha",en="Sentinel Onaeya"}
t[5721]={n="The Battle of Darrowshire",l=60,m=55,x=83000,t=2,v=16723,p={5941},g={0,1453,-1280},e={0,1456,-3596},o={0,1444,-3695},gn="Chromie",en="Pamela Redpath"}
t[5722]={n="Searching for the Lost Satchel",l=16,m=9,x=900,t=5,v=231,r=8589934770,g={1,-1055,-215},gn="Rahauro",en="Maur Grimtotem",f=33}
end)()
;(function() local t = ns.Lib
t[5723]={n="Testing an Enemy's Strength",l=15,m=9,x=1100,t=5,v=173,r=8589934770,g={1,-1055,-215},e={1,-1055,-215},gn="Rahauro",f=3}
t[5724]={n="Returning the Lost Satchel",l=16,m=9,x=1500,t=3,v=231,r=8589934770,p={5722},e={1,-1055,-215},gn="Maur Grimtotem",en="Rahauro",f=32}
t[5725]={n="The Power to Destroy...",l=16,m=9,x=1500,t=5,v=44,r=8589934770,g={0,1288,334},e={0,1288,334},gn="Varimathras",f=1}
t[5726]={n="Hidden Enemies",l=12,m=9,x=900,t=3,v=215,r=8589934770,g={1,1920,-4126},e={1,1920,-4126},o={1,1496,-4746,1,1481,-4834,1,1426,-4738},gn="Thrall"}
t[5727]={n="Hidden Enemies",l=12,m=9,x=450,t=2,v=275,r=8589934770,p={5726},g={1,1920,-4126},e={1,1920,-4126},o={1,1801,-4375},gn="Thrall"}
t[5728]={n="Hidden Enemies",l=16,m=9,x=1200,t=5,v=156,r=8589934770,p={5727},g={1,1920,-4126},e={1,1920,-4126},gn="Thrall",f=3}
t[5729]={n="Hidden Enemies",l=15,m=9,x=100,t=1,v=783,r=8589934770,p={5728},g={1,1920,-4126},e={1,1801,-4375},gn="Thrall",en="Neeru Fireblade"}
t[5730]={n="Hidden Enemies",l=16,m=9,x=1500,t=1,v=1677,r=8589934770,p={5729},g={1,1801,-4375},e={1,1920,-4126},gn="Neeru Fireblade",en="Thrall"}
t[5741]={n="Sceptre of Light",l=33,m=30,x=2700,t=2,v=954,g={1,-362,2485},e={1,-362,2485},o={1,-452,1753},gn="Azore Aldamort"}
t[5742]={n="Redemption",l=56,m=52,x=5750,t=2,v=9066,pg={5542,5543,5544},g={0,2672,-2478},e={0,2672,-2478},o={0,2672,-2478},gn="Tirion Fordring",f=2}
t[5761]={n="Slaying the Beast",l=16,m=9,x=1200,t=5,v=537,r=8589934770,g={1,1801,-4375},e={1,1801,-4375},gn="Neeru Fireblade",f=1}
t[5762]={n="Hemet Nesingwary",l=31,m=28,x=1300,t=4,v=277,g={1,-6233,-3856},e={0,-11629,-55},gn="Kravel Koalbeard",en="Hemet Nesingwary"}
t[5763]={n="Hunting in Stranglethorn",l=31,m=28,x=1300,t=4,v=277,r=8589934770,g={1,-1715,3107},e={0,-11629,-55},gn="Roon Wildmane",en="Hemet Nesingwary"}
t[5781]={n="Of Forgotten Memories",l=57,m=52,x=60000,t=2,v=16321,p={5742},g={0,2672,-2478},e={0,2672,-2478},o={0,1565,-3280,0,1557,-3281},gn="Tirion Fordring"}
t[5801]={n="Fire Plume Forged",l=57,m=55,x=45000,t=2,v=7143,r=4294967373,p={5538},g={1,-7200,-3770},e={0,965,-1418},o={1,-7126,-1274},gn="Krinkle Goodsteel",en="Alchemist Arbington"}
t[5802]={n="Fire Plume Forged",l=57,m=55,x=45000,t=2,v=7143,r=8589934770,p={5514},g={1,-7200,-3770},e={0,1752,-730},o={1,-7126,-1274},gn="Krinkle Goodsteel",en="Apothecary Dithers"}
t[5803]={n="Araj's Scarab",l=60,m=55,x=49500,t=1,v=31182,r=4294967373,p={5801},g={0,965,-1418},e={0,965,-1418},o={0,1383,-1531},gn="Alchemist Arbington"}
t[5804]={n="Araj's Scarab",l=60,m=55,x=49500,t=2,v=21533,r=8589934770,p={5802},g={0,1752,-730},e={0,1752,-730},o={0,1383,-1531},gn="Apothecary Dithers"}
t[5805]={n="Welcome!",l=1,m=1,x=0,t=4,v=0,r=1,e={0,-8908,-109},en="Merissa Stilwell",si="Northshire Gift Voucher",f=160}
t[5821]={n="Bodyguard for Hire",l=35,m=30,x=2800,t=2,v=753,g={1,-1889,2459},e={1,-1402,1497},ga={{1,-1889,2459,"Cork Gizelton"},{1,-691,1520,"Cork Gizelton"}},o={1,-1245,1212},gn="Cork Gizelton",en="Smeed Scrabblescrew"}
t[5841]={n="Welcome!",l=1,m=1,x=0,t=4,v=0,r=68,e={0,-6230,320},en="Yori Crackhelm",si="Coldridge Valley Gift Voucher",f=160}
t[5842]={n="Welcome!",l=1,m=1,x=0,t=4,v=0,r=8,e={1,10324,820},en="Orenthil Whisperwind",si="Shadowglen Gift Voucher",f=160}
t[5843]={n="Welcome!",l=1,m=1,x=0,t=4,v=0,r=130,e={1,-638,-4238},en="Magga",si="Valley of Trials Gift Voucher",f=160}
t[5844]={n="Welcome!",l=1,m=1,x=0,t=4,v=0,r=32,e={1,-2910,-232},en="Vorn Skyseer",si="Camp Narache Gift Voucher",f=160}
t[5845]={n="Of Lost Honor",l=58,m=52,x=62000,t=2,v=10966,p={5781},g={0,2672,-2478},e={0,2672,-2478},o={0,2923,-4946},gn="Tirion Fordring"}
t[5846]={n="Of Love and Family",l=58,m=52,x=62000,t=1,v=39705,p={5845},g={0,2672,-2478},e={0,1206,-2412},gn="Tirion Fordring",en="Artist Renfray"}
t[5847]={n="Welcome!",l=1,m=1,x=0,t=4,v=0,r=16,e={0,1834,1581},en="Claire Willower",si="Deathknell Gift Voucher",f=160}
t[5848]={n="Of Love and Family",l=60,m=52,x=66000,t=5,v=23726,p={5846},g={0,1206,-2412},e={0,2672,-2478},gn="Artist Renfray",en="Tirion Fordring",f=1}
t[5861]={n="Find Myranda",l=60,m=52,x=49500,t=1,v=31453,p={5848},g={0,2672,-2478},e={0,1135,-1767},gn="Tirion Fordring",en="Myranda the Hag"}
t[5862]={n="Scarlet Subterfuge",l=60,m=52,x=66000,t=1,v=33711,p={5861},g={0,1135,-1767},e={0,2943,-1390},o={0,1135,-1767},gn="Myranda the Hag",en="Highlord Taelan Fordring"}
t[5863]={n="The Dunemaul Compound",l=49,m=44,x=4600,t=4,v=490,g={1,-7135,-3863},e={1,-7135,-3863},o={1,-8242,-2943,1,-8486,-3059,1,-8346,-3151},gn="Andi Lynn"}
t[5881]={n="Calling in the Reserves",l=28,m=23,x=1200,t=4,v=129,r=8589934770,g={1,925,941},e={1,-4602,-1835},gn="Maggran Earthbinder",en="Grish Longrunner"}
t[5882]={n="Salve via Hunting",l=55,m=48,x=42000,t=2,v=5227,r=4294967373,p={4101},g={1,3805,-1472},e={1,3805,-1472},o={1,6668,-1980,1,5442,-550,1,6890,-1847},gn="Arathandris Silversky"}
t[5883]={n="Salve via Mining",l=55,m=48,x=42000,t=3,v=2177,r=4294967373,p={4101},g={1,3805,-1472},e={1,3805,-1472},o={1,-6327,-1989,1,-6501,-3325,1,-5259,92},gn="Arathandris Silversky",sk={186,200},f=64}
t[5884]={n="Salve via Gathering",l=55,m=48,x=42000,t=5,v=19565,r=4294967373,p={4101},g={1,3805,-1472},e={1,3805,-1472},gn="Arathandris Silversky",sk={182,200},f=65}
t[5885]={n="Salve via Skinning",l=55,m=48,x=42000,t=2,v=7455,r=4294967373,p={4101},g={1,3805,-1472},e={1,3805,-1472},o={1,5442,-550,1,4018,-769,1,4631,-888},gn="Arathandris Silversky",sk={393,200},f=64}
t[5886]={n="Salve via Disenchanting",l=55,m=48,x=42000,t=1,v=21000,r=4294967373,p={4101},g={1,3805,-1472},e={1,3805,-1472},gn="Arathandris Silversky",sk={333,200},f=64}
t[5887]={n="Salve via Hunting",l=55,m=48,x=42000,t=2,v=5860,r=8589934770,p={4102},g={1,3947,-1046},e={1,3947,-1046},o={1,6668,-1980,1,5442,-550,1,6890,-1847},gn="Maybess Riverbreeze"}
t[5888]={n="Salve via Mining",l=55,m=48,x=42000,t=3,v=2177,r=8589934770,p={4102},g={1,3947,-1046},e={1,3947,-1046},o={1,-6327,-1989,1,-6501,-3325,1,-5259,92},gn="Maybess Riverbreeze",sk={186,200},f=64}
t[5889]={n="Salve via Gathering",l=55,m=48,x=42000,t=5,v=19565,r=8589934770,p={4102},g={1,3947,-1046},e={1,3947,-1046},gn="Maybess Riverbreeze",sk={182,200},f=65}
t[5890]={n="Salve via Skinning",l=55,m=48,x=42000,t=2,v=9651,r=8589934770,p={4102},g={1,3947,-1046},e={1,3947,-1046},o={1,5442,-550,1,4018,-769,1,4631,-888},gn="Maybess Riverbreeze",sk={393,200},f=64}
t[5891]={n="Salve via Disenchanting",l=55,m=48,x=42000,t=1,v=21000,r=8589934770,p={4102},g={1,3947,-1046},e={1,3947,-1046},gn="Maybess Riverbreeze",sk={333,200},f=64}
t[5901]={n="A Plague Upon Thee",l=55,m=48,x=56500,t=2,v=8166,r=8589934770,g={0,1658,-730},e={0,1658,-730},o={0,3173,-3744,0,3160,-3548,0,2826,-3186},gn="Mickey Levine"}
t[5902]={n="A Plague Upon Thee",l=55,m=48,x=28000,t=1,v=22526,r=8589934770,p={5901},g={0,1658,-730},e={0,2449,-1662},gn="Mickey Levine",en="Termite Barrel"}
t[5903]={n="A Plague Upon Thee",l=55,m=48,x=56500,t=2,v=8563,r=4294967373,g={0,935,-1450},e={0,935,-1450},o={0,3173,-3744,0,3160,-3548,0,2826,-3186},gn="Nathaniel Dumah"}
t[5904]={n="A Plague Upon Thee",l=55,m=48,x=28000,t=1,v=18853,r=4294967373,p={5903},g={0,935,-1450},e={0,2449,-1662},o={0,2449,-1662},gn="Nathaniel Dumah",en="Termite Barrel"}
t[5921]={n="Moonglade",l=10,m=10,x=200,t=4,v=50,r=8,c=1024,p={5923,5924,5925},g={1,10179,2564},e={1,8020,-2679},gn="Mathrengyl Bearwalker",en="Dendrite Starblaze",f=132}
t[5922]={n="Moonglade",l=10,m=10,x=200,t=4,v=31,r=32,c=1024,p={5926,5927,5928},g={1,-1039,-282},e={1,8020,-2679},gn="Turak Runetotem",en="Dendrite Starblaze",f=132}
t[5923]={n="Heeding the Call",l=10,m=10,x=100,t=4,v=42,r=8,c=1024,ex={5924,5925},g={1,10186,2570},e={1,10179,2564},ga={{1,10186,2570,"Denatharion"},{1,9742,966,"Kal"}},gn="Denatharion",en="Mathrengyl Bearwalker",f=164}
t[5924]={n="Heeding the Call",l=10,m=10,x=100,t=4,v=58,r=8,c=1024,ex={5923,5925},g={0,-8742,1096},e={1,10179,2564},ga={{0,-8742,1096,"Theridran"},{1,10179,2584,"Fylerian Nightwing"}},gn="Theridran",en="Mathrengyl Bearwalker",f=132}
t[5925]={n="Heeding the Call",l=10,m=10,x=100,t=3,v=95,r=8,c=1024,ex={5923,5924},g={1,9742,966},e={1,10179,2564},ga={{1,9742,966,"Kal"},{1,10186,2570,"Denatharion"}},gn="Kal",en="Mathrengyl Bearwalker",f=132}
t[5926]={n="Heeding the Call",l=10,m=10,x=100,t=2,v=250,r=32,c=1024,ex={5927,5928},g={1,-1300,38},e={1,-1039,-282},ga={{1,-1300,38,"Innkeeper Pala"},{1,-2316,-443,"Gennia Runetotem"}},gn="Innkeeper Pala",en="Turak Runetotem",f=132}
t[5927]={n="Heeding the Call",l=10,m=10,x=100,t=4,v=36,r=32,c=1024,ex={5926,5928},g={1,1634,-4439},e={1,-1039,-282},ga={{1,1634,-4439,"Innkeeper Gryshka"},{1,-2874,-269,"Gart Mistrunner"}},gn="Innkeeper Gryshka",en="Turak Runetotem",f=132}
t[5928]={n="Heeding the Call",l=10,m=10,x=100,t=3,v=116,r=32,c=1024,ex={5926,5927},g={1,-2316,-443},e={1,-1039,-282},ga={{1,-2316,-443,"Gennia Runetotem"},{1,-1300,38,"Innkeeper Pala"}},gn="Gennia Runetotem",en="Turak Runetotem",f=132}
t[5929]={n="Great Bear Spirit",l=10,m=10,x=400,t=2,v=177,r=8,c=1024,p={5921},g={1,8020,-2679},e={1,8020,-2679},o={1,8068,-2284},gn="Dendrite Starblaze",f=132}
t[5930]={n="Great Bear Spirit",l=10,m=10,x=400,t=2,v=177,r=32,c=1024,p={5922},g={1,8020,-2679},e={1,8020,-2679},o={1,8068,-2284},gn="Dendrite Starblaze",f=132}
t[5931]={n="Back to Darnassus",l=10,m=10,x=100,t=4,v=50,r=8,c=1024,p={5929},g={1,8020,-2679},e={1,10179,2564},o={1,7795,-2400},gn="Dendrite Starblaze",en="Mathrengyl Bearwalker",f=132}
t[5932]={n="Back to Thunder Bluff",l=10,m=10,x=100,t=4,v=31,r=32,c=1024,p={5930},g={1,8020,-2679},e={1,-1039,-282},o={1,7785,-2403},gn="Dendrite Starblaze",en="Turak Runetotem",f=132}
t[5941]={n="Return to Chromie",l=60,m=50,x=33000,t=2,v=12803,p={5206},g={0,2257,-5341},e={0,1453,-1280},gn="Carlin Redpath",en="Chromie"}
t[5942]={n="Hidden Treasures",l=60,m=50,x=99500,t=2,v=15308,p={5721},g={0,1456,-3596},e={0,1462,-3587},gn="Pamela Redpath",en="Joseph's Chest",f=32}
t[5943]={n="Gizelton Caravan",l=38,m=32,x=2900,t=2,v=977,g={1,-694,1524},e={1,-1402,1497},o={1,-1581,1729},gn="Rigger Gizelton",en="Smeed Scrabblescrew"}
t[5944]={n="In Dreams",l=60,m=52,x=99500,t=1,v=34288,p={5862},g={0,2943,-1390},e={0,2672,-2478},ea={{0,2672,-2478,"Tirion Fordring"},{0,2667,-1905,"Lord Tirion Fordring"}},o={0,2670,-1901},gn="Highlord Taelan Fordring",en="Tirion Fordring"}
t[5961]={n="The Champion of the Banshee Queen",l=56,m=54,x=14500,t=3,v=2585,r=8589934770,g={0,1290,316},e={0,1871,-3213},gn="Lady Sylvanas Windrunner",en="Nathanos Blightcaller"}
t[6000]={n="Swearing to Gakin",l=50,m=40,x=8250,t=2,v=1269,f=40}
t[6001]={n="Body and Heart",l=10,m=10,x=850,t=4,v=57,r=8,c=1024,p={5931},g={1,10179,2564},e={1,10179,2564},o={1,-2464,-1640,1,6326,93,1,6368,138},gn="Mathrengyl Bearwalker",f=132}
t[6002]={n="Body and Heart",l=10,m=10,x=850,t=3,v=110,r=32,c=1024,p={5932},g={1,-1039,-282},e={1,-1039,-282},o={1,-2464,-1640,1,6326,93,1,6368,138},gn="Turak Runetotem",f=132}
t[6004]={n="Unfinished Business",l=56,m=50,x=58000,t=2,v=8168,g={0,2562,-1816},e={0,2562,-1816},o={0,1875,-1335,0,2197,-1761,0,2304,-1868},gn="Kirsta Deepshadow"}
t[6021]={n="Zaeldarr the Outcast",l=55,m=50,x=42000,t=2,v=5123,g={0,2152,-5265},e={0,2152,-5265},o={0,1609,-3249},gn="Caretaker Alen"}
t[6022]={n="To Kill With Purpose",l=58,m=54,x=62000,t=1,v=74914,r=8589934770,g={0,1871,-3213},e={0,1871,-3213},gn="Nathanos Blightcaller"}
t[6023]={n="Unfinished Business",l=57,m=50,x=60000,t=2,v=14040,p={6004},g={0,2562,-1816},e={0,2562,-1816},o={0,2690,-1955,0,2332,-2070},gn="Kirsta Deepshadow"}
t[6024]={n="Hameya's Plea",l=60,m=54,x=66000,t=2,v=7169,g={0,1600,-3241},e={0,1576,-3271},o={0,3377,-4916},gn="Torn Scroll",en="Mound of Dirt"}
t[6025]={n="Unfinished Business",l=58,m=50,x=62000,t=1,v=26336,p={6023},g={0,2562,-1816},e={0,2562,-1816},o={0,2845,-1553},gn="Kirsta Deepshadow"}
t[6026]={n="That's Asking A Lot",l=58,m=54,x=62000,t=2,v=13354,g={0,2303,-5306},e={0,2303,-5306},gn="Smokey LaRue"}
t[6027]={n="Book of the Ancients",l=38,m=30,x=3600,t=2,v=807,p={5741},g={1,-362,2485},e={1,-362,2485},o={1,252,2965},gn="Azore Aldamort"}
t[6028]={n="The Everlook Report",l=52,m=50,x=10000,t=3,v=2128,r=4294967373,g={1,6689,-4672},e={0,972,-1431},gn="Gregor Greystone",en="Argent Officer Pureheart"}
t[6029]={n="The Everlook Report",l=52,m=50,x=2550,t=4,v=543,r=8589934770,g={1,6689,-4672},e={0,1775,-726},gn="Gregor Greystone",en="Argent Officer Garush"}
t[6030]={n="Duke Nicholas Zverenhoff",l=52,m=50,x=2550,t=4,v=543,g={1,6689,-4672},e={0,2256,-5338},gn="Gregor Greystone",en="Duke Nicholas Zverenhoff"}
t[6031]={n="Runecloth",l=55,m=50,x=56500,t=5,v=5313,g={1,7026,-2136},e={1,7026,-2136},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Meilosh",f=1}
t[6032]={n="Sacred Cloth",l=55,m=50,x=56500,t=1,v=28250,g={1,7026,-2136},e={1,7026,-2136},gn="Meilosh",sk={197,280},f=64}
t[6041]={n="When Smokey Sings, I Get Violent",l=58,m=54,x=62000,t=2,v=7272,p={6026},g={0,2303,-5306},e={0,2303,-5306},o={0,2855,-3232,0,3006,-3434,0,3292,-3644},gn="Smokey LaRue"}
t[6042]={n="Un-Life's Little Annoyances",l=58,m=54,x=62000,t=2,v=17456,r=8589934770,g={0,1871,-3213},e={0,1871,-3213},o={0,3175,-2958,0,2206,-4239,0,2211,-5117},gn="Nathanos Blightcaller"}
t[6061]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=298,r=32,c=4,p={6065,6066,6067},g={1,-2180,-409},e={1,-2180,-409},o={1,-2598,-74,1,-1367,313,1,-2556,48},gn="Yaw Sharpmane",f=132}
t[6062]={n="Taming the Beast",l=10,m=10,x=850,t=1,v=550,r=130,c=4,p={6068,6069,6070},g={1,275,-4704},e={1,275,-4704},o={1,162,-4736,1,-182,-4869,1,-520,-4698},gn="Thotar",f=132}
t[6063]={n="Taming the Beast",l=10,m=10,x=850,t=1,v=388,r=8,c=4,p={6071,6072,6073,6721,6722},ex={94013},g={1,9812,929},e={1,9812,929},o={1,9765,1120,1,9564,1140,1,9801,761},gn="Dazalar",f=132}
t[6064]={n="Taming the Beast",l=10,m=10,x=850,t=1,v=441,r=4,c=4,p={6074,6075,6076},g={0,-5619,-454},e={0,-5619,-454},o={0,-5432,-184,0,-5677,57,0,-5572,-43},gn="Grif Wildheart",f=132}
t[6065]={n="The Hunter's Path",l=10,m=10,x=100,t=1,v=396,r=32,c=4,ex={6066,6067},g={1,-1465,-94},e={1,-2180,-409},gn="Kary Thunderhorn",en="Yaw Sharpmane",f=132}
t[6066]={n="The Hunter's Path",l=10,m=10,x=100,t=4,v=70,r=32,c=4,ex={6065,6067},g={1,2107,-4634},e={1,-2180,-409},ga={{1,2107,-4634,"Sian'dur"},{1,-2865,-226,"Lanka Farshot"}},gn="Sian'dur",en="Yaw Sharpmane",f=132}
t[6067]={n="The Hunter's Path",l=10,m=10,x=100,t=4,v=85,r=32,c=4,ex={6065,6066},g={1,275,-4704},e={1,-2180,-409},gn="Thotar",en="Yaw Sharpmane",f=132}
t[6068]={n="The Hunter's Path",l=10,m=10,x=100,t=2,v=205,r=130,c=4,ex={6069,6070},g={1,2107,-4634},e={1,275,-4704},ga={{1,2107,-4634,"Sian'dur"},{1,-635,-4228,"Jen'shan"}},gn="Sian'dur",en="Thotar",f=132}
t[6069]={n="The Hunter's Path",l=10,m=10,x=100,t=2,v=308,r=130,c=4,ex={6068,6070},g={1,-809,-4930},e={1,275,-4704},ga={{1,-809,-4930,"Kali Remik"},{1,2107,-4634,"Sian'dur"}},gn="Kali Remik",en="Thotar",f=132}
t[6070]={n="The Hunter's Path",l=10,m=10,x=100,t=4,v=85,r=130,c=4,ex={6068,6069},g={1,-1465,-94},e={1,275,-4704},ga={{1,-1465,-94,"Kary Thunderhorn"},{1,2107,-4634,"Sian'dur"}},gn="Kary Thunderhorn",en="Thotar",f=132}
t[6071]={n="The Hunter's Path",l=10,m=10,x=100,t=2,v=227,r=8,c=4,ex={6072,6073,6721,6722},g={1,10178,2511},e={1,9812,929},gn="Jocaste",en="Dazalar",f=132}
t[6072]={n="The Hunter's Path",l=10,m=10,x=100,t=1,v=447,r=8,c=4,ex={6071,6073,6721,6722},g={1,10458,828},e={1,9812,929},ga={{1,10458,828,"Ayanna Everstride"},{1,6435,363,"Terenthis"}},gn="Ayanna Everstride",en="Dazalar",f=132}
t[6073]={n="The Hunter's Path",l=10,m=10,x=100,t=2,v=136,r=8,c=4,ex={6071,6072,6721,6722},g={0,-8416,553},e={1,9812,929},ga={{0,-8416,553,"Einris Brightspear"},{1,10187,2492,"Dorion"}},gn="Einris Brightspear",en="Dazalar",f=132}
t[6074]={n="The Hunter's Path",l=10,m=10,x=100,t=1,v=327,r=4,c=4,ex={6075,6076},g={0,-5010,-1274},e={0,-5619,-454},ga={{0,-5010,-1274,"Olmin Burningbeard"},{0,-6092,365,"Thorgas Grimson"}},gn="Olmin Burningbeard",en="Grif Wildheart",f=132}
t[6075]={n="The Hunter's Path",l=10,m=10,x=100,t=1,v=396,r=4,c=4,ex={6074,6076},g={0,-5367,286},e={0,-5619,-454},ga={{0,-5351,270,"Tristane Shadowstone"},{0,-5007,-1266,"Regnus Thundergranite"}},gn="Tristane Shadowstone",en="Grif Wildheart",f=132}
t[6076]={n="The Hunter's Path",l=10,m=10,x=100,t=3,v=135,r=4,c=4,ex={6074,6075},g={0,-8416,553},e={0,-5619,-454},gn="Einris Brightspear",en="Grif Wildheart",f=132}
t[6081]={n="Training the Beast",l=10,m=10,x=400,t=3,v=129,r=146,c=4,p={6082},g={1,275,-4704},e={1,2101,-4607},gn="Thotar",en="Ormak Grimshot",f=132}
t[6082]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=258,r=130,c=4,p={6083},g={1,275,-4704},e={1,275,-4704},o={1,208,-4281,1,527,-3893,1,524,-4501},gn="Thotar",f=132}
t[6083]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=217,r=130,c=4,p={6062},g={1,275,-4704},e={1,275,-4704},o={1,-1482,-5330,1,-778,-5434,1,-865,-5492},gn="Thotar",f=132}
t[6084]={n="Taming the Beast",l=10,m=10,x=850,t=1,v=406,r=4,c=4,p={6064},g={0,-5619,-454},e={0,-5619,-454},o={0,-5810,-1146,0,-5939,-557,0,-5179,313},gn="Grif Wildheart",f=132}
t[6085]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=284,r=4,c=4,p={6084},g={0,-5619,-454},e={0,-5619,-454},o={0,-5706,522,0,-5304,-65,0,-4874,60},gn="Grif Wildheart",f=132}
t[6086]={n="Training the Beast",l=10,m=10,x=400,t=2,v=205,r=4,c=4,p={6085},g={0,-5619,-454},e={0,-5022,-1274},gn="Grif Wildheart",en="Belia Thundergranite",f=132}
t[6087]={n="Taming the Beast",l=10,m=10,x=850,t=1,v=416,r=32,c=4,p={6061},g={1,-2180,-409},e={1,-2180,-409},o={1,-1880,-322,1,-1489,166,1,-1697,-183},gn="Yaw Sharpmane",f=132}
t[6088]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=271,r=32,c=4,p={6087},g={1,-2180,-409},e={1,-2180,-409},o={1,-1627,-490,1,-1467,-302,1,-1662,-664},gn="Yaw Sharpmane",f=132}
t[6089]={n="Training the Beast",l=10,m=10,x=400,t=2,v=248,r=32,c=4,p={6088},g={1,-2180,-409},e={1,-1475,-81},gn="Yaw Sharpmane",en="Holt Thunderhorn",f=132}
t[6101]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=278,r=8,c=4,p={6063},g={1,9812,929},e={1,9812,929},o={1,9180,1252,1,9872,1851,1,9415,584},gn="Dazalar",f=132}
t[6102]={n="Taming the Beast",l=10,m=10,x=850,t=2,v=210,r=8,c=4,p={6101},g={1,9812,929},e={1,9812,929},o={1,9206,1122,1,10088,1854,1,9669,1838},gn="Dazalar",f=132}
t[6103]={n="Training the Beast",l=10,m=10,x=400,t=2,v=142,r=8,c=4,p={6102},g={1,9812,929},e={1,10178,2511},gn="Dazalar",en="Jocaste",f=132}
t[6121]={n="Lessons Anew",l=14,m=14,x=100,t=4,v=69,r=4294967304,c=1024,g={1,10179,2564},e={1,8020,-2679},ga={{1,10179,2564,"Mathrengyl Bearwalker"},{0,443,453,"Alfina Nightgaze"}},gn="Mathrengyl Bearwalker",en="Dendrite Starblaze",f=132}
t[6122]={n="The Principal Source",l=14,m=14,x=750,t=4,v=121,r=4294967304,c=1024,p={6121},g={1,8020,-2679},e={1,6558,473},o={1,6879,-656},gn="Dendrite Starblaze",en="Alanndarian Nightsong",f=132}
t[6123]={n="Gathering the Cure",l=14,m=14,x=750,t=2,v=278,r=4294967304,c=1024,p={6122},g={1,6558,473},e={1,6558,473},o={1,6158,84,0,-10281,1633,0,-10186,1526},gn="Alanndarian Nightsong",f=132}
t[6124]={n="Curing the Sick",l=14,m=14,x=750,t=3,v=144,r=4294967304,c=1024,p={6123},g={1,6558,473},e={1,8020,-2679},o={1,6524,-66,1,6636,186,1,6510,-147},gn="Alanndarian Nightsong",en="Dendrite Starblaze",f=132}
t[6125]={n="Power over Poison",l=14,m=14,x=1000,t=4,v=116,r=8,c=1024,p={6124},g={1,8020,-2679},e={1,10179,2564},gn="Dendrite Starblaze",en="Mathrengyl Bearwalker",f=132}
t[6126]={n="Lessons Anew",l=14,m=14,x=100,t=4,v=43,r=32,c=1024,g={1,-1039,-282},e={1,8020,-2679},ga={{1,-1039,-282,"Turak Runetotem"},{1,-640,424,"Hana Lighthoof"}},gn="Turak Runetotem",en="Dendrite Starblaze",f=132}
t[6127]={n="The Principal Source",l=14,m=14,x=750,t=4,v=70,r=32,c=1024,p={6126},g={1,8020,-2679},e={1,-545,-2673},o={1,337,-2282},gn="Dendrite Starblaze",en="Tonga Runetotem",f=132}
t[6128]={n="Gathering the Cure",l=14,m=14,x=750,t=4,v=126,r=32,c=1024,p={6127},g={1,-545,-2673},e={1,-545,-2673},o={0,-10281,1633,0,-10186,1526,1,-2869,-2170},gn="Tonga Runetotem",f=132}
t[6129]={n="Curing the Sick",l=14,m=14,x=750,t=4,v=80,r=32,c=1024,p={6128},g={1,-545,-2673},e={1,8020,-2679},o={1,218,-3218,1,174,-2836,1,-866,-2316},gn="Tonga Runetotem",en="Dendrite Starblaze",f=132}
t[6130]={n="Power over Poison",l=14,m=14,x=1000,t=4,v=72,r=32,c=1024,p={6129},g={1,8020,-2679},e={1,-1039,-282},gn="Dendrite Starblaze",en="Turak Runetotem",f=132}
t[6131]={n="Timbermaw Ally",l=48,m=45,x=7708,t=2,v=1186,g={1,3875,-1287},e={1,3875,-1287},gn="Grazle",f=40}
t[6132]={n="Get Me Out of Here!",l=39,m=34,x=2300,t=2,v=1013,g={1,-1152,2707},e={1,-1401,2083},o={1,-1395,2426},gn="Melizza Brimbuzzle",en="Hornizz Brimbuzzle"}
t[6133]={n="The Ranger Lord's Behest",l=60,m=54,x=66000,t=2,v=10516,r=8589934770,g={0,1871,-3213},e={0,1871,-3213},o={0,3314,-4241,0,3292,-4171,0,3378,-4259},gn="Nathanos Blightcaller"}
t[6134]={n="Ghost-o-plasm Round Up",l=39,m=34,x=2300,t=4,v=363,g={1,-1401,2083},e={1,-1401,2083},o={1,-2304,1353,1,-2269,1348},gn="Hornizz Brimbuzzle"}
t[6135]={n="Duskwing, Oh How I Hate Thee...",l=60,m=56,x=66000,t=1,v=39092,r=8589934770,pg={6022,6042,6133},g={0,1871,-3213},e={0,1871,-3213},o={0,1999,-3378},gn="Nathanos Blightcaller"}
t[6136]={n="The Corpulent One",l=60,m=56,x=66000,t=2,v=11706,r=8589934770,pg={6022,6042,6133},g={0,1871,-3213},e={0,1871,-3213},o={0,2979,-4308},gn="Nathanos Blightcaller",f=2}
t[6141]={n="Brother Anton",l=39,m=34,x=300,t=3,v=438,r=4294967373,g={0,-8496,809},e={1,215,1243},gn="Brother Crowley",en="Brother Anton"}
t[6142]={n="Clam Bait",l=35,m=31,x=2800,t=3,v=458,r=8589934770,g={1,-1705,3215},e={1,-1705,3215},o={1,-188,2803,1,209,2980,1,258,2950},gn="Mai'Lahii"}
t[6143]={n="Other Fish to Fry",l=36,m=32,x=2800,t=4,v=285,r=8589934770,g={1,-1733,3185},e={1,-1733,3185},o={1,-285,2608,1,-199,2811,1,-184,2582},gn="Drulzegar Skraghook"}
t[6144]={n="The Call to Command",l=60,m=56,x=6500,t=2,v=8464,r=8589934770,pg={6135,6136},g={0,1871,-3213},e={0,1288,334},gn="Nathanos Blightcaller",en="Varimathras"}
t[6145]={n="The Crimson Courier",l=60,m=56,x=66000,t=2,v=8823,r=8589934770,p={6144},g={0,1288,334},e={0,1871,-3213},o={0,2815,-4467},gn="Varimathras",en="Nathanos Blightcaller"}
t[6146]={n="Nathanos' Ruse",l=60,m=56,x=66000,t=2,v=17546,r=8589934770,p={6145},g={0,1871,-3213},e={0,1651,-5492},gn="Nathanos Blightcaller",en="Crusader Lord Valdelmar"}
t[6147]={n="Return to Nathanos",l=60,m=56,x=33000,t=2,v=17556,r=8589934770,p={6146},g={0,1651,-5492},e={0,1871,-3213},gn="Crusader Lord Valdelmar",en="Nathanos Blightcaller"}
t[6148]={n="The Scarlet Oracle, Demetria",l=60,m=56,x=83000,t=2,v=7228,r=8589934770,p={6147},g={0,1871,-3213},e={0,1871,-3213},o={0,1638,-5470},gn="Nathanos Blightcaller",f=2}
t[6161]={n="Claim Rackmore's Treasure!",l=36,m=30,x=2800,t=4,v=367,g={1,-460,2612},e={1,191,2884},ga={{1,-460,2612,"Rackmore's Log"},{1,191,2884,"Rackmore's Chest"}},o={1,174,2946,1,-548,2683,1,168,2705},gn="Rackmore's Log",en="Rackmore's Chest"}
t[6162]={n="A Husband's Last Battle",l=51,m=46,x=9750,t=4,v=1337,r=8589934770,g={1,5112,-359},e={1,5112,-359},o={1,3519,-1132},gn="Dreka'Sur"}
t[6163]={n="Ramstein",l=60,m=56,x=66000,t=1,v=40574,r=8589934770,pg={6135,6136},g={0,1871,-3213},e={0,1871,-3213},gn="Nathanos Blightcaller"}
t[6164]={n="Augustus' Receipt Book",l=55,m=50,x=14000,t=2,v=5371,g={0,2936,-2745},e={0,2936,-2745},o={0,2998,-2860},gn="Augustus the Touched"}
t[6181]={n="A Swift Message",l=10,m=10,x=200,t=1,v=617,r=1,g={0,-10501,1022},e={0,-10628,1037},gn="Quartermaster Lewis",en="Thor",f=128}
t[6182]={n="The First and the Last",l=60,m=56,x=6500,t=2,v=23147,r=4294967373,g={0,-8440,329},e={0,-8815,362},gn="Highlord Bolvar Fordragon",en="Master Mathias Shaw"}
t[6183]={n="Honor the Dead",l=60,m=56,x=6500,t=2,v=7131,r=4294967373,p={6182},g={0,-8815,362},e={0,-8815,362},gn="Master Mathias Shaw",f=32}
t[6184]={n="Flint Shadowmore",l=60,m=56,x=49500,t=2,v=6786,r=4294967373,p={6183},g={0,-8815,362},e={0,944,-1458},gn="Master Mathias Shaw",en="Flint Shadowmore"}
t[6185]={n="The Eastern Plagues",l=60,m=56,x=83000,t=2,v=7792,r=4294967373,p={6184},g={0,944,-1458},e={0,944,-1458},o={0,1868,-3225,0,1867,-3301,0,1739,-3301},gn="Flint Shadowmore",f=2}
t[6186]={n="The Blightcaller Cometh",l=60,m=56,x=66000,t=2,v=7479,r=4294967373,p={6185},g={0,944,-1458},e={0,-8440,329},gn="Flint Shadowmore",en="Highlord Bolvar Fordragon"}
t[6187]={n="Order Must Be Restored",l=60,m=56,x=99500,t=3,v=4838,r=4294967373,p={6186},g={0,-8440,329},e={0,-8440,329},o={0,1871,-3213},gn="Highlord Bolvar Fordragon",f=2}
t[6221]={n="Deadwood of the North",l=55,m=45,x=9680,t=3,v=1489,g={1,3875,-1287},e={1,3875,-1287},gn="Grazle",f=40}
t[6241]={n="Winterfall Activity",l=56,m=52,x=9979,t=4,v=1535,g={1,6900,-2286},e={1,6900,-2286},gn="Salfa",f=40}
t[6261]={n="Dungar Longdrink",l=10,m=10,x=200,t=1,v=853,r=1,p={6281},g={0,-8702,382},e={0,-8836,490},gn="Osric Strang",en="Dungar Longdrink",f=128}
t[6281]={n="Continue to Stormwind",l=10,m=10,x=400,t=2,v=193,r=1,p={6181},g={0,-10628,1037},e={0,-8702,382},gn="Thor",en="Osric Strang",f=128}
t[6282]={n="Harpies Threaten",l=26,m=18,x=2100,t=3,v=336,r=8589934770,g={1,925,941},e={1,925,941},o={1,669,1499,1,898,1749,1,648,1854},gn="Maggran Earthbinder"}
t[6283]={n="Bloodfury Bloodline",l=26,m=18,x=2100,t=2,v=464,r=8589934770,p={6282},g={1,925,941},e={1,925,941},o={1,901,1744},gn="Maggran Earthbinder"}
t[6284]={n="Arachnophobia",l=21,m=15,x=1700,t=2,v=514,r=8589934770,g={1,451,362},e={1,925,941},o={1,547,696,1,574,572},gn="Wanted Poster: Besseleth",en="Maggran Earthbinder"}
t[6285]={n="Return to Lewis",l=10,m=10,x=1100,t=1,v=367,r=1,p={6261},g={0,-8836,490},e={0,-10501,1022},gn="Dungar Longdrink",en="Quartermaster Lewis",f=128}
t[6301]={n="Cycle of Rebirth",l=23,m=17,x=1400,t=2,v=616,r=8589934770,g={1,1016,928},e={1,1016,928},o={1,1481,880,1,1478,818,1,1608,776},gn="Tammra Windfield"}
t[6321]={n="Supplying the Sepulcher",l=10,m=10,x=200,t=1,v=617,r=16,g={0,500,1626},e={0,474,1534},gn="Deathguard Podrig",en="Karos Razok",f=128}
t[6322]={n="Michael Garrett",l=10,m=10,x=200,t=1,v=853,r=16,p={6323},g={0,1610,283},e={0,1567,266},gn="Gordon Wendham",en="Michael Garrett",f=128}
t[6323]={n="Ride to the Undercity",l=10,m=10,x=400,t=2,v=225,r=16,p={6321},g={0,474,1534},e={0,1610,283},gn="Karos Razok",en="Gordon Wendham",f=128}
t[6324]={n="Return to Podrig",l=10,m=10,x=1100,t=1,v=370,r=16,p={6322},g={0,1567,266},e={0,500,1626},gn="Michael Garrett",en="Deathguard Podrig",f=128}
t[6341]={n="The Bounty of Teldrassil",l=10,m=10,x=200,t=1,v=715,r=8,p={6344},g={1,8694,950},e={1,8641,841},gn="Nessa Shadowsong",en="Vesprystus",f=128}
t[6342]={n="Flight to Auberdine",l=10,m=10,x=400,t=2,v=225,r=8,p={6341},g={1,8641,841},e={1,6400,533},gn="Vesprystus",en="Laird",f=128}
t[6343]={n="Return to Nessa",l=10,m=10,x=1100,t=2,v=287,r=8,p={6342},g={1,6400,533},e={1,8694,950},gn="Laird",en="Nessa Shadowsong",f=128}
t[6344]={n="Nessa Shadowsong",l=10,m=10,x=200,t=2,v=139,r=8,g={1,9918,2190},e={1,8694,950},gn="Mydrannul",en="Nessa Shadowsong",f=128}
t[6361]={n="A Bundle of Hides",l=10,m=10,x=200,t=1,v=617,r=32,g={1,-350,-2567},e={1,-437,-2596},gn="Jahan Hawkwing",en="Devrak",f=128}
t[6362]={n="Ride to Thunder Bluff",l=10,m=10,x=400,t=2,v=148,r=32,p={6361},g={1,-437,-2596},e={1,-1239,39},gn="Devrak",en="Ahanu",f=128}
t[6363]={n="Tal the Wind Rider Master",l=10,m=10,x=200,t=1,v=853,r=32,p={6362},g={1,-1239,39},e={1,-1197,26},gn="Ahanu",en="Tal",f=128}
t[6364]={n="Return to Jahan",l=10,m=10,x=1100,t=2,v=250,r=32,p={6363},g={1,-1197,26},e={1,-350,-2567},gn="Tal",en="Jahan Hawkwing",f=128}
t[6365]={n="Meats to Orgrimmar",l=10,m=10,x=200,t=1,v=617,r=130,g={1,-404,-2709},e={1,-437,-2596},gn="Zargh",en="Devrak",f=128}
t[6381]={n="New Life",l=25,m=17,x=2000,t=2,v=547,r=8589934770,p={6301},g={1,1016,928},e={1,1016,928},o={1,664,1741,1,656,1622,1,656,1491},gn="Tammra Windfield"}
t[6382]={n="The Ashenvale Hunt",l=20,m=20,x=400,t=4,v=55,r=8589934770,p={882},ex={235,742},g={1,-2383,-1923},e={1,2311,-2555},gn="Jorn Skyseer",en="Senani Thunderheart"}
t[6383]={n="The Ashenvale Hunt",l=20,m=20,x=1980,t=1,v=946,r=8589934770,p={235,742},g={1,2311,-2555},e={1,2311,-2555},gn="Senani Thunderheart",f=40}
t[6384]={n="Ride to Orgrimmar",l=10,m=10,x=400,t=2,v=147,r=130,p={6365},g={1,-437,-2596},e={1,1634,-4439},gn="Devrak",en="Innkeeper Gryshka",f=128}
t[6385]={n="Doras the Wind Rider Master",l=10,m=10,x=200,t=1,v=853,r=130,p={6384},g={1,1634,-4439},e={1,1676,-4313},gn="Innkeeper Gryshka",en="Doras",f=128}
t[6386]={n="Return to the Crossroads.",l=10,m=10,x=1100,t=2,v=259,r=130,p={6385},g={1,1676,-4313},e={1,-404,-2709},gn="Doras",en="Zargh",f=128}
t[6387]={n="Honor Students",l=10,m=10,x=200,t=1,v=617,r=68,g={0,-5367,-3015},e={0,-5425,-2930},gn="Brock Stoneseeker",en="Thorgrum Borrelson",f=128}
t[6388]={n="Gryth Thurden",l=10,m=10,x=200,t=1,v=853,r=68,p={6391},g={0,-4708,-1121},e={0,-4821,-1152},gn="Golnir Bouldertoe",en="Gryth Thurden",f=128}
t[6389]={n="A Plague Upon Thee",l=55,m=48,x=56500,t=1,v=21051,r=4294967373,p={5904},g={0,2449,-1662},e={0,935,-1450},gn="Termite Barrel",en="Nathaniel Dumah"}
t[6390]={n="A Plague Upon Thee",l=55,m=48,x=56500,t=1,v=25152,r=8589934770,p={5902},g={0,2449,-1662},e={0,1658,-730},gn="Termite Barrel",en="Mickey Levine"}
t[6391]={n="Ride to Ironforge",l=10,m=10,x=400,t=2,v=200,r=68,p={6387},g={0,-5425,-2930},e={0,-4708,-1121},gn="Thorgrum Borrelson",en="Golnir Bouldertoe",f=128}
t[6392]={n="Return to Brock",l=10,m=10,x=1100,t=1,v=336,r=68,p={6388},g={0,-4821,-1152},e={0,-5367,-3015},gn="Gryth Thurden",en="Brock Stoneseeker",f=128}
t[6393]={n="Elemental War",l=25,m=19,x=2000,t=2,v=574,r=8589934770,g={1,823,933},e={1,823,933},o={1,542,1494,1,515,1754,1,760,1755},gn="Tsunaman"}
t[6394]={n="Thazz'ril's Pick",l=4,m=3,x=450,t=2,v=120,r=8589934770,p={5441},g={1,-612,-4322},e={1,-612,-4322},o={1,-88,-4275},gn="Foreman Thazz'ril"}
t[6395]={n="Marla's Last Wish",l=5,m=3,x=450,t=1,v=409,r=8589934770,p={376},g={0,1848,1639},e={0,1848,1639},o={0,1879,1623},gn="Novice Elreth",f=16}
t[6401]={n="Kaya's Alive",l=18,m=12,x=1000,t=3,v=267,r=8589934770,p={6523},g={1,-265,-943},e={1,1016,928},gn="Makaba Flathoof",en="Tammra Windfield"}
t[6402]={n="Stormwind Rendezvous",l=60,m=50,x=6500,t=2,v=13404,r=4294967373,p={4322},g={0,-8379,-2749},e={0,-9050,444},ea={{0,-9050,444,"Reginald Windsor"},{0,-8885,599,"Reginald Windsor"}},o={0,-9042,434},gn="Marshal Maxwell",en="Reginald Windsor"}
t[6403]={n="The Great Masquerade",l=60,m=50,x=99500,t=1,v=69138,r=4294967373,p={6402},ex={99435},g={0,-9050,444},e={0,-8440,329},ga={{0,-9050,444,"Reginald Windsor"},{0,-8885,599,"Reginald Windsor"}},o={0,-8445,338},gn="Reginald Windsor",en="Highlord Bolvar Fordragon"}
t[6421]={n="Boulderslide Ravine",l=18,m=14,x=1400,t=2,v=343,r=8589934770,g={1,831,940},e={1,831,940},o={1,-64,311,1,-53,397,1,-130,384},gn="Mor'rogal"}
t[6441]={n="Satyr Horns",l=26,m=21,x=2100,t=2,v=523,r=8589934770,g={1,2310,-2513},e={1,2310,-2513},o={1,2785,-2955,1,2731,-2950,1,2714,-3053},gn="Pixel"}
t[6442]={n="Naga at the Zoram Strand",l=19,m=14,x=1500,t=1,v=680,r=8589934770,g={1,3331,1026},e={1,3331,1026},o={1,4143,1257,1,3898,869,1,3532,1001},gn="Marukai"}
t[6461]={n="Blood Feeders",l=19,m=13,x=1500,t=4,v=174,r=8589934770,g={1,-178,-233},e={1,-178,-233},o={1,521,651,1,454,648,1,894,199},gn="Xen'Zilla"}
t[6462]={n="Troll Charm",l=24,m=19,x=2000,t=3,v=284,r=8589934770,g={1,3333,1028},e={1,3333,1028},o={1,3408,-654,1,3335,-683,1,3367,-746},gn="Mitsuwa"}
t[6481]={n="Earthen Arise",l=20,m=14,x=1600,t=3,v=206,r=8589934770,p={6421},g={1,831,940},e={1,831,940},o={1,4,437},gn="Mor'rogal",f=2}
t[6482]={n="Freedom to Ruul",l=24,m=19,x=2400,t=2,v=505,r=8589934770,g={1,3347,-695},e={1,2331,-2574},o={1,3239,-520},gn="Ruul Snowhoof",en="Yama Snowhoof"}
t[6501]={n="The Dragon's Eye",l=60,m=50,x=66000,t=1,v=25910,r=4294967373,p={6403},g={0,-8440,329},e={1,6110,-4189},gn="Highlord Bolvar Fordragon",en="Haleh"}
t[6502]={n="Drakefire Amulet",l=60,m=50,x=83000,t=5,v=85720,r=4294967373,p={6501},g={1,6110,-4189},e={1,6110,-4189},gn="Haleh",f=1}
t[6503]={n="Ashenvale Outrunners",l=24,m=19,x=2000,t=2,v=557,r=8589934770,g={1,2055,-2400},e={1,2055,-2400},o={1,1967,-2679,1,1844,-2456,1,1971,-2588},gn="Kuray'bin"}
t[6504]={n="The Lost Pages",l=30,m=23,x=3700,t=2,v=740,r=8589934770,g={1,1938,-2337},e={1,1938,-2337},gn="Gurda Ragescar"}
t[6521]={n="An Unholy Alliance",l=36,m=28,x=3500,t=4,v=329,r=8589934770,p={6522},g={0,1288,334},e={0,1288,334},o={1,-4847,-2294,1,-4516,-2219,1,-4637,-2247},gn="Varimathras"}
t[6522]={n="An Unholy Alliance",l=36,m=28,x=2800,t=3,v=646,r=8589934770,e={0,1288,334},en="Varimathras",si="Small Scroll",f=32}
t[6523]={n="Protect Kaya",l=18,m=12,x=1400,t=1,v=788,r=8589934770,g={1,130,-343},e={1,-265,-943},o={1,-40,-519},gn="Kaya Flathoof",en="Makaba Flathoof"}
t[6541]={n="Report to Kadrak",l=19,m=17,x=150,t=3,v=290,r=8589934770,g={1,-473,-2596},e={1,1246,-2253},gn="Thork",en="Kadrak"}
t[6542]={n="Report to Kadrak",l=19,m=17,x=150,t=3,v=222,r=8589934770,g={1,-173,-331},e={1,1246,-2253},gn="Darn Talongrip",en="Kadrak"}
t[6543]={n="The Warsong Reports",l=19,m=17,x=1800,t=2,v=360,r=8589934770,p={6541,6542},g={1,1246,-2253},e={1,1246,-2253},gn="Kadrak"}
t[6544]={n="Torek's Assault",l=24,m=20,x=2400,t=1,v=941,r=8589934770,g={1,1779,-2241},e={1,2272,-2511},o={1,1775,-2025},gn="Torek",en="Ertog Ragetusk"}
t[6548]={n="Avenge My Village",l=18,m=12,x=1400,t=3,v=297,r=8589934770,g={1,-265,-943},e={1,-265,-943},o={1,83,-766,1,170,-887,1,24,-686},gn="Makaba Flathoof"}
t[6561]={n="Blackfathom Villainy",l=27,m=18,x=3300,t=5,v=1663,r=8589934770,e={1,-1088,-225},gn="Argent Guard Thaelrid",en="Bashana Runetotem",f=1}
t[6562]={n="Trouble in the Deeps",l=22,m=17,x=450,t=3,v=284,r=8589934770,g={1,823,933},e={1,3355,1033},gn="Tsunaman",en="Je'neu Sancrea"}
t[6563]={n="The Essence of Aku'Mai",l=22,m=17,x=1800,t=3,v=392,r=8589934770,p={6562},g={1,3355,1033},e={1,3355,1033},o={1,4271,902,1,4246,772,1,4173,935},gn="Je'neu Sancrea"}
t[6564]={n="Allegiance to the Old Gods",l=22,m=17,x=1300,t=3,v=366,r=8589934770,e={1,3355,1033},en="Je'neu Sancrea",si="Damp Note",f=32}
t[6565]={n="Allegiance to the Old Gods",l=26,m=17,x=2700,t=5,v=540,r=8589934770,p={6564},g={1,3355,1033},e={1,3355,1033},gn="Je'neu Sancrea",f=3}
t[6566]={n="What the Wind Carries",l=60,m=55,x=6500,t=1,v=26447,r=8589934770,p={4974},g={1,1920,-4126},e={1,1920,-4126},o={1,1920,-4127},gn="Thrall"}
t[6567]={n="The Champion of the Horde",l=60,m=55,x=33000,t=2,v=7662,r=8589934770,p={6566},g={1,1920,-4126},e={1,248,1835},ea={{1,248,1835,"Rexxar"},{1,-3212,2217,"Rexxar"}},gn="Thrall",en="Rexxar"}
t[6568]={n="The Testament of Rexxar",l=60,m=55,x=49500,t=2,v=21609,r=8589934770,p={6567},g={1,248,1835},e={0,1135,-1767},ga={{1,248,1835,"Rexxar"},{1,-3212,2217,"Rexxar"}},gn="Rexxar",en="Myranda the Hag"}
t[6569]={n="Oculus Illusions",l=60,m=55,x=66000,t=5,v=79184,r=8589934770,p={6568},g={0,1135,-1767},e={0,1135,-1767},gn="Myranda the Hag",f=1}
t[6570]={n="Emberstrife",l=60,m=55,x=49500,t=1,v=37771,r=8589934770,p={6569},g={0,1135,-1767},e={1,-5103,-3950},gn="Myranda the Hag",en="Emberstrife"}
t[6571]={n="Warsong Supplies",l=27,m=22,x=2800,t=4,v=150,r=8589934770,g={1,2073,-2417},e={1,2073,-2417},o={1,3286,-550,1,3300,-425,1,3423,-404},gn="Locke Okarr"}
t[6582]={n="The Test of Skulls, Scryer",l=60,m=55,x=66000,t=2,v=5638,r=8589934770,p={6570},g={1,-5103,-3950},e={1,-5103,-3950},o={1,5888,-4059},gn="Emberstrife"}
t[6583]={n="The Test of Skulls, Somnus",l=60,m=55,x=66000,t=2,v=10273,r=8589934770,p={6570},g={1,-5103,-3950},e={1,-5103,-3950},o={0,-10661,-3925},gn="Emberstrife"}
t[6584]={n="The Test of Skulls, Chronalis",l=60,m=55,x=66000,t=2,v=9894,r=8589934770,p={6570},g={1,-5103,-3950},e={1,-5103,-3950},o={1,-8185,-4695,1,-8106,-4646},gn="Emberstrife"}
t[6585]={n="The Test of Skulls, Axtroz",l=60,m=55,x=66000,t=2,v=10405,r=8589934770,pg={6582,6583,6584},g={1,-5103,-3950},e={1,-5103,-3950},o={0,-3478,-3773},gn="Emberstrife"}
t[6601]={n="Ascension...",l=60,m=55,x=49500,t=2,v=9515,r=8589934770,p={6585},g={1,-5103,-3950},e={1,248,1835},ea={{1,248,1835,"Rexxar"},{1,-3212,2217,"Rexxar"}},gn="Emberstrife",en="Rexxar"}
t[6602]={n="Blood of the Black Dragon Champion",l=60,m=55,x=99500,t=5,v=95864,r=8589934770,p={6601},g={1,248,1835},e={1,248,1835},ga={{1,248,1835,"Rexxar"},{1,-3212,2217,"Rexxar"}},ea={{1,248,1835,"Rexxar"},{1,-3212,2217,"Rexxar"}},gn="Rexxar",f=1}
t[6603]={n="Trouble in Winterspring!",l=56,m=52,x=5750,t=2,v=8007,g={1,6712,-4695},e={1,6396,-2537},gn="Meggi Peppinrocker",en="Donova Snowden"}
t[6604]={n="Enraged Wildkin",l=59,m=53,x=6500,t=2,v=18293,r=4294967373,g={1,6714,-4656},e={1,7093,-4019},gn="Harlo Wigglesworth",en="Jaron Stoneshaper"}
t[6605]={n="A Strange One",l=54,m=49,x=4300,t=2,v=4043,r=8589934770,g={1,6714,-4656},e={1,5127,-325},gn="Harlo Wigglesworth",en="Winna Hazzard"}
t[6606]={n="A Little Luck",l=60,m=55,x=6500,t=1,v=43867,g={1,6714,-4656},e={1,6721,-4713},gn="Harlo Wigglesworth",en="Witch Doctor Mau'ari"}
t[6607]={n="Nat Pagle, Angler Extreme",l=45,m=35,x=3900,t=4,v=141,p={6608,6609},g={1,-4132,-4049},e={1,-4132,-4049},o={0,-11077,-4018,0,-10244,-4390,1,-1854,3063},gn="Nat Pagle",sk={356,225},f=64}
t[6608]={n="You Too Good.",l=45,m=35,x=950,t=4,v=270,r=8589934770,g={1,2001,-4660},e={1,-4132,-4049},gn="Lumak",en="Nat Pagle",sk={356,225},f=64}
t[6609]={n="I Got Nothin' Left!",l=45,m=35,x=950,t=3,v=534,r=4294967373,g={0,-4606,-1094},e={1,-4132,-4049},gn="Grimnur Stonebrand",en="Nat Pagle",sk={356,225},f=64}
t[6610]={n="Clamlette Surprise",l=45,m=35,x=3900,t=5,v=683,p={6611,6612},g={1,-7168,-3850},e={1,-7168,-3850},o={1,-7724,-3278,1,-7980,-3505,1,-7632,-3336},gn="Dirge Quikcleave",sk={185,225},f=65}
t[6611]={n="To Gadgetzan You Go!",l=45,m=35,x=950,t=4,v=189,r=8589934770,g={1,1769,-4486},e={1,-7168,-3850},gn="Zamja",en="Dirge Quikcleave",sk={185,225},f=64}
t[6612]={n="I Know A Guy...",l=45,m=35,x=950,t=3,v=534,r=4294967373,g={0,-4761,-1189},e={1,-7168,-3850},gn="Daryl Riknussun",en="Dirge Quikcleave",sk={185,225},f=64}
t[6621]={n="King of the Foulweald",l=26,m=21,x=2700,t=4,v=264,r=8589934770,p={216},g={1,3345,1014},e={1,3345,1014},o={1,2232,-1554},gn="Karang Amakkar"}
t[6622]={n="Triage",l=45,m=35,x=3900,t=4,v=404,r=8589934770,p={6623},g={0,-1019,-3509},e={0,-1019,-3509},o={1,-3752,-4534},gn="Doctor Gregory Victor",sk={129,225},f=64}
t[6623]={n="Horde Trauma",l=45,m=35,x=950,t=3,v=534,r=8589934770,g={1,1483,-4160},e={0,-1019,-3509},gn="Arnok",en="Doctor Gregory Victor",sk={129,225},f=64}
t[6624]={n="Triage",l=45,m=35,x=3900,t=1,v=3082,r=4294967373,p={6625},g={1,-3747,-4532},e={1,-3747,-4532},o={1,-3752,-4534},gn="Doctor Gustaf VanHowzen",sk={129,225},f=64}
t[6625]={n="Alliance Trauma",l=45,m=35,x=950,t=3,v=534,r=4294967373,g={0,-4877,-1149},e={1,-3747,-4532},gn="Nissa Firestone",en="Doctor Gustaf VanHowzen",sk={129,225},f=64}
t[6626]={n="A Host of Evil",l=35,m=28,x=3500,t=4,v=241,g={1,-4802,-2344},e={1,-4802,-2344},o={1,-4634,-2248,1,-4490,-2087,1,-4490,-2237},gn="Myriam Moonsinger",f=2}
t[6627]={n="Test of Lore",l=30,m=25,x=250,t=3,v=397,r=8589934770,p={1154},g={1,1429,-602},e={1,1429,-602},o={1,1429,-602},gn="Braug Dimspirit"}
t[6628]={n="Test of Lore",l=30,m=25,x=250,t=2,v=643,r=8589934770,p={1160},g={0,1459,319},e={0,1459,319},o={0,1459,319},gn="Parqual Fintallas"}
t[6629]={n="Kill Grundig Darkcloud",l=18,m=12,x=1400,t=3,v=192,r=8589934770,p={6548},g={1,-265,-943},e={1,-265,-943},o={1,106,-284,1,160,-415,1,96,-428},gn="Makaba Flathoof"}
t[6641]={n="Vorsha the Lasher",l=23,m=20,x=2300,t=2,v=596,r=8589934770,g={1,3342,1004},e={1,3358,995},o={1,3612,1145},gn="Muglash",en="Warsong Runner"}
t[6661]={n="Deeprun Rat Roundup",l=12,m=10,x=900,t=5,v=280,r=4294967373,gn="Monty",si="Squirrel Token",f=1}
t[6662]={n="Me Brother, Nipsy",l=12,m=10,x=100,t=5,v=15,r=4294967373,p={6661},gn="Monty",en="Nipsy",si="Squirrel Token",f=33}
t[6681]={n="The Manor, Ravenholdt",l=24,m=24,x=2000,t=1,v=2510,c=8,e={0,1,-1581},o={0,63,-1471},en="Fahrad",si="Elegant Letter",f=4}
t[6721]={n="The Hunter's Path",l=10,m=10,x=100,t=2,v=136,r=8,c=4,ex={6071,6072,6073,6722},g={0,-5010,-1274},e={1,9812,929},gn="Olmin Burningbeard",en="Dazalar",f=132}
t[6722]={n="The Hunter's Path",l=10,m=10,x=100,t=2,v=136,r=8,c=4,ex={6071,6072,6073,6721},g={0,-5619,-454},e={1,9812,929},ga={{0,-5619,-454,"Grif Wildheart"},{0,-8416,553,"Einris Brightspear"}},gn="Grif Wildheart",en="Dazalar",f=132}
t[6761]={n="The New Frontier",l=55,m=54,x=5500,t=2,v=3190,r=4294967373,p={1015,1019,1047},g={1,10173,2570},e={1,10179,2564},gn="Arch Druid Fandral Staghelm",en="Mathrengyl Bearwalker",f=32}
t[6762]={n="Rabine Saturna",l=55,m=54,x=14000,t=2,v=4522,r=4294967373,p={6761},g={1,10179,2564},e={1,7797,-2574},gn="Mathrengyl Bearwalker",en="Rabine Saturna"}
t[6804]={n="Poisoned Water",l=56,m=55,x=43500,t=2,v=9549,g={1,2852,-7296},e={1,2852,-7296},o={0,2909,-4949,0,2536,-4162},gn="Duke Hydraxis"}
t[6805]={n="Stormers and Rumblers",l=57,m=55,x=60000,t=2,v=5650,g={1,2852,-7296},e={1,2852,-7296},o={1,-6407,1506,1,-6661,1863,1,-6288,1378},gn="Duke Hydraxis"}
t[6821]={n="Eye of the Emberseer",l=60,m=56,x=83000,t=5,v=90759,pg={6804,6805},g={1,2852,-7296},e={1,2852,-7296},gn="Duke Hydraxis",f=1}
t[6822]={n="The Molten Core",l=60,m=57,x=99500,t=5,v=8734,p={6821},g={1,2852,-7296},e={1,2852,-7296},gn="Duke Hydraxis",f=3}
t[6823]={n="Agent of Hydraxis",l=60,m=60,x=99500,t=2,v=23880,p={6822},g={1,2852,-7296},e={1,2852,-7296},gn="Duke Hydraxis",f=32}
t[6824]={n="Hands of the Enemy",l=60,m=60,x=99500,t=5,v=27823,p={6823},g={1,2852,-7296},e={1,2852,-7296},gn="Duke Hydraxis",f=1}
t[6844]={n="Umber, Archivist",l=57,m=54,x=30000,t=3,v=3684,p={1126},g={1,-6398,-314},e={1,7944,-2417},gn="Layo Starstrike",en="Umber"}
t[6845]={n="Uncovering Past Secrets",l=57,m=54,x=75500,t=1,v=108392,p={6844},g={1,7944,-2417},e={1,7797,-2574},gn="Umber",en="Rabine Saturna"}
t[6921]={n="Amongst the Ruins",l=27,m=21,x=2800,t=5,v=1254,r=8589934770,g={1,3355,1033},e={1,3355,1033},gn="Je'neu Sancrea",f=1}
t[6922]={n="Baron Aquanis",l=30,m=21,x=3100,t=2,v=477,r=8589934770,e={1,3355,1033},en="Je'neu Sancrea",si="Strange Water Globe",f=32}
t[6981]={n="The Glowing Shard",l=26,m=15,x=2700,t=1,v=829,g={1,-902,-3759},e={1,-602,-2260},o={1,-902,-3759},gn="Sputtervalve",en="Falla Sagewind"}
t[7003]={n="Zapped Giants",l=48,m=45,x=4400,t=2,v=1059,g={1,-4379,2327},e={1,-4379,2327},o={1,-3418,2714,1,-3534,2589,1,-3421,2808},gn="Zorbin Fandazzle"}
t[7028]={n="Twisted Evils",l=47,m=41,x=10455,t=3,v=845,g={1,-736,1437},e={1,-736,1437},o={1,-1429,2972},gn="Willow",f=16}
t[7029]={n="Vyletongue Corruption",l=47,m=41,x=5250,t=3,v=812,r=8589934770,ex={7041},g={1,-1656,3190},e={1,-1656,3190},o={1,-1527,2751},gn="Vark Battlescar"}
t[7041]={n="Vyletongue Corruption",l=47,m=41,x=5250,t=4,v=445,r=4294967373,ex={7029},g={1,186,1154},e={1,186,1154},o={1,-1517,2740},gn="Talendria"}
t[7044]={n="Legends of Maraudon",l=49,m=41,x=6783,t=5,v=2616,g={1,-1458,2795},gn="Cavindra",en="Celebras the Redeemed",f=1}
t[7046]={n="The Scepter of Celebras",l=49,m=41,x=11322,t=5,v=5373,p={7044},gn="Celebras the Redeemed",f=1}
t[7064]={n="Corruption of Earth and Seed",l=51,m=45,x=12138,t=5,v=3544,r=8589934770,ex={7065},g={1,-1876,3025},e={1,-1876,3025},gn="Selendra",f=3}
t[7065]={n="Corruption of Earth and Seed",l=51,m=45,x=12000,t=5,v=3504,r=4294967373,ex={7064},g={1,132,1364},e={1,132,1364},gn="Keeper Marandis",f=3}
t[7066]={n="Seed of Life",l=51,m=45,x=11900,t=3,v=1831,e={1,7848,-2216},gn="Zaetar's Spirit",en="Keeper Remulos",si="Seed of Life",f=32}
t[7067]={n="The Pariah's Instructions",l=48,m=39,x=10650,t=1,v=4438,g={1,-2146,1963},e={1,-2146,1963},gn="Centaur Pariah",f=16}
t[7068]={n="Shadowshard Fragments",l=42,m=39,x=3500,t=4,v=186,r=8589934770,ex={7070},g={1,1467,-4230},e={1,1467,-4230},o={1,-1260,2950,1,-1246,3022,1,-1160,3031},gn="Uthel'nay"}
t[7070]={n="Shadowshard Fragments",l=42,m=39,x=3500,t=4,v=186,r=4294967373,ex={7068},g={1,-3757,-4462},e={1,-3757,-4462},o={1,-1260,2950,1,-1246,3022,1,-1160,3031},gn="Archmage Tervosh"}
t[7081]={n="Alterac Valley Graveyards",l=60,m=51,x=66000,t=2,v=6271,r=4294967373,g={0,59,-246},e={0,59,-246},o={30,-1415,-308,30,-1081,-308,30,-528,-405},gn="Sergeant Durgen Stormpike"}
t[7082]={n="The Graveyards of Alterac",l=60,m=51,x=66000,t=2,v=6271,r=8589934770,g={0,471,-1052},e={0,471,-1052},o={30,-1415,-308,30,-1081,-308,30,-528,-405},gn="Corporal Teeka Bloodsnarl"}
t[7101]={n="Towers and Bunkers",l=60,m=51,x=66000,t=1,v=31059,r=8589934770,g={0,471,-1052},e={0,471,-1052},gn="Corporal Teeka Bloodsnarl"}
t[7102]={n="Towers and Bunkers",l=60,m=51,x=66000,t=1,v=31059,r=4294967373,g={0,59,-246},e={0,59,-246},gn="Sergeant Durgen Stormpike"}
t[7121]={n="The Quartermaster",l=60,m=51,x=6500,t=1,v=43867,r=4294967373,g={30,613,-151},e={30,588,-46},gn="Mountaineer Boombellow",en="Stormpike Quartermaster"}
t[7122]={n="Capture a Mine",l=60,m=51,x=66000,t=2,v=6271,r=4294967373,p={7121},g={0,59,-246},e={0,59,-246},o={30,-833,-96,30,871,-443},gn="Sergeant Durgen Stormpike"}
t[7123]={n="Speak with our Quartermaster",l=60,m=51,x=6500,t=1,v=42316,r=8589934770,g={30,-1214,-371},e={30,-1294,-194},gn="Jotek",en="Frostwolf Quartermaster"}
t[7124]={n="Capture a Mine",l=60,m=51,x=66000,t=2,v=6271,r=8589934770,p={7123},g={0,471,-1052},e={0,471,-1052},ga={{0,471,-1052,"Corporal Teeka Bloodsnarl"},{30,-1294,-194,"Frostwolf Quartermaster"}},o={30,-833,-96,30,871,-443},gn="Corporal Teeka Bloodsnarl"}
t[7141]={n="The Battle of Alterac",l=60,m=51,x=99500,t=2,v=10580,r=4294967373,p={7221},g={0,15,-355},e={0,15,-355},ga={{0,15,-355,"Prospector Stonehewer"},{30,704,-23,"Prospector Stonehewer"}},ea={{0,15,-355,"Prospector Stonehewer"},{30,704,-23,"Prospector Stonehewer"}},o={30,-1372,-219},gn="Prospector Stonehewer"}
t[7142]={n="The Battle for Alterac",l=60,m=51,x=99500,t=2,v=10580,r=8589934770,p={7222},g={0,371,-1004},e={0,371,-1004},o={30,724,-11},gn="Voggah Deathgrip"}
t[7161]={n="Proving Grounds",l=60,m=51,x=66000,t=2,v=10422,r=8589934770,p={7241},g={0,401,-960},e={0,401,-960},o={30,-1552,-364},gn="Warmaster Laggrond"}
t[7162]={n="Proving Grounds",l=60,m=51,x=66000,t=2,v=10422,p={7261},g={0,-16,-322},e={0,-16,-322},o={30,63,6},gn="Lieutenant Haggerdin"}
t[7163]={n="Rise and Be Recognized",l=60,m=51,x=66000,t=1,v=57298,r=8589934770,p={7161},g={0,401,-960},e={0,401,-960},gn="Warmaster Laggrond"}
t[7164]={n="Honored Amongst the Clan",l=60,m=51,x=66000,t=1,v=60744,r=8589934770,p={7163},g={0,401,-960},e={0,401,-960},gn="Warmaster Laggrond"}
t[7165]={n="Earned Reverence",l=60,m=51,x=83000,t=1,v=69360,r=8589934770,p={7164},g={0,401,-960},e={0,401,-960},gn="Warmaster Laggrond"}
t[7166]={n="Legendary Heroes",l=60,m=51,x=99500,t=1,v=69650,r=8589934770,p={7165},g={0,401,-960},e={0,401,-960},gn="Warmaster Laggrond"}
t[7167]={n="The Eye of Command",l=60,m=51,x=99500,t=1,v=49750,r=8589934770,p={7166},g={0,401,-960},e={0,401,-960},gn="Warmaster Laggrond"}
t[7168]={n="Rise and Be Recognized",l=60,m=51,x=66000,t=1,v=57298,r=4294967373,p={7162},g={0,-16,-322},e={0,-16,-322},gn="Lieutenant Haggerdin"}
t[7169]={n="Honored Amongst the Guard",l=60,m=51,x=66000,t=1,v=60744,r=4294967373,p={7168},g={0,-16,-322},e={0,-16,-322},gn="Lieutenant Haggerdin"}
t[7170]={n="Earned Reverence",l=60,m=51,x=83000,t=1,v=69360,r=4294967373,p={7169},g={0,-16,-322},e={0,-16,-322},gn="Lieutenant Haggerdin"}
t[7171]={n="Legendary Heroes",l=60,m=51,x=99500,t=1,v=69650,r=4294967373,p={7170},g={0,-16,-322},e={0,-16,-322},gn="Lieutenant Haggerdin"}
t[7172]={n="The Eye of Command",l=60,m=51,x=99500,t=1,v=49750,r=4294967373,p={7171},g={0,-16,-322},e={0,-16,-322},gn="Lieutenant Haggerdin"}
t[7201]={n="The Last Element",l=54,m=48,x=43500,t=5,v=2842,r=8589934770,p={3906},g={0,-6682,-2151},e={0,-6682,-2151},o={0,-7262,-886},gn="Shadowmage Vivian Lagrave",f=1}
t[7221]={n="Speak with Prospector Stonehewer",l=60,m=51,x=6500,t=2,v=7283,r=4294967373,e={0,15,-355},ea={{0,15,-355,"Prospector Stonehewer"},{30,704,-23,"Prospector Stonehewer"}},en="Prospector Stonehewer",f=32}
t[7222]={n="Speak with Voggah Deathgrip",l=60,m=51,x=6500,t=2,v=7283,r=8589934770,e={0,371,-1004},en="Voggah Deathgrip",f=32}
t[7223]={n="Armor Scraps",l=60,m=51,x=66000,t=2,v=10896,r=4294967373,g={30,648,-61},e={30,648,-61},o={30,-912,-175,30,-880,-73,30,-932,-254},gn="Murgot Deepforge"}
t[7224]={n="Enemy Booty",l=60,m=51,x=66000,t=1,v=25165,r=8589934770,g={30,-1252,-316},e={30,-1252,-316},o={30,-912,-175,30,-880,-73,30,-932,-254},gn="Smith Regzar"}
t[7241]={n="In Defense of Frostwolf",l=60,m=51,x=66000,t=2,v=23257,r=8589934770,g={1,1608,-4376},e={0,401,-960},gn="Frostwolf Ambassador Rokhstrom",en="Warmaster Laggrond"}
t[7261]={n="The Sovereign Imperative",l=60,m=51,x=66000,t=2,v=14493,r=4294967373,g={0,-4903,-968},e={0,-16,-322},gn="Lieutenant Rotimer",en="Lieutenant Haggerdin"}
t[7281]={n="Brotherly Love",l=60,m=51,x=66000,t=2,v=8491,r=8589934770,g={30,-765,-355},e={30,-765,-355},o={30,206,-368},gn="Commander Louis Philips",f=2}
t[7282]={n="Brotherly Love",l=60,m=51,x=66000,t=2,v=8464,r=4294967373,g={30,214,-374},e={30,214,-374},o={30,-765,-355},gn="Commander Karl Philips",f=2}
t[7301]={n="Fallen Sky Lords",l=60,m=51,x=66000,t=3,v=3646,r=4294967373,g={30,672,-287},e={30,672,-287},o={30,-1264,-308,30,-763,-347},gn="Commander Duffy",f=2}
t[7302]={n="Fallen Sky Lords",l=60,m=51,x=66000,t=3,v=3541,r=8589934770,g={30,-1406,-313},e={30,-1406,-313},o={30,217,-378,30,666,-132,30,321,-501},gn="Commander Mulfort",f=2}
t[7321]={n="Soothing Turtle Bisque",l=31,m=28,x=2500,t=4,v=227,r=8589934770,ex={555},g={0,-6,-927},e={0,-6,-927},o={0,-3771,-2475,1,-2575,-4125,1,-2312,-4165},gn="Christoph Jeffcoat",sk={185,1},f=64}
t[7367]={n="Defusing the Threat",l=60,m=51,x=66000,t=2,v=6385,r=4294967373,g={30,606,-34},e={30,606,-34},o={30,-1240,-319},gn="Stormpike Explosives Expert",f=2}
t[7368]={n="Defusing the Threat",l=60,m=51,x=66000,t=2,v=6385,r=8589934770,g={30,-1240,-319},e={30,-1240,-319},o={30,606,-34},gn="Frostwolf Explosives Expert",f=2}
t[7383]={n="Crown of the Earth",l=11,m=1,x=650,t=3,v=145,r=4294967373,p={933},ex={934},g={1,9737,956},e={1,9737,956},o={1,10675,1857},gn="Corithras Moonrage"}
t[7401]={n="Wanted: DWARVES!",l=60,m=51,x=6600,t=3,v=2578,r=8589934770,g={30,-1181,-371},e={30,-1212,-262},o={30,-1296,-291,30,-546,-294,30,208,-376},gn="Wanted: DWARVES!",en="Sergeant Yazra Bloodsnarl"}
t[7402]={n="Wanted: ORCS!",l=60,m=51,x=6600,t=4,v=1192,g={30,619,-52},e={30,597,-83},o={30,-537,-302,30,-542,-183,30,-1367,-298},gn="Wanted: ORCS!",en="Corporal Noreg Stormpike"}
t[7441]={n="Pusillin and the Elder Azj'Tordin",l=58,m=54,x=77500,t=5,v=34701,g={1,-4097,96},e={1,-4097,96},gn="Azj'Tordin",f=1}
t[7461]={n="The Madness Within",l=60,m=56,x=99500,t=5,v=15610,gn="Shen'dralar Ancient",f=3}
t[7462]={n="The Treasure of the Shen'dralar",l=60,m=56,x=6500,t=5,v=1000,r=4294967373,p={7461},gn="Shen'dralar Ancient",en="Treasure of the Shen'dralar",f=33}
t[7463]={n="Arcane Refreshment",l=60,m=60,x=66000,t=5,v=25478,c=128,gn="Lorekeeper Lydros",f=5}
t[7478]={n="Libram of Rapidity",l=60,m=57,x=0,t=5,v=0,gn="Lorekeeper Lydros",f=33}
t[7479]={n="Libram of Focus",l=60,m=57,x=0,t=5,v=0,gn="Lorekeeper Lydros",f=33}
t[7480]={n="Libram of Protection",l=60,m=57,x=0,t=5,v=0,gn="Lorekeeper Lydros",f=33}
t[7481]={n="Elven Legends",l=60,m=54,x=83000,t=5,v=63238,r=8589934770,g={1,-4405,274},e={1,-4405,274},gn="Sage Korolusk",f=1}
t[7482]={n="Elven Legends",l=60,m=54,x=83000,t=5,v=63238,r=4294967373,g={1,-4434,3274},e={1,-4434,3274},gn="Scholar Runethorn",f=1}
t[7486]={n="A Hero's Reward",l=60,m=60,x=99500,t=1,v=132667,p={6824},g={1,2852,-7296},e={1,2810,-7295},gn="Duke Hydraxis",en="Hydraxis' Coffer"}
t[7487]={n="Attunement to the Core",l=60,m=55,x=66000,t=2,v=10154,g={0,-7509,-1040},e={0,-7509,-1040},gn="Lothos Riftwaker",f=32}
t[7488]={n="Lethtendris's Web",l=57,m=54,x=75500,t=5,v=46414,r=4294967373,p={7494},g={1,-4506,3330},e={1,-4506,3330},gn="Latronicus Moonspear",f=1}
t[7489]={n="Lethtendris's Web",l=57,m=54,x=75500,t=5,v=46414,r=8589934770,p={7492},g={1,-4398,147},e={1,-4398,147},gn="Talo Thornhoof",f=1}
t[7490]={n="Victory for the Horde",l=60,m=60,x=99500,t=2,v=21707,r=8589934770,p={6602},e={1,1920,-4126},en="Thrall",si="Head of Onyxia",f=32}
t[7491]={n="For All To See",l=60,m=60,x=99500,t=1,v=91014,r=8589934770,p={7490},g={1,1920,-4126},e={1,1568,-4406},gn="Thrall",en="Overlord Runthak"}
t[7492]={n="Camp Mojache",l=57,m=54,x=15000,t=2,v=9617,r=8589934770,g={0,1570,215},e={1,-4398,147},ga={{0,1570,215,"Harbinger Balthazad"},{1,1569,-4207,"Warcaller Gorlach"},{1,1655,-4356,"Warcaller Gorlach"},{1,-1259,54,"Bluff Runner Windstrider"}},gn="Harbinger Balthazad",en="Talo Thornhoof"}
t[7493]={n="The Journey Has Just Begun",l=60,m=60,x=11220,t=4,v=1726,r=8589934770,p={7491},g={1,1568,-4406},e={1,1568,-4406},gn="Overlord Runthak",sk={165,300},f=104}
t[7494]={n="Feathermoon Stronghold",l=57,m=54,x=15000,t=2,v=9617,r=4294967373,g={0,-8854,743},e={1,-4506,3330},ga={{0,-8854,743,"Crier Goodman"},{0,-4999,-1156,"Courier Hammerfall"},{1,9660,2432,"Herald Moonstalker"}},gn="Crier Goodman",en="Latronicus Moonspear"}
t[7495]={n="Victory for the Alliance",l=60,m=60,x=99500,t=2,v=21707,r=4294967373,p={6502},e={0,-8440,329},en="Highlord Bolvar Fordragon",si="Head of Onyxia",f=32}
t[7496]={n="Celebrating Good Times",l=60,m=60,x=99500,t=1,v=77330,r=4294967373,p={7495},g={0,-8440,329},e={0,-8986,556},gn="Highlord Bolvar Fordragon",en="Major Mattingly"}
t[7497]={n="The Journey Has Just Begun",l=60,m=60,x=11220,t=4,v=1726,r=4294967373,p={7496},g={0,-8986,556},e={0,-8986,556},gn="Major Mattingly",sk={165,300},f=104}
t[7498]={n="Garona: A Study on Stealth and Treachery",l=60,m=54,x=66000,t=5,v=10154,c=8,gn="Lorekeeper Kildrath",si="Garona: A Study on Stealth and Treachery",f=37}
t[7499]={n="Codex of Defense",l=60,m=54,x=66000,t=5,v=10154,c=1,gn="Lorekeeper Kildrath",si="Codex of Defense",f=37}
t[7500]={n="The Arcanist's Cookbook",l=60,m=54,x=66000,t=5,v=10154,c=128,gn="Lorekeeper Kildrath",si="The Arcanist's Cookbook",f=37}
t[7501]={n="The Light and How To Swing It",l=60,m=54,x=66000,t=5,v=10154,c=2,gn="Lorekeeper Mykos",si="The Light and How to Swing It",f=37}
t[7502]={n="Harnessing Shadows",l=60,m=54,x=66000,t=5,v=10154,c=256,gn="Lorekeeper Mykos",si="Harnessing Shadows",f=37}
t[7503]={n="The Greatest Race of Hunters",l=60,m=54,x=66000,t=5,v=10154,c=4,gn="Lorekeeper Mykos",si="The Greatest Race of Hunters",f=37}
t[7504]={n="Holy Bologna: What the Light Won't Tell You",l=60,m=54,x=66000,t=5,v=10154,c=16,gn="Lorekeeper Javon",si="Holy Bologna: What the Light Won't Tell You",f=37}
t[7505]={n="Frost Shock and You",l=60,m=54,x=66000,t=5,v=10154,c=64,gn="Lorekeeper Javon",si="Frost Shock and You",f=37}
t[7506]={n="The Emerald Dream...",l=60,m=54,x=66000,t=5,v=10154,c=1024,gn="Lorekeeper Javon",si="The Emerald Dream",f=37}
t[7507]={n="Nostro's Compendium",l=60,m=60,x=99500,t=5,v=18191,en="Lorekeeper Lydros",si="Nostro's Compendium of Dragon Slaying",f=33}
t[7508]={n="The Forging of Quel'Serrar",l=60,m=60,x=7050,t=5,v=7208,p={7507},gn="Lorekeeper Lydros",si="A Dull and Flat Elven Blade",f=33}
t[7509]={n="The Forging of Quel'Serrar",l=60,m=60,x=99500,t=5,v=42212,p={7508},gn="Lorekeeper Lydros",f=1}
t[7521]={n="Thunderaan the Windseeker",l=60,m=60,x=100,t=4,v=15,f=32}
t[7541]={n="Service to the Horde",l=40,m=30,x=1600,t=4,v=246,r=8589934770,p={1262},g={1,1915,-4227},e={1,1915,-4227},gn="Zor Lonetree",f=32}
t[7562]={n="Mor'zul Bloodbringer",l=58,m=60,x=6250,t=2,v=16884,c=256,g={0,-8975,1036},e={0,-7649,-638},ga={{0,-8975,1036,"Spackle Thornberry"},{1,1837,-4347,"Kurgul"},{0,-4601,-1130,"Jubahl Corpseseeker"},{0,-10466,-3337,"Greshka"},{0,1775,51,"Martha Strain"}},gn="Spackle Thornberry",en="Mor'zul Bloodbringer",f=4}
t[7563]={n="Rage of Blood",l=58,m=60,x=77500,t=2,v=12589,c=256,p={7562},g={0,-7649,-638},e={0,-7649,-638},o={1,5712,-4506,1,7738,-4734,1,5659,-4969},gn="Mor'zul Bloodbringer",f=4}
t[7564]={n="Wildeyes",l=58,m=60,x=31000,t=2,v=23777,c=256,p={7563},g={0,-7649,-638},e={0,-7649,-631},gn="Mor'zul Bloodbringer",en="Gorzeeki Wildeyes",f=36}
t[7581]={n="The Prison's Bindings",l=60,m=60,x=66000,t=5,v=21600,c=256,g={0,-11686,-2385},e={0,-11686,-2385},gn="Daio the Decrepit",f=5}
t[7582]={n="The Prison's Casing",l=60,m=60,x=66000,t=2,v=7288,c=256,g={0,-11686,-2385},e={0,-11686,-2385},o={1,4767,-4270,1,4379,-4399,1,4594,-4623},gn="Daio the Decrepit",f=4}
t[7583]={n="Suppression",l=60,m=60,x=66000,t=2,v=16449,c=256,pg={7581,7582},g={0,-11686,-2385},e={0,-11686,-2385},o={0,-11840,-3186,0,-12208,-2724,1,-12042,-2603},gn="Daio the Decrepit",f=4}
t[7601]={n="What Niby Commands",l=50,m=50,x=8250,t=1,v=6482,c=256,g={1,5414,-738},e={1,5408,-737},gn="Niby the Almighty",en="Impsy",f=44}
t[7602]={n="Flawless Fel Essence",l=55,m=50,x=56500,t=2,v=4141,c=256,p={7601},g={1,5408,-737},e={1,5408,-737},o={1,4747,-6646,1,4509,-6414,1,4502,-6344},gn="Impsy",f=4}
t[7603]={n="Kroshius' Infernal Core",l=55,m=50,x=70500,t=2,v=7533,c=256,p={7602},g={1,5408,-737},e={1,5414,-738},o={1,5780,-965},gn="Impsy",en="Niby the Almighty",f=6}
t[7604]={n="A Binding Contract",l=60,m=60,x=66000,t=5,v=10662,en="Lokhtos Darkbargainer",si="Thorium Brotherhood Contract",f=1}
t[7621]={n="A Warning",l=60,m=60,x=11220,t=4,v=1726,c=16,g={0,3326,-2996},e={0,3326,-2996},gn="Eris Havenfire",f=44}
t[7622]={n="The Balance of Light and Shadow",l=60,m=60,x=99500,t=1,v=76419,c=16,g={0,3326,-2996},e={0,3326,-2996},o={0,3342,-3005},gn="Eris Havenfire",f=4}
t[7623]={n="Lord Banehollow",l=58,m=60,x=62000,t=2,v=21973,c=256,g={0,-7649,-631},e={1,5431,-424},gn="Gorzeeki Wildeyes",en="Lord Banehollow",f=4}
t[7624]={n="Ulathek the Traitor",l=58,m=60,x=62000,t=1,v=32847,c=256,p={7623},g={1,5431,-424},e={1,5431,-424},o={1,5277,-702},gn="Lord Banehollow",f=4}
t[7625]={n="Xorothian Stardust",l=60,m=60,x=66000,t=2,v=16606,c=256,p={7624},g={1,5431,-424},e={0,-7649,-631},gn="Lord Banehollow",en="Gorzeeki Wildeyes",f=4}
t[7626]={n="Bell of Dethmoora",l=60,m=60,x=66000,t=1,v=51224,c=256,p={7564},g={0,-7649,-638},e={0,-7649,-631},gn="Mor'zul Bloodbringer",en="Gorzeeki Wildeyes",f=4}
t[7627]={n="Wheel of the Black March",l=60,m=60,x=66000,t=2,v=18612,c=256,p={7564},g={0,-7649,-638},e={0,-7649,-631},o={0,-7085,-914,0,-6750,-844,0,-6738,-611},gn="Mor'zul Bloodbringer",en="Gorzeeki Wildeyes",f=4}
t[7628]={n="Doomsday Candle",l=60,m=60,x=66000,t=5,v=11657,c=256,p={7564},g={0,-7649,-638},e={0,-7649,-631},gn="Mor'zul Bloodbringer",en="Gorzeeki Wildeyes",f=5}
t[7629]={n="Imp Delivery",l=60,m=60,x=66000,t=1,v=30800,c=256,p={7625},g={0,-7649,-631},e={0,-7649,-631},gn="Gorzeeki Wildeyes",f=4}
t[7630]={n="Arcanite",l=60,m=60,x=66000,t=1,v=46200,c=256,pg={7626,7627,7628},g={0,-7649,-631},e={0,-7649,-631},gn="Gorzeeki Wildeyes",f=4}
t[7631]={n="Dreadsteed of Xoroth",l=60,m=60,x=66000,t=2,v=12320,c=256,pg={7629,7630},g={0,-7649,-638},gn="Mor'zul Bloodbringer",en="Dreadsteed Spirit",f=6}
t[7632]={n="The Ancient Leaf",l=60,m=60,x=99500,t=1,v=34367,c=4,e={1,6209,-1107},gn="Majordomo Executus",en="Vartrus the Ancient",si="Ancient Petrified Leaf",f=36}
t[7633]={n="An Introduction",l=60,m=60,x=11220,t=4,v=1726,c=4,p={7632},g={1,6209,-1107},e={1,6209,-1107},gn="Vartrus the Ancient",f=44}
t[7634]={n="Ancient Sinew Wrapped Lamina",l=60,m=60,x=99500,t=3,v=5135,c=4,p={7632},g={1,6209,-1044},e={1,6209,-1044},o={1,2681,-6160,1,2622,-5978},gn="Hastat the Ancient",f=4}
t[7635]={n="A Proper String",l=60,m=60,x=99500,t=5,v=28429,c=4,p={7632},g={1,6278,-1141},e={1,6278,-1141},ga={{1,6278,-1141,"Stoma the Ancient"},{1,6194,-1061,"Stoma the Ancient"}},ea={{1,6278,-1141,"Stoma the Ancient"},{1,6194,-1061,"Stoma the Ancient"}},gn="Stoma the Ancient",f=5}
t[7636]={n="Stave of the Ancients",l=60,m=60,x=99500,t=2,v=6284,c=4,p={7632},g={1,6209,-1107},e={1,6209,-1107},o={0,-8348,-991,1,-7135,-631,1,-6973,-736},gn="Vartrus the Ancient",f=4}
t[7637]={n="Emphasis on Sacrifice",l=60,m=60,x=650,t=3,v=2124,r=5,c=2,p={7638},g={0,-8578,881},e={0,-4612,-909},gn="Lord Grayson Shadowbreaker",en="High Priest Rohan",f=132}
t[7638]={n="Lord Grayson Shadowbreaker",l=60,m=60,x=6500,t=2,v=16254,r=5,c=2,g={0,-8546,846},e={0,-8578,881},gn="Duthorian Rall",en="Lord Grayson Shadowbreaker",f=132}
t[7639]={n="To Show Due Judgment",l=60,m=60,x=6500,t=3,v=5510,r=5,c=2,p={7637},g={0,-4612,-909},e={0,-8578,881},gn="High Priest Rohan",en="Lord Grayson Shadowbreaker",f=132}
t[7640]={n="Exorcising Terrordale",l=60,m=60,x=66000,t=3,v=4068,r=5,c=2,p={7639},g={0,-8578,881},e={0,-8578,881},o={0,2964,-2831,0,2944,-2914,0,3059,-2827},gn="Lord Grayson Shadowbreaker",f=132}
t[7641]={n="The Work of Grimand Elmore",l=60,m=60,x=6500,t=1,v=35688,r=5,c=2,p={7640},g={0,-8578,881},e={0,-8387,685},gn="Lord Grayson Shadowbreaker",en="Grimand Elmore",f=132}
t[7642]={n="Collection of Goods",l=60,m=60,x=1650,t=5,v=11174,r=5,c=2,p={7641},g={0,-8387,685},e={0,-8387,685},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Grimand Elmore",f=133}
t[7643]={n="Ancient Equine Spirit",l=60,m=60,x=49500,t=1,v=40026,r=5,c=2,p={7642},g={0,-8578,881},gn="Lord Grayson Shadowbreaker",en="Ancient Equine Spirit",f=132}
t[7644]={n="Blessed Arcanite Barding",l=60,m=60,x=83000,t=2,v=17249,r=5,c=2,p={7643},e={0,-8578,881},gn="Ancient Equine Spirit",en="Lord Grayson Shadowbreaker",si="Blessed Arcanite Barding",f=164}
t[7645]={n="Manna-Enriched Horse Feed",l=60,m=60,x=0,t=4,v=0,r=5,c=2,g={0,-784,-603},e={0,-784,-603},o={0,2251,-5345},gn="Merideth Carlson",f=132}
t[7646]={n="The Divination Scryer",l=60,m=60,x=33000,t=5,v=2382,r=5,c=2,p={7644},g={0,-8578,881},e={0,-8578,881},o={1,-6333,-1996,1,-6310,-1900,1,-6384,-1872},gn="Lord Grayson Shadowbreaker",f=133}
t[7647]={n="Judgment and Redemption",l=60,m=60,x=99500,t=5,v=33628,r=5,c=2,p={7646},g={0,-8578,881},gn="Lord Grayson Shadowbreaker",en="Darkreaver's Fallen Charger",f=133}
t[7648]={n="Grimand's Finest Work",l=60,m=60,x=66000,t=1,v=74077,r=5,c=2,p={7642},g={0,-8387,685},e={0,-8578,881},gn="Grimand Elmore",en="Lord Grayson Shadowbreaker",f=132}
t[7649]={n="Enchanted Thorium Platemail: Volume I",l=60,m=60,x=66000,t=5,v=10154,en="Lorekeeper Lydros",si="Enchanted Thorium Platemail",sk={164,300},f=97}
t[7650]={n="Enchanted Thorium Platemail: Volume II",l=60,m=60,x=66000,t=5,v=10154,en="Lorekeeper Lydros",si="Enchanted Thorium Platemail",sk={164,300},f=97}
t[7651]={n="Enchanted Thorium Platemail: Volume III",l=60,m=55,x=66000,t=5,v=10154,en="Lorekeeper Lydros",si="Enchanted Thorium Platemail",sk={164,300},f=97}
t[7652]={n="A Blue Light Bargain",l=60,m=50,x=11220,t=4,v=1726,g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=104}
t[7653]={n="Imperial Plate Belt",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7654]={n="Imperial Plate Boots",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7655]={n="Imperial Plate Bracer",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7656]={n="Imperial Plate Chest",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7657]={n="Imperial Plate Helm",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7658]={n="Imperial Plate Leggings",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7659]={n="Imperial Plate Shoulders",l=60,m=50,x=0,t=4,v=0,p={7652},g={1,-7194,-3764},e={1,-7194,-3764},gn="Derotain Mudsipper",sk={164,265},f=64}
t[7667]={n="Material Assistance",l=60,m=58,x=49500,t=5,v=3284,r=8589934770,c=64,g={1,1938,-4223},e={1,1938,-4223},o={1,-6333,-1996,1,-6310,-1900,1,-6384,-1872},gn="Sagorne Creststrider",f=5}
t[7668]={n="The Darkreaver Menace",l=60,m=58,x=99500,t=1,v=61168,r=8589934770,p={7667},ex={8258},g={1,1938,-4223},e={1,1938,-4223},gn="Sagorne Creststrider"}
t[7670]={n="Lord Grayson Shadowbreaker",l=60,m=60,x=6500,t=3,v=1814,r=4294967373,ex={7638},g={0,-4602,-896},e={0,-8578,881},gn="Brandur Ironhammer",en="Lord Grayson Shadowbreaker"}
t[7681]={n="Hunter test quest",l=10,m=10,x=200,t=4,v=31,f=32}
t[7682]={n="Hunter test quest2",l=10,m=10,x=200,t=4,v=31,f=32}
t[7701]={n="WANTED: Overseer Maltorius",l=50,m=45,x=4700,t=2,v=1758,g={0,-6494,-1163},e={0,-6495,-1165},o={0,-6632,-1233},gn="Wanted/Missing/Lost & Found",en="Lookout Captain Lolo Longstriker"}
t[7703]={n="Unfinished Gordok Business",l=60,m=56,x=83000,t=5,v=41839,gn="Captain Kromcrush",f=1}
t[7704]={n="Look at the Size of It!",l=50,m=45,x=4700,t=3,v=723,e={0,-6513,-1179},en="Evonice Sootsmoker",si="Chambermaid Pillaclencher's Pillow",f=32}
t[7721]={n="Fuel for the Zapping",l=48,m=45,x=4400,t=4,v=427,g={1,-4379,2327},e={1,-4379,2327},o={1,-4679,2314,1,-4757,2272,1,-4850,2210},gn="Zorbin Fandazzle",f=16}
t[7722]={n="What the Flux?",l=50,m=45,x=4700,t=2,v=1837,g={0,-6524,-1189},e={0,-6524,-1189},o={0,-6632,-1225},gn="Master Smith Burninate"}
t[7723]={n="Curse These Fat Fingers",l=49,m=45,x=4600,t=2,v=1634,g={0,-6514,-1184},e={0,-6514,-1184},o={0,-6686,-1353,0,-7006,-1133,0,-6786,-1147},gn="Hansel Heavyhands"}
t[7724]={n="Fiery Menace!",l=49,m=45,x=4600,t=2,v=1243,g={0,-6514,-1184},e={0,-6514,-1184},o={0,-6703,-1027,0,-6777,-938,0,-6876,-936},gn="Hansel Heavyhands"}
t[7727]={n="Incendosaurs? Whateverosaur is More Like It",l=49,m=45,x=4600,t=2,v=1275,g={0,-6514,-1184},e={0,-6514,-1184},o={0,-6422,-1376,0,-6536,-1451,0,-6628,-1470},gn="Hansel Heavyhands"}
t[7728]={n="STOLEN: Smithing Tuyere and Lookout's Spyglass",l=48,m=45,x=4400,t=4,v=488,g={0,-6494,-1163},e={0,-6509,-1193},o={0,-6895,-1065,0,-6974,-1501,0,-7020,-1302},gn="Wanted/Missing/Lost & Found",en="Taskmaster Scrange"}
t[7729]={n="JOB OPPORTUNITY: Culling the Competition",l=48,m=45,x=4400,t=3,v=754,g={0,-6494,-1163},e={0,-6509,-1193},o={0,-6561,-1280,0,-6899,-1254,0,-6764,-1123},gn="Wanted/Missing/Lost & Found",en="Taskmaster Scrange"}
t[7730]={n="Zukk'ash Infestation",l=45,m=39,x=3900,t=1,v=2202,r=8589934770,p={2903},g={1,-4334,236},e={1,-4334,236},o={1,-5240,308,1,-5344,295,1,-5340,45},gn="Hadoken Swiftstrider"}
t[7731]={n="Stinglasher",l=47,m=39,x=4200,t=2,v=2002,r=8589934770,p={2903},g={1,-4334,236},e={1,-4334,236},o={1,-5219,91},gn="Hadoken Swiftstrider"}
t[7732]={n="Zukk'ash Report",l=48,m=39,x=4400,t=2,v=1184,r=8589934770,pg={7730,7731},g={1,-4334,236},e={1,1837,-4470},gn="Hadoken Swiftstrider",en="Zilzibin Drumlore"}
t[7733]={n="Improved Quality",l=48,m=40,x=4400,t=3,v=713,r=4294967373,p={2821},g={1,-4345,3313},e={1,-4345,3313},o={1,-3893,1622,1,-3794,1822,1,-3804,1773},gn="Pratt McGrubben"}
t[7734]={n="Improved Quality",l=48,m=40,x=4400,t=3,v=770,r=8589934770,p={2822},g={1,-4355,269},e={1,-4355,269},o={1,-3893,1622,1,-3794,1822,1,-3804,1773},gn="Jangdor Swiftstrider"}
t[7761]={n="Blackhand's Command",l=60,m=55,x=66000,t=5,v=10154,g={0,-7575,-1290},gn="Scarshield Quartermaster",en="Drakkisath's Brand",f=33}
t[7781]={n="The Lord of Blackrock",l=60,m=60,x=99500,t=2,v=21431,r=4294967373,e={0,-8440,329},en="Highlord Bolvar Fordragon",si="Head of Nefarian",f=32}
t[7782]={n="The Lord of Blackrock",l=60,m=60,x=99500,t=1,v=80883,r=4294967373,p={7781},g={0,-8440,329},e={0,-8928,481},gn="Highlord Bolvar Fordragon",en="Field Marshal Stonebridge"}
t[7783]={n="The Lord of Blackrock",l=60,m=60,x=99500,t=2,v=21431,r=8589934770,e={1,1920,-4126},en="Thrall",si="Head of Nefarian",f=32}
t[7784]={n="The Lord of Blackrock",l=60,m=60,x=99500,t=1,v=87653,r=8589934770,p={7783},g={1,1920,-4126},e={1,1566,-4395},ea={{1,1566,-4395,"High Overlord Saurfang"},{1,-6775,815,"High Overlord Saurfang"},{1,-6983,962,"High Overlord Saurfang"}},gn="Thrall",en="High Overlord Saurfang"}
t[7790]={n="River Ends",l=57,m=53,x=10282,t=4,v=1582,g={0,2100,-2598},e={0,2102,-2598},ea={{0,2102,-2598,"Argent Wayfinder"},{0,2746,-2428,"Argent Wayfinder"}},gn="Fallen Skyborne",en="Argent Wayfinder",f=40}
t[7791]={n="A Donation of Wool",l=60,m=12,x=6500,t=3,v=3717,r=4294967373,g={0,-8942,786},e={0,-8942,786},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Clavicus Knavingham"}
t[7792]={n="A Donation of Wool",l=60,m=12,x=6500,t=3,v=3244,r=4294967373,g={1,10076,2261},e={1,10076,2261},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Raedon Duskstriker"}
t[7793]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=3590,r=4294967373,g={0,-8942,786},e={0,-8942,786},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Clavicus Knavingham"}
t[7794]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=3,v=3165,r=4294967373,g={0,-8942,786},e={0,-8942,786},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Clavicus Knavingham"}
t[7795]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=18456,r=4294967373,pg={7791,7793,7794},g={0,-8942,786},e={0,-8942,786},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Clavicus Knavingham",f=1}
t[7797]={n="Dimensional Ripper - Everlook",l=1,m=60,x=57,t=4,v=9,f=40}
t[7798]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=4279,r=4294967373,g={1,10076,2261},e={1,10076,2261},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Raedon Duskstriker"}
t[7799]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=2,v=5924,r=4294967373,g={1,10076,2261},e={1,10076,2261},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Raedon Duskstriker"}
t[7800]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=6582,r=4294967373,pg={7792,7798,7799},g={1,10076,2261},e={1,10076,2261},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Raedon Duskstriker",f=1}
t[7802]={n="A Donation of Wool",l=60,m=12,x=6500,t=2,v=7419,r=4294967373,g={0,-4736,-1055},e={0,-4736,-1055},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Mistina Steelshield"}
t[7803]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=3089,r=4294967373,g={0,-4736,-1055},e={0,-4736,-1055},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Mistina Steelshield"}
t[7804]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=3,v=3165,r=4294967373,g={0,-4736,-1055},e={0,-4736,-1055},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Mistina Steelshield"}
t[7805]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=6582,r=4294967373,pg={7802,7803,7804},g={0,-4736,-1055},e={0,-4736,-1055},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Mistina Steelshield",f=1}
t[7807]={n="A Donation of Wool",l=60,m=12,x=6500,t=2,v=6549,r=4294967373,g={0,-4824,-1299},e={0,-4824,-1299},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Bubulo Acerbus"}
t[7808]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=3209,r=4294967373,g={0,-4824,-1299},e={0,-4824,-1299},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Bubulo Acerbus"}
t[7809]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=3,v=3165,r=4294967373,g={0,-4824,-1299},e={0,-4824,-1299},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Bubulo Acerbus"}
t[7810]={n="Arena Master",l=55,m=1,x=5500,t=4,v=846,e={0,-13184,333},en="Short John Mithril",si="Arena Master",f=32}
t[7811]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=6582,r=4294967373,pg={7807,7808,7809},g={0,-4824,-1299},e={0,-4824,-1299},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Bubulo Acerbus",f=1}
t[7813]={n="A Donation of Wool",l=60,m=12,x=6500,t=3,v=1839,r=8589934770,g={0,1691,186},e={0,1691,186},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Ralston Farnsley"}
t[7814]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=2286,r=8589934770,g={0,1691,186},e={0,1691,186},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Ralston Farnsley"}
t[7815]={n="Snapjaws, Mon!",l=50,m=44,x=4700,t=4,v=387,r=8589934770,g={0,-626,-4668},e={0,-626,-4668},o={0,-60,-4620,0,-199,-4540,0,-298,-4464},gn="Katoom the Angler",f=16}
t[7816]={n="Gammerita, Mon!",l=48,m=44,x=4400,t=2,v=1656,r=8589934770,g={0,-626,-4668},e={0,-626,-4668},o={0,-279,-4570},gn="Katoom the Angler"}
t[7817]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=3,v=3942,r=8589934770,g={0,1691,186},e={0,1691,186},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Ralston Farnsley"}
t[7818]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=6582,r=8589934770,pg={7813,7814,7817},g={0,1691,186},e={0,1691,186},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Ralston Farnsley",f=1}
t[7820]={n="A Donation of Wool",l=60,m=12,x=6500,t=3,v=3244,r=8589934770,g={1,-1147,67},e={1,-1147,67},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Rumstag Proudstrider"}
t[7821]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=4279,r=8589934770,g={1,-1147,67},e={1,-1147,67},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Rumstag Proudstrider"}
t[7822]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=2,v=5924,r=8589934770,g={1,-1147,67},e={1,-1147,67},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Rumstag Proudstrider"}
t[7823]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=31779,r=8589934770,pg={7820,7821,7822},g={1,-1147,67},e={1,-1147,67},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Rumstag Proudstrider",f=1}
t[7824]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=6582,r=8589934770,pg={7826,7827,7831},g={1,1795,-4573},e={1,1795,-4573},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Rashona Straglash",f=1}
t[7826]={n="A Donation of Wool",l=60,m=12,x=6500,t=3,v=3244,r=8589934770,g={1,1795,-4573},e={1,1795,-4573},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Rashona Straglash"}
t[7827]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=4279,r=8589934770,g={1,1795,-4573},e={1,1795,-4573},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Rashona Straglash"}
t[7828]={n="Stalking the Stalkers",l=48,m=44,x=4400,t=3,v=822,r=8589934770,g={0,-575,-4623},e={0,-575,-4623},o={0,70,-4491,0,-127,-4285,0,-76,-4232},gn="Huntsman Markhor"}
t[7829]={n="Hunt the Savages",l=48,m=44,x=4400,t=3,v=898,r=8589934770,g={0,-575,-4623},e={0,-575,-4623},o={0,199,-4035,0,312,-3962,0,94,-3592},gn="Huntsman Markhor"}
t[7830]={n="Avenging the Fallen",l=48,m=44,x=4400,t=2,v=1033,r=8589934770,g={0,-575,-4623},e={0,-575,-4623},o={0,133,-4033,0,200,-3663},gn="Huntsman Markhor"}
t[7831]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=2,v=5924,r=8589934770,g={1,1795,-4573},e={1,1795,-4573},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Rashona Straglash"}
t[7833]={n="A Donation of Wool",l=60,m=12,x=6500,t=3,v=3244,r=8589934770,g={1,1452,-4209},e={1,1452,-4209},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Vehena"}
t[7834]={n="A Donation of Silk",l=60,m=26,x=16500,t=3,v=4279,r=8589934770,g={1,1452,-4209},e={1,1452,-4209},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Vehena"}
t[7835]={n="A Donation of Mageweave",l=60,m=40,x=33000,t=2,v=5924,r=8589934770,g={1,1452,-4209},e={1,1452,-4209},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Vehena"}
t[7836]={n="A Donation of Runecloth",l=60,m=50,x=66000,t=5,v=6582,r=8589934770,pg={7833,7834,7835},g={1,1452,-4209},e={1,1452,-4209},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Vehena",f=1}
t[7839]={n="Vilebranch Hooligans",l=48,m=44,x=4400,t=2,v=962,r=8589934770,g={0,-596,-4560},e={0,-596,-4560},o={0,373,-3789},gn="Smith Slagtree",f=16}
t[7840]={n="Lard Lost His Lunch",l=49,m=44,x=4550,t=3,v=864,r=8589934770,g={0,-622,-4583},e={0,-622,-4583},o={0,409,-4832},gn="Lard"}
t[7841]={n="Message to the Wildhammer",l=48,m=44,x=4400,t=4,v=469,r=8589934770,g={0,-563,-4631},e={0,-563,-4631},o={0,194,-2811,0,290,-2818,0,191,-2726},gn="Otho Moji'ko"}
t[7842]={n="Another Message to the Wildhammer",l=48,m=44,x=5500,t=3,v=827,r=8589934770,p={7841},g={0,-563,-4631},e={0,-563,-4631},o={0,187,-2189,0,-315,-1485,0,-308,-1636},gn="Otho Moji'ko"}
t[7843]={n="The Final Message to the Wildhammer",l=50,m=44,x=6000,t=3,v=685,r=8589934770,p={7842},g={0,-563,-4631},e={0,-563,-4631},o={0,232,-2126},gn="Otho Moji'ko"}
t[7844]={n="Cannibalistic Cousins",l=48,m=44,x=4400,t=3,v=667,r=8589934770,g={0,-542,-4609},e={0,-542,-4609},o={0,-282,-3425,0,330,-4127,0,459,-3633},gn="Mystic Yayo'jin"}
t[7845]={n="Kidnapped Elder Torntusk!",l=51,m=46,x=5047,t=2,v=5484,r=8589934770,g={0,-617,-4586},e={0,-531,-3873},gn="Primal Torntusk",en="Elder Torntusk"}
t[7846]={n="Recover the Key!",l=51,m=46,x=6283,t=2,v=3554,r=8589934770,p={7845},g={0,-531,-3873},e={0,-531,-3873},o={0,-759,-3796},gn="Elder Torntusk",f=16}
t[7847]={n="Return to Primal Torntusk",l=51,m=46,x=5047,t=2,v=3307,r=8589934770,p={7846},g={0,-531,-3873},e={0,-617,-4586},gn="Elder Torntusk",en="Primal Torntusk"}
t[7848]={n="Attunement to the Core",l=60,m=55,x=66000,t=5,v=29552,g={0,-7509,-1040},e={0,-7509,-1040},gn="Lothos Riftwaker",f=1}
t[7849]={n="Separation Anxiety",l=50,m=46,x=6077,t=2,v=1481,r=8589934770,g={0,-575,-4623},e={0,-575,-4623},o={0,-466,-3966,0,-197,-3831},gn="Huntsman Markhor",f=16}
t[7850]={n="Dark Vessels",l=50,m=46,x=5900,t=3,v=823,r=8589934770,g={0,-617,-4586},e={0,-617,-4586},o={0,-399,-4120,0,-250,-4174,0,-384,-4047},gn="Primal Torntusk",f=16}
t[7861]={n="WANTED: Vile Priestess Hexx and Her Minions",l=51,m=46,x=6100,t=4,v=610,r=8589934770,g={0,-561,-4620},e={0,-617,-4586},o={0,-546,-3860,0,-648,-3798,0,-700,-3685},gn="Call to Arms!",en="Primal Torntusk",f=18}
t[7862]={n="Job Opening: Guard Captain of Revantusk Village",l=51,m=46,x=6100,t=4,v=201,r=8589934770,g={0,-561,-4620},e={0,-617,-4586},o={0,-408,-4039,0,-303,-3820,0,-299,-4039},gn="Call to Arms!",en="Primal Torntusk",f=18}
t[7863]={n="Sentinel Basic Care Package",l=34,m=25,x=270,t=4,v=42,r=4294967373,ex={7864,7865},g={1,1450,-1846},e={1,1450,-1846},gn="Illiyana Moonblaze",f=32}
t[7864]={n="Sentinel Standard Care Package",l=44,m=35,x=350,t=4,v=54,r=4294967373,ex={7863,7865},g={1,1450,-1846},e={1,1450,-1846},gn="Illiyana Moonblaze",f=32}
t[7865]={n="Sentinel Advanced Care Package",l=60,m=45,x=6500,t=4,v=1000,r=4294967373,ex={7863,7864},g={1,1450,-1846},e={1,1450,-1846},gn="Illiyana Moonblaze",f=32}
t[7866]={n="Outrider Basic Care Package",l=34,m=25,x=250,t=4,v=38,r=8589934770,ex={7867,7868},g={1,1047,-2104},e={1,1047,-2104},gn="Kelm Hargunth",f=32}
t[7867]={n="Outrider Standard Care Package",l=44,m=35,x=350,t=4,v=54,r=8589934770,ex={7866,7868},g={1,1047,-2104},e={1,1047,-2104},gn="Kelm Hargunth",f=32}
t[7868]={n="Outrider Advanced Care Package",l=60,m=45,x=6500,t=4,v=1000,r=8589934770,ex={7866,7867},g={1,1047,-2104},e={1,1047,-2104},gn="Kelm Hargunth",f=32}
t[7877]={n="The Treasure of the Shen'dralar",l=60,m=56,x=6500,t=5,v=1000,p={7461},gn="Shen'dralar Ancient",en="Treasure of the Shen'dralar",f=33}
t[7905]={n="The Darkmoon Faire",l=60,m=6,x=6500,t=4,v=1383,r=4294967373,g={0,-4983,-964},e={1,-1565,131},ea={{1,-1565,131,"Gelvas Grimegate"},{0,-9534,95,"Gelvas Grimegate"}},gn="Melnan Darkstone",en="Gelvas Grimegate"}
t[7908]={n="Arena Master",l=55,m=1,x=5500,t=4,v=846,f=32}
t[7926]={n="The Darkmoon Faire",l=60,m=6,x=6500,t=4,v=768,r=8589934770,g={1,1651,-4423},e={1,-1565,131},ea={{1,-1565,131,"Gelvas Grimegate"},{0,-9534,95,"Gelvas Grimegate"}},gn="Kruban Darkblade",en="Gelvas Grimegate"}
t[7961]={n="Waskily Wabbits!",l=1,m=1,x=0,t=4,v=0,f=32}
t[7962]={n="Wabbit Pelts",l=1,m=1,x=100,t=4,v=15,f=32}
t[8001]={n="Zombie Cleansing",l=3,m=1,x=184,t=3,v=28,f=40}
t[8021]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Bethina",f=32}
t[8022]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Antonia Dart",f=32}
t[8023]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Rygal Rocknell",f=32}
t[8024]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Hovrak Gutrender",f=32}
t[8025]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Tresa MacGregor",f=32}
t[8026]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Nyx Bloodrage",f=32}
t[8041]={n="Strength of Mount Mugamba",l=60,m=60,x=66000,t=2,v=16490,c=1,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=36}
t[8042]={n="Strength of Mount Mugamba",l=60,m=60,x=66000,t=1,v=51480,c=1,p={8041},g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=4}
t[8043]={n="Strength of Mount Mugamba",l=60,m=60,x=66000,t=1,v=46200,c=1,p={8042},g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=4}
t[8044]={n="The Rage of Mugamba",l=60,m=60,x=66000,t=1,v=33000,c=1,p={8043},g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=4}
t[8045]={n="The Heathen's Brand",l=60,m=60,x=66000,t=2,v=16490,r=4294967373,c=2,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=36}
t[8046]={n="The Heathen's Brand",l=60,m=60,x=66000,t=1,v=51480,r=4294967373,c=2,p={8045},g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=4}
t[8047]={n="The Heathen's Brand",l=60,m=60,x=66000,t=1,v=46200,r=4294967373,c=2,p={8046},g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=4}
t[8048]={n="The Hero's Brand",l=60,m=60,x=66000,t=1,v=33000,r=4294967373,c=2,p={8047},g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=4}
t[8049]={n="The Eye of Zuldazar",l=60,m=60,x=66000,t=2,v=16490,c=16,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=36}
t[8050]={n="The Eye of Zuldazar",l=60,m=60,x=66000,t=1,v=51480,c=16,p={8049},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8051]={n="The Eye of Zuldazar",l=60,m=60,x=66000,t=1,v=46200,c=16,p={8050},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8052]={n="The All-Seeing Eye of Zuldazar",l=60,m=60,x=66000,t=1,v=33000,c=16,p={8051},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8053]={n="Paragons of Power: The Freethinker's Armguards",l=61,m=60,x=66000,t=5,v=11891,c=2,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=5}
t[8054]={n="Paragons of Power: The Freethinker's Belt",l=61,m=60,x=66000,t=5,v=11891,c=2,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=5}
t[8055]={n="Paragons of Power: The Freethinker's Breastplate",l=61,m=60,x=66000,t=5,v=11823,c=2,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=5}
t[8056]={n="Paragons of Power: The Augur's Bracers",l=60,m=60,x=66000,t=5,v=11891,c=64,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=5}
t[8057]={n="Paragons of Power: The Haruspex's Bracers",l=60,m=60,x=66000,t=5,v=11891,c=1024,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=5}
t[8058]={n="Paragons of Power: The Vindicator's Armguards",l=60,m=60,x=66000,t=5,v=11891,c=1,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=5}
t[8059]={n="Paragons of Power: The Demoniac's Wraps",l=60,m=60,x=66000,t=5,v=11891,c=256,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8060]={n="Paragons of Power: The Illusionist's Wraps",l=60,m=60,x=66000,t=5,v=11891,c=128,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8061]={n="Paragons of Power: The Confessor's Wraps",l=60,m=60,x=66000,t=5,v=11891,c=16,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8062]={n="Paragons of Power: The Predator's Bracers",l=60,m=60,x=66000,t=5,v=11891,c=4,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=5}
t[8063]={n="Paragons of Power: The Madcap's Bracers",l=60,m=60,x=66000,t=5,v=11891,c=8,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=5}
t[8064]={n="Paragons of Power: The Haruspex's Belt",l=60,m=60,x=66000,t=5,v=11891,c=1024,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=5}
t[8065]={n="Paragons of Power: The Haruspex's Tunic",l=60,m=60,x=66000,t=5,v=11823,c=1024,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=5}
t[8066]={n="Paragons of Power: The Predator's Belt",l=60,m=60,x=66000,t=5,v=11891,c=4,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=5}
t[8067]={n="Paragons of Power: The Predator's Mantle",l=60,m=60,x=66000,t=5,v=11823,c=4,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=5}
t[8068]={n="Paragons of Power: The Illusionist's Mantle",l=60,m=60,x=66000,t=5,v=11891,c=128,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8069]={n="Paragons of Power: The Illusionist's Robes",l=60,m=60,x=66000,t=5,v=11823,c=128,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8070]={n="Paragons of Power: The Confessor's Bindings",l=60,m=60,x=66000,t=5,v=11891,c=16,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8071]={n="Paragons of Power: The Confessor's Mantle",l=60,m=60,x=66000,t=5,v=11823,c=16,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8072]={n="Paragons of Power: The Madcap's Mantle",l=60,m=60,x=66000,t=5,v=11891,c=8,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=5}
t[8073]={n="Paragons of Power: The Madcap's Tunic",l=60,m=60,x=66000,t=5,v=11823,c=8,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=5}
t[8074]={n="Paragons of Power: The Augur's Belt",l=60,m=60,x=66000,t=5,v=11891,c=64,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=5}
t[8075]={n="Paragons of Power: The Augur's Hauberk",l=60,m=60,x=66000,t=5,v=11823,c=64,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=5}
t[8076]={n="Paragons of Power: The Demoniac's Mantle",l=60,m=60,x=66000,t=5,v=11891,c=256,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8077]={n="Paragons of Power: The Demoniac's Robes",l=60,m=60,x=66000,t=5,v=11823,c=256,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=5}
t[8078]={n="Paragons of Power: The Vindicator's Belt",l=60,m=60,x=66000,t=5,v=11891,c=1,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=5}
t[8079]={n="Paragons of Power: The Vindicator's Breastplate",l=60,m=60,x=66000,t=5,v=11823,c=1,g={0,-11783,1244},e={0,-11783,1244},gn="Jin'rokh the Breaker",f=5}
t[8080]={n="Arathi Basin Resources!",l=55,m=50,x=56500,t=1,v=28250,r=4294967373,g={0,-1220,-2518},e={0,-1220,-2518},gn="Sergeant Maclear"}
t[8101]={n="The Pebble of Kajaro",l=60,m=60,x=66000,t=2,v=16490,c=128,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=36}
t[8102]={n="The Pebble of Kajaro",l=60,m=60,x=66000,t=1,v=51480,c=128,p={8101},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8103]={n="The Pebble of Kajaro",l=60,m=60,x=66000,t=1,v=46200,c=128,p={8102},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8104]={n="The Jewel of Kajaro",l=60,m=60,x=66000,t=1,v=33000,c=128,p={8103},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8105]={n="The Battle for Arathi Basin!",l=55,m=50,x=56500,t=2,v=8071,r=4294967373,ex={8120,8166,8167,8168,8169,8170,8171},g={0,-1224,-2516},e={0,-1224,-2516},gn="Field Marshal Oslight"}
t[8106]={n="Kezan's Taint",l=60,m=60,x=66000,t=2,v=16490,c=256,g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=36}
t[8107]={n="Kezan's Taint",l=60,m=60,x=66000,t=1,v=51480,c=256,p={8106},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8108]={n="Kezan's Taint",l=60,m=60,x=66000,t=1,v=46200,c=256,p={8107},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8109]={n="Kezan's Unstoppable Taint",l=60,m=60,x=66000,t=1,v=33000,c=256,p={8108},g={0,-11854,1242},e={0,-11854,1242},gn="Al'tabim the All-Seeing",f=4}
t[8110]={n="Enchanted South Seas Kelp",l=60,m=60,x=66000,t=2,v=16490,c=1024,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=36}
t[8111]={n="Enchanted South Seas Kelp",l=60,m=60,x=66000,t=1,v=51480,c=1024,p={8110},g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=4}
t[8112]={n="Enchanted South Seas Kelp",l=60,m=60,x=66000,t=1,v=46200,c=1024,p={8111},g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=4}
t[8113]={n="Pristine Enchanted South Seas Kelp",l=60,m=60,x=66000,t=1,v=33000,c=1024,p={8112},g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=4}
t[8114]={n="Control Four Bases",l=60,m=60,x=99500,t=1,v=78255,r=4294967373,g={0,-1224,-2516},e={0,-1224,-2516},o={0,-1221,-2523},gn="Field Marshal Oslight"}
t[8115]={n="Control Five Bases",l=60,m=60,x=99500,t=1,v=78255,r=4294967373,g={0,-1224,-2516},e={0,-1224,-2516},o={0,-1221,-2523},gn="Field Marshal Oslight"}
t[8116]={n="Vision of Voodress",l=60,m=60,x=66000,t=2,v=16490,r=8589934770,c=64,g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=36}
t[8117]={n="Vision of Voodress",l=60,m=60,x=66000,t=1,v=51480,r=8589934770,c=64,p={8116},g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=4}
t[8118]={n="Vision of Voodress",l=60,m=60,x=66000,t=1,v=46200,r=8589934770,c=64,p={8117},g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=4}
t[8119]={n="The Unmarred Vision of Voodress",l=60,m=60,x=66000,t=1,v=33000,r=8589934770,c=64,p={8118},g={0,-11850,1245},e={0,-11850,1245},gn="Maywiki of Zuldazar",f=4}
t[8120]={n="The Battle for Arathi Basin!",l=55,m=50,x=56500,t=2,v=8071,r=8589934770,ex={8105,8166,8167,8168,8169,8170,8171},g={0,-847,-3504},e={0,-847,-3504},gn="Deathmaster Dwire"}
t[8121]={n="Take Four Bases",l=60,m=60,x=99500,t=1,v=76648,r=8589934770,g={0,-847,-3504},e={0,-847,-3504},o={0,-841,-3520,0,1168,1783,1,1628,-4383},gn="Deathmaster Dwire"}
t[8122]={n="Take Five Bases",l=60,m=60,x=99500,t=1,v=76648,r=8589934770,g={0,-847,-3504},e={0,-847,-3504},o={0,-841,-3520,0,1168,1783,1,1628,-4383},gn="Deathmaster Dwire"}
t[8123]={n="Cut Arathor Supply Lines",l=55,m=50,x=56500,t=1,v=28250,r=8589934770,g={0,-848,-3511},e={0,-848,-3511},gn="Deathstalker Mortis"}
t[8141]={n="Zandalarian Shadow Talisman",l=60,m=60,x=66000,t=2,v=16490,c=8,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=36}
t[8142]={n="Zandalarian Shadow Talisman",l=60,m=60,x=66000,t=1,v=51480,c=8,p={8141},g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=4}
t[8143]={n="Zandalarian Shadow Talisman",l=60,m=60,x=66000,t=1,v=46200,c=8,p={8142},g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=4}
t[8144]={n="Zandalarian Shadow Mastery Talisman",l=60,m=60,x=66000,t=1,v=33000,c=8,p={8143},g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=4}
t[8145]={n="The Maelstrom's Tendril",l=60,m=60,x=66000,t=2,v=16490,c=4,g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=36}
t[8146]={n="The Maelstrom's Tendril",l=60,m=60,x=66000,t=1,v=51480,c=4,p={8145},g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=4}
t[8147]={n="The Maelstrom's Tendril",l=60,m=60,x=66000,t=1,v=46200,c=4,p={8146},g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=4}
t[8148]={n="Maelstrom's Wrath",l=60,m=60,x=66000,t=1,v=33000,c=4,p={8147},g={0,-11752,1322},e={0,-11752,1322},gn="Falthir the Sightless",f=4}
t[8151]={n="The Hunter's Charm",l=52,m=50,x=2000,t=4,v=1334,c=4,g={1,-1475,-81},e={1,3901,-5427},ga={{1,-1475,-81,"Holt Thunderhorn"},{1,2101,-4607,"Ormak Grimshot"},{1,10187,2492,"Dorion"},{0,-5010,-1274,"Olmin Burningbeard"},{0,-8410,549,"Ulfir Ironbeard"}},gn="Holt Thunderhorn",en="Ogtinc",f=4}
t[8153]={n="Courser Antlers",l=52,m=50,x=20500,t=2,v=2987,c=4,p={8151},g={1,3901,-5427},e={1,3901,-5427},o={1,2561,-5596,1,3102,-5107,1,4616,-6173},gn="Ogtinc",f=4}
t[8154]={n="Arathi Basin Resources!",l=45,m=40,x=3900,t=1,v=1950,r=4294967373,g={0,-1220,-2518},e={0,-1220,-2518},gn="Sergeant Maclear"}
t[8155]={n="Arathi Basin Resources!",l=25,m=20,x=2000,t=1,v=1000,r=4294967373,g={0,-1220,-2518},e={0,-1220,-2518},gn="Sergeant Maclear"}
t[8156]={n="Arathi Basin Resources!",l=35,m=30,x=2800,t=1,v=1400,r=4294967373,g={0,-1220,-2518},e={0,-1220,-2518},gn="Sergeant Maclear"}
t[8160]={n="Cut Arathor Supply Lines",l=45,m=40,x=3900,t=1,v=1950,r=8589934770,g={0,-848,-3511},e={0,-848,-3511},gn="Deathstalker Mortis"}
t[8161]={n="Cut Arathor Supply Lines",l=35,m=30,x=2800,t=1,v=1400,r=8589934770,g={0,-848,-3511},e={0,-848,-3511},gn="Deathstalker Mortis"}
t[8162]={n="Cut Arathor Supply Lines",l=25,m=20,x=2000,t=1,v=1000,r=8589934770,g={0,-848,-3511},e={0,-848,-3511},gn="Deathstalker Mortis"}
t[8166]={n="The Battle for Arathi Basin!",l=45,m=40,x=3900,t=3,v=557,r=4294967373,ex={8105,8120,8167,8168,8169,8170,8171},g={0,-1224,-2516},e={0,-1224,-2516},gn="Field Marshal Oslight"}
t[8167]={n="The Battle for Arathi Basin!",l=35,m=30,x=2800,t=3,v=400,r=4294967373,ex={8105,8120,8166,8168,8169,8170,8171},g={0,-1224,-2516},e={0,-1224,-2516},gn="Field Marshal Oslight"}
t[8168]={n="The Battle for Arathi Basin!",l=25,m=20,x=2000,t=3,v=286,r=4294967373,ex={8105,8120,8166,8167,8169,8170,8171},g={0,-1224,-2516},e={0,-1224,-2516},gn="Field Marshal Oslight"}
t[8169]={n="The Battle for Arathi Basin!",l=45,m=40,x=3900,t=3,v=557,r=8589934770,ex={8105,8120,8166,8167,8168,8170,8171},g={0,-847,-3504},e={0,-847,-3504},gn="Deathmaster Dwire"}
t[8170]={n="The Battle for Arathi Basin!",l=35,m=30,x=2800,t=3,v=400,r=8589934770,ex={8105,8120,8166,8167,8168,8169,8171},g={0,-847,-3504},e={0,-847,-3504},gn="Deathmaster Dwire"}
t[8171]={n="The Battle for Arathi Basin!",l=25,m=20,x=2000,t=3,v=286,r=8589934770,ex={8105,8120,8166,8167,8168,8169,8170},g={0,-847,-3504},e={0,-847,-3504},gn="Deathmaster Dwire"}
t[8181]={n="Confront Yeh'kinya",l=58,m=40,x=62000,t=1,v=132267,p={4788},g={1,-6980,-4834},e={1,-6903,-4841},gn="Prospector Ironboot",en="Yeh'kinya"}
t[8182]={n="The Hand of Rastakhan",l=58,m=40,x=93000,t=2,v=19787,p={8181},g={1,-6980,-4834},e={0,-11812,1261},gn="Prospector Ironboot",en="Molthor"}
t[8183]={n="The Heart of Hakkar",l=60,m=58,x=99500,t=2,v=15308,e={0,-11812,1261},en="Molthor",si="Heart of Hakkar",f=32}
t[8201]={n="A Collection of Heads",l=60,m=58,x=99500,t=1,v=49750,g={0,-11828,1247},e={0,-11828,1247},gn="Exzhal"}
t[8227]={n="Nat's Measuring Tape",l=60,m=58,x=6500,t=4,v=1000,e={1,-4132,-4049},gn="Battered Tackle Box",en="Nat Pagle",si="Nat's Measuring Tape",f=32}
t[8231]={n="Wavethrashing",l=52,m=50,x=20500,t=2,v=2789,c=4,p={8153},g={1,3901,-5427},e={1,3901,-5427},o={1,2061,-6516,1,4267,-7870,1,4368,-7768},gn="Ogtinc",f=4}
t[8232]={n="The Green Drake",l=52,m=50,x=25500,t=5,v=15676,c=4,p={8231},g={1,3901,-5427},e={1,3901,-5427},gn="Ogtinc",f=5}
t[8233]={n="A Simple Request",l=52,m=50,x=2000,t=4,v=1131,c=8,g={0,-8752,378},e={0,28,-1625},ga={{0,-8752,378,"Osborne the Night Man"},{1,1763,-4296,"Ormok"},{1,10084,2547,"Syurna"},{0,1420,56,"Miles Dexter"},{0,-4648,-1124,"Hulfdan Blackbeard"}},gn="Osborne the Night Man",en="Lord Jorach Ravenholdt",f=4}
t[8234]={n="Sealed Azure Bag",l=52,m=50,x=20500,t=3,v=1447,c=8,p={8233},g={0,28,-1625},e={1,3982,-4760},o={1,4596,-5582,1,4298,-5715,1,4642,-5372},gn="Lord Jorach Ravenholdt",en="Archmage Xylem",f=4}
t[8235]={n="Encoded Fragments",l=52,m=50,x=20500,t=2,v=9496,c=8,p={8234},g={1,3982,-4760},e={1,3982,-4760},o={1,4286,-6925,1,4404,-6777,1,3687,-4870},gn="Archmage Xylem",f=4}
t[8236]={n="The Azure Key",l=52,m=50,x=25500,t=5,v=4376,c=8,p={8235},g={1,3982,-4760},e={0,28,-1625},gn="Archmage Xylem",en="Lord Jorach Ravenholdt",f=5}
t[8237]={n="REUSE",l=50,m=50,x=8250,t=2,v=1269,f=40}
t[8240]={n="A Bijou for Zanza",l=60,m=58,x=66000,t=2,v=10154,g={0,-11842,1296},e={0,-11842,1296},gn="Vinchaxa",f=32}
t[8250]={n="Magecraft",l=52,m=50,x=2000,t=4,v=426,c=128,g={0,-9013,867},e={1,3648,-4703},ga={{0,-9013,867,"Maginor Dumas"},{1,-951,279,"Archmage Shymm"},{0,1791,53,"Pierce Shackleton"},{1,1467,-4230,"Uthel'nay"},{0,-4614,-928,"Dink"}},gn="Maginor Dumas",en="Sanath Lim-yo",f=4}
t[8251]={n="Magic Dust",l=52,m=50,x=20500,t=2,v=5779,c=128,g={1,3982,-4760},e={1,3982,-4760},o={1,4376,-6165,1,4372,-6098,1,4376,-6264},gn="Archmage Xylem",f=4}
t[8252]={n="The Siren's Coral",l=52,m=50,x=20500,t=2,v=9340,c=128,p={8251},g={1,3982,-4760},e={1,3982,-4760},o={1,3656,-5339,1,3526,-5348,1,3666,-5220},gn="Archmage Xylem",f=4}
t[8253]={n="Destroy Morphaz",l=52,m=50,x=25500,t=5,v=15676,c=128,p={8252},g={1,3982,-4760},e={1,3982,-4760},gn="Archmage Xylem",f=5}
t[8254]={n="Cenarion Aid",l=52,m=50,x=2000,t=4,v=1346,c=16,g={1,-1007,260},e={1,3901,-5427},ga={{1,-1007,260,"Malakai Cross"},{0,-8520,863,"Brother Joshua"},{1,1452,-4180,"Ur'kyo"},{0,-4612,-909,"High Priest Rohan"},{1,9667,2533,"Astarii Starseeker"},{0,1761,403,"Aelthalyste"}},gn="Malakai Cross",en="Ogtinc",f=4}
t[8255]={n="Of Coursers We Know",l=52,m=50,x=20500,t=2,v=7898,c=16,p={8254},g={1,3901,-5427},e={1,3901,-5427},o={1,2561,-5596,1,3102,-5107,1,4616,-6173},gn="Ogtinc",f=4}
t[8256]={n="The Ichor of Undeath",l=52,m=50,x=20500,t=3,v=1724,c=16,p={8255},g={1,3901,-5427},e={1,3901,-5427},o={1,5207,-1719,1,5108,-1715,1,4888,-1622},gn="Ogtinc",f=4}
t[8257]={n="Blood of Morphaz",l=52,m=50,x=25500,t=5,v=3391,c=16,p={8256},g={1,3901,-5427},e={1,3986,-1303},gn="Ogtinc",en="Greta Mosshoof",f=5}
t[8258]={n="The Darkreaver Menace",l=60,m=60,x=99500,t=1,v=61168,r=8589934770,c=64,p={7667},ex={7668},g={1,1938,-4223},e={1,1938,-4223},gn="Sagorne Creststrider",f=4}
t[8259]={n="A More Fitting Reward",l=60,m=55,x=0,t=4,v=0,g={1,1938,-4223},e={1,1938,-4223},gn="Sagorne Creststrider",f=32}
t[8260]={n="Arathor Basic Care Package",l=34,m=25,x=270,t=4,v=42,r=4294967373,ex={8261,8262},g={0,-1218,-2522},e={0,-1218,-2522},gn="Samuel Hawke",f=32}
t[8261]={n="Arathor Standard Care Package",l=44,m=35,x=380,t=4,v=58,r=4294967373,ex={8260,8262},g={0,-1218,-2522},e={0,-1218,-2522},gn="Samuel Hawke",f=32}
t[8262]={n="Arathor Advanced Care Package",l=60,m=45,x=6500,t=4,v=1000,r=4294967373,ex={8260,8261},g={0,-1218,-2522},e={0,-1218,-2522},gn="Samuel Hawke",f=32}
t[8263]={n="Defiler's Basic Care Package",l=34,m=25,x=250,t=4,v=38,r=8589934770,ex={8264,8265},g={0,-846,-3508},e={0,-846,-3508},gn="Rutherford Twing",f=32}
t[8264]={n="Defiler's Standard Care Package",l=44,m=35,x=350,t=4,v=54,r=8589934770,ex={8263,8265},g={0,-846,-3508},e={0,-846,-3508},gn="Rutherford Twing",f=32}
t[8265]={n="Defiler's Advanced Care Package",l=60,m=45,x=6500,t=4,v=1000,r=8589934770,ex={8263,8264},g={0,-846,-3508},e={0,-846,-3508},gn="Rutherford Twing",f=32}
t[8266]={n="Ribbons of Sacrifice",l=39,m=10,x=6500,t=1,v=3250,r=8589934770,g={1,1448,-1867},e={1,1448,-1867},gn="Sentinel Farsong"}
t[8267]={n="Ribbons of Sacrifice",l=60,m=40,x=11220,t=3,v=5610,r=8589934770,g={1,1044,-2099},e={1,1044,-2099},gn="Captain Shatterskull",f=8}
t[8268]={n="Ribbons of Sacrifice",l=39,m=10,x=6500,t=1,v=3250,r=4294967373,g={1,1044,-2099},e={1,1044,-2099},gn="Captain Shatterskull"}
t[8269]={n="Ribbons of Sacrifice",l=60,m=40,x=11220,t=3,v=5610,r=4294967373,g={1,1448,-1867},e={1,1448,-1867},gn="Sentinel Farsong",f=8}
t[8271]={n="Hero of the Stormpike",l=60,m=51,x=6500,t=4,v=1000,r=4294967373,p={7141},g={0,15,-355},e={0,15,-355},ga={{0,15,-355,"Prospector Stonehewer"},{30,704,-23,"Prospector Stonehewer"}},ea={{0,15,-355,"Prospector Stonehewer"},{30,704,-23,"Prospector Stonehewer"}},gn="Prospector Stonehewer",f=32}
t[8272]={n="Hero of the Frostwolf",l=60,m=51,x=6500,t=4,v=1000,r=8589934770,p={7142},g={0,371,-1004},e={0,371,-1004},gn="Voggah Deathgrip",f=32}
t[8273]={n="Oran's Gratitude",l=47,m=42,x=4200,t=3,v=646,r=8589934770,p={2782},g={0,1668,172},e={0,1668,172},gn="Oran Snakewrithe",f=32}
t[8274]={n="Test Kill Quest",l=5,m=1,x=330,t=3,v=51,f=40}
t[8275]={n="Taking Back Silithus",l=55,m=54,x=28000,t=1,v=12809,r=4294967373,g={0,-4819,-1176},e={1,-6848,756},gn="Cenarion Emissary Jademoon",en="Windcaller Proudhorn"}
t[8276]={n="Taking Back Silithus",l=55,m=54,x=28000,t=2,v=4103,r=8589934770,g={1,1659,-4349},e={1,-6848,756},gn="Cenarion Emissary Blackhoof",en="Windcaller Proudhorn"}
t[8277]={n="Deadly Desert Venom",l=55,m=54,x=56500,t=1,v=16419,g={1,-6856,740},e={1,-6856,740},o={1,-6671,309,1,-6642,1378,1,-6588,276},gn="Beetix Ficklespragg"}
t[8278]={n="Noggle's Last Hope",l=57,m=54,x=60000,t=2,v=11072,p={8277},g={1,-6856,740},e={1,-6856,740},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Beetix Ficklespragg"}
t[8279]={n="The Twilight Lexicon",l=60,m=54,x=83000,t=2,v=15124,p={8285},g={1,-7579,197},e={1,-7579,197},o={1,-7958,1978,1,-6932,1122,1,-6809,1620},gn="Hermit Ortell"}
t[8280]={n="Securing the Supply Lines",l=55,m=54,x=56500,t=1,v=22440,p={8275,8276},g={1,-6848,756},e={1,-6848,756},o={1,-6680,638,1,-6284,540,1,-6419,673},gn="Windcaller Proudhorn"}
t[8281]={n="Stepping Up Security",l=57,m=54,x=60000,t=2,v=14089,p={8280},g={1,-6848,756},e={1,-6848,756},o={1,-6993,1494,1,-7138,1140,1,-7277,856},gn="Windcaller Proudhorn"}
t[8282]={n="Noggle's Lost Satchel",l=58,m=54,x=62000,t=2,v=10668,p={8278},g={1,-6853,739},e={1,-6853,739},o={1,-8081,985},gn="Noggle Ficklespragg"}
t[8283]={n="Wanted - Deathclasp, Terror of the Sands",l=59,m=54,x=80500,t=2,v=13367,g={1,-6847,749},e={1,-6740,770},o={1,-8103,968},gn="Wanted Poster: Deathclasp",en="Vish Kozus"}
t[8284]={n="The Twilight Mystery",l=58,m=54,x=62000,t=2,v=21854,g={1,-6826,807},e={1,-6826,807},o={1,-6186,1750,1,-6298,1746,1,-6195,1820},gn="Geologist Larksbane"}
t[8285]={n="The Deserter",l=59,m=54,x=48000,t=1,v=54129,p={8284},g={1,-6826,807},e={1,-7579,197},gn="Geologist Larksbane",en="Hermit Ortell"}
t[8286]={n="What Tomorrow Brings",l=60,m=60,x=66000,t=3,v=4609,g={1,-6805,815},e={1,-6805,815},o={1,-8176,-4718,1,-8193,-4676},gn="Baristolth of the Shifting Sands",f=2}
t[8287]={n="A Terrible Purpose",l=60,m=54,x=66000,t=1,v=33290,p={8279},g={1,-7579,197},e={1,-6752,824},gn="Hermit Ortell",en="Commander Mar'alith"}
t[8288]={n="Only One May Rise",l=60,m=60,x=66000,t=5,v=42442,p={8286},g={1,-6805,815},e={1,-6805,815},gn="Baristolth of the Shifting Sands",f=1}
t[8296]={n="Mark of Honor",l=15,m=10,x=1320,t=1,v=660,r=8589934770,g={1,1448,-1867},e={1,1448,-1867},gn="Sentinel Farsong",f=8}
t[8297]={n="Arathi Basin Resources!",l=60,m=60,x=66000,t=1,v=33000,r=4294967373,g={0,-1220,-2518},e={0,-1220,-2518},gn="Sergeant Maclear"}
t[8299]={n="Cut Arathor Supply Lines",l=60,m=60,x=66000,t=1,v=33000,r=8589934770,g={0,-848,-3511},e={0,-848,-3511},gn="Deathstalker Mortis"}
t[8301]={n="The Path of the Righteous",l=60,m=60,x=66000,t=1,v=25131,p={8288},g={1,-6805,815},e={1,-6805,815},o={1,-6785,1248,1,-7747,418,1,-7979,420},gn="Baristolth of the Shifting Sands"}
t[8303]={n="Anachronos",l=60,m=60,x=11220,t=3,v=2416,p={8301},g={1,-6805,815},e={1,-8176,-4718},gn="Baristolth of the Shifting Sands",en="Anachronos",f=8}
t[8304]={n="Dearest Natalia",l=60,m=58,x=66000,t=2,v=24416,g={1,-6752,824},e={1,-6752,824},o={1,-8018,1108},gn="Commander Mar'alith"}
t[8305]={n="Long Forgotten Memories",l=60,m=60,x=6600,t=3,v=2592,p={8303},g={1,-8176,-4718},e={1,-8029,1539},gn="Anachronos",en="Crystalline Tear"}
t[8306]={n="Into The Maw of Madness",l=60,m=58,x=99500,t=2,v=10468,p={8304},g={1,-6752,824},e={1,-6752,824},o={1,-8326,728},gn="Commander Mar'alith",f=2}
t[8307]={n="Desert Recipe",l=57,m=54,x=30000,t=1,v=48050,g={1,-6868,730},e={1,-7011,1216},gn="Calandrath",en="Sandy Cookbook",sk={185,285},f=64}
t[8308]={n="Brann Bronzebeard's Lost Letter",l=60,m=58,x=83000,t=2,v=12769,e={1,-8013,1100},en="Rutgar Glyphshaper",si="Brann Bronzebeard's Lost Letter",f=32}
t[8309]={n="Glyph Chasing",l=60,m=58,x=83000,t=2,v=9360,p={8304},g={1,-8013,1100},e={1,-8013,1100},o={1,-7410,1239,1,-6580,766,1,-8323,726},gn="Rutgar Glyphshaper"}
t[8310]={n="Breaking the Code",l=60,m=58,x=83000,t=2,v=13653,p={8304},g={1,-8022,1116},e={1,-8022,1116},o={1,-7404,1258,1,-7368,1618,1,-7614,1747},gn="Frankal Stonebridge"}
t[8313]={n="Sharing the Knowledge",l=57,m=54,x=60000,t=1,v=58837,p={8307},g={1,-7011,1216},e={1,-6868,730},gn="Sandy Cookbook",en="Calandrath",sk={185,285},f=64}
t[8314]={n="Unraveling the Mystery",l=60,m=58,x=49500,t=1,v=73122,pg={8309,8310},g={1,-8013,1100},e={1,-6826,807},gn="Rutgar Glyphshaper",en="Geologist Larksbane"}
t[8315]={n="The Calling",l=60,m=58,x=99500,t=1,v=69278,p={8314},g={1,-6826,807},e={1,-6826,807},o={1,-7308,838,1,-7224,883},gn="Geologist Larksbane"}
t[8316]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,c=1,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8317]={n="Kitchen Assistance",l=57,m=54,x=30000,t=2,v=15000,p={8313},g={1,-6868,730},e={1,-6868,730},gn="Calandrath",sk={185,285},f=64}
t[8318]={n="Secret Communication",l=60,m=57,x=66000,t=2,v=16386,g={1,-6836,846},e={1,-6836,846},o={1,-6884,1685,1,-7612,1620,1,-7553,1742},gn="Bor Wildmane"}
t[8320]={n="Twilight Geolords",l=60,m=60,x=66000,t=2,v=23292,g={1,-6838,844},e={1,-6838,844},o={1,-7014,1133,1,-7869,1867,1,-6779,1650},gn="Huum Wildmane"}
t[8321]={n="Vyral the Vile",l=60,m=60,x=66000,t=2,v=13137,p={8320},g={1,-6838,844},e={1,-6838,844},o={1,-6320,16},gn="Huum Wildmane"}
t[8323]={n="True Believers",l=59,m=54,x=64000,t=2,v=11241,p={8279},g={1,-7579,197},e={1,-7579,197},o={1,-6884,1685,1,-7612,1620,1,-7553,1742},gn="Hermit Ortell"}
t[8331]={n="Aurel Goldleaf",l=60,m=60,x=6500,t=1,v=70043,g={1,-6838,844},e={1,-6845,728},gn="Huum Wildmane",en="Aurel Goldleaf"}
t[8332]={n="Dukes of the Council",l=60,m=60,x=66000,t=1,v=29345,p={8331},g={1,-6845,728},e={1,-6845,728},o={1,-7961,1824,1,-7842,1903,1,-6943,1179},gn="Aurel Goldleaf"}
t[8341]={n="Lords of the Council",l=60,m=60,x=66000,t=1,v=30356,p={8343},g={1,-6845,728},e={1,-6845,728},o={1,-6999,1228,1,-6716,1677,1,-7928,1938},gn="Aurel Goldleaf"}
t[8343]={n="Goldleaf's Discovery",l=60,m=60,x=6500,t=1,v=74971,g={1,-6838,844},e={1,-6845,728},gn="Huum Wildmane",en="Aurel Goldleaf"}
t[8348]={n="Signet of the Dukes",l=60,m=60,x=83000,t=1,v=29513,p={8332},g={1,-6836,846},e={1,-6836,846},o={1,-6999,1228,1,-6716,1677,1,-7928,1938},gn="Bor Wildmane"}
t[8349]={n="Bor Wildmane",l=60,m=60,x=6500,t=1,v=52933,p={8332},g={1,-6845,728},e={1,-6836,846},gn="Aurel Goldleaf",en="Bor Wildmane"}
t[8351]={n="Bor Wishes to Speak",l=60,m=60,x=6500,t=1,v=61733,p={8341},g={1,-6845,728},e={1,-6836,846},gn="Aurel Goldleaf",en="Bor Wildmane"}
t[8352]={n="Scepter of the Council",l=60,m=60,x=99500,t=1,v=37661,p={8341},g={1,-6836,846},e={1,-6836,846},o={1,-7006,1158,1,-6748,1646,1,-7898,1890},gn="Bor Wildmane"}
t[8361]={n="Abyssal Contacts",l=60,m=60,x=66000,t=1,v=25119,g={1,-6836,846},e={1,-6836,846},o={1,-7961,1824,1,-7842,1903,1,-6943,1179},gn="Bor Wildmane"}
t[8365]={n="Pirate Hats Ahoy!",l=45,m=40,x=3900,t=3,v=684,g={1,-6899,-4811},e={1,-6899,-4811},o={1,-8073,-5345,1,-7965,-5450,1,-8080,-5255},gn="Haughty Modiste"}
t[8366]={n="Southsea Shakedown",l=45,m=40,x=3900,t=4,v=378,g={1,-6974,-4846},e={1,-6974,-4846},o={1,-8076,-5230,1,-7962,-5458,1,-8075,-5339},gn="Security Chief Bilgewhizzle"}
t[8367]={n="For Great Honor",l=60,m=51,x=83000,t=2,v=16600,r=8589934770,g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8368]={n="Battle of Warsong Gulch",l=19,m=10,x=1500,t=1,v=750,r=8589934770,ex={8426,8427,8428,8429,8430},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8369]={n="Invaders of Alterac Valley",l=60,m=51,x=83000,t=1,v=41500,r=8589934770,g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8370]={n="Conquering Arathi Basin",l=29,m=20,x=2400,t=1,v=1200,r=8589934770,ex={8436,8437,8438,8439},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8371]={n="Concerted Efforts",l=60,m=51,x=83000,t=2,v=16600,r=4294967373,g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8372]={n="Fight for Warsong Gulch",l=19,m=10,x=1500,t=1,v=750,r=4294967373,ex={8399,8400,8401,8402,8403},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8374]={n="Claiming Arathi Basin",l=29,m=20,x=2400,t=1,v=1200,r=4294967373,ex={8393,8394,8395,8396},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8375]={n="Remember Alterac Valley!",l=60,m=51,x=83000,t=1,v=41500,r=4294967373,g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8376]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,r=4294967373,c=2,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8377]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,c=4,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8378]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,c=8,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8379]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,c=16,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8380]={n="Armaments of War",l=60,m=58,x=6600,t=4,v=1015,r=8589934770,c=64,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8381]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,c=384,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8382]={n="Armaments of War",l=60,m=58,x=66000,t=2,v=10154,c=1024,p={8315},g={1,-6826,807},e={1,-6826,807},gn="Geologist Larksbane",f=36}
t[8393]={n="Claiming Arathi Basin",l=39,m=30,x=3000,t=1,v=1500,r=4294967373,ex={8374,8394,8395,8396},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8394]={n="Claiming Arathi Basin",l=49,m=40,x=4600,t=2,v=2300,r=4294967373,ex={8374,8393,8395,8396},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8395]={n="Claiming Arathi Basin",l=59,m=50,x=64000,t=1,v=32000,r=4294967373,ex={8374,8393,8394,8396},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8396]={n="Claiming Arathi Basin",l=60,m=60,x=66000,t=1,v=33000,r=4294967373,ex={8374,8393,8394,8395},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8399]={n="Fight for Warsong Gulch",l=29,m=20,x=2400,t=1,v=1200,r=4294967373,ex={8372,8400,8401,8402,8403},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8400]={n="Fight for Warsong Gulch",l=39,m=30,x=3000,t=1,v=1500,r=4294967373,ex={8372,8399,8401,8402,8403},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8401]={n="Fight for Warsong Gulch",l=49,m=40,x=4600,t=2,v=2300,r=4294967373,ex={8372,8399,8400,8402,8403},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8402]={n="Fight for Warsong Gulch",l=59,m=50,x=64000,t=1,v=32000,r=4294967373,ex={8372,8399,8400,8401,8403},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8403]={n="Fight for Warsong Gulch",l=60,m=60,x=66000,t=1,v=33000,r=4294967373,ex={8372,8399,8400,8401,8402},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8410]={n="Elemental Mastery",l=52,m=50,x=3800,t=5,v=576,r=8589934770,c=64,ex={8411},g={1,-981,287},e={0,251,-1471},ga={{1,-981,287,"Beram Skychaser"},{1,1938,-4223,"Sagorne Creststrider"},{0,-10507,-3328,"Haromm"}},o={1,1616,-4396},gn="Beram Skychaser",en="Bath'rah the Windwatcher",f=21}
t[8411]={n="Mastering the Elements",l=50,m=50,x=15000,t=5,v=1378,r=8589934770,c=64,ex={8410},g={0,251,-1471},e={0,251,-1471},o={1,-7006,1158,1,-6748,1646,1,-7898,1890},gn="Bath'rah the Windwatcher",f=5}
t[8412]={n="Spirit Totem",l=52,m=50,x=5100,t=4,v=627,r=8589934770,c=64,p={8410,8411},g={0,251,-1471},e={0,251,-1471},o={0,1605,-1017,0,1500,-1129,0,1758,-839},gn="Bath'rah the Windwatcher",f=20}
t[8413]={n="Da Voodoo",l=52,m=50,x=12524,t=5,v=7590,r=8589934770,c=64,p={8412},g={0,251,-1471},e={0,251,-1471},gn="Bath'rah the Windwatcher",f=21}
t[8414]={n="Dispelling Evil",l=52,m=50,x=20500,t=2,v=3012,r=5,c=2,p={8415},g={0,958,-1419},e={0,980,-1822},o={0,1981,-4506,0,2067,-4490,0,2952,-2689},gn="Commander Ashlam Valorfist",en="High Priest Thel'danis",f=132}
t[8415]={n="Chillwind Point",l=52,m=50,x=2000,t=4,v=925,r=5,c=2,g={0,-8578,881},e={0,958,-1419},ga={{0,-8578,881,"Lord Grayson Shadowbreaker"},{0,-4602,-896,"Brandur Ironhammer"}},gn="Lord Grayson Shadowbreaker",en="Commander Ashlam Valorfist",f=132}
t[8416]={n="Inert Scourgestones",l=52,m=50,x=10000,t=1,v=18763,r=5,c=2,p={8414},g={0,980,-1822},e={0,958,-1419},gn="High Priest Thel'danis",en="Commander Ashlam Valorfist",f=132}
t[8417]={n="A Troubled Spirit",l=50,m=50,x=2000,t=1,v=3215,c=1,g={1,-1458,-81},e={0,-10632,-3009},ga={{1,-1458,-81,"Torm Ragetotem"},{1,1971,-4808,"Sorek"},{0,1780,423,"Christoph Walker"},{0,-5048,-1270,"Kelv Sternhammer"},{0,-8689,323,"Wu Shen"},{1,9989,2315,"Darnath Bladesinger"}},gn="Torm Ragetotem",en="Fallen Hero of the Horde",f=4}
t[8418]={n="Forging the Mightstone",l=52,m=50,x=25500,t=5,v=6572,r=5,c=2,p={8416},g={0,958,-1419},e={0,958,-1419},gn="Commander Ashlam Valorfist",f=133}
t[8419]={n="An Imp's Request",l=52,m=50,x=15000,t=3,v=1997,c=256,ex={8420},g={0,-8980,1041},e={1,5408,-737},ga={{0,-8980,1041,"Demisette Cloyce"},{1,1849,-4360,"Zevrost"},{0,1776,46,"Kaal Soulreaper"},{0,-4599,-1112,"Briarthorn"},{0,-10472,-3339,"Kartosh"}},o={0,-12227,-2434,0,-12241,-2432},gn="Demisette Cloyce",en="Impsy",f=4}
t[8420]={n="Hot and Itchy",l=52,m=50,x=15000,t=2,v=2464,c=256,ex={8419},g={1,5408,-737},e={1,5408,-737},o={0,-12227,-2434,0,-12241,-2432},gn="Impsy",f=4}
t[8421]={n="The Wrong Stuff",l=52,m=50,x=20500,t=2,v=3893,c=256,p={8419,8420},g={1,5408,-737},e={1,5408,-737},o={1,6191,-1356,1,5012,-663,1,4863,-694},gn="Impsy",f=4}
t[8422]={n="Trolls of a Feather",l=52,m=50,x=25500,t=5,v=6572,c=256,p={8421},g={1,5408,-737},e={1,5408,-737},gn="Impsy",f=5}
t[8423]={n="Warrior Kinship",l=52,m=50,x=20500,t=2,v=7396,c=1,p={8417},g={0,-10632,-3009},e={0,-10632,-3009},o={0,-11820,-2968,0,-11473,-3052,0,-11416,-2818},gn="Fallen Hero of the Horde",f=4}
t[8424]={n="War on the Shadowsworn",l=52,m=50,x=20500,t=2,v=4013,c=1,p={8423},g={0,-10632,-3009},e={0,-10632,-3009},o={0,-11318,-3414,0,-11245,-3519,0,-11484,-3336},gn="Fallen Hero of the Horde",f=4}
t[8425]={n="Voodoo Feathers",l=52,m=50,x=25500,t=5,v=6572,c=1,p={8424},g={0,-10632,-3009},e={0,-10632,-3009},gn="Fallen Hero of the Horde",f=5}
t[8426]={n="Battle of Warsong Gulch",l=29,m=20,x=2400,t=1,v=1200,r=8589934770,ex={8368,8427,8428,8429,8430},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8427]={n="Battle of Warsong Gulch",l=39,m=30,x=3000,t=1,v=1500,r=8589934770,ex={8368,8426,8428,8429,8430},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8428]={n="Battle of Warsong Gulch",l=49,m=40,x=4600,t=2,v=2300,r=8589934770,ex={8368,8426,8427,8429,8430},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8429]={n="Battle of Warsong Gulch",l=59,m=50,x=64000,t=1,v=32000,r=8589934770,ex={8368,8426,8427,8428,8430},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8430]={n="Battle of Warsong Gulch",l=60,m=60,x=66000,t=1,v=33000,r=8589934770,ex={8368,8426,8427,8428,8429},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8436]={n="Conquering Arathi Basin",l=39,m=30,x=3000,t=1,v=1500,r=8589934770,ex={8370,8437,8438,8439},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8437]={n="Conquering Arathi Basin",l=49,m=40,x=4600,t=1,v=2300,r=8589934770,ex={8370,8436,8438,8439},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8438]={n="Conquering Arathi Basin",l=59,m=50,x=64000,t=1,v=32000,r=8589934770,ex={8370,8436,8437,8439},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8439]={n="Conquering Arathi Basin",l=60,m=60,x=66000,t=1,v=33000,r=8589934770,ex={8370,8436,8437,8438},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8460]={n="Timbermaw Ally",l=48,m=45,x=4400,t=3,v=756,g={1,3875,-1287},e={1,3875,-1287},o={1,3653,-1157,1,3564,-1127,1,3672,-1021},gn="Grazle"}
t[8461]={n="Deadwood of the North",l=55,m=45,x=56500,t=2,v=10319,g={1,6822,-2083},e={1,6822,-2083},o={1,6789,-1978,1,6674,-1976,1,6891,-1848},gn="Nafien"}
t[8462]={n="Speak to Nafien",l=55,m=45,x=5500,t=4,v=1131,p={8460},g={1,3875,-1287},e={1,6822,-2083},gn="Grazle",en="Nafien"}
t[8464]={n="Winterfall Activity",l=58,m=45,x=62000,t=3,v=4742,g={1,6900,-2286},e={1,6900,-2286},o={1,6789,-5097,1,6750,-4976,1,6875,-5120},gn="Salfa"}
t[8465]={n="Speak to Salfa",l=55,m=45,x=5500,t=2,v=6785,p={8461},g={1,6822,-2083},e={1,6900,-2286},gn="Nafien",en="Salfa"}
t[8470]={n="Deadwood Ritual Totem",l=55,m=45,x=56500,t=2,v=8692,e={1,7032,-2119},en="Kernda",si="Deadwood Ritual Totem",f=32}
t[8471]={n="Winterfall Ritual Totem",l=56,m=50,x=58000,t=2,v=8923,e={1,7032,-2119},en="Kernda",si="Winterfall Ritual Totem",f=32}
t[8481]={n="The Root of All Evil",l=60,m=45,x=66000,t=2,v=9697,g={1,7031,-2106},e={1,7031,-2106},o={1,6724,-5272},gn="Gorn One Eye"}
t[8484]={n="The Brokering of Peace",l=60,m=45,x=9950,t=3,v=2117,r=4294967373,p={8481},g={1,7031,-2106},e={0,-4866,-1023},gn="Gorn One Eye",en="King Magni Bronzebeard"}
t[8485]={n="The Brokering of Peace",l=60,m=45,x=99500,t=2,v=11915,r=8589934770,p={8481},g={1,7031,-2106},e={1,1920,-4126},gn="Gorn One Eye",en="Thrall"}
t[8519]={n="A Pawn on the Eternal Board",l=60,m=60,x=6600,t=3,v=4862,p={8305},g={1,-8029,1539},e={1,-8176,-4718},o={1,-8098,1527},gn="Crystalline Tear",en="Anachronos"}
t[8530]={n="The Alliance Needs Singed Corestones!",l=60,m=1,x=11220,t=4,v=1726,f=40}
t[8551]={n="The Captain's Chest",l=47,m=35,x=3200,t=2,v=900,ex={614},g={0,-14300,517},e={0,-14300,517},o={0,-14135,-137},gn="Captain Hecklebury Smotts"}
t[8552]={n="The Monogrammed Sash",l=50,m=40,x=2400,t=3,v=769,e={0,-14300,517},en="Captain Hecklebury Smotts",si="Monogrammed Sash",f=32}
t[8553]={n="The Captain's Cutlass",l=50,m=40,x=450,t=3,v=500,p={8552},ex={615},g={0,-14300,517},e={0,-14302,520},gn="Captain Hecklebury Smotts",en="Sprogger",f=32}
t[8554]={n="Facing Negolash",l=50,m=40,x=7000,t=2,v=2295,p={615,8553},ex={618},g={0,-14302,520},e={0,-14300,517},o={0,-14640,153},gn="Sprogger",en="Captain Hecklebury Smotts"}
t[8555]={n="The Charge of the Dragonflights",l=60,m=60,x=650,t=2,v=17013,p={8519},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos",f=32}
t[8556]={n="Signet of Unyielding Strength",l=60,m=60,x=66000,t=5,v=1957,c=1,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8557]={n="Drape of Unyielding Strength",l=60,m=60,x=66000,t=5,v=2007,c=1,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8558]={n="Sickle of Unyielding Strength",l=60,m=60,x=66000,t=5,v=2346,c=1,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8565]={n="Past Victories in Arathi",l=1,m=1,x=0,t=4,v=0,r=4294967373,g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8566]={n="Past Victories in Arathi",l=1,m=1,x=0,t=4,v=0,r=8589934770,g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8567]={n="Past Victories in Warsong Gulch",l=1,m=1,x=0,t=4,v=0,r=4294967373,g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8568]={n="Past Victories in Warsong Gulch",l=1,m=1,x=0,t=4,v=0,r=8589934770,g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8569]={n="Past Efforts in Warsong Gulch",l=1,m=1,x=0,t=4,v=0,r=4294967373,g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General"}
t[8570]={n="Past Efforts in Warsong Gulch",l=1,m=1,x=0,t=4,v=0,r=8589934770,g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer"}
t[8575]={n="Azuregos's Magical Ledger",l=60,m=60,x=66000,t=2,v=6791,p={8555},g={1,2531,-6260},e={1,-6730,-4720},ga={{1,2531,-6260,"Spirit of Azuregos"},{1,2578,-5964,"Spirit of Azuregos"}},gn="Spirit of Azuregos",en="Narain Soothfancy"}
t[8576]={n="Translating the Ledger",l=60,m=60,x=650,t=2,v=11278,p={8575},g={1,-6730,-4720},e={1,-6730,-4720},gn="Narain Soothfancy",f=32}
t[8577]={n="Stewvul, Ex-B.F.F.",l=60,m=60,x=66000,t=2,v=17185,p={8576},g={1,-6730,-4720},e={0,-760,1510},gn="Narain Soothfancy",en="Inconspicuous Crate"}
t[8578]={n="Scrying Goggles? No Problem!",l=60,m=60,x=8300,t=5,v=2388,p={8577},g={0,-760,1510},e={1,-6730,-4720},gn="Inconspicuous Crate",en="Narain Soothfancy",f=1}
t[8579]={n="Mortal Champions",l=60,m=60,x=66000,t=5,v=25478,gn="Kandrostrasz",f=1}
t[8584]={n="Never Ask Me About My Business",l=60,m=60,x=650,t=2,v=15976,p={8576},g={1,-6730,-4720},e={1,-7168,-3850},gn="Narain Soothfancy",en="Dirge Quikcleave"}
t[8585]={n="The Isle of Dread!",l=60,m=60,x=66000,t=3,v=3378,p={8584},g={1,-7168,-3850},e={1,-7168,-3850},o={1,-6068,3396,1,-5935,3418,1,-5702,3424},gn="Dirge Quikcleave"}
t[8586]={n="Dirge's Kickin' Chimaerok Chops",l=60,m=60,x=6600,t=5,v=817,p={8585},g={1,-7168,-3850},e={1,-7168,-3850},o={1,-7971,1507,1,5516,-745,1,5634,-871},gn="Dirge Quikcleave",f=1}
t[8587]={n="Return to Narain",l=60,m=60,x=6600,t=2,v=18714,p={8586},g={1,-7168,-3850},e={1,-6730,-4720},gn="Dirge Quikcleave",en="Narain Soothfancy"}
t[8597]={n="Draconic for Dummies",l=60,m=60,x=66000,t=2,v=9522,p={8576},g={1,-6730,-4720},e={1,-11841,-4760},gn="Narain Soothfancy",en="Freshly Dug Dirt"}
t[8598]={n="rAnS0m",l=60,m=60,x=3300,t=3,v=2689,p={8597},g={1,-11841,-4760},e={1,-6730,-4720},gn="Freshly Dug Dirt",en="Narain Soothfancy"}
t[8599]={n="Love Song for Narain",l=60,m=60,x=33000,t=2,v=5870,g={1,-10293,-4319},e={1,-6730,-4720},gn="Meridith the Mermaiden",en="Narain Soothfancy"}
t[8606]={n="Decoy!",l=60,m=60,x=6600,t=3,v=2007,p={8598},g={1,-6730,-4720},e={1,-6730,-4720},o={1,5097,-5088},gn="Narain Soothfancy",f=2}
t[8617]={n="The Horde Needs Singed Corestones!",l=60,m=1,x=11220,t=4,v=1726,f=40}
t[8620]={n="The Only Prescription",l=60,m=60,x=66000,t=1,v=47399,p={8606},g={1,-6730,-4720},e={1,-6730,-4720},gn="Narain Soothfancy"}
t[8689]={n="Shroud of Infinite Wisdom",l=60,m=60,x=66000,t=5,v=2007,c=16,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8690]={n="Cloak of the Gathering Storm",l=60,m=60,x=66000,t=5,v=2007,r=8589934770,c=64,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8691]={n="Drape of Vaulted Secrets",l=60,m=60,x=66000,t=5,v=2007,c=128,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8692]={n="Cloak of Unending Life",l=60,m=60,x=66000,t=5,v=2007,c=1024,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8693]={n="Cloak of Veiled Shadows",l=60,m=60,x=66000,t=5,v=2007,c=8,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8694]={n="Shroud of Unspoken Names",l=60,m=60,x=66000,t=5,v=2007,c=256,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8695]={n="Cape of Eternal Justice",l=60,m=60,x=66000,t=5,v=2007,r=4294967373,c=2,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8696]={n="Cloak of the Unseen Path",l=60,m=60,x=66000,t=5,v=2007,c=4,g={1,-6877,735},e={1,-6877,735},o={1,-8132,1525},gn="Keyl Swiftclaw",f=5}
t[8697]={n="Ring of Infinite Wisdom",l=60,m=60,x=66000,t=5,v=1957,c=16,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8698]={n="Ring of the Gathering Storm",l=60,m=60,x=66000,t=5,v=1957,r=8589934770,c=64,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8699]={n="Band of Vaulted Secrets",l=60,m=60,x=66000,t=5,v=1957,c=128,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8700]={n="Band of Unending Life",l=60,m=60,x=66000,t=5,v=1957,c=1024,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8701]={n="Band of Veiled Shadows",l=60,m=60,x=66000,t=5,v=1957,c=8,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8702]={n="Ring of Unspoken Names",l=60,m=60,x=66000,t=5,v=1957,c=256,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8703]={n="Ring of Eternal Justice",l=60,m=60,x=66000,t=5,v=1957,r=4294967373,c=2,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8704]={n="Signet of the Unseen Path",l=60,m=60,x=66000,t=5,v=1957,c=4,g={1,-6845,724},e={1,-6845,724},o={1,-8132,1525},gn="Windcaller Yessendra",f=5}
t[8705]={n="Gavel of Infinite Wisdom",l=60,m=60,x=66000,t=5,v=2346,c=16,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8706]={n="Hammer of the Gathering Storm",l=60,m=60,x=66000,t=5,v=2346,r=8589934770,c=64,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8707]={n="Blade of Vaulted Secrets",l=60,m=60,x=66000,t=5,v=2346,c=128,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8708]={n="Mace of Unending Life",l=60,m=60,x=66000,t=5,v=2346,c=1024,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8709]={n="Dagger of Veiled Shadows",l=60,m=60,x=66000,t=5,v=2346,c=8,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8710]={n="Kris of Unspoken Names",l=60,m=60,x=66000,t=5,v=2346,c=256,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8711]={n="Blade of Eternal Justice",l=60,m=60,x=66000,t=5,v=2346,r=4294967373,c=2,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8712]={n="Scythe of the Unseen Path",l=60,m=60,x=66000,t=5,v=2346,c=4,g={1,-6863,756},e={1,-6863,756},gn="Warden Haro",f=5}
t[8728]={n="The Good News and The Bad News",l=60,m=60,x=66000,t=5,v=1830,pg={8578,8587,8620},g={1,-6730,-4720},e={1,-6730,-4720},o={1,-6333,-1996,1,6688,-5247,1,-8316,690},gn="Narain Soothfancy",f=1}
t[8729]={n="The Wrath of Neptulon",l=60,m=60,x=9950,t=4,v=773,p={8728},g={1,-6730,-4720},e={1,-8176,-4718},o={1,3500,-6616,1,3567,-6725},gn="Narain Soothfancy",en="Anachronos"}
t[8730]={n="Nefarius's Corruption",l=60,m=60,x=99500,t=1,v=40354,p={8555},e={1,-8176,-4718},gn="Vaelastrasz the Corrupt",en="Anachronos"}
t[8733]={n="Eranikus, Tyrant of the Dream",l=60,m=60,x=66000,t=2,v=12004,p={8555},e={1,10205,1903},gn="Malfurion Stormrage",en="Forest Wisp",f=32}
t[8734]={n="Tyrande and Remulos",l=60,m=60,x=1650,t=3,v=4165,p={8733},g={1,10205,1903},e={1,7848,-2216},gn="Forest Wisp",en="Keeper Remulos"}
t[8735]={n="The Nightmare's Corruption",l=60,m=60,x=66000,t=4,v=1036,p={8734},g={1,7848,-2216},e={1,7848,-2216},o={1,-2832,1760,1,-3106,1987,1,-2721,1875},gn="Keeper Remulos"}
t[8736]={n="The Nightmare Manifests",l=60,m=60,x=9950,t=2,v=6327,p={8735},g={1,7848,-2216},e={1,7848,-2216},o={1,7931,-2577},gn="Keeper Remulos"}
t[8741]={n="The Champion Returns",l=60,m=60,x=6600,t=4,v=660,p={8736},g={1,7848,-2216},e={1,-8176,-4718},gn="Keeper Remulos",en="Anachronos"}
t[8742]={n="The Might of Kalimdor",l=60,m=60,x=9950,t=3,v=1937,pg={8729,8730,8741},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos",f=32}
t[8743]={n="Bang a Gong!",l=60,m=60,x=0,t=4,v=0,p={8742},g={1,-8069,1642},e={1,-8069,1642},gn="The Scarab Gong"}
t[8745]={n="Treasure of the Timeless One",l=60,m=60,x=6600,t=4,v=1015,p={8742},g={1,-8071,1634},e={1,-8071,1634},gn="Jonathan the Revelator",f=32}
t[8747]={n="The Path of the Protector",l=60,m=60,x=66000,t=2,v=10827,ex={8752,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos",f=32}
t[8748]={n="The Path of the Protector",l=60,m=60,x=6600,t=3,v=5466,p={8747},ex={8752,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8749]={n="The Path of the Protector",l=60,m=60,x=6600,t=3,v=5416,p={8748},ex={8752,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8750]={n="The Path of the Protector",l=60,m=60,x=6600,t=3,v=5290,p={8749},ex={8752,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8751]={n="The Protector of Kalimdor",l=60,m=60,x=9950,t=3,v=4975,p={8750},ex={8752,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8752]={n="The Path of the Conqueror",l=60,m=60,x=66000,t=2,v=11179,ex={8747,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos",f=32}
t[8753]={n="The Path of the Conqueror",l=60,m=60,x=6600,t=2,v=8332,p={8752},ex={8747,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8754]={n="The Path of the Conqueror",l=60,m=60,x=6600,t=2,v=12580,p={8753},ex={8747,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8755]={n="The Path of the Conqueror",l=60,m=60,x=6600,t=2,v=23200,p={8754},ex={8747,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8756]={n="The Qiraji Conqueror",l=60,m=60,x=99500,t=1,v=49750,p={8755},ex={8747,8757},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8757]={n="The Path of the Invoker",l=60,m=60,x=66000,t=2,v=11179,ex={8747,8752},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos",f=32}
t[8758]={n="The Path of the Invoker",l=60,m=60,x=6600,t=2,v=8332,p={8757},ex={8747,8752},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8759]={n="The Path of the Invoker",l=60,m=60,x=6600,t=2,v=12580,p={8758},ex={8747,8752},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8760]={n="The Path of the Invoker",l=60,m=60,x=6600,t=2,v=23200,p={8759},ex={8747,8752},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8761]={n="The Grand Invoker",l=60,m=60,x=99500,t=1,v=49750,p={8760},ex={8747,8752},g={1,-8176,-4718},e={1,-8176,-4718},gn="Anachronos"}
t[8791]={n="The Fall of Ossirian",l=60,m=60,x=99500,t=2,v=15308,e={1,-6752,824},en="Commander Mar'alith",si="Head of Ossirian the Unscarred",f=32}
end)()
;(function() local t = ns.Lib
t[8798]={n="A Yeti of Your Own",l=60,m=55,x=11220,t=4,v=1726,p={5163},g={1,6753,-4639},e={1,6753,-4639},gn="Umi Rumplesnicker",sk={202,250},f=104}
t[8800]={n="Cenarion Battlegear",l=60,m=60,x=650,t=4,v=867,g={1,-6803,796},e={1,-6861,753},gn="Windcaller Kaldon",en="Vargus"}
t[8801]={n="C'Thun's Legacy",l=60,m=60,x=99500,t=5,v=21431,en="Caelestrasz",si="Eye of C'Thun",f=33}
t[8802]={n="The Savior of Kalimdor",l=60,m=60,x=99500,t=2,v=15308,p={8801},e={1,-8176,-4718},gn="Caelestrasz",en="Anachronos",f=32}
t[8857]={n="Secrets of the Colossus - Ashi",l=60,m=51,x=99500,t=2,v=21170,g={1,-6824,813},e={0,-14417,411},gn="Colossus Researcher Nestor",en="Oglethorpe Obnoticus"}
t[8858]={n="Secrets of the Colossus - Regal",l=60,m=51,x=99500,t=2,v=21170,g={1,-6825,811},e={0,-6501,-1173},gn="Colossus Researcher Eazel",en="Overseer Oilfist"}
t[8859]={n="Secrets of the Colossus - Zora",l=60,m=51,x=99500,t=2,v=21170,g={1,-6826,814},e={0,2304,-5350},gn="Colossus Researcher Sophia",en="Lord Maxwell Tyrosus"}
t[8869]={n="Sweet Serenity",l=60,m=50,x=83000,t=1,v=41839,ex={5305},sk={164,0},f=64}
t[8905]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=1024,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8906]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=4,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8907]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=128,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8908]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=2,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8909]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=16,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8910]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=8,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8911]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=256,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8912]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1544,r=4294967373,c=1,g={0,-4847,-1058},e={0,-4847,-1058},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=5}
t[8913]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=1024,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8914]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=4,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8915]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=128,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8916]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=16,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8917]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=8,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8918]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=64,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8919]={n="An Earnest Proposition",l=60,m=58,x=0,t=5,v=1089,r=8589934770,c=256,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8920]={n="An Earnest Proposition",l=60,m=58,x=66000,t=5,v=3314,r=8589934770,c=1,g={1,1916,-4171},e={1,1916,-4171},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=5}
t[8921]={n="The Ectoplasmic Distiller",l=60,m=58,x=0,t=3,v=2805,p={8922,8923},g={1,-7127,-3839},e={1,-7127,-3839},o={0,-7764,-2546,0,-7874,-1516,0,-7869,-1740},gn="Mux Manascrambler"}
t[8922]={n="A Supernatural Device",l=60,m=58,x=66000,t=2,v=17368,r=4294967373,p={8905,8906,8907,8908,8909,8910,8911,8912},g={0,-4847,-1058},e={1,-7127,-3839},gn="Deliana",en="Mux Manascrambler"}
t[8923]={n="A Supernatural Device",l=60,m=58,x=66000,t=2,v=6079,r=8589934770,p={8913,8914,8915,8916,8917,8918,8919,8920},g={1,1916,-4171},e={1,-7127,-3839},gn="Mokvar",en="Mux Manascrambler"}
t[8924]={n="Hunting for Ectoplasm",l=60,m=58,x=66000,t=2,v=7690,p={8921},g={1,-7127,-3839},e={1,-7127,-3839},o={1,-7142,330,1,-7254,413,1,6452,-4128},gn="Mux Manascrambler"}
t[8925]={n="A Portable Power Source",l=60,m=58,x=66000,t=2,v=18864,p={8924},g={1,-7127,-3839},e={1,-7127,-3839},o={0,-8159,-1303},gn="Mux Manascrambler"}
t[8926]={n="Just Compensation",l=60,m=58,x=9950,t=5,v=3753,r=4294967373,c=1024,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8927]={n="Just Compensation",l=60,m=58,x=9950,t=5,v=3753,r=8589934770,c=1024,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8928]={n="A Shifty Merchant",l=60,m=58,x=33000,t=1,v=185230,p={8925},g={1,-7127,-3839},e={1,-7127,-3839},gn="Mux Manascrambler"}
t[8929]={n="In Search of Anthion",l=60,m=58,x=66000,t=2,v=9122,r=4294967373,p={8926,8931,8932,8933,8934,8935,8936,8937},g={0,-4847,-1058},e={0,3357,-3380},gn="Deliana",en="Anthion Harmon"}
t[8930]={n="In Search of Anthion",l=60,m=58,x=66000,t=2,v=24611,r=8589934770,p={8927,8938,8939,8940,8941,8942,8943,8944},g={1,1916,-4171},e={0,3357,-3380},gn="Mokvar",en="Anthion Harmon"}
t[8931]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9624,r=4294967373,c=4,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8932]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9012,r=4294967373,c=128,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8933]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9804,r=4294967373,c=2,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8934]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9900,r=4294967373,c=16,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8935]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9680,r=4294967373,c=8,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8936]={n="Just Compensation",l=60,m=58,x=9950,t=5,v=3622,r=4294967373,c=256,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8937]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=8856,r=4294967373,c=1,p={8977},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[8938]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9624,r=8589934770,c=4,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8939]={n="Just Compensation",l=60,m=58,x=9950,t=5,v=3450,r=8589934770,c=128,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8940]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9900,r=8589934770,c=16,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8941]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9680,r=8589934770,c=8,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8942]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=9804,r=8589934770,c=64,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8943]={n="Just Compensation",l=60,m=58,x=9950,t=5,v=3622,r=8589934770,c=256,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8944]={n="Just Compensation",l=60,m=58,x=99500,t=5,v=8856,r=8589934770,c=1,p={8978},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[8945]={n="Dead Man's Plea",l=60,m=58,x=83000,t=1,v=37494,p={8929,8930},g={0,3357,-3380},gn="Anthion Harmon",en="Ysida Harmon"}
t[8946]={n="Proof of Life",l=60,m=58,x=66000,t=2,v=16750,p={8945},e={0,3357,-3380},gn="Ysida Harmon",en="Anthion Harmon",f=32}
t[8947]={n="Anthion's Strange Request",l=60,m=58,x=66000,t=2,v=16750,p={8946},g={0,3357,-3380},e={0,3357,-3380},gn="Anthion Harmon"}
t[8948]={n="Anthion's Old Friend",l=60,m=58,x=66000,t=5,v=21702,p={8947},g={0,3357,-3380},gn="Anthion Harmon",en="Falrin Treeshaper",f=33}
t[8949]={n="Falrin's Vendetta",l=60,m=58,x=66000,t=5,v=77647,p={8948},gn="Falrin Treeshaper",f=1}
t[8950]={n="The Instigator's Enchantment",l=60,m=58,x=66000,t=5,v=49752,p={8949},gn="Falrin Treeshaper",f=1}
t[8951]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=6420,r=4294967373,c=1024,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8952]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=6295,r=4294967373,c=4,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8953]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=5992,r=4294967373,c=128,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8954]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=6169,r=4294967373,c=2,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8955]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=6420,r=4294967373,c=16,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8956]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=5956,r=4294967373,c=8,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8957]={n="Anthion's Parting Words",l=60,m=58,x=9950,t=5,v=4092,r=8589934770,c=64,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[8958]={n="Anthion's Parting Words",l=60,m=58,x=9950,t=5,v=2816,r=4294967373,c=256,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8959]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=5874,r=4294967373,c=1,p={9015},g={0,3357,-3380},e={0,-4847,-1058},gn="Anthion Harmon",en="Deliana",f=5}
t[8960]={n="Bodley's Unfortunate Fate",l=60,m=58,x=16500,t=1,v=43164,r=4294967373,p={8951,8952,8953,8954,8955,8956,8958,8959},g={0,-4847,-1058},e={0,-7536,-1211},ga={{0,-4847,-1058,"Deliana"},{1,1916,-4172,"Mokvar"}},gn="Deliana",en="Bodley"}
t[8961]={n="Three Kings of Flame",l=60,m=58,x=66000,t=5,v=36769,p={8960,9032},g={0,-7536,-1211},e={0,-7536,-1211},o={1,-6999,1228,1,-6716,1677,1,-7928,1938},gn="Bodley",f=1}
t[8962]={n="Components of Importance",l=60,m=58,x=66000,t=1,v=30962,p={8961},ex={8963,8964,8965},g={0,-7536,-1211},e={0,-7536,-1211},o={1,-7752,417,1,-8198,666,1,-7979,420},gn="Bodley"}
t[8963]={n="Components of Importance",l=60,m=58,x=6600,t=1,v=35385,p={8961},ex={8962,8964,8965},g={0,-7536,-1211},e={0,-7536,-1211},o={1,5121,-4854,1,5333,-4630,1,5259,-4837},gn="Bodley"}
t[8964]={n="Components of Importance",l=60,m=58,x=66000,t=2,v=22068,p={8961},ex={8962,8963,8965},g={0,-7536,-1211},e={0,-7536,-1211},o={0,1616,-5472,0,1603,-5579,0,1712,-5546},gn="Bodley"}
t[8965]={n="Components of Importance",l=60,m=58,x=66000,t=2,v=22068,p={8961},ex={8962,8963,8964},g={0,-7536,-1211},e={0,-7536,-1211},o={0,-1357,551,0,-1277,542,0,-1371,634},gn="Bodley"}
t[8966]={n="The Left Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=44867,p={8962,8963,8964,8965},ex={8967,8968,8969},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8967]={n="The Left Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=44867,p={8962,8963,8964,8965},ex={8966,8968,8969},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8968]={n="The Left Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=29202,p={8962,8963,8964,8965},ex={8966,8967,8969},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8969]={n="The Left Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=44867,p={8962,8963,8964,8965},ex={8966,8967,8968},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8970]={n="I See Alcaz Island In Your Future...",l=60,m=58,x=66000,t=1,v=41840,p={8966,8967,8968,8969},g={0,-7536,-1211},e={0,-7536,-1211},o={1,-2687,-5016,1,-2550,-4916,1,-2797,-4955},gn="Bodley"}
t[8971]={n="REUSE",l=10,m=1,x=0,t=4,v=0,f=32}
t[8972]={n="REUSE",l=10,m=1,x=0,t=4,v=0,f=32}
t[8973]={n="REUSE",l=10,m=1,x=0,t=4,v=0,f=32}
t[8974]={n="REUSE",l=10,m=1,x=0,t=4,v=0,f=32}
t[8975]={n="REUSE",l=10,m=1,x=0,t=4,v=0,f=32}
t[8976]={n="REUSE",l=10,m=1,x=0,t=4,v=0,f=32}
t[8977]={n="Return to Deliana",l=60,m=58,x=66000,t=1,v=96437,r=4294967373,p={8928},g={1,-7127,-3839},e={0,-4847,-1058},gn="Mux Manascrambler",en="Deliana"}
t[8978]={n="Return to Mokvar",l=60,m=58,x=66000,t=1,v=31088,r=8589934770,p={8928},g={1,-7127,-3839},e={1,1916,-4171},gn="Mux Manascrambler",en="Mokvar"}
t[8985]={n="More Components of Importance",l=60,m=58,x=66000,t=1,v=26647,p={8970},ex={8986,8987,8988},g={0,-7536,-1211},e={0,-7536,-1211},o={1,5121,-4854,1,5333,-4630,1,5259,-4837},gn="Bodley"}
t[8986]={n="More Components of Importance",l=60,m=58,x=6600,t=2,v=15532,p={8970},ex={8985,8987,8988},g={0,-7536,-1211},e={0,-7536,-1211},o={1,-7752,417,1,-8198,666,1,-7979,420},gn="Bodley"}
t[8987]={n="More Components of Importance",l=60,m=58,x=6600,t=2,v=11070,p={8970},ex={8986,8988,8989},g={0,-7536,-1211},e={0,-7536,-1211},o={0,1616,-5472,0,1603,-5579,0,1712,-5546},gn="Bodley"}
t[8988]={n="More Components of Importance",l=60,m=58,x=66000,t=2,v=14235,p={8970},ex={8986,8987,8989},g={0,-7536,-1211},e={0,-7536,-1211},o={0,-1357,551,0,-1277,542,0,-1371,634},gn="Bodley"}
t[8989]={n="The Right Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=24338,p={8985,8986,8987,8988},ex={8990,8991,8992},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8990]={n="The Right Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=24338,p={8985,8986,8987,8988},ex={8989,8991,8992},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8991]={n="The Right Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=15554,p={8985,8986,8987,8988},ex={8989,8990,8992},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8992]={n="The Right Piece of Lord Valthalak's Amulet",l=60,m=58,x=83000,t=5,v=24338,p={8985,8986,8987,8988},ex={8989,8990,8991},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=3}
t[8994]={n="Final Preparations",l=60,m=58,x=66000,t=5,v=41913,p={8989,8990,8991,8992},g={0,-7536,-1211},e={0,-7536,-1211},gn="Bodley",f=1}
t[8995]={n="Mea Culpa, Lord Valthalak",l=60,m=58,x=99500,t=5,v=14201,p={8994},g={0,-7536,-1211},gn="Bodley",en="Spirit of Lord Valthalak",f=3}
t[8996]={n="Return to Bodley",l=60,m=58,x=6500,t=2,v=15828,p={8995},e={0,-7536,-1211},gn="Spirit of Lord Valthalak",en="Bodley"}
t[8997]={n="Back to the Beginning",l=60,m=58,x=6500,t=2,v=8175,r=4294967373,p={8996},g={0,-7536,-1211},e={0,-4847,-1058},gn="Bodley",en="Deliana"}
t[8998]={n="Back to the Beginning",l=60,m=58,x=6500,t=2,v=8826,r=8589934770,p={8996},g={0,-7536,-1211},e={1,1916,-4171},gn="Bodley",en="Mokvar"}
t[8999]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=4294967373,c=1024,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9000]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=4294967373,c=4,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9001]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=4294967373,c=128,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9002]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=4294967373,c=2,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9003]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=4294967373,c=16,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9004]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=4294967373,c=8,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9005]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=4294967373,c=256,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9006]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=4294967373,c=1,p={8997},g={0,-4847,-1058},e={0,-4847,-1058},gn="Deliana",f=5}
t[9007]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=8589934770,c=1024,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9008]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=8589934770,c=4,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9009]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=8589934770,c=16,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9010]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=8589934770,c=8,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9011]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=8589934770,c=64,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9012]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=8589934770,c=256,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9013]={n="Saving the Best for Last",l=60,m=58,x=16500,t=5,v=1343,r=8589934770,c=1,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9014]={n="Saving the Best for Last",l=60,m=58,x=1650,t=5,v=134,r=8589934770,c=128,p={8998},g={1,1916,-4171},e={1,1916,-4171},gn="Mokvar",f=5}
t[9015]={n="The Challenge",l=60,m=58,x=66000,t=1,v=93070,p={8950},e={0,3357,-3380},gn="Falrin Treeshaper",en="Anthion Harmon",f=2}
t[9016]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=9343,r=8589934770,c=1024,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9017]={n="Anthion's Parting Words",l=60,m=58,x=9950,t=5,v=4115,r=8589934770,c=4,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9018]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=8464,r=8589934770,c=128,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9019]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=9343,r=8589934770,c=16,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9020]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=8392,r=8589934770,c=8,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9021]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=8913,r=8589934770,c=256,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9022]={n="Anthion's Parting Words",l=60,m=58,x=99500,t=5,v=8231,r=8589934770,c=1,p={9015},g={0,3357,-3380},e={1,1916,-4171},gn="Anthion Harmon",en="Mokvar",f=5}
t[9023]={n="The Perfect Poison",l=60,m=60,x=66000,t=5,v=23971,g={1,-6868,722},e={1,-6868,722},gn="Dirk Thunderwood",f=1}
t[9030]={n="Anthion's Parting Words",l=60,m=58,x=66000,t=2,v=10154,f=32}
t[9032]={n="Bodley's Unfortunate Fate",l=60,m=58,x=16500,t=1,v=39928,r=8589934770,p={8957,9016,9017,9018,9019,9020,9021,9022},g={1,1916,-4171},e={0,-7536,-1211},gn="Mokvar",en="Bodley"}
t[9033]={n="Echoes of War",l=60,m=60,x=66000,t=5,v=5565,p={9121,9122,9123},g={0,2299,-5342},e={0,2299,-5342},gn="Commander Eligor Dawnbringer",f=3}
t[9051]={n="Toxic Test",l=52,m=50,x=20500,t=3,v=1713,c=1024,p={9052},g={1,-7840,-2117},e={1,-7840,-2117},o={1,-6544,-750,1,-6574,-1591,1,-6878,-646},gn="Torwa Pathfinder",f=6}
t[9052]={n="Bloodpetal Poison",l=52,m=50,x=20500,t=2,v=7801,c=1024,p={9063},g={1,-7840,-2117},e={1,-7840,-2117},o={1,-7524,-2194,1,-7973,-1089,1,-6378,-1547},gn="Torwa Pathfinder",f=4}
t[9053]={n="A Better Ingredient",l=52,m=50,x=25500,t=5,v=15676,c=1024,p={9051},g={1,-7840,-2117},e={1,-7840,-2117},gn="Torwa Pathfinder",f=5}
t[9063]={n="Torwa Pathfinder",l=52,m=50,x=2000,t=3,v=1431,c=1024,g={1,-1039,-282},e={1,-7840,-2117},ga={{1,-1039,-282,"Turak Runetotem"},{1,10179,2564,"Mathrengyl Bearwalker"},{0,-8742,1096,"Theridran"},{1,7867,-2594,"Loganaar"},{1,-4326,161,"Jannos Lighthoof"},{1,6193,-1919,"Golhine the Hooded"}},gn="Turak Runetotem",en="Torwa Pathfinder",f=4}
t[9120]={n="The Fall of Kel'Thuzad",l=60,m=60,x=99500,t=2,v=15308,p={9121,9122,9123},e={0,2299,-5339},en="Father Inigo Montoy",si="The Phylactery of Kel'Thuzad",f=32}
t[9121]={n="The Dread Citadel - Naxxramas",l=60,m=60,x=11220,t=5,v=3945,ex={9122,9123},g={0,2296,-5341},e={0,2296,-5341},o={1,-8316,690,1,-7600,1750,1,-7507,1394},gn="Archmage Angela Dosantos",f=9}
t[9122]={n="The Dread Citadel - Naxxramas",l=60,m=60,x=11220,t=5,v=4669,ex={9121,9123},g={0,2296,-5341},e={0,2296,-5341},o={1,-8316,690,1,-7600,1750,1,-7507,1394},gn="Archmage Angela Dosantos",f=9}
t[9123]={n="The Dread Citadel - Naxxramas",l=60,m=60,x=11220,t=2,v=14876,ex={9121,9122},g={0,2296,-5341},e={0,2296,-5341},gn="Archmage Angela Dosantos",f=40}
t[9124]={n="Cryptstalker Armor Doesn't Make Itself...",l=60,m=55,x=66000,t=5,v=6677,g={0,2289,-5340},e={0,2289,-5340},o={0,2814,-2498},gn="Huntsman Leopold",f=1}
t[9126]={n="Bonescythe Digs",l=60,m=55,x=66000,t=5,v=8233,g={0,2290,-5337},e={0,2290,-5337},o={0,2953,-3201},gn="Rohan the Assassin",f=1}
t[9128]={n="The Elemental Equation",l=60,m=55,x=66000,t=2,v=6582,g={0,2296,-5341},e={0,2296,-5341},o={1,-6345,1775,1,-6519,1786,0,-7029,-982},gn="Archmage Angela Dosantos"}
t[9131]={n="Binding the Dreadnaught",l=60,m=55,x=66000,t=3,v=3360,g={0,2301,-5352},e={0,2301,-5352},o={0,-7709,-1464,0,-7704,-1429,0,-8027,-1239},gn="Korfax, Champion of the Light"}
t[9136]={n="Savage Flora",l=60,m=55,x=66000,t=5,v=5843,g={0,2277,-5329},e={0,2277,-5329},o={1,-6684,-1978,1,-6678,-1116,1,-6538,-930},gn="Rayne",f=1}
t[9141]={n="They Call Me \"The Rooster\"",l=60,m=55,x=33000,t=2,v=16500,g={0,2315,-5323},e={0,2315,-5323},gn="Dispatch Commander Metz"}
t[9229]={n="The Fate of Ramaladni",l=60,m=60,x=66000,t=1,v=30648,p={9033},g={0,2301,-5352},e={0,2301,-5352},gn="Korfax, Champion of the Light"}
t[9230]={n="Ramaladni's Icy Grasp",l=60,m=60,x=66000,t=5,v=3023,p={9229},g={0,2301,-5352},e={0,2301,-5352},o={1,-8316,690,1,-7600,1750,1,-7507,1394},gn="Korfax, Champion of the Light",f=1}
t[9232]={n="The Only Song I Know...",l=60,m=60,x=0,t=5,v=0,p={9033},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,-8316,690,1,-7600,1750},gn="Craftsman Wilhelm",f=1}
t[9233]={n="Omarion's Handbook",l=60,m=60,x=11220,t=4,v=1726,p={9121,9122,9123},e={0,2261,-5321},en="Craftsman Wilhelm",si="Omarion's Handbook",f=40}
t[9234]={n="Icebane Gauntlets",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9235]={n="Icebane Bracers",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9236]={n="Icebane Breastplate",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9237]={n="Glacial Cloak",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9238]={n="Glacial Wrists",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9239]={n="Glacial Gloves",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9240]={n="Glacial Vest",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9241]={n="Polar Bracers",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9242]={n="Polar Gloves",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9243]={n="Polar Tunic",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9244]={n="Icy Scale Bracers",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9245]={n="Icy Scale Gauntlets",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9246]={n="Icy Scale Breastplate",l=60,m=60,x=0,t=5,v=0,p={9233},g={0,2261,-5321},e={0,2261,-5321},o={1,4026,-6050,1,6497,-4051,1,6565,-4219},gn="Craftsman Wilhelm",f=1}
t[9248]={n="A Humble Offering",l=60,m=58,x=66000,t=2,v=22459,g={1,-6845,728},e={1,-6845,728},o={1,-7006,1158,1,-6748,1646,1,-7898,1890},gn="Aurel Goldleaf"}
t[9249]={n="40 Tickets - Schematic: Steam Tonk Controller",l=60,m=45,x=0,t=4,v=0,f=32}
t[9272]={n="Dressing the Part",l=55,m=49,x=0,t=4,v=0,g={0,-15024,269},e={0,-15024,269},gn="Fleet Master Firallon",f=32}
t[9273]={n="Redeem iCoke Prize Voucher",l=60,m=1,x=0,t=4,v=0,gn="Bethina",f=32}
t[9296]={n="reuse",l=60,m=1,x=11220,t=4,v=1726,f=40}
t[9297]={n="reuse",l=60,m=1,x=11220,t=4,v=1726,f=40}
t[9298]={n="reuse",l=60,m=1,x=11220,t=4,v=1726,f=40}
t[9353]={n="Redeem iCoke Gift Box Voucher",l=60,m=1,x=0,t=4,v=0,gn="Bethina",f=32}
t[9362]={n="Warlord Krellian",l=60,m=60,x=66000,t=1,v=24736,c=128,g={1,3982,-4760},e={1,3982,-4760},o={1,3548,-5357},gn="Archmage Xylem",f=4}
t[9364]={n="Fragmented Magic",l=60,m=60,x=66000,t=2,v=15395,c=128,p={9362},g={1,3982,-4760},e={1,3982,-4760},o={1,3533,-4793,1,3496,-5113},gn="Archmage Xylem",f=4}
t[9378]={n="DND FLAG The Dread Citadel - Naxxramas",l=60,m=60,x=11220,t=4,v=1726,f=40}
t[9415]={n="Report to Marshal Bluewall",l=60,m=1,x=11220,t=2,v=7376,r=4294967373,g={1,-6765,772},e={1,-7144,1378},gn="Rifleman Torrig",en="Marshal Bluewall",f=8}
t[9416]={n="Report to General Kirika",l=60,m=1,x=11220,t=2,v=7041,r=8589934770,g={1,-6811,832},e={1,-7574,770},gn="Scout Bloodfist",en="General Kirika",f=8}
t[9419]={n="Scouring the Desert",l=60,m=1,x=66000,t=2,v=12969,r=4294967373,g={1,-7144,1378},e={1,-7144,1378},o={1,-7836,1846,1,-7835,1139,1,-7373,450},gn="Marshal Bluewall"}
t[9422]={n="Scouring the Desert",l=60,m=1,x=66000,t=2,v=16178,r=8589934770,g={1,-7574,770},e={1,-7574,770},o={1,-7836,1846,1,-7835,1139,1,-7373,450},gn="General Kirika"}
t[9556]={n="To The Victor...",l=60,m=55,x=49500,t=2,v=7615,f=32}
t[9664]={n="Establishing New Outposts",l=60,m=55,x=66000,t=2,v=7544,r=4294967373,g={0,2268,-5333},e={0,2268,-5333},o={0,1854,-3723,0,2562,-4796,0,3170,-4375},gn="Emmisary Whitebeard"}
t[9665]={n="Bolstering Our Defenses",l=60,m=55,x=66000,t=2,v=7710,r=8589934770,g={0,2317,-5284},e={0,2317,-5284},o={0,1854,-3723,0,2562,-4796,0,3170,-4375},gn="Emmisary Gormok"}
t[65593]={n="Hearts of the Lovers",l=20,m=20,x=1980,t=3,v=177,r=8589934770,p={1472},ex={1507},g={0,1783,60},e={0,1712,57},o={0,-178,866,0,-138,811,1,-962,-3589},gn="Godrick Farsan",en="Carendin Halgar",f=8}
t[65597]={n="The Binding",l=20,m=20,x=1980,t=1,v=921,r=8589934770,c=256,p={65593},ex={1507},g={0,1712,57},e={0,1712,57},o={0,1720,55,1,1804,-4389,0,-8973,1042},gn="Carendin Halgar",f=12}
t[65601]={n="Love Hurts",l=20,m=20,x=1980,t=2,v=543,r=8589934770,p={1507},ex={1472},g={1,1840,-4341},e={1,1807,-4573},gn="Cazul",en="Magar",f=40}
t[65602]={n="What Is Love?",l=20,m=20,x=1980,t=4,v=148,r=4294967373,p={1716},g={1,-2245,-2374},e={0,-8983,1042},ga={{1,-2245,-2374,"Takar the Seer"},{0,-8983,1042,"Gakin the Darkbinder"}},o={1,3816,163},gn="Takar the Seer",en="Gakin the Darkbinder",f=8}
t[65603]={n="The Binding",l=20,m=20,x=1980,t=1,v=920,r=4294967373,c=256,p={65602},g={0,-8983,1042},e={0,-8983,1042},o={0,1724,58,0,-8973,1042,1,1804,-4389},gn="Gakin the Darkbinder",f=12}
t[65604]={n="The Binding",l=20,m=20,x=1980,t=1,v=870,r=8589934770,c=256,p={65610},ex={1472},g={1,1850,-4357},e={1,1850,-4357},o={0,1724,58,1,1805,-4384,0,-8973,1042},gn="Gan'rul Bloodeye",f=12}
t[65610]={n="Wish You Were Here",l=27,m=20,x=3088,t=3,v=378,r=8589934770,p={65601},ex={1472},g={1,1807,-4573},e={1,1850,-4357},o={1,1642,-1729,1,1597,-2118,1,1494,-2131},gn="Magar",en="Gan'rul Bloodeye",f=8}
t[76156]={n="Stalk With The Earthmother",l=10,m=4,x=770,t=2,v=145,r=32,g={1,-1308,105},e={1,-1308,105},o={1,-1719,-1149,1,-1735,-1053,1,-1657,-1164},gn="Boarton Shadetotem",f=136}
t[76160]={n="Stalk With The Earthmother",l=11,m=4,x=871,t=1,v=610,r=32,p={76156},g={1,-1308,105},e={1,-1308,105},gn="Boarton Shadetotem",f=136}
t[76240]={n="Stalk With The Earthmother",l=11,m=4,x=871,t=2,v=436,r=32,p={76160},g={1,-1308,105},e={1,-1308,105},gn="Boarton Shadetotem",f=136}
t[78088]={n="A Strange Artifact",l=30,m=22,x=3630,t=1,v=921,r=4294967373,g={1,7181,-739},e={1,3185,189},gn="Strange Orb",en="Delgren the Purifier",f=40}
t[78089]={n="Advice From Stormwind",l=30,m=22,x=3630,t=1,v=921,r=4294967373,p={78088},g={1,3185,189},e={0,-8564,881},gn="Delgren the Purifier",en="Katherine the Pure",f=40}
t[78090]={n="A Second Opinion",l=30,m=22,x=3630,t=1,v=907,r=5,p={78089},g={0,-8564,881},e={0,-8971,1030},gn="Katherine the Pure",en="Ursula Deline",f=168}
t[78091]={n="Earning Your Salt",l=30,m=22,x=3630,t=3,v=391,r=5,c=256,p={78090},g={0,-8971,1030},e={0,-8971,1030},o={0,-8715,-2348,0,-8723,-2217,0,-9390,-3073},gn="Ursula Deline",f=140}
t[78092]={n="It Must Be Destroyed",l=30,m=22,x=3630,t=2,v=506,r=5,c=256,p={78091},g={0,-8971,1030},e={1,1713,-3461},o={1,2085,-3060,1,1977,-3067,1,1509,-2856},gn="Ursula Deline",en="Spear of Mannoroth",f=140}
t[78093]={n="Return to Delgren",l=30,m=22,x=3630,t=2,v=558,r=5,p={78092},g={1,1713,-3455},e={1,3185,189},gn="Shattered Orb",en="Delgren the Purifier",f=168}
t[78132]={n="Dragonslayer's Helm",l=25,m=15,x=2750,t=2,v=532,g={1,2013,-722},e={1,2013,-722},gn="Alonso",f=8}
t[78133]={n="Dragonslayer's Shield",l=25,m=15,x=2750,t=2,v=532,g={1,2013,-722},e={1,2013,-722},gn="Alonso",f=8}
t[78134]={n="Dragonslayer's Lance",l=25,m=15,x=2750,t=1,v=1375,g={1,2013,-722},e={1,2013,-722},gn="Alonso",f=8}
t[78261]={n="The Horn of Xelthos",l=23,m=1,x=2428,t=2,v=682,g={0,-321,1472},e={0,-321,1472},gn="Dead Drop",f=40}
t[78270]={n="Goblin Lockpicks",l=23,m=1,x=2428,t=2,v=540,g={1,1232,403},e={1,1232,403},o={1,1379,100,1,1239,-15,1,1637,108},gn="Veenix",f=8}
t[78307]={n="The Horn of Xelthos",l=23,m=1,x=2428,t=2,v=772,p={78261},g={0,-321,1472},e={0,-321,1472},gn="Dead Drop",f=40}
t[78676]={n="The Eye of Bhossca",l=35,m=25,x=4620,t=2,v=1252,p={78307},g={0,-321,1472},e={0,-321,1472},gn="Dead Drop",f=8}
t[78699]={n="The Eye of Bhossca",l=35,m=25,x=4620,t=2,v=711,p={78676},g={0,-321,1472},e={0,-321,1472},gn="Dead Drop",f=40}
t[78823]={n="Terror of the Desert Skies",l=40,m=26,x=5720,t=3,v=670,e={0,-11629,-55},o={0,-7020,-3314,0,-6271,-3746,0,-6282,-3698},en="Hemet Nesingwary",si="Primitive Drawing",f=8}
t[78830]={n="Terror of the Desert Skies",l=40,m=26,x=5720,t=4,v=282,p={78823},g={0,-11629,-55},e={0,-11629,-55},o={0,-7021,-2631,0,-6987,-2670},gn="Hemet Nesingwary",f=8}
t[78916]={n="The Heart of the Void",l=25,m=25,x=2750,t=2,v=423,r=4294967373,e={1,10066,2344},en="Dawnwatcher Selgorm",f=40}
t[78917]={n="The Heart of the Void",l=25,m=25,x=2750,t=2,v=423,r=8589934770,e={1,-1088,-225},en="Bashana Runetotem",f=40}
t[79007]={n="... and that note you found",l=22,m=14,x=2274,t=2,v=628,r=8589934770,g={1,-3380,-2079},e={0,-10583,1708},ga={{1,-3380,-2079,"Burned-Out Remains"},{0,-10585,1708,"Nailed Plank"}},gn="Burned-Out Remains",f=40}
t[79008]={n="... and that note you found",l=22,m=14,x=2274,t=2,v=628,r=4294967373,g={0,-10583,1708},e={1,-3380,-2079},ga={{0,-10583,1708,"Burned-Out Remains"},{1,-3374,-2079,"Nailed Plank"}},gn="Burned-Out Remains",f=40}
t[79090]={n="Repelling Invaders",l=60,m=18,x=11220,t=4,v=1726,r=4294967373,e={1,1967,-1760},ea={{1,1948,-1760,"Felore Moonray"},{1,2766,-422,"Felore Moonray"}},en="Felore Moonray",si="Warsong Outrider Mark",f=40}
t[79098]={n="Clear the Forest!",l=60,m=18,x=11220,t=4,v=1726,r=8589934770,e={1,2121,-480},ea={{1,2090,-561,"Kazragore"},{1,2351,-2567,"Kazragore"}},en="Kazragore",f=40}
t[79192]={n="Stepping Stones",l=24,m=14,x=2587,t=2,v=538,p={79007,79008},g={1,-3374,-2079},e={1,1204,1253},ga={{1,-3374,-2079,"Nailed Plank"},{0,-10585,1708,"Nailed Plank"}},gn="Nailed Plank",en="Pocket Litter",f=40}
t[79229]={n="Highway Robbery",l=40,m=30,x=5720,t=2,v=1429,g={1,-1185,2098},e={1,-717,1431},gn="Extinguished Campfire",en="Bibbly F'utzbuckle",f=40}
t[79235]={n="On the Lam",l=40,m=30,x=5720,t=2,v=1373,p={79229},g={1,-717,1431},e={0,-14457,498},gn="Bibbly F'utzbuckle",en="Tokal",f=40}
t[79236]={n="Cherry for Your Thoughts?",l=40,m=30,x=5720,t=1,v=4004,p={79235},g={0,-14457,498},e={0,-14457,498},gn="Tokal",f=8}
t[79242]={n="No Honor Among Thieves",l=40,m=30,x=5720,t=4,v=324,p={79236},g={0,-14457,498},e={0,-1797,-4258},gn="Tokal",en="Illari's Loot Cache",f=40}
t[79358]={n="Storm, Earth, and Fire",l=43,m=30,x=6432,t=4,v=490,r=4294967373,p={96264},g={0,-796,-3019},e={1,-5484,-2463},ea={{1,-5484,-2463,"Rau Cliffrunner"},{0,-796,-3019,"Veyric Thunderhame"}},o={1,-2585,-4018,1,-2679,-4268,0,-9937,-3662},gn="Veyric Thunderhame",en="Rau Cliffrunner",f=8}
t[79360]={n="Elemental Aid",l=33,m=30,x=4210,t=5,v=2622,r=8589934770,p={1531,1532,96136},g={1,-5484,-2463},e={1,-5484,-2463},ga={{1,-5484,-2463,"Rau Cliffrunner"},{1,-5218,-2789,"Prate Cloudseer"}},ea={{1,-5484,-2463,"Rau Cliffrunner"},{0,251,-1471,"Bath'rah the Windwatcher"}},gn="Rau Cliffrunner",f=9}
t[79361]={n="Storm, Earth, and Fire",l=43,m=30,x=6432,t=3,v=504,r=8589934770,p={79364},g={1,-5218,-2789},e={1,-5218,-2789},ga={{1,-5218,-2789,"Prate Cloudseer"},{0,251,-1471,"Bath'rah the Windwatcher"}},ea={{1,-5218,-2789,"Prate Cloudseer"},{0,251,-1471,"Bath'rah the Windwatcher"}},o={1,-2585,-4018,1,-2679,-4268,0,-9937,-3662},gn="Prate Cloudseer",f=8}
t[79362]={n="Grant's Shield",l=25,m=18,x=2750,t=4,v=133,r=162,g={0,251,-1471},e={0,-10574,-1127},ga={{0,251,-1471,"Bath'rah the Windwatcher"},{0,-10574,-1127,"Sirra Von'Indi"}},ea={{0,-10574,-1127,"Sirra Von'Indi"},{0,251,-1471,"Bath'rah the Windwatcher"}},o={0,-10488,208,0,-10495,414,0,-10374,408},gn="Bath'rah the Windwatcher",en="Sirra Von'Indi",f=136}
t[79363]={n="Silvia's Sword",l=27,m=18,x=3088,t=4,v=136,r=162,g={0,251,-1471},e={0,-10574,-1127},ga={{0,251,-1471,"Bath'rah the Windwatcher"},{0,-10574,-1127,"Sirra Von'Indi"}},ea={{0,-10574,-1127,"Sirra Von'Indi"},{0,251,-1471,"Bath'rah the Windwatcher"}},o={0,-11017,264,0,-11014,199,0,-11108,-509},gn="Bath'rah the Windwatcher",en="Sirra Von'Indi",f=136}
t[79364]={n="Eyes on the Sky",l=33,m=30,x=4210,t=2,v=1297,r=8589934770,p={79360},ex={98338},g={1,-5484,-2463},e={1,-5218,-2789},ga={{1,-5484,-2463,"Rau Cliffrunner"},{0,251,-1471,"Bath'rah the Windwatcher"}},ea={{1,-5218,-2789,"Prate Cloudseer"},{0,251,-1471,"Bath'rah the Windwatcher"}},gn="Rau Cliffrunner",en="Prate Cloudseer",f=40}
t[79365]={n="With Wind Beneath Your Wings",l=40,m=30,x=5720,t=2,v=880,r=34,g={0,251,-1471},e={1,-5484,-2463},gn="Bath'rah the Windwatcher",en="Rau Cliffrunner",f=168}
t[79366]={n="Heed My Call",l=40,m=30,x=5720,t=1,v=2032,r=8589934770,p={79361},ex={96135},g={1,-5484,-2463},e={1,-5484,-2463},ga={{1,-5484,-2463,"Rau Cliffrunner"},{1,-5218,-2789,"Prate Cloudseer"}},o={1,-5220,-1996,1,-5095,-2082,1,-4991,-1994},gn="Rau Cliffrunner",f=8}
t[79442]={n="The Tempest's Weapons",l=40,m=30,x=5720,t=2,v=880,r=8589934770,p={79366,96135},ex={96016},g={1,-5484,-2463},e={0,251,-1471},gn="Rau Cliffrunner",en="Bath'rah the Windwatcher",f=40}
t[79624]={n="Anyone Can Cook",l=40,m=32,x=5720,t=1,v=1571,e={0,-1924,-2944},o={0,-1748,-1611,0,-1764,-1527,0,-1726,-1706},en="Skonk",si="Illegible Recipe",f=8}
t[79677]={n="A Quick Grocery Run",l=40,m=26,x=5720,t=3,v=507,p={79624},g={0,-1924,-2944},e={0,-1924,-2944},o={0,-301,-1630,0,-315,-1485,0,-270,-1409},gn="Skonk",f=8}
t[79678]={n="Taste Testing",l=40,m=26,x=5720,t=2,v=880,p={79677},g={0,-1924,-2944},e={0,-1924,-2944},gn="Skonk",f=40}
t[79731]={n="The Troll Scroll",l=35,m=1,x=4620,t=2,v=711,e={0,-11629,-55},en="Hemet Nesingwary",si="Deciphered Troll Scroll",f=40}
t[79939]={n="The Broken Hammer",l=40,m=35,x=5720,t=2,v=1232,r=4294967373,g={1,-2090,1864},e={0,-8564,881},gn="Broken Warhammer",en="Katherine the Pure",f=40}
t[79940]={n="A Lost Brother",l=40,m=35,x=5720,t=2,v=880,r=5,p={79939},g={0,-8564,881},e={0,-8564,881},gn="Katherine the Pure",f=168}
t[79945]={n="Orders from the Grand Crusader",l=40,m=35,x=5720,t=2,v=1232,r=4294967373,e={0,-8564,881},en="Katherine the Pure",f=40}
t[79946]={n="A Brother In Need",l=40,m=35,x=5720,t=2,v=880,r=5,p={79945},g={0,-8564,881},gn="Katherine the Pure",en="Aeonas",f=168}
t[79953]={n="A Ludite's Guide to Caring for Your Demonic Pet",l=35,m=1,x=4620,t=1,v=2706,g={0,1667,169},e={0,1667,169},ga={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"},{0,-9965,-3634,"Book"}},ea={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"}},gn="Owen Thadd",f=8}
t[79963]={n="By The Light's Grace",l=40,m=35,x=5720,t=2,v=880,r=5,gn="Aeonas",f=168}
t[79970]={n="Aeonas the Vindicated",l=40,m=35,x=5720,t=2,v=880,r=4294967373,e={0,-8565,878},ea={{0,-8565,878,"Aeonas the Vindicated"},{0,-8362,1070,"Aeonas the Vindicated"}},gn="Aeonas",en="Aeonas the Vindicated",f=40}
t[79974]={n="Wet Job",l=32,m=14,x=4012,t=2,v=963,p={79980},g={1,1295,1312},e={0,-4725,-3356},gn="Mound of Dirt",en="Carved Figurine",f=40}
t[79975]={n="Eagle's Fist",l=32,m=14,x=4012,t=2,v=836,p={79974},g={0,-4725,-3356},e={0,-712,-1677},gn="Carved Figurine",en="Messenger Bag",f=40}
t[79976]={n="This Must Be The Place",l=32,m=14,x=4012,t=3,v=617,p={79975},g={0,-712,-1677},e={0,-714,-1677},gn="Messenger Bag",en="Hastily Rolled-Up Satchel",f=40}
t[79980]={n="Scramble",l=24,m=14,x=2587,t=2,v=783,p={79192},g={1,1204,1253},e={1,1295,1312},gn="Pocket Litter",en="Mound of Dirt",f=40}
t[80001]={n="Rekindle",l=40,m=1,x=5720,t=4,v=238,g={1,1210,1263},e={1,1210,1263},o={1,-3105,-1201,1,2376,-5964,1,2239,-5802},gn="Firepit",f=8}
t[80241]={n="The Origins of Smithing",l=40,m=40,x=5720,t=1,v=2860,r=4294967373,ex={2758},g={0,-8422,631},e={0,-8422,631},gn="Hank the Hammer",sk={164,1},f=72}
t[80324]={n="The Mad King",l=40,m=40,x=5720,t=2,v=880,r=4294967373,e={0,-4828,-1257},en="High Tinker Mekkatorque",f=40}
t[80325]={n="The Mad King",l=40,m=40,x=5720,t=2,v=880,r=8589934770,e={1,2036,-4746},en="Nogg",f=40}
t[80411]={n="The Talisman of Kazdor",l=50,m=45,x=8250,t=2,v=1597,p={80526},g={0,1,-1581},e={0,1,-1581},gn="Fahrad",f=8}
t[80453]={n="Best Laid Plans",l=50,m=45,x=8250,t=2,v=1269,g={0,1,-1581},e={0,7,-1623},gn="Fahrad",en="Zan Shivsproket",f=40}
t[80454]={n="One Last Drop",l=50,m=45,x=8250,t=2,v=1269,g={0,7,-1623},e={0,-321,1472},gn="Zan Shivsproket",en="Dead Drop",f=40}
t[80455]={n="Biding Our Time",l=50,m=45,x=8250,t=2,v=1269,g={0,-321,1472},e={0,1,-1581},gn="Dead Drop",en="Fahrad",f=40}
t[80526]={n="Fool Me Twice",l=50,m=45,x=8250,t=2,v=1777,g={0,1,-1581},e={0,1,-1581},gn="Fahrad",f=40}
t[81570]={n="Jarl Needs a Blade",l=35,m=30,x=4620,t=2,v=711,ex={1203},g={1,-2953,-3885},e={1,-2953,-3885},gn="\"Swamp Eye\" Jarl",f=40}
t[81730]={n="Duskwood Mission I: Defeat Worgen",l=27,m=23,x=3088,t=3,v=440,g={0,-10638,-392},e={0,-10638,-392},o={0,-10980,-911,0,-11067,-921,0,-10997,-783},gn="Field Captain Palandar",f=8}
t[81731]={n="Duskwood Mission II: Defeat Ogres",l=27,m=23,x=3088,t=2,v=449,g={0,-10638,-392},e={0,-10638,-392},o={0,-11198,-156,0,-11120,-158,0,-10996,-72},gn="Field Captain Palandar",f=8}
t[81732]={n="Duskwood Mission III: Defeat Dragonkin",l=27,m=23,x=3088,t=2,v=646,g={0,-10638,-392},e={0,-10638,-392},o={0,-11087,-532,0,-10995,-441,0,-10991,-524},gn="Field Captain Palandar",f=8}
t[81733]={n="Duskwood Mission IV: Ogre Intelligence",l=27,m=23,x=3088,t=1,v=1544,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=8}
t[81734]={n="Duskwood Mission V: Worgen Intelligence",l=27,m=23,x=3088,t=1,v=1544,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=8}
t[81735]={n="Duskwood Mission VI: Dragon Intelligence",l=27,m=23,x=3088,t=1,v=1544,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=8}
t[81736]={n="Duskwood Mission VII: Recover Shadowscythe",l=27,m=23,x=3088,t=2,v=445,g={0,-10638,-392},e={0,-10638,-392},o={0,-10930,-941},gn="Field Captain Palandar",f=8}
t[81737]={n="Duskwood Mission VIII: Recover Ogre Magi text",l=27,m=23,x=3088,t=2,v=452,g={0,-10638,-392},e={0,-10638,-392},o={0,-11158,-131,0,-11234,-190},gn="Field Captain Palandar",f=8}
t[81738]={n="Duskwood Mission IX: Recover Dragon Egg",l=27,m=23,x=3088,t=2,v=489,g={0,-10638,-392},e={0,-10638,-392},o={0,-11027,-487},gn="Field Captain Palandar",f=8}
t[81739]={n="Duskwood Mission X: Nightmare Moss",l=27,m=23,x=3088,t=1,v=1544,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=8}
t[81740]={n="Duskwood Mission XI: Cold Iron Ore",l=27,m=23,x=3088,t=1,v=1544,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=8}
t[81741]={n="Duskwood Mission XII: Dream-Touched Dragonscale",l=27,m=23,x=3088,t=2,v=677,g={0,-10638,-392},e={0,-10638,-392},o={0,-10996,-427,0,-11086,-525,0,-10996,-518},gn="Field Captain Palandar",f=8}
t[81742]={n="Duskwood Mission XIII: Defeat Ylanthrius",l=27,m=23,x=3088,t=1,v=979,g={0,-10638,-392},e={0,-10638,-392},o={0,-10997,-414,0,-11081,-434,0,-11004,-519},gn="Field Captain Palandar",f=8}
t[81743]={n="Duskwood Mission XIV: Defeat Vvarc'zul",l=27,m=23,x=3088,t=2,v=647,g={0,-10638,-392},e={0,-10638,-392},o={0,-11217,-169},gn="Field Captain Palandar",f=8}
t[81744]={n="Duskwood Mission XV: Defeat Amokarok",l=27,m=23,x=3088,t=2,v=616,g={0,-10638,-392},e={0,-10638,-392},o={0,-11079,-941},gn="Field Captain Palandar",f=8}
t[81745]={n="Duskwood Mission XVI: Rescue Kroll Mountainshade",l=27,m=23,x=3088,t=2,v=475,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=40}
t[81746]={n="Duskwood Mission XVII: Rescue Alara Grovemender",l=27,m=23,x=3088,t=2,v=475,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=40}
t[81747]={n="Duskwood Mission XVIII: Rescue Elenora Marshwalker",l=27,m=23,x=3088,t=2,v=475,g={0,-10638,-392},e={0,-10638,-392},gn="Field Captain Palandar",f=40}
t[81762]={n="Some Good News",l=50,m=45,x=8250,t=2,v=1269,r=4294967373,g={0,-8565,878},e={0,-8564,881},ga={{0,-8565,878,"Aeonas the Vindicated"},{0,-8362,1070,"Aeonas the Vindicated"}},gn="Aeonas the Vindicated",en="Katherine the Pure",f=40}
t[81764]={n="The Mysterious Merchant",l=50,m=45,x=8250,t=2,v=1269,r=4294967373,g={0,-8564,881},e={1,-3622,-4466},gn="Katherine the Pure",en="Elrick",f=40}
t[81765]={n="Elrick, Paladin of the Silver Hand",l=50,m=45,x=8250,t=2,v=1269,r=4294967373,g={1,-3622,-4466},e={1,-3616,-4471},gn="Elrick",en="Innkeeper Janene",f=40}
t[81766]={n="The Bloody Missive",l=50,m=45,x=8250,t=2,v=1269,r=4294967373,e={0,-8564,881},en="Katherine the Pure",f=40}
t[81786]={n="Hinterlands Mission I: Defeat Moonkin",l=52,m=47,x=8808,t=2,v=2404,g={0,584,-3939},e={0,584,-3939},o={0,415,-3779,0,319,-3776,0,293,-3871},gn="Field Captain Korlian",f=8}
t[81787]={n="Hinterlands Mission II: Defeat Giant Turtles",l=52,m=47,x=8808,t=2,v=3304,g={0,584,-3939},e={0,584,-3939},o={0,411,-4017,0,422,-4136,0,312,-4147},gn="Field Captain Korlian",f=8}
t[81788]={n="Hinterlands Mission III: Defeat Dragonkin",l=52,m=47,x=8808,t=4,v=1249,g={0,584,-3939},e={0,584,-3939},o={0,414,-3408,0,406,-3323,0,533,-3398},gn="Field Captain Korlian",f=8}
t[81789]={n="Hinterlands Mission IV: Dragon Intelligence",l=52,m=47,x=8808,t=2,v=4404,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=8}
t[81790]={n="Materials of Significance",l=53,m=45,x=9094,t=4,v=644,r=4294967373,g={1,5140,-929},e={1,5140,-929},o={1,5593,-894,1,5693,-726,1,5613,-700},gn="Gregory",f=8}
t[81817]={n="Hinterlands Mission V: Turtle Intelligence",l=52,m=47,x=8808,t=2,v=4404,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=8}
t[81820]={n="Hinterlands Mission VI: Moonkin Intelligence",l=52,m=47,x=8808,t=2,v=4404,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=8}
t[81826]={n="Hinterlands Mission VII: Recover Star-Touched Dragonegg",l=52,m=47,x=8808,t=4,v=1266,g={0,584,-3939},e={0,584,-3939},o={0,471,-3323},gn="Field Captain Korlian",f=8}
t[81830]={n="Hinterlands Mission VIII: Recover Elunar Relic",l=52,m=47,x=8808,t=3,v=1518,g={0,584,-3939},e={0,584,-3939},o={0,348,-3763,0,419,-3789},gn="Field Captain Korlian",f=8}
t[81832]={n="Hinterlands Mission IX: Recover Dreampearl",l=52,m=47,x=8808,t=4,v=1250,g={0,584,-3939},e={0,584,-3939},o={0,78,-4359},gn="Field Captain Korlian",f=8}
t[81833]={n="Hinterlands Mission X: Star Lotus",l=52,m=47,x=8808,t=2,v=4404,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=8}
t[81834]={n="Hinterlands Mission XI: Starsilver Ore",l=52,m=47,x=8808,t=2,v=4404,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=8}
t[81835]={n="Hinterlands Mission XII: Starshells",l=52,m=47,x=8808,t=3,v=2162,g={0,584,-3939},e={0,584,-3939},o={0,411,-4017,0,422,-4136,0,312,-4147},gn="Field Captain Korlian",f=8}
t[81837]={n="Hinterlands Mission XIII: Defeat Florius",l=52,m=47,x=8808,t=3,v=1891,g={0,584,-3939},e={0,584,-3939},o={0,466,-3331,0,525,-3361,0,425,-3361},gn="Field Captain Korlian",f=8}
t[81838]={n="Hinterlands Mission XIV: Defeat Doomkin",l=52,m=47,x=8808,t=2,v=2399,g={0,584,-3939},e={0,584,-3939},o={0,408,-3783,0,340,-3743},gn="Field Captain Korlian",f=8}
t[81839]={n="Hinterlands Mission XV: Defeat Ghamoo-Raja",l=52,m=47,x=8808,t=2,v=2455,g={0,584,-3939},e={0,584,-3939},o={0,779,-4004,0,135,-4362,0,91,-4316},gn="Field Captain Korlian",f=8}
t[81850]={n="Hinterlands Mission XVI: Rescue Elianar Shadowdrinker",l=52,m=47,x=8808,t=4,v=1355,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=40}
t[81851]={n="Hinterlands Mission XVII: Rescue Serlina Starbright",l=52,m=47,x=8808,t=4,v=1355,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=40}
t[81852]={n="Hinterlands Mission XVIII: Rescue Veanna Cloudsleeper",l=52,m=47,x=8808,t=4,v=1355,g={0,584,-3939},e={0,584,-3939},gn="Field Captain Korlian",f=40}
t[81855]={n="Feralas Mission I: Defeat Children of Cenarius",l=52,m=47,x=8808,t=3,v=1396,g={1,-2941,2078},e={1,-2941,2078},o={1,-3321,2314,1,-3184,2222,1,-3407,2332},gn="Field Captain Arunnel",f=8}
t[81856]={n="Feralas Mission II: Defeat Harpies",l=52,m=47,x=8808,t=4,v=1255,g={1,-2941,2078},e={1,-2941,2078},o={1,-2822,2597,1,-2823,2703,1,-3064,2801},gn="Field Captain Arunnel",f=8}
t[81857]={n="Feralas Mission III: Defeat Dragonkin",l=52,m=47,x=8808,t=2,v=2336,g={1,-2941,2078},e={1,-2941,2078},o={1,-3083,1755,1,-2941,2085,1,-3089,1981},gn="Field Captain Arunnel",f=8}
t[81858]={n="Feralas Mission IV: Dragon Intelligence",l=52,m=47,x=8808,t=2,v=4404,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=8}
t[81859]={n="Feralas Mission V: Cenarion Intelligence",l=52,m=47,x=8808,t=2,v=4404,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=8}
t[81860]={n="Feralas Mission VI: Harpy Intelligence",l=52,m=47,x=8808,t=2,v=4404,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=8}
t[81861]={n="Feralas Mission VII: Recover Moonglow Dragonegg",l=52,m=47,x=8808,t=3,v=1481,g={1,-2941,2078},e={1,-2941,2078},o={1,-3164,1918},gn="Field Captain Arunnel",f=8}
t[81863]={n="Feralas Mission VIII: Recover Keeper's Notes",l=52,m=47,x=8808,t=3,v=1441,g={1,-2941,2078},e={1,-2941,2078},o={1,-3293,2314,1,-3247,2203},gn="Field Captain Arunnel",f=8}
t[81864]={n="Feralas Mission IX: Recover Harpy Screed",l=52,m=47,x=8808,t=4,v=1248,g={1,-2941,2078},e={1,-2941,2078},o={1,-3103,2773,1,-2983,2738},gn="Field Captain Arunnel",f=8}
t[81865]={n="Feralas Mission X: Moonroot",l=52,m=47,x=8808,t=2,v=4404,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=8}
t[81866]={n="Feralas Mission XI: Greater Moonstone",l=52,m=47,x=8808,t=3,v=1557,g={1,-2941,2078},e={1,-2941,2078},o={1,-3059,2203,1,-3178,2224,1,-3307,2217},gn="Field Captain Arunnel",f=8}
t[81867]={n="Feralas Mission XII: Greater Moondragon Scales",l=52,m=47,x=8808,t=2,v=2479,g={1,-2941,2078},e={1,-2941,2078},o={1,-3083,1755,1,-3034,2210,1,-2941,2085},gn="Field Captain Arunnel",f=8}
t[81868]={n="Feralas Mission XIII: Defeat Tyrannikus",l=52,m=47,x=8808,t=2,v=2493,g={1,-2941,2078},e={1,-2941,2078},o={1,-3076,1800,1,-2895,1897,1,-3154,1716},gn="Field Captain Arunnel",f=8}
t[81870]={n="Feralas Mission XIV: Defeat Alondrius",l=52,m=47,x=8808,t=2,v=2703,g={1,-2941,2078},e={1,-2941,2078},o={1,-2939,1988,1,-2944,2370,1,-2932,2231},gn="Field Captain Arunnel",f=8}
t[81871]={n="Feralas Mission XV: Defeat Slirena",l=52,m=47,x=8808,t=3,v=1819,g={1,-2941,2078},e={1,-2941,2078},o={1,-3025,2717,1,-2969,2773},gn="Field Captain Arunnel",f=8}
t[81872]={n="Feralas Mission XVI: Rescue Mellias Earthtender",l=52,m=47,x=8808,t=4,v=1355,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=40}
t[81873]={n="Feralas Mission XVII: Rescue Nerene Brooksinger",l=52,m=47,x=8808,t=4,v=1355,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=40}
t[81874]={n="Feralas Mission XVIII: Rescue Jamniss Treemender",l=52,m=47,x=8808,t=4,v=1355,g={1,-2941,2078},e={1,-2941,2078},gn="Field Captain Arunnel",f=40}
t[81885]={n="The Ritual",l=53,m=45,x=9094,t=3,v=1399,g={1,5136,-952},e={1,5136,-952},gn="Aeonas the Vindicated",f=40}
t[81900]={n="The Burning Beast",l=54,m=45,x=9385,t=3,v=1778,g={0,-6641,-649},e={0,-10886,-2938},gn="Weathered Etching",en="Bloodmage Lynnore",f=40}
t[81917]={n="Chains That Bind",l=54,m=45,x=9385,t=3,v=1853,p={81900},g={0,-10886,-2938},e={0,-10886,-2938},o={0,-11262,-2555,0,-11485,-2688,0,-11308,-2556},gn="Bloodmage Lynnore",f=8}
t[81919]={n="Brought to Heel",l=54,m=45,x=9385,t=3,v=1431,g={0,-10886,-2938},e={0,-10886,-2938},o={0,-11345,-2732,0,-11590,-2778,0,-11348,-2784},gn="Bloodmage Lynnore",f=8}
t[81924]={n="Wisdom of the Guardians",l=50,m=40,x=8250,t=2,v=1269,r=40,g={1,-5559,1466},e={1,-5559,1466},gn="Tyrisius",f=168}
t[81944]={n="A Newly Discovered Purpose...",l=53,m=45,x=9094,t=3,v=1399,r=4294967373,g={0,84,-1093},e={0,84,-1093},gn="Brave Stonetorch",f=40}
t[81951]={n="The Liminal and the Arcane",l=45,m=1,x=6930,t=3,v=569,g={0,1667,169},e={0,1667,169},ga={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"},{1,-3094,1925,"Book"}},ea={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"}},o={1,-3094,1925},gn="Owen Thadd",f=8}
t[82062]={n="Ever After",l=56,m=48,x=9979,t=4,v=1535,e={0,-7418,-1315},en="Rugged Traveler",f=40}
t[82068]={n="Fight the Nightmare Incursions",l=52,m=47,x=8808,t=4,v=1355,g={0,584,-3939},e={0,584,-3939},ga={{0,584,-3939,"Field Captain Korlian"},{1,-2941,2078,"Field Captain Arunnel"}},ea={{0,584,-3939,"Field Captain Korlian"},{1,-2941,2078,"Field Captain Arunnel"}},gn="Field Captain Korlian",f=40}
t[82084]={n="A Lesson in Literacy",l=45,m=42,x=6930,t=5,v=385,g={0,1667,169},e={0,1667,169},ga={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"}},ea={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"}},o={1,-5240,308,1,-5344,295,1,-5340,45},gn="Owen Thadd",f=9}
t[82135]={n="The Price of Hope",l=53,m=44,x=9094,t=3,v=1399,g={1,5136,-952},e={0,-8564,881},gn="Aeonas the Vindicated",en="Katherine the Pure",f=40}
t[82656]={n="Wild Leather Vest",l=45,m=30,x=6930,t=2,v=1066,r=8589934770,ex={2856},g={1,-4355,269},e={1,-4355,269},gn="Jangdor Swiftstrider",sk={165,1},f=104}
t[82657]={n="Wild Leather Vest",l=45,m=30,x=6930,t=2,v=1066,r=4294967373,ex={2849},g={1,-4345,3313},e={1,-4345,3313},gn="Pratt McGrubben",sk={165,1},f=104}
t[82662]={n="The Way of the Weaponsmith",l=40,m=40,x=5720,t=2,v=880,r=13,g={0,-4799,-1111},e={0,-4799,-1111},gn="Ironus Coldsteel",sk={164,1},f=232}
t[83934]={n="Show Me the Money!",l=60,m=55,x=11220,t=4,v=1726,g={0,-14398,402},e={0,-14398,402},gn="Pix Xizzix",f=40}
t[84124]={n="Legacy of Valor",l=60,m=55,x=11220,t=4,v=1726,e={0,-7574,-1424},en="Altar of Reverence",f=40}
t[84135]={n="Beach Bot",l=60,m=55,x=11220,t=4,v=1726,g={1,-10084,-4304},e={1,-10089,-4310},gn="Half-Buried Mech",en="Access Hatch",f=40}
t[84137]={n="Mechanical Romance",l=60,m=55,x=11220,t=4,v=1726,g={1,-10084,-4304},e={1,-11635,-4719},ea={{1,-11635,-4719,"Sebastian Jurgens"},{1,-10268,-4034,"Sebastian Jurgens"}},gn="Half-Buried Mech",en="Sebastian Jurgens",f=40}
t[84138]={n="Frosty Favors",l=60,m=55,x=11220,t=4,v=636,g={1,-11635,-4719},e={1,6787,-4669},ga={{1,-11635,-4719,"Sebastian Jurgens"},{1,-10268,-4034,"Sebastian Jurgens"}},ea={{1,6787,-4669,"Nami"},{1,4888,-3010,"Nami"}},gn="Sebastian Jurgens",en="Nami",f=40}
t[84146]={n="Red Bag Blues",l=60,m=55,x=11220,t=4,v=1726,g={1,6787,-4669},e={0,-7508,-1819},ga={{1,6787,-4669,"Nami"},{1,4888,-3010,"Nami"}},gn="Nami",en="Red Bag",f=40}
t[84147]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=8,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=141}
t[84148]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84149]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84150]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84151]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84152]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84153]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84154]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[84155]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84156]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84157]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84158]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84159]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84160]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84161]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84162]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[84163]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=758,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84164]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=744,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84165]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=697,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84166]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=758,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84167]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=766,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84168]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=749,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84169]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=732,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84170]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=685,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84171]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=758,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84172]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=744,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84173]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=697,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84174]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=766,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84175]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=749,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84176]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=758,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84177]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=732,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84178]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=685,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84179]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=440,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84180]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=431,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84181]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=411,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84182]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=423,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84183]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=440,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84184]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=408,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84186]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=403,r=4294967373,c=1024,g={0,3357,-3380},e={0,-4846,-1059},gn="Anthion Harmon",en="Deliana",f=13}
t[84187]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=640,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84188]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=622,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84189]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=580,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84190]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=640,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84191]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=575,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84192]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=619,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84193]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=611,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84194]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=564,r=8589934770,c=1024,g={0,3357,-3380},e={1,1916,-4172},gn="Anthion Harmon",en="Mokvar",f=13}
t[84195]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84196]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84198]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=887,r=4294967373,c=1024,g={0,-4846,-1059},gn="Deliana",f=13}
t[84200]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84202]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[84203]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84204]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=887,r=8589934770,c=1024,f=13}
t[84208]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84210]={n="Saving the Best for Last",l=60,m=58,x=11220,t=5,v=913,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[84211]={n="Poacher's Den",l=60,m=58,x=11220,t=4,v=798,g={0,-7508,-1819},e={1,6787,-4669},ea={{1,6787,-4669,"Nami"},{1,4888,-3010,"Nami"}},o={0,-7528,-1816},gn="Red Bag",en="Nami",f=8}
t[84212]={n="Bookin' it Back",l=60,m=58,x=11220,t=4,v=636,g={1,6787,-4669},e={1,-11635,-4719},ga={{1,6787,-4669,"Nami"},{1,4888,-3010,"Nami"}},ea={{1,-11635,-4719,"Sebastian Jurgens"},{1,-10268,-4034,"Sebastian Jurgens"}},gn="Nami",en="Sebastian Jurgens",f=40}
t[84213]={n="Rift Away",l=62,m=58,x=11866,t=2,v=1826,g={1,-11635,-4719},e={0,2114,611},ga={{1,-11635,-4719,"Sebastian Jurgens"},{1,-10268,-4034,"Sebastian Jurgens"}},gn="Sebastian Jurgens",en="Mech Arm",f=40}
t[84318]={n="Oi!",l=57,m=54,x=10282,t=3,v=2802,g={0,2015,-4554},e={0,2015,-4554},o={0,2012,-4558},gn="Orthas",f=8}
t[84319]={n="Oh No Ye Don't!",l=58,m=54,x=10590,t=4,v=1332,p={84318},g={0,2015,-4554},e={0,2015,-4554},o={0,2347,-3637,0,2459,-3669,0,2124,-3513},gn="Orthas",f=8}
t[84330]={n="A Wee Bit O' Necromancy",l=59,m=54,x=10903,t=5,v=1982,g={0,2015,-4554},e={0,1585,-3246},gn="Orthas",en="Rotting Dwarf Corpse",f=9}
t[84332]={n="A Thane's Gratitude",l=59,m=54,x=10903,t=4,v=1677,g={0,1585,-3250},e={0,1585,-3250},gn="Mysterious Chest",f=40}
t[84377]={n="End of the Dark Horde",l=60,m=60,x=11220,t=4,v=1726,e={0,-8815,362},ea={{0,-8815,362,"Master Mathias Shaw"},{0,-8954,521,"General Marcus Jonathan"}},en="Master Mathias Shaw",si="Head of Rend Blackhand",f=40}
t[84414]={n="Send Me On Me Way",l=59,m=54,x=10903,t=4,v=1677,g={0,1585,-3246},e={0,1585,-3250},gn="Rotting Dwarf Corpse",en="Mysterious Chest",f=40}
t[84555]={n="Nostro's Compendium",l=60,m=60,x=11220,t=5,v=1726,en="Lorekeeper Lydros",f=41}
t[85712]={n="The Art of the Armorsmith",l=40,m=40,x=5720,t=2,v=1144,r=8589934770,g={1,2049,-4800},e={1,2049,-4800},gn="Okothos Ironrager",sk={164,1},f=72}
t[85713]={n="The Art of the Armorsmith",l=40,m=40,x=5720,t=2,v=1144,r=4294967373,g={0,-4795,-1109},e={0,-4795,-1109},gn="Grumnus Steelshaper",sk={164,1},f=72}
t[86574]={n="Stonetalon Supply Run",l=24,m=20,x=2587,t=2,v=446,r=4294967373,g={1,1617,868},e={1,2730,1498},o={1,1732,632,1,1403,1009,1,1528,555},gn="Night Elf Courier",en="Innkeeper Faralia",f=8}
t[86576]={n="Bloodfury Trinkets",l=26,m=18,x=2917,t=2,v=556,r=8589934770,g={1,925,941},e={1,831,940},o={1,898,1749,1,669,1499,1,902,1620},gn="Maggran Earthbinder",en="Mor'rogal",f=8}
t[86577]={n="A Sampling of Putrescence",l=55,m=48,x=9680,t=4,v=1348,g={1,3999,-1299},e={1,3999,-1299},o={1,5442,-550,1,4631,-888,1,3901,-1490},gn="Kelek Skykeeper",f=8}
t[86585]={n="Banner of the Fallen",l=17,m=10,x=1570,t=2,v=452,r=4294967373,g={0,-6075,-2871},e={0,-5843,-2635},o={0,-6048,-2831,0,-6092,-2944},gn="Mountaineer Ylva",en="Captain Rugelfuss",f=8}
t[86611]={n="Stag Lord's Bauble",l=55,m=48,x=9680,t=3,v=1489,r=4294967373,ex={86612},g={1,5320,-779},e={1,6193,-1919},gn="Statue of Malorne",en="Golhine the Hooded",f=40}
t[86612]={n="Stag Lord's Bauble",l=55,m=48,x=9680,t=3,v=1489,r=8589934770,ex={86611},g={1,5320,-779},e={1,5127,-325},gn="Statue of Malorne",en="Winna Hazzard",f=40}
t[86613]={n="Excavation Tools",l=18,m=13,x=1702,t=2,v=325,r=4294967373,g={0,-5713,-3820},e={0,-5695,-3812},ga={{0,-5695,-3918,"Excavation Tools"},{0,-5594,-3878,"Excavation Tools"},{0,-5623,-3991,"Excavation Tools"}},o={0,-5695,-3918,0,-5594,-3878,0,-5721,-3829},gn="Excavation Tools",en="Prospector Ironband",f=8}
t[86614]={n="Silver of the Waves",l=20,m=13,x=1980,t=2,v=305,r=4294967373,g={0,-5284,-3254},e={0,-5210,-3105},gn="Discarded Fishing Toolbox",en="Khara Deepwater",f=40}
t[86615]={n="Treaty Obligations",l=51,m=40,x=8527,t=3,v=1545,r=4294967373,g={0,268,-2029},e={0,268,-2029},o={0,373,-2095},gn="Tove Redstone",f=8}
t[86616]={n="Repurposed Totems",l=48,m=45,x=7708,t=2,v=1022,r=4294967373,c=64,g={0,373,-2129},e={0,373,-2129},o={0,-207,-3406,0,-276,-3430,0,223,-4307},gn="Farseer Maret Firetend",f=12}
t[86620]={n="Fledgling Rescue",l=51,m=40,x=8527,t=3,v=1465,r=4294967373,g={0,325,-1950},e={0,325,-1950},o={0,165,-2113,0,168,-2204,0,50,-2206},gn="Gryphon Master Talonaxe",f=8}
t[86667]={n="Snowbound",l=10,m=10,x=770,t=2,v=275,r=4294967373,g={0,-5376,-3001},e={0,-4837,-3147},gn="Grenhild Darktalon",en="Norric Lochthane",f=8}
t[86746]={n="The Legashi Threat",l=53,m=47,x=9094,t=4,v=1083,g={1,4026,-5407},e={1,4026,-5407},o={1,4747,-6646,1,4504,-6416,1,4511,-6346},gn="Ekkal",f=8}
t[86752]={n="Report to Rageroar",l=53,m=47,x=9094,t=3,v=1399,g={1,4026,-5407},e={1,4662,-5422},gn="Ekkal",en="Gatekeeper Rageroar",f=40}
t[86757]={n="Slowing the Orc Advance",l=30,m=25,x=3630,t=4,v=263,r=4294967373,g={1,2094,-1153},e={1,2094,-1153},o={1,2455,-3431,1,2465,-3283,1,1607,-2461},gn="Shandrina",f=8}
t[86758]={n="Twisting the Knife",l=16,m=12,x=1443,t=3,v=207,r=4294967373,g={0,-5622,-4249},e={0,-5622,-4249},o={0,-5227,-3663,0,-5336,-3692,0,-5204,-3567},gn="Marek Ironheart",f=8}
t[86776]={n="Ingredients for the Forge",l=30,m=15,x=3630,t=1,v=1506,r=4294967373,g={0,-5344,-2932},e={0,-5344,-2932},gn="Morhan Coppertongue",sk={186,1},f=72}
t[86777]={n="Master Feardred",l=53,m=47,x=9094,t=3,v=1637,g={1,4618,-6472},e={1,4618,-6472},o={1,4496,-6411,1,4515,-6335},gn="Korsa",f=8}
t[86784]={n="Sticks and Bones",l=7,m=4,x=625,t=3,v=113,r=50,g={0,2289,391},e={0,2166,444},o={0,2220,245,0,2301,530,0,2283,313},gn="Deathguard Bartholomew",en="Eleanor Shackleton",f=128}
t[86791]={n="Missing Blackmaw Scouts",l=53,m=47,x=9094,t=3,v=1399,g={1,4662,-5422},e={1,4618,-6472},gn="Gatekeeper Rageroar",en="Korsa",f=40}
t[86792]={n="Thinning Their Forces",l=54,m=47,x=9385,t=4,v=1117,g={1,4618,-6472},e={1,4618,-6472},o={1,4730,-6657,1,4738,-6545,1,4843,-6646},gn="Korsa",f=8}
t[86796]={n="Later, Satyr",l=54,m=47,x=9385,t=3,v=1444,g={1,4848,-6654},e={1,4618,-6472},gn="Graal",en="Korsa",f=40}
t[86797]={n="Return to Rageroar",l=53,m=47,x=9094,t=3,v=1399,g={1,4618,-6472},e={1,4662,-5422},gn="Korsa",en="Gatekeeper Rageroar",f=40}
t[86798]={n="Timbermaw Reinforcements",l=55,m=47,x=9680,t=3,v=1489,g={1,4662,-5422},e={1,7031,-2106},gn="Gatekeeper Rageroar",en="Gorn One Eye",f=40}
t[86799]={n="Encroaching Corruption",l=53,m=47,x=9094,t=3,v=1399,g={1,4588,-5574},e={1,4682,-5392},gn="Furze",en="Elder Bramblesnap",f=40}
t[86804]={n="An Unlikely Source",l=53,m=47,x=9094,t=3,v=1399,g={1,4682,-5392},e={1,4632,-6203},gn="Elder Bramblesnap",en="Legashi Cauldron",f=40}
t[86812]={n="Transmuted Tincture",l=53,m=47,x=9094,t=3,v=1399,g={1,4682,-5392},e={1,4682,-5392},gn="Elder Bramblesnap",f=40}
t[86813]={n="Potential Panacea",l=53,m=47,x=9094,t=3,v=1399,g={1,4682,-5392},e={1,4682,-5392},gn="Elder Bramblesnap",f=40}
t[86814]={n="Blackmaw Counter-Offensive",l=55,m=47,x=9680,t=4,v=1008,g={1,7031,-2106},e={1,4662,-5422},o={1,4718,-6657,1,4709,-6730},gn="Gorn One Eye",en="Gatekeeper Rageroar",f=10}
t[86925]={n="Toil and Trouble",l=53,m=47,x=9094,t=3,v=2228,g={1,4632,-6203},e={1,4632,-6203},o={1,4747,-6646,1,4509,-6414,1,4502,-6344},gn="Legashi Cauldron",f=8}
t[86926]={n="Felfire Burn, Cauldron Bubble",l=53,m=47,x=9094,t=4,v=915,g={1,4632,-6203},e={1,4632,-6203},o={1,4505,-6408,1,4622,-6167,1,4606,-6291},gn="Legashi Cauldron",f=8}
t[86927]={n="Running Firewater",l=53,m=47,x=9094,t=3,v=1399,g={1,4632,-6203},e={1,4682,-5392},gn="Legashi Cauldron",en="Elder Bramblesnap",f=40}
t[87288]={n="Soft Saber Pelts",l=7,m=4,x=492,t=3,v=117,r=4294967373,g={1,9892,988},e={1,9892,988},o={1,9709,1139,1,9780,644,1,9925,1262},gn="Aldia",f=8}
t[87295]={n="Deflective Surface",l=52,m=46,x=8808,t=3,v=2049,r=4294967373,g={0,-10947,-3369},e={0,-10947,-3369},o={0,-11814,-2960,0,-11208,-3308,0,-11228,-3095},gn="Bernie Heisten",f=8}
t[87318]={n="Hearts of the Lost",l=33,m=28,x=4210,t=2,v=1010,r=4294967373,g={0,-2495,-2454},e={0,-2396,-2519},gn="Comar Villard",en="Essene Villard",f=40}
t[87346]={n="Chieftain Bloodmaw",l=55,m=47,x=9680,t=3,v=1655,g={1,7031,-2106},e={1,7031,-2106},o={1,6837,-1967},gn="Gorn One Eye",f=8}
t[87451]={n="Memories of Rockard",l=55,m=45,x=9680,t=3,v=1489,r=8589934770,e={0,-10461,-3319},en="Dispatch Commander Ruag",f=40}
t[87491]={n="Spark of Freedom",l=30,m=25,x=3630,t=2,v=558,r=4294967373,g={0,-2608,-2279},e={0,-2646,-2451},gn="Captive Fire Elemental",en="Roggo Harlbarrow",f=40}
t[87492]={n="Uncanny Crystal",l=55,m=50,x=5819,t=2,v=3493,g={1,-7840,-2117},e={1,-7840,-2117},o={1,-7822,-1920},gn="Torwa Pathfinder",f=16}
t[87494]={n="Microcrystal Contamination",l=55,m=45,x=5819,t=3,v=1963,g={1,-7840,-2117},e={1,-7840,-2117},o={1,-6948,-2341,1,-6934,-2426,1,-7427,-2338},gn="Torwa Pathfinder"}
t[87760]={n="Holy Diver",l=20,m=15,x=1980,t=3,v=203,r=4294967373,pg={4722,4723,4725,4727,4728,4730,4731,4732,4733},g={1,6342,543},e={1,6342,543},o={1,7768,-197,1,7730,-291,1,7842,-309},gn="Gwennyth Bly'Leggonde",f=8}
t[88756]={n="Bring Back a Bang",l=31,m=25,x=3819,t=3,v=594,r=4294967373,g={0,-2649,-2459},e={0,-2649,-2459},o={0,-2918,-2971,0,-2829,-2863,0,-2865,-2954},gn="Ashlan Stonesmirk",f=8}
t[88757]={n="Accessories of the Lost",l=33,m=28,x=4210,t=3,v=404,r=4294967373,p={87318},g={0,-2396,-2519},e={0,-2396,-2519},o={0,-2373,-2503},gn="Essene Villard",f=8}
t[88758]={n="Sentiments of the Lost",l=33,m=28,x=4210,t=2,v=648,r=4294967373,p={88757},g={0,-2396,-2519},e={0,-2495,-2454},gn="Essene Villard",en="Comar Villard",f=40}
t[88807]={n="Slay the Spitelash",l=48,m=45,x=7708,t=1,v=2637,r=4294967373,g={1,2691,-3875},e={1,2691,-3875},o={1,3292,-4974,1,3547,-4850,1,3554,-4760},gn="Commander Truesong",f=8}
t[88809]={n="Preserving Eldarath",l=52,m=45,x=8808,t=4,v=1191,r=4294967373,p={88807},g={1,2691,-3875},e={1,2691,-3875},o={1,3656,-5339,1,3526,-5342,1,3402,-5114},gn="Commander Truesong",f=8}
t[88812]={n="Reclaiming Ravencrest",l=55,m=47,x=9680,t=3,v=2085,r=4294967373,p={88807},g={1,2691,-3875},e={1,2691,-3875},gn="Commander Truesong",f=40}
t[88813]={n="The Head of the Serpent",l=55,m=47,x=9680,t=4,v=962,r=4294967373,pg={88809,88812},g={1,2691,-3875},e={1,2691,-3875},o={1,3548,-5357},gn="Commander Truesong",f=8}
t[88821]={n="Making Contact",l=51,m=47,x=8527,t=3,v=2196,r=4294967373,p={88807},g={1,2691,-3875},e={1,3898,-5843},gn="Commander Truesong",en="Saria Fairmoon",f=40}
t[88857]={n="Saving a Sentinel",l=47,m=45,x=7444,t=2,v=1145,r=4294967373,g={1,3249,-4322},e={1,2691,-3875},gn="Sentinel Keldara Sunblade",en="Commander Truesong",f=40}
t[88884]={n="Highborne Tablets",l=52,m=47,x=8808,t=4,v=970,r=4294967373,p={88917},g={1,3898,-5843},e={1,3898,-5843},o={1,3665,-5772,1,3475,-5752,1,3184,-5812},gn="Saria Fairmoon",f=8}
t[88917]={n="Slithering Looters",l=52,m=47,x=8808,t=3,v=2163,r=4294967373,p={88821},g={1,3898,-5843},e={1,3898,-5843},o={1,3631,-5356},gn="Saria Fairmoon",f=8}
t[89001]={n="Home on the Range",l=48,m=45,x=7708,t=1,v=3693,r=4294967373,ex={91488},g={1,2725,-3916},e={1,2725,-3916},o={1,3414,-4396,1,2561,-5596,1,3102,-5107},gn="Berdun Cliffbrew",f=8}
t[89013]={n="Gettin' Buzzed",l=48,m=45,x=7708,t=2,v=1334,r=4294967373,p={89001,91488},ex={91608},g={1,2725,-3916},e={1,2725,-3916},o={1,3435,-4253,1,3547,-4262,1,3638,-4141},gn="Berdun Cliffbrew",f=8}
t[89015]={n="Deadliest Catch",l=56,m=50,x=9979,t=4,v=836,r=4294967373,p={89228,91610},g={1,2725,-3916},e={1,2725,-3916},o={1,5288,-7100,0,-635,1925,0,-1234,724},gn="Berdun Cliffbrew",f=8}
t[89037]={n="Murloc Thieves",l=52,m=47,x=8808,t=3,v=1386,r=4294967373,p={88884},g={1,3898,-5843},e={1,3898,-5843},o={1,4264,-7750,1,4262,-7836,1,4348,-7856},gn="Saria Fairmoon",f=8}
t[89038]={n="A Monumental Task",l=55,m=47,x=9680,t=3,v=1427,r=4294967373,p={89037},g={1,3898,-5843},e={1,3898,-5843},o={1,2315,-6888},gn="Saria Fairmoon",f=8}
t[89053]={n="Your Final Reward",l=55,m=47,x=9680,t=3,v=2085,r=4294967373,p={89038},g={1,3898,-5843},e={1,3928,-5782},gn="Saria Fairmoon",en="Saria's Knapsack",f=40}
t[89228]={n="Winter Frontier Fishery",l=48,m=45,x=7708,t=1,v=5850,r=4294967373,p={89001,91488},ex={91610},g={1,2725,-3916},e={1,2725,-3916},gn="Berdun Cliffbrew",f=8}
t[89470]={n="Ill Tidings",l=55,m=47,x=9680,t=3,v=1489,r=4294967373,p={89053},g={1,3928,-5782},e={1,2691,-3875},gn="Saria's Knapsack",en="Commander Truesong",f=40}
t[90487]={n="Ancient Allies",l=56,m=54,x=9979,t=4,v=1535,pg={93747,95611},g={1,4409,-3469},e={1,4353,-2774},gn="Ketharas",en="Fraxinus",f=40}
t[90647]={n="The Staff of the Mountain",l=57,m=54,x=10282,t=3,v=2639,pg={92317,92335,92500},g={1,4409,-3469},e={1,5133,-3312},gn="Ketharas",en="Tiala Whitemane",f=40}
t[90702]={n="Disturbed Grave",l=58,m=54,x=10590,t=3,v=2646,r=4294967373,g={1,5179,-1704},e={1,5038,-1468},o={1,4888,-1622,1,5203,-1719,1,5106,-1714},gn="Unmarked Grave",en="Sefira Everbright",f=8}
t[90750]={n="More Work?",l=55,m=54,x=9680,t=2,v=2468,r=4294967373,p={92449,95026},g={1,5038,-1468},e={1,5098,-1465},gn="Sefira Everbright",en="Daythor Brellan",f=40}
t[90789]={n="Scalebeard",l=60,m=60,x=11220,t=3,v=3004,g={1,3982,-4760},e={1,3982,-4760},o={1,3548,-5357},gn="Archmage Xylem",f=8}
t[90813]={n="Pay Dirt!",l=53,m=50,x=9094,t=4,v=1316,r=4294967373,e={1,2725,-3916},o={1,2352,-6188,1,4922,-6891,1,2563,-6022},en="Berdun Cliffbrew",f=8}
t[90854]={n="Leather for Inclement Weather",l=57,m=54,x=10282,t=4,v=353,r=8589934770,p={92449,95026},g={1,5036,-1402},e={1,5036,-1402},o={1,-6182,-1152},gn="Zet'gan",f=8}
t[90865]={n="Eyes of the Watchers",l=58,m=54,x=10590,t=3,v=2386,g={1,4869,-1576},e={1,4869,-1576},o={1,5008,-1861,1,5239,-1718,1,5077,-1861},gn="Eluneth",f=8}
t[90902]={n="Rediscovering the Light",l=2,m=2,x=85,t=3,v=51,r=16,c=2,p={364},g={0,1837,1628},e={0,1837,1628},o={0,1858,1601,0,1922,1610},gn="Aramis Hammerhand",f=132}
t[91208]={n="Coming to Terms",l=4,m=4,x=180,t=3,v=52,r=16,c=2,p={90902},g={0,1837,1628},e={0,1837,1628},o={0,1913,1782},gn="Aramis Hammerhand",f=132}
t[91209]={n="Continue Your Training",l=4,m=4,x=90,t=4,v=18,r=16,c=2,g={0,1837,1628},e={0,2250,313},o={0,2253,309},gn="Aramis Hammerhand",en="Shari Stilwell",f=132}
t[91282]={n="A Second Home",l=11,m=8,x=220,t=4,v=34,r=16,c=2,g={0,2250,313},e={0,2476,2048},gn="Shari Stilwell",en="Breton Samuels",f=164}
t[91285]={n="Murlocs at the Gates",l=11,m=7,x=875,t=3,v=218,r=16,g={0,2476,2048},e={0,2476,2048},o={0,2114,2322,0,2256,2270,0,2244,2356},gn="Breton Samuels",f=128}
t[91294]={n="Touring the Grounds",l=11,m=8,x=440,t=4,v=70,r=16,p={91285},g={0,2476,2048},e={0,2491,2035},o={0,2488,2012,0,2416,2044,0,2340,1999},gn="Breton Samuels",en="Danitha Morr",f=130}
t[91316]={n="Making Repairs",l=11,m=8,x=875,t=4,v=117,r=16,p={91294},g={0,2491,2008},e={0,2491,2008},o={0,1864,2595,0,1840,2473,0,1925,2600},gn="Jorin Croge",f=128}
t[91317]={n="The Tarnished",l=12,m=9,x=900,t=3,v=145,r=16,p={91294},g={0,2491,2035},e={0,2491,2035},o={0,1971,2441,0,1884,2468},gn="Danitha Morr",f=128}
t[91488]={n="Home on the Range",l=48,m=45,x=4400,t=1,v=4392,r=8589934770,ex={89001},g={1,3580,-4383},e={1,3580,-4383},o={1,3435,-4403,1,3526,-4235,1,3455,-4301},gn="Kurll",f=16}
t[91497]={n="Seals of the Sin'dorei",l=53,m=44,x=9094,t=3,v=2040,r=8589934770,p={3505},g={1,4283,-6294},e={1,4283,-6294},o={1,4368,-6780,1,4388,-6165,1,4377,-6650},gn="Sin'dorei Tome of Summoning",f=8}
t[91500]={n="An Explosive Gambit",l=55,m=44,x=9680,t=2,v=3013,r=8589934770,p={91497},g={1,4283,-6294},e={1,3601,-4406},o={1,4280,-6294},gn="Sin'dorei Tome of Summoning",en="Ag'tor Bloodfist",f=8}
t[91531]={n="Revenge Exacted",l=55,m=44,x=9680,t=3,v=1489,r=8589934770,p={91500},g={1,3601,-4406},e={1,1954,-4736},gn="Ag'tor Bloodfist",en="Belgrom Rockmaul",f=40}
t[91538]={n="Sin'dorei Tome of Summoning",l=55,m=44,x=9680,t=3,v=2323,r=8589934770,p={91497},g={1,4283,-6294},e={1,3603,-4421},gn="Sin'dorei Tome of Summoning",en="Jediga",f=40}
t[91547]={n="Sin'dorei Tome of Summoning",l=55,m=44,x=9680,t=3,v=2085,r=8589934770,p={91538},g={1,3603,-4421},e={1,1849,-4360},gn="Jediga",en="Zevrost",f=40}
t[91548]={n="Vek'zol",l=55,m=44,x=9680,t=4,v=714,r=8589934770,c=256,p={91547},g={1,1849,-4360},e={1,1849,-4360},o={0,-11338,-2570,0,-11270,-2555},gn="Zevrost",f=12}
t[91564]={n="Itching for a Fixing",l=57,m=54,x=10282,t=3,v=3784,g={1,5147,-1465},e={1,5147,-1465},gn="Hnaz Blunderflame",f=8}
t[91568]={n="Long Walks on the Beach",l=51,m=45,x=5047,t=4,v=518,r=8589934770,g={1,3587,-4418},e={1,3587,-4418},o={1,3211,-5605,1,3310,-5706,1,3807,-5721},gn="Izvi Gildfizz",f=16}
t[91569]={n="Blue Gold",l=53,m=45,x=3950,t=4,v=557,r=8589934770,g={1,3587,-4418},e={1,3587,-4418},o={1,4304,-6746},gn="Izvi Gildfizz"}
t[91607]={n="Pay Dirt!",l=53,m=50,x=9094,t=3,v=1376,r=8589934770,e={1,3587,-4418},o={1,2352,-6188,1,4922,-6891,1,2563,-6022},en="Izvi Gildfizz",f=8}
t[91608]={n="Gettin' Buzzed",l=48,m=45,x=4400,t=3,v=765,r=8589934770,p={89001,91488},ex={89013},g={1,3580,-4383},e={1,3580,-4383},o={1,3614,-4175,1,3502,-4104,1,3570,-4306},gn="Kurll",f=16}
t[91610]={n="Winter Frontier Fishery",l=48,m=45,x=7708,t=1,v=5850,r=8589934770,p={89001,91488},ex={89228},g={1,3580,-4383},e={1,3580,-4383},gn="Kurll",f=8}
t[91611]={n="Deadliest Catch",l=56,m=50,x=9979,t=4,v=836,r=8589934770,g={1,3580,-4383},e={1,3580,-4383},o={1,5288,-7100,0,-635,1925,0,-1234,724},gn="Kurll",f=8}
t[91685]={n="Ley of the Land",l=54,m=45,x=7004,t=4,v=1038,r=8589934770,p={91569},g={1,3587,-4418},e={1,3587,-4418},o={1,2586,-5336},gn="Izvi Gildfizz",f=16}
t[91688]={n="To the Summit of Eternity",l=59,m=54,x=10903,t=4,v=1677,r=4294967373,pg={92449,92591},ex={95248},g={1,5038,-1468},e={1,5147,-3319},gn="Sefira Everbright",en="Thisalee Crow",f=40}
t[91696]={n="Open Season",l=58,m=54,x=10590,t=4,v=1629,p={91698},g={1,4948,-2017},e={1,4645,-1638},gn="Barkskin Matriarch",en="Brerufa",f=40}
t[91697]={n="Meet the Elders",l=57,m=54,x=10282,t=3,v=3499,p={93831},g={1,4448,-1656},e={1,4476,-1680},gn="Osi Mistpaw",en="Elder Mistpaw",f=40}
t[91698]={n="Barkskin Breakout",l=58,m=54,x=10590,t=3,v=2821,g={1,4948,-2017},e={1,4948,-2017},o={1,4967,-1992,1,4910,-1967,1,4942,-1902},gn="Barkskin Matriarch",f=8}
t[91723]={n="Delicate Instruments",l=8,m=6,x=580,t=2,v=300,r=4294967373,g={0,-9555,-724},e={0,-9555,-724},o={0,-9265,-695,0,-9084,-580,0,-9230,-623},gn="Hamish Bergwort",f=8}
t[91724]={n="Delicate Instruments",l=10,m=7,x=770,t=2,v=219,r=4294967373,p={91723},g={0,-9555,-724},e={0,-9555,-724},o={0,-9170,-1027,0,-9066,-1026,0,-9328,523},gn="Hamish Bergwort",f=8}
t[91725]={n="Stolen Enchanting Supplies",l=10,m=7,x=770,t=3,v=107,r=4294967373,g={0,-9620,-658},e={0,-9620,-658},o={0,-8932,-797,0,-8856,-794,0,-8825,-871},gn="Blixie Fitzwink",f=8}
t[91732]={n="Good Steel",l=7,m=6,x=492,t=4,v=67,r=4294967373,g={0,-9416,-1328},e={0,-9416,-1328},o={0,-9108,-582,0,-9159,-575,0,-9173,-603},gn="Hagar Lowe",f=8}
t[91733]={n="Downstream",l=10,m=7,x=770,t=4,v=52,r=4294967373,g={0,-9604,-1120},e={0,-9604,-1120},o={0,-9899,-1137,0,-9708,-1040},gn="Ormin Pelford",f=8}
t[91734]={n="Remote Contact",l=52,m=44,x=8808,t=4,v=1355,r=8589934770,ex={91735,91737},g={0,1389,347},e={1,3603,-4421},gn="Andron Gant",en="Jediga",f=40}
t[91735]={n="Remote Contact",l=52,m=44,x=8808,t=3,v=1355,r=8589934770,ex={91734,91737},g={1,1955,-4459},e={1,3603,-4421},gn="Jes'rimon",en="Jediga",f=40}
t[91737]={n="Remote Contact",l=52,m=44,x=8808,t=4,v=929,r=8589934770,ex={91734,91735},g={1,-1065,-212},e={1,3603,-4421},gn="Magatha Grimtotem",en="Jediga",f=40}
t[91738]={n="An Apple Treat",l=10,m=7,x=770,t=1,v=385,r=4294967373,g={0,-9634,699},e={0,-9634,699},gn="Sergeant De Vries",f=8}
t[91740]={n="Croaky's Head",l=11,m=7,x=871,t=4,v=134,r=4294967373,e={0,-9775,-1408},en="Merell Ross",si="Croaky's Head",f=40}
t[91741]={n="Nibbled-On Book",l=2,m=1,x=118,t=3,v=31,r=4294967373,e={0,-8875,-186},en="Brother Paxton",si="Nibbled-On Book",f=40}
t[91743]={n="Rascally Rodents",l=2,m=1,x=118,t=3,v=64,r=4294967373,p={92124},g={0,-8875,-186},e={0,-8875,-186},o={0,-8721,-164,0,-8584,-166,0,-8787,-182},gn="Brother Paxton",f=8}
t[91745]={n="Mining Consultant",l=3,m=1,x=184,t=3,v=50,r=4294967373,p={91743},g={0,-8875,-186},e={0,-8685,-103},gn="Brother Paxton",en="Kelsey Fargo",f=40}
t[91746]={n="Elmpaw's Head",l=12,m=7,x=976,t=3,v=150,r=4294967373,e={0,-9380,-70},en="Helene Peltskinner",si="Elmpaw's Head",f=40}
t[91751]={n="Rough Wolf Pelts",l=8,m=5,x=580,t=3,v=104,r=4294967373,g={0,-9380,-70},e={0,-9380,-70},o={0,-9417,-905,0,-9790,-1265,0,-9423,-780},gn="Helene Peltskinner",sk={393,1},f=72}
t[91752]={n="The Big Picture",l=3,m=1,x=184,t=3,v=63,r=4294967373,p={91745},g={0,-8685,-103},e={0,-8903,-163},o={0,-8588,-172},gn="Kelsey Fargo",en="Marshal McBride",f=8}
t[91753]={n="An Enchanting Lesson",l=7,m=5,x=492,t=2,v=246,r=4294967373,g={0,-9576,-718},e={0,-9576,-718},gn="Kitta Firewind",sk={333,1},f=72}
t[91754]={n="Rub Some Dirt In It",l=56,m=54,x=9979,t=3,v=3162,g={1,4351,-2798},e={1,4351,-2798},o={1,4365,-3045,1,4259,-2800,1,4264,-2934},gn="Hyacinth",f=8}
t[91755]={n="Leaves to Ligatures",l=56,m=54,x=9979,t=3,v=4173,g={1,4351,-2798},e={1,4351,-2798},o={1,4504,-2931,1,4617,-2948,1,4732,-3012},gn="Hyacinth",f=8}
t[91758]={n="Follow That Kobold!",l=4,m=1,x=255,t=2,v=70,r=4294967373,p={91752},g={0,-8903,-163},e={0,-8884,-242},gn="Marshal McBride",en="Tordrin Sternblade",f=40}
t[91770]={n="Bark Bite",l=56,m=54,x=9979,t=3,v=3568,pg={91754,91755},g={1,4351,-2798},e={1,4353,-2774},o={1,4353,-2774},gn="Hyacinth",en="Fraxinus",f=10}
t[91772]={n="Shhh! We're Hunting Kobolds",l=4,m=1,x=255,t=2,v=184,r=4294967373,c=4,p={91758},g={0,-8884,-242},e={0,-9466,74},o={0,-9283,-36,0,-9161,-60,0,-9162,-136},gn="Tordrin Sternblade",en="Marshal Dughan",f=12}
t[91775]={n="Book Return",l=6,m=1,x=409,t=4,v=81,r=4294967373,p={91772},g={0,-9466,74},e={0,-9466,74},o={0,-9787,160,0,-9781,101,0,-9876,190},gn="Marshal Dughan",f=8}
t[91777]={n="Rare Books",l=7,m=1,x=492,t=4,v=59,r=4294967373,p={91775},g={0,-9466,74},e={0,-8875,-186},o={0,-9265,-695,0,-9082,-584,0,-9230,-623},gn="Marshal Dughan",en="Brother Paxton",f=8}
t[91794]={n="Flags of Our Forebears",l=59,m=54,x=10903,t=4,v=1068,r=8589934770,g={1,5075,-1402},e={1,5075,-1402},o={1,5579,-3059,1,5595,-2951,1,5563,-2578},gn="Kal'tinzan",f=8}
t[91858]={n="Diplomatic Incident",l=22,m=18,x=2274,t=2,v=577,r=16,g={0,2491,2035},e={0,516,1627},ea={{0,516,1627,"Trevan Rol"},{0,-161,-866,"Trevan Rol"}},gn="Danitha Morr",en="Trevan Rol",f=168}
t[91859]={n="A Curious Pair",l=22,m=18,x=2274,t=2,v=577,r=8589934770,p={91858},g={0,516,1627},e={0,493,1526},ga={{0,516,1627,"Trevan Rol"},{0,-161,-866,"Trevan Rol"}},gn="Trevan Rol",en="Deathguard Baldren",f=40}
t[91860]={n="A Grim Fate",l=22,m=18,x=2274,t=1,v=1277,r=8589934770,p={91859},g={0,493,1526},e={0,712,720},o={0,712,720},gn="Deathguard Baldren",en="Charred Remains",f=8}
t[91861]={n="Into Fenris Keep",l=22,m=18,x=2274,t=2,v=582,r=16,p={91860},g={0,712,720},e={0,1014,695},ea={{0,1014,695,"Lumina Windsinger"},{0,715,762,"Lumina Windsinger"}},gn="Charred Remains",en="Lumina Windsinger",f=168}
t[91862]={n="Lumina Windsinger",l=22,m=18,x=2274,t=2,v=733,r=8589934770,p={91861},g={0,1014,695},e={0,1014,695},ga={{0,1014,695,"Lumina Windsinger"},{0,715,762,"Lumina Windsinger"}},ea={{0,1014,695,"Lumina Windsinger"},{0,715,762,"Lumina Windsinger"}},o={0,988,686,0,1021,734},gn="Lumina Windsinger",f=8}
t[91877]={n="Demon Hunter's Hunter",l=55,m=55,x=9680,t=3,v=1489,g={1,3098,-6361},e={1,5700,-3125},ea={{1,5700,-3125,"Maerion Thaelemaches"},{1,5531,-2777,"Maerion Thaelemaches"}},gn="Loramus Thalipedes",en="Maerion Thaelemaches",f=40}
t[91881]={n="The Western Post",l=57,m=54,x=10282,t=4,v=1582,r=4294967373,p={95316},ex={94782},g={1,4321,-2600},e={1,5038,-1468},gn="Curious Crow",en="Sefira Everbright",f=40}
t[91882]={n="The Grand Alliance",l=55,m=55,x=9680,t=3,v=1489,r=4294967373,g={0,-10998,-3505},e={1,5038,-1468},gn="Ambassador Ardalan",en="Sefira Everbright",f=40}
t[91883]={n="Spear of the Skylord",l=59,m=55,x=10903,t=3,v=2783,g={1,4823,-2809},e={1,4823,-2809},o={1,4981,-2582,1,4973,-2693,1,4956,-2789},gn="Skylord Omnuron",f=8}
t[91920]={n="Wild Eyes",l=11,m=10,x=871,t=2,v=324,r=8589934770,p={430},g={0,1314,1206},e={0,522,1652},o={0,-3928,-900,0,1257,893,0,-4107,-781},gn="Quinn Yorick",en="Apothecary Renferrel",f=8}
t[91921]={n="Return to Quinn (Again)",l=11,m=10,x=871,t=3,v=177,r=8589934770,p={91920},g={0,522,1652},e={0,1314,1206},gn="Apothecary Renferrel",en="Quinn Yorick",f=40}
t[91923]={n="Celastrus the Bitter",l=57,m=54,x=10282,t=4,v=1636,g={1,4346,-2826},e={1,4346,-2826},o={1,4621,-3193,1,4484,-3193,1,4711,-3175},gn="Thylaen",f=8}
t[91952]={n="The Source of the Corruption",l=55,m=55,x=9680,t=3,v=1489,g={1,3986,-1303},e={1,4409,-3469},gn="Greta Mosshoof",en="Ketharas",f=40}
t[92008]={n="Premiere Parts",l=56,m=54,x=9979,t=3,v=2552,g={1,4888,-3010},e={1,6787,-4669},ea={{1,6787,-4669,"Nami"},{1,4888,-3010,"Nami"}},gn="Kaylaena Springwhisper",en="Nami",f=40}
t[92009]={n="Crate Expectations",l=56,m=54,x=9979,t=3,v=3429,p={92008},g={1,6787,-4669},e={1,4888,-3010},ga={{1,6787,-4669,"Nami"},{1,4888,-3010,"Nami"}},o={1,4864,-3021},gn="Nami",en="Kaylaena Springwhisper",f=8}
t[92011]={n="Rubble Rummage",l=58,m=54,x=10590,t=4,v=1077,p={92009},g={1,4888,-3010},e={1,4888,-3010},o={1,5471,-2606,1,5583,-2687,1,5367,-3055},gn="Kaylaena Springwhisper",f=8}
t[92014]={n="Fox Hole",l=57,m=54,x=10282,t=3,v=2643,r=4294967373,p={92015},g={1,5429,-2448},e={1,5429,-2448},o={1,5314,-2004,1,4700,-1628,1,4648,-1650},gn="Johun \"Punchy\" Dillas",f=8}
t[92015]={n="Area Denial Skunks",l=56,m=54,x=9979,t=3,v=2571,r=4294967373,g={1,5429,-2448},e={1,5429,-2448},gn="Johun \"Punchy\" Dillas",f=40}
t[92016]={n="Rootwork",l=60,m=56,x=11220,t=3,v=5207,p={92017},g={1,5223,-3295},e={1,5223,-3295},o={1,5462,-3503},gn="Marn Euhorn",f=8}
t[92017]={n="Cleansing Winds",l=59,m=56,x=10903,t=4,v=1349,g={1,5223,-3295},e={1,5223,-3295},o={1,4875,-1614,1,4734,-1608,1,4875,-1535},gn="Marn Euhorn",f=8}
t[92020]={n="Hol'anyee's Big Book of Big Lizards",l=55,m=55,x=9680,t=4,v=572,g={1,-6145,-1091},e={1,5133,-3312},gn="Hol'anyee Marshal",en="Tiala Whitemane",f=40}
t[92064]={n="Tree Free",l=56,m=54,x=9979,t=3,v=5150,r=4294967373,p={92702},g={1,4547,-1802},e={1,4547,-1802},o={1,4530,-1810,1,4577,-1809},gn="Fenwick Togglespring",f=8}
t[92065]={n="Blackmaw Reclamation",l=60,m=47,x=11220,t=5,v=3175,p={86814},g={1,4662,-5422},e={1,4662,-5422},gn="Gatekeeper Rageroar",f=9}
t[92066]={n="The Twin Bears",l=55,m=47,x=9680,t=5,v=984,g={1,4662,-5371},e={1,4662,-5371},gn="Lorekeeper Nok",f=9}
t[92067]={n="Feeding Time!",l=55,m=45,x=9680,t=3,v=1489,gn="Flesh-Eating Lasher",f=40}
t[92069]={n="Claws That Rend, Tusks that Gore",l=58,m=45,x=10590,t=5,v=1077,g={1,3901,-5427},e={1,3901,-5427},gn="Ogtinc",f=9}
t[92070]={n="A Lost Memento",l=55,m=47,x=9680,t=5,v=1569,e={1,4730,-5468},o={1,4503,-5077,1,4399,-5112,1,4187,-5270},en="Unele",si="Feathered Charm Necklace",f=9}
t[92094]={n="Rocket Gnomes",l=57,m=52,x=10282,t=4,v=1582,f=40}
t[92100]={n="Anywhere But Here",l=58,m=54,x=10590,t=3,v=2802,g={1,4932,-1631},e={1,5228,-1229},gn="Veteran of the Third War",en="Embroidered Scabbard",f=40}
t[92101]={n="Lifted by Legacy",l=58,m=54,x=10590,t=4,v=687,p={96550},g={1,5228,-1229},e={1,-4674,-1837},o={1,-4671,-1837},gn="Veteran of the Third War",en="Carving",f=8}
t[92102]={n="Praise",l=58,m=54,x=10590,t=4,v=1145,g={1,-4685,-1837},e={1,5126,-1878},gn="Veteran of the Third War",f=40}
t[92109]={n="My First Alchemy Set",l=10,m=10,x=770,t=4,v=78,r=4294967373,g={0,-11099,1519},e={0,-11099,1519},ga={{0,-11099,1519,"Odd Child"},{0,-11243,1575,"Odd Child"}},ea={{0,-11099,1519,"Odd Child"},{0,-11243,1575,"Odd Child"}},o={1,3509,-91,0,1116,1280,0,1401,1019},gn="Odd Child",sk={171,1},f=72}
t[92110]={n="My First Real Potion",l=10,m=10,x=770,t=4,v=40,r=4294967373,p={92109},g={0,-11099,1519},e={0,-11099,1519},ga={{0,-11099,1519,"Odd Child"},{0,-11243,1575,"Odd Child"}},ea={{0,-11099,1519,"Odd Child"},{0,-11243,1575,"Odd Child"}},o={0,-3928,-900,0,1257,893,0,-4107,-781},gn="Odd Child",sk={171,1},f=72}
t[92111]={n="Of Friend and Fur",l=57,m=54,x=10282,t=3,v=2774,p={93952},g={1,4645,-1638},e={1,4448,-1656},gn="Brerufa",en="Osi Mistpaw",f=40}
t[92124]={n="Book Inventory",l=2,m=1,x=118,t=3,v=33,r=4294967373,p={91741},g={0,-8875,-186},e={0,-8882,-183},gn="Brother Paxton",en="Daniel",f=40}
t[92147]={n="Highfeather Helper",l=58,m=55,x=10590,t=3,v=2704,g={1,4825,-2816},e={1,4825,-2816},o={1,4974,-2702,1,4981,-2585,1,4959,-2808},gn="Phoebe Highfeather",f=8}
t[92169]={n="Paying Back the Pact",l=59,m=54,x=10903,t=3,v=2644,p={90647},g={1,5133,-3312},e={1,5133,-3312},gn="Tiala Whitemane",f=40}
t[92171]={n="Taking to New Heights",l=58,m=54,x=10590,t=3,v=2686,p={93773},g={1,4409,-3469},e={1,4823,-2809},gn="Ketharas",en="Skylord Omnuron",f=40}
t[92189]={n="Back to the Grind",l=57,m=54,x=10282,t=3,v=2938,r=4294967373,g={1,5131,-1472},e={1,5131,-1472},gn="Trigg Ironhand",f=8}
t[92317]={n="Stolen Life",l=58,m=54,x=10590,t=3,v=2724,p={96939},g={1,5147,-1864},e={1,4409,-3469},o={1,5108,-1731,1,5201,-1723,1,5006,-1719},gn="Marrosis",en="Ketharas",f=8}
t[92328]={n="Siegecraft",l=56,m=54,x=9979,t=3,v=2502,p={92011},g={1,4888,-3010},e={1,4888,-3010},gn="Kaylaena Springwhisper",f=40}
t[92329]={n="Drum Up Trouble",l=60,m=54,x=11220,t=3,v=2417,p={92328},g={1,4888,-3010},e={1,4888,-3010},gn="Kaylaena Springwhisper",f=40}
t[92335]={n="Ashes of the Legion Ascent",l=59,m=54,x=10903,t=3,v=2262,p={96964},g={1,5161,-3007},e={1,4409,-3469},o={1,5506,-2639},gn="Renalard",en="Ketharas",f=8}
t[92343]={n="Get to the Roots of It",l=55,m=45,x=9680,t=5,v=2740,r=8589934770,c=1024,p={92345,92346},g={1,-1070,-273},e={1,-1070,-273},gn="Nara Wildmane",f=13}
t[92344]={n="Get to the Roots of It",l=55,m=45,x=9680,t=5,v=2740,r=4294967373,c=1024,p={92345,92346},g={1,10179,2564},e={1,10179,2564},gn="Mathrengyl Bearwalker",f=13}
t[92345]={n="Beneath Nordrassil",l=55,m=45,x=9680,t=4,v=1193,r=4294967373,ex={92346},g={1,2691,-3875},e={1,10179,2564},gn="Commander Truesong",en="Mathrengyl Bearwalker",f=40}
t[92346]={n="Beneath Nordrassil",l=55,m=45,x=550,t=4,v=880,r=8589934770,ex={92345},g={1,3603,-4421},e={1,-1070,-273},gn="Jediga",en="Nara Wildmane",f=32}
t[92401]={n="A Frightened Request",l=22,m=15,x=2274,t=3,v=350,r=8589934770,g={0,463,1581},e={0,463,1581},gn="Tabitha Heartweaver",f=40}
t[92415]={n="Remember That I Love You",l=22,m=15,x=2274,t=2,v=490,r=4294967373,e={0,-8621,744},en="Orphan Matron Nightingale",si="Blood-Stained Parchment",f=40}
t[92421]={n="Light's Justice",l=22,m=15,x=2274,t=5,v=644,r=8589934770,g={0,1305,316},e={0,1305,316},gn="Morbin Lightbane",f=9}
t[92422]={n="The Wrath of Rath'mael",l=22,m=15,x=2274,t=5,v=758,r=8589934770,p={99156},g={0,2024,87},e={0,2024,87},gn="Deathguard Kristof",f=9}
t[92432]={n="An Alarming Request",l=33,m=30,x=4210,t=1,v=1373,r=4294967373,g={0,-880,-479},e={0,404,569},gn="Emissary Jacques",en="Image of Archmage Modera",f=40}
t[92433]={n="Now We're Cooking",l=57,m=54,x=10282,t=3,v=5141,r=4294967373,g={1,5147,-1465},e={1,5147,-1465},gn="Hnaz Blunderflame",f=8}
t[92434]={n="Blood in the Streets",l=34,m=30,x=4413,t=1,v=1431,r=8589934770,p={545},g={0,-45,-905},e={0,404,569},o={0,404,569},gn="Magus Wordeen Voidglare",en="Image of Archmage Modera",f=8}
t[92446]={n="Head Scratcher",l=60,m=54,x=11220,t=4,v=1518,r=8589934770,p={92609},g={1,5036,-1402},e={1,5036,-1402},o={1,4713,-2111,1,4612,-2121,1,4639,-2197},gn="Zet'gan",f=8}
t[92449]={n="Blight No More",l=58,m=54,x=10590,t=2,v=5639,r=4294967373,ex={95026},g={1,5038,-1468},e={1,5038,-1468},o={1,5098,-1746,1,5007,-1736,1,5197,-1724},gn="Sefira Everbright",f=8}
t[92456]={n="A Green Sample",l=33,m=24,x=4210,t=5,v=815,r=4294967373,g={0,-8724,1180},e={0,-8724,1180},gn="Shylamiir",f=9}
t[92457]={n="Starving Arcane",l=33,m=24,x=4210,t=5,v=526,r=4294967373,p={92432},g={0,404,569},e={0,404,569},gn="Image of Archmage Modera",f=9}
t[92458]={n="Heart of Disruption",l=33,m=24,x=4210,t=5,v=2145,r=4294967373,p={92432},ex={96984},g={0,404,569},e={0,404,569},gn="Image of Archmage Modera",f=9}
t[92459]={n="Friend of the Kirin Tor",l=33,m=24,x=4210,t=2,v=648,r=4294967373,p={92458,96984},g={0,404,569},e={0,380,386},gn="Image of Archmage Modera",en="Archmage Celindra",f=40}
t[92460]={n="Coming of Age",l=1,m=1,x=40,t=3,v=61,g={2991,4089,1850},e={2991,4085,1895},gn="Ailee Farheart",en="Rorian the Dayseeker",f=32}
t[92461]={n="Harmony in Balance",l=1,m=1,x=80,t=2,v=191,p={92460},g={2991,4085,1895},e={2991,4085,1895},o={2991,3985,1834,2991,3925,1873},gn="Rorian the Dayseeker",f=16}
t[92462]={n="Infestation Investigation",l=2,m=1,x=170,t=2,v=91,p={92460},g={2991,4037,1817},e={2991,4037,1817},o={2991,3948,1800,2991,4025,1711},gn="Elatrell Featherlight",f=16}
t[92463]={n="The Cirrusfly Queen",l=3,m=2,x=320,t=2,v=82,p={92462},g={2991,4037,1817},e={2991,4037,1817},o={2991,3899,1539},gn="Elatrell Featherlight"}
t[92464]={n="Elemental Unrest",l=3,m=2,x=25,t=4,v=4,g={2991,4085,1895},e={2991,4140,1606},gn="Rorian the Dayseeker",en="Yala Windwatcher",f=32}
t[92465]={n="Agitators",l=3,m=2,x=184,t=3,v=51,g={2991,4140,1606},e={2991,4140,1606},o={2991,4254,1631,2991,4160,1620,2991,4239,1710},gn="Yala Windwatcher",f=8}
t[92466]={n="Call of Earth",l=4,m=3,x=255,t=2,v=118,r=8589934770,c=64,ex={1516,1519},g={2991,4081,1850},e={2991,4081,1850},o={2991,2941,1517,2991,2524,582},gn="Windshaper Boro",f=12}
t[92467]={n="Call of Earth",l=4,m=3,x=255,t=2,v=110,r=8589934770,c=64,p={1516,1519,92466},ex={1517,1520,94374},g={2991,4081,1850},e={2991,4074,1467},gn="Windshaper Boro",en="Minor Manifestation of Earth",f=44}
t[92468]={n="Call of Earth",l=4,m=3,x=255,t=3,v=39,r=8589934770,c=64,p={92467},ex={1518,1521,94375},g={2991,4074,1467},e={2991,4081,1850},gn="Minor Manifestation of Earth",en="Windshaper Boro",f=44}
t[92469]={n="Return to Rorian",l=4,m=3,x=255,t=3,v=39,p={92465},g={2991,4140,1606},e={2991,4085,1895},gn="Yala Windwatcher",en="Rorian the Dayseeker",f=40}
t[92470]={n="Foul Matriarch",l=5,m=2,x=330,t=1,v=348,p={92471},g={2991,4077,1850},e={2991,4077,1850},o={2991,4015,2227,2991,3922,2093,2991,4025,2132},gn="Aetheen of the Gales",f=8}
t[92471]={n="Aetheen of the Gales",l=4,m=4,x=255,t=1,v=236,g={2991,4085,1895},e={2991,4077,1850},gn="Rorian the Dayseeker",en="Aetheen of the Gales",f=40}
t[92472]={n="The Next Step",l=5,m=3,x=330,t=3,v=51,p={92470},g={2991,4077,1850},e={2991,3269,1689},gn="Aetheen of the Gales",en="Constable Aonda",f=40}
t[92473]={n="Aggressive Encroachment",l=4,m=3,x=255,t=3,v=45,p={92471},g={2991,4022,1873},e={2991,4022,1873},o={2991,3806,2092,2991,3899,2090,2991,3901,1987},gn="Valreaa Valewind",f=8}
t[92474]={n="Falling With Style",l=2,m=2,x=85,t=2,v=113,r=12884901888,g={2991,4063,1800},e={2991,4085,1895},o={2991,4063,1817},gn="Myriaal Mistwake",en="Rorian the Dayseeker"}
t[92479]={n="A Scribbled Letter",l=1,m=1,x=57,t=4,v=9,r=1,p={7},g={0,-8903,-163},e={0,-8884,-242},gn="Marshal McBride",en="Tordrin Sternblade",f=168}
t[92481]={n="A Student of the Arcane",l=2,m=2,x=118,t=4,v=18,r=4294967373,p={92461},g={2991,4085,1895},e={2991,4077,1917},gn="Rorian the Dayseeker",en="Dorii Brightwhisper",f=40}
t[92482]={n="The Way of the Hunter",l=2,m=2,x=85,t=4,v=13,p={92461},g={2991,4085,1895},e={2991,4074,1867},gn="Rorian the Dayseeker",en="Tai'ree Farsight",f=32}
t[92483]={n="At Home in the Shadows",l=2,m=2,x=118,t=4,v=18,p={92461},g={2991,4085,1895},e={2991,4051,1800},gn="Rorian the Dayseeker",en="Akeri Duskblade",f=40}
t[92484]={n="Embracing the Elements",l=2,m=2,x=118,t=4,v=18,r=8589934770,p={92461},g={2991,4085,1895},e={2991,4081,1850},gn="Rorian the Dayseeker",en="Windshaper Boro",f=40}
t[92485]={n="A Student of Nature",l=2,m=2,x=118,t=4,v=18,p={92461},g={2991,4085,1895},e={2991,4092,1912},gn="Rorian the Dayseeker",en="Xyton Silverwind",f=40}
t[92489]={n="Power Overwhelming",l=33,m=24,x=4210,t=5,v=1403,r=4294967373,g={0,-9011,877},e={0,-9011,877},gn="High Sorcerer Andromath",f=9}
t[92500]={n="A Bit of the Sky",l=58,m=54,x=10590,t=3,v=2498,p={92171},g={1,4823,-2809},e={1,4409,-3469},o={1,4927,-2583},gn="Skylord Omnuron",en="Ketharas",f=8}
t[92514]={n="Welcome to Shen'dar Village",l=6,m=4,x=409,t=1,v=465,r=8589934770,g={2991,3269,1689},e={2991,3269,1689},o={2991,3325,1825},gn="Constable Aonda",f=8}
t[92515]={n="The Problem With Prideclaws",l=6,m=4,x=409,t=4,v=66,p={92514,93461},g={2991,3306,1745},e={2991,3306,1745},o={2991,3309,2112,2991,2836,2092,2991,2921,2080},gn="Indari Sunseam",f=8}
t[92516]={n="Hippogryph Harassment",l=7,m=4,x=492,t=4,v=53,p={92514,93461},g={2991,3288,1756},e={2991,3288,1756},o={2991,2937,2222,2991,3055,2206,2991,3053,2119},gn="Teeri Wellwind",f=8}
t[92517]={n="The Criminal Element",l=7,m=4,x=492,t=2,v=196,p={92514,93461},g={2991,3269,1689},e={2991,3269,1689},o={2991,3547,1602,2991,3534,1509,2991,3677,1424},gn="Constable Aonda",f=8}
t[92519]={n="Ward Restocking",l=36,m=30,x=4831,t=3,v=671,r=8589934770,p={97539},g={0,-1019,-3509},e={0,-1019,-3509},o={0,-1547,-3034},gn="Doctor Gregory Victor",f=8}
t[92528]={n="Among the Faithful",l=8,m=5,x=580,t=1,v=568,p={92529},g={2991,2872,1622},e={2991,3269,1689},o={2991,2957,1517},gn="Missionary Jasaan",en="Constable Aonda",f=8}
t[92529]={n="Falaath Village",l=8,m=5,x=580,t=2,v=208,p={93036},g={2991,3269,1734},e={2991,2872,1622},gn="Sania Silverstream",en="Missionary Jasaan",f=40}
t[92532]={n="The Warrior's Path",l=2,m=2,x=118,t=4,v=18,p={92461},g={2991,4085,1895},e={2991,4063,1806},gn="Rorian the Dayseeker",en="Blademaster Ren",f=40}
t[92533]={n="Twisted Tools",l=60,m=56,x=11220,t=3,v=1953,g={1,5184,-3316},e={1,5184,-3316},o={1,5705,-3320,1,5694,-3402,1,5778,-3302},gn="Toron Rockhoof",f=8}
t[92544]={n="Al'Aketh Thugs",l=5,m=2,x=330,t=3,v=40,g={2991,3836,2101},e={2991,3836,2101},o={2991,3770,2216,2991,3688,2221,2991,3779,2129},gn="Hanaa Nightwind",f=8}
t[92550]={n="Havoc in the Highlands",l=8,m=5,x=580,t=2,v=183,p={92528},g={2991,3269,1689},e={2991,3269,1689},o={2991,2954,1617,2991,2954,1394,2991,2818,1506},gn="Constable Aonda",f=8}
t[92551]={n="Stolen Supplies",l=8,m=5,x=580,t=4,v=86,r=4294967296,p={92528},g={2991,3280,1717},e={2991,3280,1717},o={2991,2698,770,2991,2581,653,2991,2950,570},gn="Danarii Bellowveil",f=8}
t[92553]={n="Restocking the Larders",l=6,m=4,x=409,t=4,v=75,p={92514,93461},g={2991,3332,1795},e={2991,3332,1795},o={0,-5839,-4114,2991,2817,2208,2991,3319,2122},gn="Zerril Softbreeze",f=8}
t[92579]={n="To Valanaar",l=8,m=6,x=580,t=2,v=197,r=8589934770,pg={92550,93927},g={2991,3269,1689},e={2991,2112,554},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Constable Aonda",en="Valennia Stormfist",f=40}
t[92591]={n="Final Death",l=59,m=57,x=10903,t=3,v=3485,r=4294967373,g={1,5038,-1468},e={1,5038,-1468},o={1,4980,-1844,1,5085,-1846,1,5185,-1725},gn="Sefira Everbright",f=8}
t[92592]={n="Final Death",l=59,m=57,x=10903,t=3,v=3354,r=8589934770,g={1,5036,-1402},e={1,5036,-1402},o={1,4980,-1844,1,5085,-1846,1,5185,-1725},gn="Zet'gan",f=8}
t[92593]={n="Avalanche of Corruption",l=59,m=54,x=10903,t=2,v=7817,r=4294967373,p={96992},g={1,5429,-2448},e={1,5429,-2448},o={1,5531,-2788},gn="Johun \"Punchy\" Dillas",f=8}
t[92594]={n="Kindling, Kinda",l=56,m=54,x=9979,t=3,v=3848,g={1,4888,-3010},e={1,4888,-3010},o={1,4729,-3053,1,4504,-2931,1,4617,-2948},gn="Kaylaena Springwhisper",f=8}
t[92595]={n="The Windshapers",l=6,m=4,x=409,t=2,v=269,r=8589934770,g={2991,3295,1812},e={2991,3295,1812},o={2991,3295,1812},gn="Illaya Amberwind",f=8}
t[92596]={n="The High Order",l=6,m=4,x=409,t=2,v=269,r=4294967373,g={2991,3236,1728},e={2991,3236,1728},o={2991,3236,1728},gn="Rathiril Sunlance",f=8}
t[92597]={n="Reading the Leylines",l=4,m=2,x=255,t=2,v=97,r=4294967296,p={92461},g={2991,4033,1823},e={2991,4033,1823},o={2991,4292,1656},gn="Falorne Fallwind",f=8}
t[92598]={n="The Gift of Skysight",l=4,m=2,x=180,t=3,v=66,r=8589934592,g={2991,4051,1862},e={2991,4051,1862},o={2991,4192,1545},gn="Ventaari Brightwish"}
t[92609]={n="Feathers in Flight",l=57,m=54,x=10282,t=4,v=1542,r=8589934770,ex={95027},g={1,5036,-1402},e={1,5036,-1402},o={1,4492,-3449,1,4402,-3422,1,4508,-3525},gn="Zet'gan",f=8}
t[92612]={n="Aid from Moonglade",l=58,m=54,x=10590,t=3,v=2729,p={96131},g={1,4409,-3469},e={1,8020,-2679},gn="Ketharas",en="Dendrite Starblaze",f=40}
t[92640]={n="Desperate Times",l=11,m=6,x=871,t=3,v=165,p={94568},g={2991,2119,549},e={2991,2112,554},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},o={2991,1997,938,2991,2112,554,2991,3087,604},gn="Talaanis Shadowsong",en="Valennia Stormfist",f=10}
t[92642]={n="Disrupting Logistics",l=11,m=6,x=871,t=2,v=361,p={93320},g={2991,2468,360},e={2991,2468,360},o={2991,2481,557,2991,2463,649,2991,2447,439},gn="Yorana Windyreed",f=8}
t[92643]={n="The Turncoat",l=11,m=6,x=871,t=3,v=215,p={92881},g={2991,2119,549},e={2991,2761,1100},o={2991,2761,1100,2991,2709,1105},gn="Talaanis Shadowsong",en="Dead Cultist",f=8}
t[92644]={n="Unfortunate News",l=11,m=6,x=871,t=3,v=222,p={92643},g={2991,2761,1100},e={2991,2119,549},gn="Dead Cultist",en="Talaanis Shadowsong",f=40}
t[92645]={n="Breaking the Breaker",l=11,m=6,x=871,t=2,v=393,p={93320},g={2991,2468,360},e={2991,2468,360},o={2991,2524,582},gn="Yorana Windyreed",f=8}
t[92646]={n="Confront Lorthuna",l=12,m=7,x=976,t=1,v=550,r=32,p={93958},ex={93835},g={2991,3087,604},e={2991,1997,938},ga={{2991,3087,604,"Valennia Stormfist"},{2991,2112,554,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},o={2991,3091,582,2991,3006,115,2991,2991,65},gn="Valennia Stormfist",en="Ayessa Dawnsinger",f=136}
t[92679]={n="Blood Tithe",l=9,m=5,x=673,t=1,v=446,g={2991,2238,777},e={2991,1915,1634},o={2991,2238,777,2991,1915,1634},gn="Alvarion Windfield",en="Aamelia Windfield",f=8}
t[92682]={n="Make Yourself Useful",l=9,m=5,x=673,t=2,v=139,p={92679},g={2991,1915,1634},e={2991,1915,1634},o={2991,1980,1622,2991,1854,1516,2991,2074,1621},gn="Aamelia Windfield",f=8}
t[92683]={n="Flutterfly Dust",l=9,m=5,x=673,t=2,v=192,p={92679},g={2991,1915,1634},e={2991,1915,1634},o={2991,2098,1501,2991,2207,1504,2991,2093,1606},gn="Aamelia Windfield",f=8}
t[92684]={n="Ornery Ornery Galestriders",l=9,m=5,x=673,t=2,v=276,p={92679},g={2991,1915,1634},e={2991,1915,1634},o={2991,2099,1511,2991,1844,1501,2991,1977,1497},gn="Aamelia Windfield",f=8}
t[92685]={n="The Hills Have Eyes",l=9,m=5,x=673,t=2,v=182,pg={92682,92683,92684},g={2991,1915,1634},e={2991,1915,1634},o={2991,2105,1729,2991,2225,1743,2991,2213,1604},gn="Aamelia Windfield",f=8}
t[92693]={n="Standing Our Ground",l=9,m=5,x=673,t=2,v=251,p={92685},g={2991,1915,1634},e={2991,1915,1634},o={2991,1915,1634,2991,2071,1572},gn="Aamelia Windfield",f=8}
t[92698]={n="What Is My Purpose?",l=9,m=5,x=673,t=3,v=104,p={92679},g={2991,2056,1511},e={2991,1915,1634},gn="Malfunctioning Cyclone Construct",en="Aamelia Windfield",f=40}
t[92699]={n="The Supreme Magister",l=9,m=4,x=673,t=2,v=307,r=4294967373,p={92701},g={2991,2112,554},e={2991,1993,527},ga={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Valennia Stormfist",en="Elaadrin Evengale",f=40}
t[92700]={n="The Grand Skyseer",l=9,m=4,x=673,t=2,v=272,r=32,p={92579},g={2991,2112,554},e={2991,1997,938},ga={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Valennia Stormfist",en="Ayessa Dawnsinger",f=168}
t[92701]={n="To Valanaar",l=9,m=6,x=673,t=2,v=225,r=4294967373,pg={92550,93927},g={2991,3269,1689},e={2991,2112,554},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Constable Aonda",en="Valennia Stormfist",f=40}
t[92702]={n="Branch Out",l=56,m=54,x=9979,t=3,v=3073,r=4294967373,g={1,4547,-1802},e={1,4547,-1802},o={1,4506,-1784},gn="Fenwick Togglespring",f=8}
t[92703]={n="Deliver the News",l=9,m=5,x=673,t=3,v=104,p={92693},g={2991,1915,1634},e={2991,2238,777},gn="Aamelia Windfield",en="Alvarion Windfield",f=40}
t[92706]={n="WANTED: Bruuz",l=20,m=15,x=1980,t=2,v=354,g={1,-919,-3720},e={1,-836,-3729},o={1,-1036,-3994,1,-1022,-3761},gn="WANTED",en="Gazlowe",f=8}
t[92707]={n="The Giant in the Den",l=33,m=30,x=4210,t=3,v=587,r=8589934770,e={0,-947,-3539},o={0,-2092,-3372},en="Drum Fel",si="Goliath's Wristguards",f=8}
t[92708]={n="A Grand Adventure",l=12,m=7,x=976,t=2,v=285,r=8589934770,p={92700},g={2991,1997,938},e={2991,1997,938},o={2991,1997,938},gn="Ayessa Dawnsinger",f=10}
t[92709]={n="A Grand Adventure",l=12,m=7,x=976,t=2,v=285,r=4294967373,p={92699},g={2991,1993,527},e={2991,1993,527},o={2991,1993,527},gn="Elaadrin Evengale",f=10}
t[92727]={n="The Missing Scholar",l=10,m=4,x=770,t=2,v=196,r=4294967373,p={92699},g={2991,1997,543},e={2991,2283,1266},gn="Dondallion Whisperwind",en="Bloodstained Satchel",f=40}
t[92741]={n="Unwelcome Visitors",l=13,m=8,x=1086,t=3,v=139,r=4294967373,p={92699},g={2991,2008,543},e={2991,2008,543},o={2991,3425,1021,2991,3541,1141,2991,3416,1146},gn="Iaadaria Bitterwind",f=8}
t[92742]={n="Testing the Wells",l=12,m=9,x=976,t=3,v=166,r=4294967373,g={0,-10637,1179},e={0,-10637,1179},o={0,-9836,1036,0,-10289,1403},gn="Alba Fairmoon",f=8}
t[92743]={n="A Conqueror's Crown",l=40,m=30,x=5720,t=2,v=812,p={1369},g={1,-1591,863},e={1,-1591,863},o={0,-6555,-3502},gn="Warug",f=8}
t[92744]={n="Murloc Gills",l=12,m=9,x=976,t=2,v=237,r=4294967373,g={0,-10637,1179},e={0,-10637,1179},o={0,-11106,2085,0,-10760,2075,0,-9795,1830},gn="Alba Fairmoon",f=8}
t[92745]={n="The State of the Mines",l=14,m=9,x=1201,t=2,v=286,r=4294967373,pg={92742,92744},g={0,-10637,1179},e={0,-10637,1179},o={0,-10503,1966,0,-9896,1451,0,-9829,1417},gn="Alba Fairmoon",f=8}
t[92747]={n="Moonbrook Espionage",l=15,m=9,x=1320,t=2,v=401,r=4294967373,p={92745},g={0,-10637,1179},e={0,-10637,1179},o={0,-10994,1503,0,-11054,1503,0,-10963,1561},gn="Alba Fairmoon",f=8}
t[92748]={n="Explosive Consultation",l=16,m=9,x=1443,t=2,v=515,r=4294967373,p={92747},g={0,-10637,1179},e={0,-8350,648},gn="Alba Fairmoon",en="Sprite Jumpsprocket",f=40}
t[92749]={n="A Dynamite Plan",l=16,m=9,x=1443,t=1,v=1201,r=4294967373,p={92748},g={0,-8350,648},e={0,-8350,648},gn="Sprite Jumpsprocket",f=8}
t[92750]={n="Detonation at a Distance",l=16,m=9,x=1443,t=2,v=370,r=4294967373,p={92748},g={0,-8350,648},e={0,-8808,328},gn="Sprite Jumpsprocket",en="Jasper Fel",f=40}
t[92751]={n="Detonation at a Distance",l=16,m=9,x=1443,t=2,v=369,r=4294967373,p={92750},g={0,-8808,328},e={0,-8350,648},gn="Jasper Fel",en="Sprite Jumpsprocket",f=40}
t[92752]={n="Explosive Consultation",l=16,m=9,x=1443,t=2,v=369,r=4294967373,pg={92749,92751},g={0,-8350,648},e={0,-10637,1179},gn="Sprite Jumpsprocket",en="Alba Fairmoon",f=40}
t[92753]={n="Destruction in Deadmines",l=18,m=9,x=1702,t=2,v=563,r=4294967373,p={92752},g={0,-10637,1179},e={0,-11353,1662},ea={{0,-11353,1662,"Alba Fairmoon"},{0,-10637,1179,"Alba Fairmoon"}},gn="Alba Fairmoon",f=8}
t[92754]={n="A New Need for Shadow Protection",l=35,m=30,x=4620,t=1,v=2310,p={1369},g={1,-1658,1064},e={1,-1658,1064},gn="Mirda",f=8}
t[92755]={n="Mysterious Mysticism",l=35,m=30,x=4620,t=1,v=2310,p={1370},g={1,-1886,1095},e={1,-1886,1095},ga={{1,-1886,1095,"Halea"},{1,-2312,2637,"Halea"}},ea={{1,-1886,1095,"Halea"},{1,-2312,2637,"Halea"}},gn="Halea",f=8}
t[92814]={n="I Need a Tailor",l=35,m=30,x=4620,t=1,v=2310,p={1370},g={1,-2312,2628},e={1,-2312,2628},gn="Molkar",f=8}
t[92817]={n="Leather Technique",l=35,m=30,x=4620,t=1,v=2310,p={1370},g={1,-2153,2682},e={1,-2153,2682},gn="Talra",f=8}
t[92818]={n="Big, No, MASSIVE Iron Axes",l=35,m=30,x=4620,t=1,v=2310,p={1369},g={1,-1883,1095},e={1,-1883,1095},gn="Grolkar",f=8}
t[92819]={n="Destruction in Deadmines",l=18,m=9,x=1702,t=1,v=969,r=4294967373,p={92753},g={0,-11353,1662},e={0,-11353,1662},ga={{0,-11353,1662,"Alba Fairmoon"},{0,-10637,1179,"Alba Fairmoon"}},ea={{0,-11353,1662,"Alba Fairmoon"},{0,-10637,1179,"Alba Fairmoon"}},o={0,-11351,1662},gn="Alba Fairmoon",f=8}
t[92833]={n="Ve'han's Fall",l=60,m=54,x=11220,t=3,v=2543,p={92169},g={1,5133,-3312},e={1,5133,-3312},o={1,5470,-3549,1,5539,-3533,1,5572,-3613},gn="Tiala Whitemane",f=10}
t[92834]={n="Avenged Tenfold",l=11,m=6,x=871,t=3,v=165,r=4294967373,p={92840},g={2991,1993,527},e={2991,1993,527},o={2991,2572,784,2991,2587,670,2991,2690,784},gn="Elaadrin Evengale",f=8}
t[92840]={n="Catching Wind",l=11,m=5,x=871,t=2,v=392,r=4294967373,p={99260},g={2991,1993,527},e={2991,1993,527},o={2991,2385,1609,2991,2438,1584,2991,2416,1528},gn="Elaadrin Evengale",f=8}
t[92841]={n="Valley of Bones",l=40,m=30,x=5720,t=5,v=2129,r=4294967373,p={92743},g={1,-1591,863},e={1,-2072,1293},gn="Warug",en="Orgrul",f=41}
t[92842]={n="A Cousin Abroad",l=55,m=55,x=9680,t=3,v=1489,r=4294967373,ex={97319},g={0,972,-1431},e={1,4668,-3694},gn="Argent Officer Pureheart",en="Quintus Wainworth",f=40}
t[92844]={n="Mountain of Bones",l=42,m=35,x=6190,t=5,v=2073,r=8589934770,p={92841},g={1,-2072,1293},e={1,-2072,1293},gn="Orgrul",f=9}
t[92846]={n="Outcast Necromancers",l=40,m=30,x=5720,t=5,v=3860,r=4294967373,p={92841},g={1,-2072,1293},e={1,-2072,1293},o={1,-2244,1371,1,-2256,1311,1,-2242,1541},gn="Orgrul",f=9}
t[92847]={n="Corrupting Tears",l=42,m=35,x=6190,t=5,v=1794,r=8589934770,pg={92844,92846},g={1,-2072,1293},e={1,-2072,1293},gn="Orgrul",f=9}
t[92849]={n="The Missing Scholar",l=10,m=4,x=770,t=2,v=295,r=4294967296,p={92727},g={2991,2283,1266},e={2991,2383,1333},o={2991,2531,1417,2991,2383,1333},gn="Bloodstained Satchel",en="Fillion Flamebreeze",f=8}
t[92850]={n="The Missing Scholar",l=10,m=4,x=770,t=2,v=205,r=4294967296,p={92849},g={2991,2383,1333},e={2991,1993,549},o={2991,2501,1367,2991,2490,1316,2991,2527,1311},gn="Fillion Flamebreeze",f=8}
t[92858]={n="WANTED: Ohk'zi",l=43,m=39,x=6432,t=4,v=454,r=4294967373,g={1,-4396,3280},e={1,-4506,3330},o={1,-3618,264,1,-3520,243,1,-3557,236},gn="WANTED!",en="Latronicus Moonspear",f=8}
t[92859]={n="Shroud of the Winter Wilds",l=60,m=55,x=11220,t=3,v=1791,g={1,6745,-4630},e={1,6745,-4630},o={1,7517,-4613,1,5940,-4738,1,5698,-4618},gn="Evie Whirlbrew",f=8}
t[92860]={n="In Service of Zephras",l=12,m=6,x=976,t=2,v=271,r=4294967373,p={92840},g={2991,1993,527},e={2991,2112,554},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Elaadrin Evengale",en="Valennia Stormfist",f=40}
t[92867]={n="Ground to Keep",l=39,m=32,x=5491,t=3,v=437,r=4294967373,g={0,-1506,-1839},e={0,-1506,-1839},o={0,-1628,-1867,0,-1705,-1748,0,-1708,-1880},gn="Groundskeeper Lomar",f=10}
t[92871]={n="In Service of Zephras",l=11,m=6,x=871,t=2,v=254,r=8589934770,p={93746},g={2991,1997,938},e={2991,2112,554},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Ayessa Dawnsinger",en="Valennia Stormfist",f=40}
t[92872]={n="Dutiful Steps",l=38,m=32,x=5266,t=2,v=810,r=4294967373,g={0,-1564,-1909},e={0,-1564,-1909},gn="Caretaker Alaric",f=40}
t[92873]={n="Proof of Concept",l=41,m=35,x=5953,t=5,v=2767,p={92847},g={1,-2072,1293},e={1,-2072,1293},o={1,-2069,1178,1,-2009,1217,1,-1988,1185},gn="Orgrul",f=9}
t[92878]={n="Lost for Words",l=43,m=36,x=6432,t=2,v=968,r=8589934770,g={1,-4406,236},e={1,-4406,236},o={1,-4157,823,1,-4183,702},gn="Blaise Montgomery",f=8}
t[92880]={n="Return to Valanaar",l=11,m=6,x=871,t=3,v=221,pg={92642,92645},g={2991,2468,360},e={2991,2112,554},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Yorana Windyreed",en="Valennia Stormfist",f=40}
t[92881]={n="The High Elder's Request",l=11,m=6,x=871,t=3,v=221,p={92880},g={2991,2112,554},e={2991,2119,549},ga={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Valennia Stormfist",en="Talaanis Shadowsong",f=40}
t[92893]={n="No Mercy for the Weak",l=42,m=35,x=6190,t=5,v=5629,r=8589934770,p={92873},g={1,-2072,1293},e={1,-2072,1293},gn="Orgrul",f=9}
t[92894]={n="Bone Raising",l=40,m=35,x=5720,t=5,v=1768,r=8589934770,p={92873},g={1,-2072,1293},e={1,-2072,1293},gn="Orgrul",f=41}
t[92909]={n="Harvesting the Harvesters",l=15,m=8,x=1320,t=3,v=222,r=4294967373,g={0,-10154,1214},e={0,-10154,1214},o={0,-10968,1375,0,-10231,1029,0,-10505,1744},gn="Ozwin Ironsprocket",f=8}
t[92910]={n="Harvesting the Harvesters",l=15,m=8,x=1320,t=2,v=284,r=4294967373,e={0,-10154,1214},en="Ozwin Ironsprocket",si="Precessive Autocognition Assembly",sk={202,1},f=104}
t[92911]={n="Harvesting the Harvesters",l=15,m=8,x=1320,t=4,v=124,r=4294967373,p={92910},g={0,-10154,1214},e={0,-10154,1214},o={1,-4158,-2196,0,-9983,1118,0,-10514,1734},gn="Ozwin Ironsprocket",sk={202,1},f=72}
t[92914]={n="Strange Pylons",l=43,m=35,x=3583,t=5,v=2056,g={1,-2380,1127},e={1,-2536,1308},o={1,-2224,522,1,-2948,1049},gn="Shen'dralar Pylon",en="Mordent Evenshade",f=17}
t[92947]={n="Making Our Move",l=12,m=7,x=976,t=3,v=159,p={93065},g={2991,2327,827},e={2991,3084,682},ga={{2991,2327,827,"Valennia Stormfist"},{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"}},o={2991,3054,903,2991,3172,778,2991,3058,776},gn="Valennia Stormfist",en="Hyusaa Quickbreeze",f=8}
t[92959]={n="The Dying Ancients",l=56,m=55,x=9979,t=4,v=1535,p={91770},g={1,4353,-2774},e={1,4353,-2774},gn="Fraxinus",f=40}
t[92960]={n="Siphoned Ephemeral Essence",l=59,m=54,x=10903,t=3,v=3409,g={1,5559,-2444},e={1,5559,-2444},o={1,5448,-2955,1,5702,-3076,1,5332,-2937},gn="Elaena Moonwhisper",f=8}
t[93016]={n="A Brief History Lesson",l=43,m=35,x=6432,t=5,v=2161,p={96018},g={1,-2536,1308},e={1,-2536,1308},gn="Mordent Evenshade",f=41}
t[93030]={n="The Knight of Mourning",l=58,m=50,x=10590,t=4,v=1629,r=8589934770,g={0,1801,2238},e={0,1801,2238},gn="Knight of Mourning",f=40}
t[93034]={n="Valley of Bones",l=38,m=30,x=5266,t=5,v=1891,p={1373},g={1,-1924,2605},e={1,-2204,1608},gn="Uthek the Wise",en="Nerlokh",f=41}
t[93035]={n="Ravaging Ravagers",l=38,m=35,x=5266,t=5,v=3645,r=8589934770,p={93034},g={1,-2204,1608},e={1,-2204,1608},o={1,-2223,1366,1,-2244,1508,1,-2298,1373},gn="Nerlokh",f=9}
t[93036]={n="Infiltrating the Cult",l=8,m=5,x=580,t=2,v=166,p={92517},g={2991,3269,1689},e={2991,3269,1734},gn="Constable Aonda",en="Sania Silverstream",f=40}
t[93037]={n="Outing Outcasts",l=40,m=35,x=5720,t=5,v=2484,r=8589934770,p={93034},g={1,-2204,1608},e={1,-2204,1608},o={1,-2244,1371,1,-2256,1311,1,-2242,1541},gn="Nerlokh",f=9}
t[93041]={n="Facing the Truth",l=38,m=35,x=5266,t=5,v=1405,pg={93035,93037},g={1,-2204,1608},e={1,-1924,2605},gn="Nerlokh",en="Uthek the Wise",f=9}
t[93044]={n="A Cleansing Cry",l=38,m=35,x=5266,t=1,v=1614,r=4294967373,p={93041},g={1,-1924,2605},e={1,-1924,2605},gn="Uthek the Wise",f=40}
t[93045]={n="Test Your Theory",l=38,m=35,x=5266,t=5,v=2011,r=8589934770,p={93044},g={1,-1924,2605},e={1,-2204,1608},gn="Uthek the Wise",en="Nerlokh",f=41}
t[93058]={n="Saving Our Own",l=42,m=35,x=6190,t=5,v=4590,p={93045},g={1,-2204,1608},e={1,-2204,1608},gn="Nerlokh",f=9}
t[93062]={n="Bone Burying",l=42,m=35,x=6190,t=5,v=1500,r=8589934770,p={93045},g={1,-2204,1608},e={1,-2204,1608},gn="Nerlokh",f=41}
t[93065]={n="Prepare for Battle",l=12,m=7,x=976,t=1,v=486,p={92640},g={2991,2112,554},e={2991,2327,827},ga={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},o={2991,2327,827},gn="Valennia Stormfist",f=8}
t[93066]={n="Bristleback Retreat",l=43,m=35,x=6432,t=5,v=1534,r=8589934770,pg={92893,92894},g={1,-2072,1293},e={1,-2638,811},o={1,-2228,636,1,-2228,556,1,-2433,658},gn="Orgrul",en="Hagiak",f=9}
t[93072]={n="Long-Term Solutions",l=43,m=30,x=6432,t=5,v=1394,p={93066},g={1,-2638,811},e={1,-2638,811},o={1,-2244,1371,1,-2256,1311,1,-2242,1541},gn="Hagiak",f=9}
t[93089]={n="What Comes Next",l=13,m=7,x=1086,t=2,v=234,r=4294967373,p={94369},g={2991,2119,549},e={2991,1993,527},gn="Talaanis Shadowsong",en="Elaadrin Evengale",f=40}
t[93090]={n="What Comes Next",l=13,m=7,x=1086,t=2,v=234,r=8589934770,p={93836},g={2991,2119,549},e={2991,1997,938},gn="Talaanis Shadowsong",en="Ayessa Dawnsinger",f=40}
t[93122]={n="Checking Things Out",l=43,m=35,x=6432,t=5,v=1370,r=8589934770,pg={93058,93062},g={1,-2204,1608},e={1,-2204,1608},gn="Nerlokh",f=41}
t[93125]={n="Going Home",l=43,m=35,x=6432,t=5,v=990,r=8589934770,g={1,-2966,1326},e={1,-2204,1608},gn="Rokren",en="Nerlokh",f=41}
t[93127]={n="Summit Sentries",l=60,m=54,x=11220,t=4,v=1726,p={93407},g={1,5133,-3312},e={1,5133,-3312},gn="Tiala Whitemane",f=40}
t[93128]={n="Khan Jehn",l=42,m=35,x=6190,t=2,v=1123,p={93122},g={1,-2204,1608},e={1,-1924,2605},o={1,-1958,1268},gn="Nerlokh",en="Uthek the Wise",f=8}
t[93129]={n="Threat of Starvation",l=43,m=30,x=6432,t=5,v=1935,p={93066},g={1,-2638,811},e={1,-2638,811},gn="Hagiak",f=9}
t[93159]={n="The Strange Hermit",l=13,m=8,x=1086,t=1,v=652,g={2991,3514,1228},e={2991,3514,1228},o={2991,3514,1228},gn="Strange Hermit",f=8}
t[93160]={n="The Forest's Bounty",l=13,m=8,x=1086,t=3,v=192,p={93159},g={2991,3514,1228},e={2991,3514,1228},o={2991,3528,912,2991,3541,1061,2991,3527,823},gn="Strange Hermit",f=8}
t[93165]={n="Mercy Falls on Deaf Ears",l=13,m=8,x=1086,t=3,v=211,p={94484,94493},g={2991,3621,682},e={2991,3621,682},o={2991,3545,779,2991,3548,649,2991,3628,784},gn="Vayn Moongaze",f=8}
t[93172]={n="Free the Hollows",l=13,m=8,x=1086,t=2,v=379,p={93159},g={2991,3514,1228},e={2991,3514,1228},o={2991,3781,1028,2991,3867,1023,2991,3679,1029},gn="Strange Hermit",f=8}
t[93176]={n="My Little Friends",l=35,m=25,x=4620,t=4,v=202,g={0,-10447,-2801},e={0,-10447,-2801},o={1,-1268,1979,0,-1504,-3055,1,-1270,1858},gn="Amaryllis Webb",f=8}
t[93188]={n="Return to Orgrul",l=43,m=30,x=6432,t=5,v=1370,pg={93072,93129},g={1,-2638,811},e={1,-2072,1293},gn="Hagiak",en="Orgrul",f=41}
t[93196]={n="Khan Jehn",l=42,m=35,x=6190,t=1,v=1674,r=8589934770,p={93188},g={1,-2072,1293},e={1,-1763,915},o={1,-1763,915},gn="Orgrul",en="Khan Jehn",f=8}
t[93197]={n="Mending Communications",l=58,m=56,x=10590,t=3,v=2504,g={1,5110,-3385},e={1,6695,-4673},gn="Sebelia",en="Innkeeper Vizzie",f=40}
t[93224]={n="Carved Centaur Totems",l=40,m=30,x=5720,t=1,v=1568,r=4294967373,ex={93225},g={1,124,1236},e={1,124,1236},o={1,-1864,1123,1,-1961,1241,1,-1871,1265},gn="Captain Pentigast",f=8}
t[93225]={n="Carved Centaur Totems",l=40,m=30,x=5720,t=1,v=2660,r=8589934770,ex={93224},g={1,-1337,1703},e={1,-1337,1703},o={1,-1864,1123,1,-1961,1241,1,-1871,1265},gn="Gurda Wildmane",f=8}
t[93226]={n="Buying Friendship: Magram",l=45,m=30,x=6930,t=2,v=1066,r=4294967373,p={93224,93225},ex={93227,94872,94873},g={1,124,1236},e={1,-1928,1257},ga={{1,124,1236,"Captain Pentigast"},{1,-1928,1257,"Gorhak"}},gn="Captain Pentigast",en="Gorhak",f=40}
t[93227]={n="Buying Friendship: Gelkis",l=45,m=30,x=6930,t=2,v=1066,r=4294967373,p={93224,93225},ex={93226,94872,94873},g={1,124,1236},e={1,-2312,2628},ga={{1,124,1236,"Captain Pentigast"},{1,-2312,2628,"Molkar"}},gn="Captain Pentigast",en="Molkar",f=40}
t[93269]={n="Top of the Post",l=58,m=56,x=10590,t=4,v=1629,p={93406},g={1,6695,-4673},e={1,5110,-3385},gn="Innkeeper Vizzie",en="Sebelia",f=40}
t[93317]={n="Crab Season",l=9,m=4,x=673,t=3,v=109,g={2991,2260,860},e={2991,2260,860},o={2991,3192,1528,2991,2482,1852,2991,2501,1758},gn="Nyalah Brightfire",f=8}
t[93318]={n="WANTED: Vulgara the Insatiable",l=9,m=4,x=673,t=3,v=116,p={92514,93461},g={2991,3258,1817},e={2991,3280,1717},o={2991,2998,1856,2991,3065,1839},gn="Bounty Available: Vulgara the Insatiable!",en="Danarii Bellowveil",f=8}
t[93319]={n="Pilfered Windstones",l=7,m=4,x=492,t=3,v=112,p={92514,93461},g={2991,3288,1756},e={2991,3288,1756},o={2991,3547,1602,2991,3534,1509,2991,3677,1424},gn="Teeri Wellwind",f=8}
t[93320]={n="Tower Defense",l=11,m=6,x=871,t=2,v=308,p={92860,92871},g={2991,2112,554},e={2991,2468,360},ga={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},gn="Valennia Stormfist",en="Yorana Windyreed",f=40}
t[93341]={n="Forlorn Gardens",l=43,m=35,x=6432,t=5,v=2073,p={93394},g={1,-2936,938},e={1,-2936,938},gn="Mithera",f=41}
t[93362]={n="What They've Done to My Peonies",l=43,m=35,x=6432,t=5,v=749,p={93341},g={1,-2936,938},e={1,-2936,938},o={1,-2925,660,1,-2952,734,1,-2870,610},gn="Mithera",f=9}
t[93383]={n="Contents Under Pressure",l=57,m=54,x=10282,t=4,v=1582,r=4294967373,p={96559},g={1,4577,-1809},e={1,4577,-1809},gn="Personal Survival Pack",f=40}
t[93394]={n="Meeting the Magister",l=43,m=35,x=6432,t=5,v=2956,p={93016},g={1,-2536,1308},gn="Mordent Evenshade",en="Magister Kirandis",f=41}
t[93404]={n="Rot and Regret",l=49,m=35,x=7977,t=5,v=918,p={93594},g={1,-2881,602},e={1,-2881,602},o={1,-2881,602},gn="Woodwyrd",f=11}
t[93406]={n="Unfrozen Deliveries",l=56,m=56,x=9979,t=3,v=2973,p={93197},g={1,6695,-4673},e={1,6695,-4673},o={1,6660,-5341,1,6570,-5224,1,6546,-5084},gn="Innkeeper Vizzie",f=8}
t[93407]={n="A Thorn in the Paw",l=60,m=57,x=11220,t=3,v=4212,g={1,5133,-3312},e={1,5133,-3312},o={1,5347,-3537,1,5334,-3448,1,5457,-3527},gn="Tiala Whitemane",f=8}
t[93422]={n="Blackthorne Blackout",l=60,m=54,x=11220,t=4,v=797,g={1,5119,-3378},e={1,5119,-3378},o={1,5474,-3415,1,5677,-3430,1,5347,-3449},gn="Rhylin Stonethorn",f=10}
t[93429]={n="Blood of My Blood",l=35,m=30,x=4620,t=2,v=711,g={0,-10119,-2789},e={0,-10119,-2789},gn="Karana",f=40}
t[93430]={n="Taking the Bait Back",l=35,m=30,x=4620,t=2,v=731,g={0,-10086,-2831},e={0,-10086,-2831},o={0,-10102,-3419,0,-10046,-3562,0,-10100,-3233},gn="Pelluk",f=8}
t[93443]={n="Lost Shipping Crate",l=36,m=36,x=4831,t=3,v=512,r=4294967373,ex={94841,94895,94930},g={0,-11296,-204},e={0,-8177,-5631},gn="Lost Shipping Crate",en="Friz Frazzlespark",f=40}
t[93444]={n="Bait the Beast",l=60,m=56,x=11220,t=4,v=1726,pg={92329,92533,93407},g={1,5221,-3309},e={1,5221,-3309},gn="Fayran Elthas",f=40}
t[93450]={n="Phantasmal Problems",l=42,m=35,x=6190,t=5,v=4828,p={93394},g={1,-2977,1164},e={1,-2977,1164},gn="Vindael",f=9}
t[93461]={n="Welcome to Shen'dar Village",l=6,m=4,x=409,t=1,v=497,r=4294967373,g={2991,3269,1689},e={2991,3269,1689},o={2991,3236,1728,2991,3354,1839},gn="Constable Aonda",f=8}
t[93464]={n="The Visiting Mage",l=38,m=30,x=5266,t=2,v=1436,p={1389},g={0,-10101,-2819},e={1,-362,2485},gn="Magtoor",en="Azore Aldamort",f=40}
t[93465]={n="Notes on Draenethyst",l=40,m=30,x=5720,t=2,v=875,p={93464},g={1,-362,2485},e={1,-362,2485},o={1,-1847,652,1,-1841,596},gn="Azore Aldamort",f=8}
t[93510]={n="Wake Memories",l=58,m=54,x=10590,t=3,v=1938,p={96550},g={1,5228,-1229},e={0,-9400,-2341},o={0,-9409,-2335},gn="Veteran of the Third War",en="Weathered Anchor",f=8}
t[93521]={n="Challenger of the Gods",l=60,m=57,x=11220,t=4,v=1726,g={1,5485,-3594},e={1,5133,-3312},gn="Bookshelf",en="Tiala Whitemane",f=40}
t[93546]={n="Spectral Iron Ore",l=42,m=35,x=6190,t=5,v=1677,p={93450},g={1,-2977,1164},e={1,-2977,1164},gn="Vindael",f=9}
t[93547]={n="A Thorny Solution",l=60,m=57,x=11220,t=4,v=1726,p={93407},g={1,5133,-3312},e={1,5133,-3312},gn="Tiala Whitemane",f=40}
t[93551]={n="Praise",l=58,m=54,x=10590,t=4,v=1629,g={0,-9400,-2343},e={1,5126,-1878},gn="Veteran of the Third War",f=40}
t[93552]={n="Harvesting Windstones",l=4,m=2,x=360,t=2,v=73,p={92461},g={2991,4066,1817},e={2991,4066,1817},o={2991,4077,1895,2991,3959,1923,2991,4129,1778},gn="Dalia the Collector",f=16}
t[93567]={n="Ends Meet",l=58,m=56,x=10590,t=3,v=2320,p={92102},g={1,5126,-1878},e={1,5126,-1878},gn="Veteran of the Third War",f=40}
t[93568]={n="Partially Digested Collar",l=45,m=35,x=6930,t=5,v=1255,en="Liranne",f=9}
t[93572]={n="To Serve The Draenei",l=55,m=45,x=9680,t=3,v=1489,p={93685},g={0,-11363,-2983},e={0,-11363,-2983},gn="Kum'isha the Collector",f=40}
t[93574]={n="Corpsefeeder's Carapace",l=45,m=35,x=6930,t=5,v=1255,e={1,-2329,537},en="Kog'thug the Brave",f=9}
t[93584]={n="Cult Closure",l=60,m=56,x=11220,t=3,v=3576,g={1,5147,-3319},e={1,5147,-3319},o={1,5329,-3451,1,5540,-3597,1,5772,-3284},gn="Thisalee Crow",f=8}
t[93585]={n="This Light of Mine",l=34,m=30,x=4413,t=2,v=679,r=4294967373,g={0,-10392,-2734},e={0,-10101,-2819},gn="Father Tuttle",en="Magtoor",f=40}
t[93594]={n="Word of the Woods",l=43,m=35,x=6432,t=5,v=1747,p={93341},g={1,-2936,938},e={1,-2881,602},gn="Mithera",en="Woodwyrd",f=41}
t[93601]={n="Passing the Blame",l=45,m=35,x=6930,t=5,v=1663,p={93404},g={1,-2881,602},e={1,-2329,537},gn="Woodwyrd",en="Kog'thug the Brave",f=41}
t[93604]={n="Agamaggan's Blood",l=45,m=35,x=6930,t=5,v=625,p={93601},g={1,-2329,537},e={1,-2329,537},o={1,-4725,-2332,1,-4630,-2261},gn="Kog'thug the Brave",f=9}
t[93606]={n="Not on Squealing Terms",l=45,m=35,x=6930,t=5,v=2940,p={93604},g={1,-2329,537},gn="Kog'thug the Brave",en="Quolga the Wise",f=9}
t[93609]={n="Forlorn Necklace",l=45,m=35,x=6930,t=5,v=2940,e={1,-2936,938},en="Mithera",f=9}
t[93615]={n="Kits and Cats",l=57,m=54,x=10282,t=4,v=1582,g={1,5140,-2010},e={1,5140,-2010},gn="Shalla'kal",f=40}
t[93617]={n="Prey and Predator",l=57,m=54,x=10282,t=3,v=3961,p={96978},g={1,5309,-1920},e={1,5309,-1920},o={1,5323,-2107,1,5239,-2069,1,5216,-2243},gn="Kala'th",f=8}
t[93644]={n="Tattered Journal",l=45,m=35,x=6930,t=5,v=592,e={1,-2536,1308},o={1,-2244,1371,1,-2256,1311,1,-2242,1541},en="Mordent Evenshade",si="Tattered Journal",f=9}
t[93663]={n="Lost in Transit",l=35,m=30,x=4620,t=1,v=1631,r=8589934770,g={0,-10496,-3248},e={0,-10101,-2819},gn="Dar",en="Magtoor",f=8}
t[93678]={n="Abridged Notes on Draenethyst",l=40,m=30,x=5720,t=1,v=1847,p={93465},g={1,-362,2485},e={0,-10101,-2819},gn="Azore Aldamort",en="Magtoor",f=40}
t[93679]={n="Visions of Another",l=55,m=45,x=9680,t=2,v=2419,p={93678},g={0,-10101,-2819},e={0,-10101,-2819},gn="Magtoor",f=40}
t[93680]={n="Key to the City",l=33,m=30,x=4210,t=2,v=717,r=8589934770,g={0,-45,-905},e={0,-45,-905},o={0,-167,327},gn="Magus Wordeen Voidglare",f=8}
t[93684]={n="The Found One",l=55,m=45,x=9680,t=3,v=2323,p={93679},g={0,-10101,-2819},e={0,-11363,-2983},gn="Magtoor",en="Kum'isha the Collector",f=40}
t[93685]={n="To Serve Kum'isha",l=55,m=45,x=9680,t=2,v=7121,p={93684},g={0,-11363,-2983},e={0,-11363,-2983},o={0,-11452,-3021,0,-11686,-2955},gn="Kum'isha the Collector",f=8}
t[93686]={n="Kum'isha's Endeavors",l=55,m=45,x=9680,t=2,v=4562,g={0,-11363,-2983},o={0,-11452,-3021,0,-11686,-2955},gn="Kum'isha the Collector",f=8}
t[93735]={n="The Broken Construct",l=9,m=4,x=673,t=2,v=175,r=8589934770,p={92700},g={2991,1997,938},e={2991,2249,944},gn="Ayessa Dawnsinger",en="Riaani Nightwind",f=40}
t[93736]={n="Unwelcome Spirits",l=9,m=4,x=673,t=4,v=82,r=8589934770,p={92700},g={2991,2053,999},e={2991,2053,999},o={2991,3781,1028,2991,3867,1023,2991,3679,1029},gn="Endaria Mistgaze",f=8}
t[93737]={n="The Broken Construct",l=9,m=4,x=673,t=4,v=61,r=8589934770,p={93735},g={2991,2249,944},e={2991,2249,944},o={2991,2200,1758,2991,3080,1279,2991,3273,1467},gn="Riaani Nightwind",f=8}
t[93738]={n="The Broken Construct",l=9,m=4,x=673,t=2,v=203,r=8589934770,p={93737},g={2991,2249,944},e={2991,1997,938},gn="Riaani Nightwind",en="Ayessa Dawnsinger",f=40}
t[93739]={n="Exploring the Horde",l=13,m=7,x=1086,t=4,v=58,r=8589934592,p={95350},g={1,1920,-4126},e={1,1920,-4126},o={1,1936,-4148,1,-1210,-113,0,1290,316},gn="Thrall",f=10}
t[93740]={n="Blood for Blood",l=11,m=6,x=871,t=3,v=166,r=8589934770,p={93746},g={2991,1997,938},e={2991,1997,938},o={2991,2572,784,2991,2587,670,2991,2690,784},gn="Ayessa Dawnsinger",f=8}
t[93746]={n="A Firm Response",l=9,m=4,x=673,t=2,v=307,r=8589934770,p={93738},g={2991,1997,938},e={2991,1997,938},o={2991,2846,899},gn="Ayessa Dawnsinger",f=8}
t[93747]={n="Violence Into Verdure",l=56,m=54,x=9979,t=3,v=2149,p={95568},g={1,4409,-3469},e={1,4409,-3469},gn="Ketharas",f=40}
t[93759]={n="The Bounty of Nature",l=56,m=54,x=9979,t=4,v=1504,pg={94479,95568,95569},g={1,4409,-3469},e={1,4409,-3469},o={1,5592,-2444,1,5064,-2217,1,5107,-2343},gn="Ketharas",f=8}
t[93773]={n="The Pact",l=58,m=54,x=10590,t=3,v=4121,p={95006},g={1,8020,-2679},e={1,4409,-3469},gn="Dendrite Starblaze",en="Ketharas",f=40}
t[93786]={n="A Message in Blood",l=36,m=35,x=0,t=3,v=710,r=8589934770,g={0,-7941,-4773},e={0,-7941,-4773},o={0,-9071,-4074,0,-9134,-4234,0,-9173,-4157},gn="Krom'rosh",f=16}
t[93787]={n="Food for the Taking",l=36,m=36,x=0,t=2,v=784,r=8589934770,g={0,-7941,-4773},e={0,-7941,-4773},o={0,-9167,-4147,0,-9076,-4161,0,-9066,-4069},gn="Krom'rosh",f=16}
t[93788]={n="Borrowed Blades",l=38,m=36,x=3625,t=2,v=941,r=8589934770,g={0,-7954,-4797},e={0,-7954,-4797},o={0,-8368,-3919,0,-8423,-3914,0,-8504,-3837},gn="Kreza Darkthorn",f=16}
t[93791]={n="Speak with Belann",l=10,m=10,x=770,t=2,v=166,r=4294967373,c=128,g={2991,1967,566},e={2991,2086,732},ga={{2991,1967,566,"Anathamaas Aetherwind"},{2991,2086,732,"Belann Windwood"}},gn="Anathamaas Aetherwind",en="Belann Windwood",f=44}
t[93797]={n="Boughs in the Wind",l=10,m=10,x=770,t=3,v=100,r=4294967373,p={93791},g={2991,2086,732},e={2991,2086,732},o={2991,2449,1528},gn="Belann Windwood",f=8}
t[93825]={n="Barkbound Blessings",l=57,m=54,x=10282,t=3,v=1739,p={91697},g={1,4457,-1645},e={1,4457,-1645},o={1,4738,-2105,1,4489,-2122,1,4713,-1593},gn="Suma Mossmane",f=8}
t[93826]={n="Deal Dread to Deadwood",l=57,m=54,x=10282,t=4,v=1549,p={91697},g={1,4476,-1680},e={1,4466,-1680},o={1,4715,-2113,1,4735,-2250,1,4383,-2069},gn="Elder Mistpaw",en="Elder Pinespeaker",f=8}
t[93827]={n="Windswept Wards",l=58,m=54,x=10590,t=4,v=1568,p={91697},g={1,4485,-1565},e={1,4485,-1565},o={1,4978,-2579,1,4975,-2695,1,4896,-2732},gn="Thobon Sapclaw",f=8}
t[93828]={n="Herbs of the Hollow",l=57,m=54,x=10282,t=4,v=1582,g={1,4499,-1624},e={1,4499,-1624},gn="Fennar Mossmane",f=40}
t[93830]={n="Water of Hyjal",l=57,m=54,x=10282,t=3,v=5141,g={1,4499,-1624},e={1,4499,-1624},gn="Fennar Mossmane",f=8}
t[93831]={n="Sweetpaw Jam",l=57,m=54,x=10282,t=3,v=3435,p={92111},g={1,4448,-1656},e={1,4448,-1656},o={1,4748,-1727,1,4597,-1730,1,4817,-1725},gn="Osi Mistpaw",f=8}
t[93832]={n="Shatter the Stonewatchers",l=58,m=54,x=10590,t=3,v=2838,g={1,4476,-1680},e={1,4476,-1680},o={1,5008,-1861,1,5239,-1718,1,5077,-1861},gn="Elder Mistpaw",f=8}
t[93833]={n="Wicked Wisdom",l=57,m=54,x=10282,t=3,v=2177,g={1,4466,-1680},e={1,4466,-1680},o={1,4615,-2069,1,4707,-2243,1,4638,-2208},gn="Elder Pinespeaker",f=8}
t[93834]={n="Burrow Beetles",l=57,m=54,x=10282,t=3,v=1978,g={1,4487,-1656},e={1,4487,-1656},o={1,4480,-1647,1,4501,-1705},gn="Dala Fairmaw",f=8}
t[93835]={n="Confront Lorthuna",l=12,m=7,x=976,t=1,v=564,r=4294967373,p={93958},ex={92646},g={2991,3087,604},e={2991,1993,527},ga={{2991,3087,604,"Valennia Stormfist"},{2991,2112,554,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},o={2991,3091,582,2991,3006,104,2991,2991,65},gn="Valennia Stormfist",en="Elaadrin Evengale",f=8}
t[93836]={n="The Fate of Zephras",l=12,m=7,x=976,t=1,v=585,r=8589934770,p={92646},g={2991,1997,938},e={2991,2119,549},o={2991,2119,549},gn="Ayessa Dawnsinger",en="Talaanis Shadowsong",f=8}
t[93848]={n="Work Well Done",l=60,m=54,x=11220,t=4,v=1726,p={92833},g={1,5133,-3312},e={1,4409,-3469},gn="Tiala Whitemane",en="Ketharas",f=40}
t[93862]={n="Crate Return",l=60,m=1,x=11220,t=3,v=2106,g={1,-374,-2454},e={1,-374,-2454},ga={{1,-374,-2454,"Dokimi"},{0,-9602,-1892,"Marcy Baker"}},ea={{1,-374,-2454,"Dokimi"},{0,-9602,-1892,"Marcy Baker"}},o={0,-9686,-1879,1,-421,-2423},gn="Dokimi",f=8}
t[93926]={n="The Western Watch",l=8,m=5,x=580,t=1,v=351,p={92528},g={2991,3269,1689},e={2991,2657,1878},o={2991,2657,1878},gn="Constable Aonda",en="Peacekeeper Vaaniel",f=8}
t[93927]={n="A Last Request",l=8,m=5,x=580,t=2,v=167,p={93926},g={2991,2657,1878},e={2991,3269,1689},o={2991,2579,1949,2991,2653,1873},gn="Peacekeeper Vaaniel",en="Constable Aonda",f=8}
t[93928]={n="Of Mice and Milk",l=15,m=15,x=1320,t=3,v=203,r=4294967373,g={0,-11187,1760},e={0,-11629,-55},ga={{0,-11187,1760,"Mouse"},{0,-10411,910,"Mouse"},{0,-11075,1879,"Mouse"},{0,-10658,1203,"Mouse"}},gn="Mouse",en="Hemet Nesingwary",f=40}
t[93948]={n="Deliver the Signet",l=9,m=6,x=673,t=2,v=139,pg={92550,93927},g={2991,3269,1689},e={2991,2119,549},gn="Constable Aonda",en="Talaanis Shadowsong",f=40}
end)()
;(function() local t = ns.Lib
t[93949]={n="Bugged",l=8,m=6,x=580,t=2,v=174,p={93948},g={2991,2112,554},e={2991,2112,554},ga={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},ea={{2991,2112,554,"Valennia Stormfist"},{2991,3087,604,"Valennia Stormfist"},{2991,2323,827,"Valennia Stormfist"}},o={2991,2224,899,2991,2093,670,2991,2220,1008},gn="Valennia Stormfist",f=8}
t[93951]={n="A Little Beauty",l=7,m=4,x=492,t=4,v=73,p={92514,93461},g={2991,3317,1734},e={2991,3317,1734},ga={{2991,3317,1734,"Taleen Shimmerthread"},{2991,3054,-69,"Taleen Shimmerthread"}},ea={{2991,3317,1734,"Taleen Shimmerthread"},{2991,3054,-69,"Taleen Shimmerthread"}},o={2991,2941,2223,2991,3042,2194,2991,2922,2362},gn="Taleen Shimmerthread",f=8}
t[93952]={n="Balance Through Strength",l=57,m=54,x=10282,t=3,v=4112,g={1,4645,-1638},e={1,4645,-1638},o={1,4661,-2243,1,4730,-2069,1,4661,-2104},gn="Brerufa",f=8}
t[93958]={n="The Inner Sanctum",l=12,m=7,x=976,t=2,v=348,p={92947},g={2991,3084,682},e={2991,3087,604},gn="Hyusaa Quickbreeze",en="Valennia Stormfist",f=40}
t[93963]={n="Exploring the Alliance",l=13,m=7,x=1086,t=4,v=40,r=4294967296,p={94947},g={0,-8440,329},e={0,-8440,329},o={0,-4866,-1023,0,-4828,-1257,1,9663,2525},gn="Highlord Bolvar Fordragon",f=10}
t[93971]={n="Farholde Scouting Report",l=45,m=36,x=6930,t=2,v=1066,r=8589934770,e={0,-7941,-4773},en="Krom'rosh",f=40}
t[93976]={n="The Goblin Trader",l=36,m=36,x=0,t=4,v=291,r=8589934770,p={93788},g={0,-7954,-4797},e={0,-8177,-5631},gn="Kreza Darkthorn",en="Friz Frazzlespark",f=32}
t[94003]={n="The Skybreaker Bulwark",l=10,m=10,x=770,t=3,v=101,r=12884901888,c=1,g={2991,2253,899},e={2991,2253,899},o={2991,3087,1083},gn="Seena Skybreaker",f=12}
t[94006]={n="The Great Ursera Spirit",l=10,m=10,x=770,t=2,v=166,r=12884901888,c=1024,g={2991,2171,671},e={2991,2668,349},gn="Lotheluum Starbreeze",en="Urs'endris",f=44}
t[94007]={n="Taming the Beast",l=10,m=10,x=770,t=3,v=118,r=12884901888,c=4,g={2991,3317,1711},e={2991,2264,916},gn="Elayaa Easewind",en="Quel'ana Quickgale",f=44}
t[94013]={n="Taming the Beast",l=10,m=10,x=770,t=2,v=239,r=12884901888,c=4,p={94979},ex={6063},g={2991,2264,916},e={2991,2264,916},o={2991,1977,1361,2991,1864,1587,2991,1840,1398},gn="Quel'ana Quickgale",f=12}
t[94050]={n="Training the Beast",l=10,m=10,x=770,t=3,v=118,r=12884901888,c=4,p={94013},g={2991,2264,916},e={2991,2253,899},gn="Quel'ana Quickgale",en="Quel'dora Quickgale",f=44}
t[94369]={n="The Fate of Zephras",l=12,m=7,x=976,t=1,v=686,r=4294967373,p={93835},g={2991,1993,527},e={2991,2119,549},o={2991,2119,549},gn="Elaadrin Evengale",en="Talaanis Shadowsong",f=8}
t[94373]={n="Call of Earth",l=4,m=4,x=255,t=2,v=205,r=4,c=64,ex={1516,1519,92466},g={0,-6051,384},e={0,-6051,384},o={0,-6535,415,0,-6390,773,0,-6502,672},gn="Teo Hammerstorm",f=140}
t[94374]={n="Call of Earth",l=4,m=4,x=255,t=2,v=110,r=4294967373,c=64,p={94373},ex={1517,1520,92467},g={0,-6051,384},e={1,-3031,-721},ea={{1,-3031,-721,"Minor Manifestation of Earth"},{1,-878,-4290,"Minor Manifestation of Earth"}},gn="Teo Hammerstorm",en="Minor Manifestation of Earth",f=44}
t[94375]={n="Call of Earth",l=4,m=4,x=255,t=3,v=39,r=4294967373,c=64,p={94374},ex={1518,1521,92468},g={1,-3031,-721},e={0,-6051,384},ga={{1,-3031,-721,"Minor Manifestation of Earth"},{1,-878,-4290,"Minor Manifestation of Earth"},{0,-6051,384,"Teo Hammerstorm"}},gn="Minor Manifestation of Earth",en="Teo Hammerstorm",f=44}
t[94399]={n="Ravasaur Provisions",l=60,m=58,x=11220,t=4,v=952,r=8589934770,g={1,-7789,-2117},e={1,-7789,-2117},o={1,-6883,-652,1,-7508,-1492,1,-7484,-1249},gn="Mor'vek",f=8}
t[94411]={n="Meddlesome Mages",l=6,m=4,x=409,t=3,v=120,r=8589934770,p={92595},g={2991,3295,1812},e={2991,3295,1812},o={2991,3537,1616,2991,3512,1726,2991,3414,1728},gn="Illaya Amberwind",f=8}
t[94413]={n="A Magical Affront",l=6,m=4,x=409,t=3,v=107,r=4294967373,p={92596},g={2991,3236,1728},e={2991,3236,1728},o={2991,3181,2108,2991,3185,2013,2991,3202,2199},gn="Rathiril Sunlance",f=8}
t[94414]={n="The Anchors of Zephras",l=2,m=2,x=85,t=3,v=28,g={2991,4063,1795},e={2991,4063,1795},o={2991,4063,1795},gn="Halaan Hawk-Eye"}
t[94427]={n="A Lesson in Divinity",l=12,m=12,x=976,t=2,v=248,r=16,g={0,2491,2035},e={0,1638,245},gn="Danitha Morr",en="Tanis Alderwood",f=168}
t[94434]={n="A Lesson in Divinity",l=12,m=12,x=976,t=5,v=91,r=16,p={94427},g={0,1638,245},e={0,1638,245},o={0,-8990,858,0,-5576,-430,0,-3906,-609},gn="Tanis Alderwood",f=137}
t[94435]={n="A Lesson in Divinity",l=12,m=12,x=976,t=2,v=248,r=16,p={94434},g={0,1638,245},e={0,2491,2035},gn="Tanis Alderwood",en="Danitha Morr",f=168}
t[94436]={n="A Lesson in Divinity",l=12,m=12,x=976,t=2,v=244,r=16,p={94435},g={0,2491,2035},e={0,2497,2044},gn="Danitha Morr",en="Deathguard Billmuth",f=168}
t[94438]={n="A Lesson in Divinity",l=12,m=12,x=976,t=2,v=234,r=16,p={94436},g={0,2497,2044},e={0,2401,-884},gn="Deathguard Billmuth",en="Deathguard Falgan",f=168}
t[94440]={n="A Lesson in Divinity",l=12,m=12,x=976,t=3,v=172,r=8589934770,p={94438},g={0,2401,-884},e={0,2497,2044},o={0,2552,-900,0,1855,2457,0,1986,2550},gn="Deathguard Falgan",en="Deathguard Billmuth",f=8}
t[94441]={n="A Lesson in Divinity",l=12,m=12,x=976,t=3,v=150,r=16,p={94440},g={0,2497,2044},e={0,2491,2035},gn="Deathguard Billmuth",en="Danitha Morr",f=168}
t[94449]={n="Call of Fire",l=10,m=10,x=770,t=3,v=118,r=4,c=64,g={0,-6051,384},e={0,-5348,-2527},ga={{0,-6051,384,"Teo Hammerstorm"},{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},gn="Teo Hammerstorm",en="Bruegs Kindleborn",f=172}
t[94465]={n="Call of Fire",l=11,m=10,x=871,t=2,v=249,r=4294967373,c=64,g={0,-5348,-2527},e={0,-5702,-2882},gn="Bruegs Kindleborn",en="Braldir Ashmantle",f=44}
t[94466]={n="Call of Fire",l=14,m=10,x=1201,t=4,v=128,r=4294967373,c=64,p={94465},g={0,-5702,-2882},e={0,-5702,-2882},o={1,-78,-3158,1,-3906,-1613,1,908,-4732},gn="Braldir Ashmantle",f=12}
t[94467]={n="Call of Fire",l=14,m=10,x=1201,t=2,v=288,r=4294967373,c=64,p={94466},g={0,-5702,-2882},e={1,-244,-4022},o={1,-247,-4018},gn="Braldir Ashmantle",en="Brazier of the Dormant Flame",f=12}
t[94468]={n="Call of Fire",l=14,m=10,x=1201,t=3,v=185,r=4,c=64,p={94467},g={1,-244,-4022},e={0,-5348,-2527},gn="Brazier of the Dormant Flame",en="Bruegs Kindleborn",f=172}
t[94479]={n="One Person's Trash",l=56,m=54,x=9979,t=3,v=3107,g={1,4513,-3538},e={1,4409,-3469},gn="Loose Cog",en="Ketharas",f=40}
t[94480]={n="A Gift From Our Enemies",l=36,m=36,x=0,t=4,v=0,r=8589934770,p={93787},g={0,-7941,-4773},e={0,-7909,-4734},gn="Krom'rosh",en="Gorg",f=32}
t[94481]={n="A Serving of Strength",l=38,m=36,x=0,t=4,v=0,r=8589934770,p={94480},g={0,-7909,-4734},e={0,-7909,-4734},o={0,-7739,-4743,0,-7673,-4743},gn="Gorg",f=16}
t[94483]={n="Show Them How It's Done",l=39,m=36,x=7500,t=2,v=1208,r=8589934770,pg={93786,93787},g={0,-7941,-4773},e={0,-7941,-4773},o={0,-8552,-4074,0,-8601,-4166},gn="Krom'rosh",f=16}
t[94484]={n="Unnerving Silence",l=11,m=8,x=871,t=1,v=605,c=1024,ex={94493},g={2991,2171,671},e={2991,3506,794},gn="Lotheluum Starbreeze",en="Elegael Thornpaw",f=44}
t[94485]={n="Tears of the Lady",l=12,m=8,x=976,t=2,v=432,p={94484,94493},g={2991,3506,794},e={2991,3506,794},o={2991,3525,898,2991,3627,802,2991,3504,769},gn="Elegael Thornpaw",f=8}
t[94486]={n="Feathers for Binding",l=11,m=8,x=871,t=1,v=511,p={94484,94493},g={2991,3506,794},e={2991,3506,794},o={2991,3425,1021,2991,3541,1141,2991,3416,1146},gn="Elegael Thornpaw",f=8}
t[94487]={n="Unwanted and Unworthy",l=11,m=8,x=871,t=1,v=592,p={94484,94493},g={2991,3506,794},e={2991,3506,794},o={2991,3540,777,2991,3551,652,2991,3627,771},gn="Elegael Thornpaw",f=8}
t[94488]={n="The Ties That Bind",l=11,m=8,x=871,t=3,v=150,pg={94485,94486,94487},g={2991,3506,794},e={2991,3506,794},o={2991,3610,588},gn="Elegael Thornpaw",f=8}
t[94489]={n="The Wounds of Betrayal",l=12,m=8,x=976,t=4,v=46,pg={94485,94486,94487},g={2991,3506,794},e={2991,3506,794},o={2991,3662,634,2991,3771,660,2991,3733,571},gn="Elegael Thornpaw",f=8}
t[94490]={n="Ripped Missive",l=12,m=9,x=976,t=3,v=210,pg={94485,94486,94487},e={2991,3506,794},en="Elegael Thornpaw",si="Ripped Missive",f=40}
t[94491]={n="The Fate of the Den",l=12,m=8,x=976,t=3,v=150,p={94490},g={2991,3506,794},e={2991,2171,671},gn="Elegael Thornpaw",en="Lotheluum Starbreeze",f=40}
t[94493]={n="A Sacrifice in Vain",l=11,m=8,x=871,t=1,v=605,ex={94484},g={2991,3506,794},e={2991,3506,794},gn="Elegael Thornpaw",f=40}
t[94494]={n="Call of Water",l=20,m=20,x=1980,t=2,v=532,r=4294967373,c=64,g={0,-5584,-532},e={0,-4837,-3147},ga={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},gn="Eldrun Stormbreaker",en="Norric Lochthane",f=44}
t[94495]={n="Call of Water",l=22,m=20,x=2274,t=2,v=579,r=4294967373,c=64,p={94494},g={0,-4837,-3147},e={0,-4256,-3111},gn="Norric Lochthane",en="Hervdana Saegrund",f=44}
t[94497]={n="Call of Water",l=22,m=20,x=2274,t=1,v=1895,r=4294967373,c=64,p={94495},g={0,-4256,-3111},e={0,-4256,-3111},gn="Hervdana Saegrund",f=12}
t[94499]={n="Call of Water",l=22,m=20,x=2274,t=1,v=1926,r=4294967373,c=64,p={94497},g={0,-4256,-3111},e={0,-4256,-3111},gn="Hervdana Saegrund",f=12}
t[94500]={n="Call of Water",l=23,m=20,x=2428,t=1,v=2003,r=4294967373,c=64,p={94499},g={0,-4256,-3111},e={0,-4256,-3111},gn="Hervdana Saegrund",f=12}
t[94501]={n="Call of Water",l=23,m=20,x=2428,t=2,v=607,r=4294967373,c=64,p={94500},g={0,-4256,-3111},e={0,-4837,-3147},gn="Hervdana Saegrund",en="Norric Lochthane",f=44}
t[94502]={n="Call of Water",l=23,m=20,x=2428,t=4,v=202,r=4294967373,c=64,p={94501},g={0,-4837,-3147},e={0,-10798,1421},o={0,419,1832},gn="Norric Lochthane",en="Forgotten Shrine",f=12}
t[94503]={n="Call of Water",l=23,m=20,x=2428,t=4,v=206,r=4,c=64,p={94502},g={0,-10798,1421},e={0,418,1829},gn="Forgotten Shrine",en="Minor Manifestation of Water",f=172}
t[94504]={n="Barkskin Beginnings",l=57,m=54,x=10282,t=4,v=1582,g={1,4476,-1680},e={1,4476,-1680},gn="Elder Mistpaw",f=40}
t[94505]={n="Call of Water",l=23,m=20,x=2428,t=4,v=224,r=4,c=64,p={94503},g={0,418,1829},e={0,-4837,-3147},gn="Minor Manifestation of Water",en="Norric Lochthane",f=172}
t[94532]={n="Gnoll Infestation",l=38,m=36,x=3625,t=3,v=394,r=8589934770,p={96109},ex={94678},g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8347,-3320,0,-8614,-3415,0,-8546,-2954},gn="Neza Bloodsnout",f=16}
t[94533]={n="Snargl's Snout",l=40,m=36,x=3125,t=4,v=309,r=8589934770,p={96109},ex={94679},g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8837,-2673},gn="Neza Bloodsnout"}
t[94535]={n="Bristle Hills Bandits",l=38,m=36,x=3625,t=4,v=252,r=8589934770,p={96109},g={0,-7954,-4797},e={0,-7954,-4797},o={0,-8327,-3330,0,-8593,-2922,0,-8646,-3395},gn="Kreza Darkthorn",f=16}
t[94556]={n="Jom-jom's Escape",l=42,m=36,x=6190,t=1,v=3064,r=8589934770,g={0,-7265,-5452},e={0,-6942,-5020},o={0,-6945,-5025},gn="Jom-jom",en="Clugfist",f=8}
t[94568]={n="The Cult's True Plans",l=11,m=6,x=871,t=1,v=688,p={92644},g={2991,2119,549},e={2991,2119,549},o={2991,2119,549},gn="Talaanis Shadowsong",f=8}
t[94613]={n="My Kingdom for a Horse",l=38,m=36,x=5266,t=1,v=1445,r=4294967373,g={0,-9086,-5127},e={0,-8827,-4554},gn="Demar Brant",en="Benjy Wheeler",f=40}
t[94614]={n="Freshwater Fiends",l=38,m=36,x=5266,t=2,v=1197,r=4294967373,g={0,-8827,-4554},e={0,-8827,-4554},o={0,-8332,-4022,0,-8949,-4362,0,-9077,-4363},gn="Benjy Wheeler",f=8}
t[94615]={n="Foal Play",l=38,m=36,x=5266,t=1,v=1830,r=4294967373,p={94613},g={0,-8827,-4554},e={0,-8827,-4554},o={0,-8992,-4535},gn="Benjy Wheeler",f=8}
t[94617]={n="Coyote Huntin'",l=38,m=36,x=5266,t=2,v=850,r=4294967373,p={94615},g={0,-8827,-4554},e={0,-8827,-4554},o={0,-9184,-4509,0,-9271,-4535,0,-9189,-4574},gn="Benjy Wheeler",f=8}
t[94618]={n="Wheeler's Fleeing Steeds",l=38,m=36,x=5266,t=2,v=1134,r=4294967373,p={94615},g={0,-8827,-4554},e={0,-8827,-4554},ea={{0,-8827,-4554,"Lost Horse"},{0,-8614,-4482,"Lost Horse"}},gn="Benjy Wheeler",en="Lost Horse",f=40}
t[94638]={n="Strength and Mercy",l=10,m=10,x=770,t=2,v=140,r=12884901888,p={94006},g={2991,2668,349},e={2991,2668,349},o={2991,2566,1237,2991,2516,1211},gn="Urs'endris",f=8}
t[94668]={n="Bloodmaster's Ring",l=41,m=36,x=333,t=4,v=232,r=8589934770,pg={95424,95425},g={0,-6942,-5020},e={0,-7155,-5073},gn="Clugfist",en="Jezap Jinglesprocket",f=32}
t[94669]={n="Pay to Play",l=41,m=36,x=333,t=4,v=469,r=8589934770,p={94668},g={0,-7155,-5073},e={0,-7155,-5073},gn="Jezap Jinglesprocket",f=32}
t[94670]={n="Bloodmaster's Ring",l=41,m=36,x=4083,t=1,v=5092,r=8589934770,p={94669},g={0,-7155,-5073},e={0,-7155,-5073},o={0,-7104,-5064},gn="Jezap Jinglesprocket",f=18}
t[94672]={n="Encroaching Twilight",l=41,m=36,x=3333,t=3,v=510,r=8589934770,p={94483},g={0,-7889,-4777},e={0,-7889,-4777},o={0,-7967,-4131,0,-7978,-4254,0,-7873,-4336},gn="Tran'gul",f=16}
t[94678]={n="Gnoll Infestation",l=38,m=36,x=5266,t=3,v=700,r=4294967373,ex={94532},g={0,-8882,-3812},e={0,-8882,-3812},o={0,-8343,-3286,0,-8700,-2822,0,-8591,-2932},gn="Cedric Dalton",f=8}
t[94679]={n="Snargl's Snout",l=40,m=36,x=5720,t=2,v=853,r=4294967373,ex={94533},g={0,-8882,-3812},e={0,-8882,-3812},o={0,-8798,-2692,0,-8698,-2716},gn="Cedric Dalton",f=8}
t[94680]={n="Twilight Missives",l=41,m=36,x=2417,t=2,v=1019,r=8589934770,p={94483},g={0,-7889,-4777},e={0,-7889,-4777},o={0,-7928,-4166,0,-8048,-4195},gn="Tran'gul",f=16}
t[94727]={n="Digging for Answers",l=40,m=36,x=400,t=2,v=974,r=8589934770,pg={94672,94680},g={0,-7889,-4777},e={0,-7986,-4317},o={0,-7990,-4312},gn="Tran'gul",en="Clubtoe"}
t[94733]={n="Our Ogre Friend",l=41,m=36,x=333,t=4,v=329,r=8589934770,p={94964},g={0,-7155,-5073},e={0,-7023,-5141},gn="Jezap Jinglesprocket",en="Gobam",f=32}
t[94734]={n="A Boar's Delight",l=41,m=36,x=3333,t=4,v=431,r=8589934770,p={94733},g={0,-7023,-5141},e={0,-7023,-5141},o={0,-7820,-4724,0,-7472,-5713,0,-7663,-5694},gn="Gobam",f=16}
t[94737]={n="A Treat for a Friend",l=41,m=36,x=333,t=4,v=457,r=8589934770,p={94734},g={0,-7023,-5141},e={0,-7155,-5073},gn="Gobam",en="Jezap Jinglesprocket",f=32}
t[94739]={n="Bloodmaster's Ring",l=42,m=36,x=4312,t=1,v=4284,r=8589934770,p={94670},g={0,-7155,-5073},e={0,-7155,-5073},o={0,-7104,-5064},gn="Jezap Jinglesprocket",f=18}
t[94744]={n="The Wayward Warrior",l=43,m=38,x=360,t=2,v=1251,r=8589934770,p={95428},g={0,-7941,-4773},e={0,-7692,-3516},gn="Krom'rosh",en="Da'grosh",f=32}
t[94745]={n="Carving a Path",l=44,m=38,x=3750,t=2,v=981,r=8589934770,p={94744},g={0,-7692,-3516},e={0,-7692,-3516},o={0,-7768,-3271,0,-7679,-3245},gn="Da'grosh",f=16}
t[94748]={n="Break Their Chains",l=44,m=38,x=3750,t=1,v=2477,r=8589934770,p={94744},g={0,-7692,-3516},e={0,-7692,-3516},o={0,-7805,-3347,0,-7792,-3269},gn="Da'grosh",f=16}
t[94768]={n="Bring Me His Head",l=46,m=38,x=5050,t=1,v=3595,r=8589934770,pg={94745,94748},g={0,-7692,-3516},e={0,-7692,-3516},o={0,-7863,-3158},gn="Da'grosh",f=16}
t[94773]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94774,94775,94776,94777,94778,94779},g={0,-8512,862},e={0,-8512,862},gn="High Priestess Laurena",f=172}
t[94774]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94773,94775,94776,94777,94778,94779},g={0,-9461,33},e={0,-8512,862},gn="Priestess Josetta",en="High Priestess Laurena",f=172}
t[94775]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94773,94774,94776,94777,94778,94779},g={1,9905,985},e={0,-8512,862},gn="Laurna Morninglight",en="High Priestess Laurena",f=172}
t[94776]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94773,94774,94775,94777,94778,94779},g={0,-5591,-530},e={0,-8512,862},gn="Maxan Anvol",en="High Priestess Laurena",f=172}
t[94777]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94773,94774,94775,94776,94778,94779},g={0,-8728,1103},e={0,-8512,862},gn="Nara Meideros",en="High Priestess Laurena",f=172}
t[94778]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94773,94774,94775,94776,94777,94779},g={0,-4612,-909},gn="High Priest Rohan",f=172}
t[94779]={n="Divine Grace",l=10,m=10,x=770,t=3,v=118,r=1,c=16,ex={94773,94774,94775,94776,94777,94778},e={0,-8512,862},en="High Priestess Laurena",f=172}
t[94782]={n="The Western Post",l=57,m=54,x=10282,t=3,v=2253,r=8589934770,p={95316},ex={91881},g={1,4321,-2600},e={1,5036,-1402},gn="Curious Crow",en="Zet'gan",f=40}
t[94789]={n="Call of Air",l=30,m=30,x=3630,t=1,v=853,r=4294967373,c=64,g={0,-5584,-532},e={0,-796,-3019},ga={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},gn="Eldrun Stormbreaker",en="Veyric Thunderhame",f=44}
t[94792]={n="Taming the Beast",l=10,m=10,x=770,t=2,v=311,r=4294967373,c=4,g={0,-9472,105},e={0,-9472,105},o={0,-9773,-570,0,-9671,-515,0,-9784,-70},gn="Josephine Carson",f=12}
t[94793]={n="Training the Beast",l=10,m=10,x=770,t=3,v=118,r=4294967373,c=4,p={94864},g={0,-9472,105},e={0,-9476,85},gn="Josephine Carson",en="Isaac Chan",f=44}
t[94817]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=118,r=64,c=16,ex={94821,94822,94823,94824,94825,94826},g={0,-4613,-907},e={0,-4613,-907},gn="High Priestess Mims",f=172}
t[94818]={n="Contingency Plan",l=20,m=20,x=1980,t=2,v=305,r=64,c=16,ex={94819,94820},g={0,-4613,-907},e={0,-4613,-907},gn="High Priestess Mims",f=172}
t[94819]={n="Contingency Plan",l=20,m=20,x=1980,t=3,v=299,r=64,c=16,ex={94818,94820},g={0,-8512,862},e={0,-4613,-907},gn="High Priestess Laurena",en="High Priestess Mims",f=172}
t[94820]={n="Contingency Plan",l=20,m=20,x=1980,t=2,v=305,r=64,c=16,ex={94818,94819},g={1,9665,2520},e={0,-4613,-907},gn="Priestess Alathea",en="High Priestess Mims",f=172}
t[94821]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=116,r=64,c=16,ex={94817,94822,94823,94824,94825,94826},g={0,-8512,862},e={0,-4613,-907},gn="High Priestess Laurena",en="High Priestess Mims",f=172}
t[94822]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=102,r=64,c=16,ex={94817,94821,94823,94824,94825,94826},g={0,-9461,33},e={0,-4613,-907},gn="Priestess Josetta",en="High Priestess Mims",f=172}
t[94823]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=118,r=64,c=16,ex={94817,94821,94822,94824,94825,94826},g={1,9905,985},e={0,-4613,-907},gn="Laurna Morninglight",en="High Priestess Mims",f=172}
t[94824]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=118,r=64,c=16,ex={94817,94821,94822,94823,94825,94826},g={0,-5591,-530},e={0,-4613,-907},gn="Maxan Anvol",en="High Priestess Mims",f=172}
t[94825]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=118,r=64,c=16,ex={94817,94821,94822,94823,94824,94826},f=172}
t[94826]={n="Confounding Flash",l=10,m=10,x=770,t=3,v=118,r=64,c=16,ex={94817,94821,94822,94823,94824,94825},f=172}
t[94829]={n="What We Lost",l=40,m=36,x=5720,t=2,v=1232,r=4294967373,g={0,-7838,-4452},e={0,-7838,-4452},gn="Farmer Elbrim",f=40}
t[94832]={n="Belle's Ring",l=58,m=54,x=10590,t=3,v=2281,r=4294967373,p={95218},g={1,5038,-1468},e={1,5098,-1465},gn="Sefira Everbright",en="Daythor Brellan",f=40}
t[94841]={n="Lost Shipping Crate",l=38,m=36,x=5266,t=2,v=810,r=4294967373,ex={93443,94895,94930},g={1,140,1329},e={0,-8177,-5631},gn="Lost Shipping Crate",en="Friz Frazzlespark",f=40}
t[94842]={n="Unsavory Plant Food",l=38,m=36,x=5266,t=3,v=740,r=4294967373,g={0,-8500,-3890},e={0,-8500,-3890},o={0,-8334,-4015,0,-8443,-4004,0,-8943,-4253},gn="Halligan Turner",f=8}
t[94843]={n="From Seed to Sprout",l=38,m=36,x=5266,t=2,v=810,r=4294967373,p={94842},g={0,-8500,-3890},e={0,-8500,-3890},gn="Halligan Turner",f=40}
t[94857]={n="If a Tree Falls, and No One Hears...",l=39,m=36,x=5491,t=2,v=1183,r=4294967373,g={0,-8762,-4128},e={0,-8552,-3900},gn="Curly",en="Hurley",f=40}
t[94858]={n="All That's Left",l=40,m=36,x=5720,t=3,v=573,r=4294967373,p={94829},g={0,-7838,-4452},e={0,-7838,-4452},o={0,-7908,-4480,0,-7888,-4435,0,-7936,-4486},gn="Farmer Elbrim",f=8}
t[94861]={n="Helping Hands",l=39,m=36,x=5491,t=2,v=845,r=4294967373,p={94857},g={0,-8552,-3900},e={0,-8500,-3890},gn="Hurley",en="Halligan Turner",f=40}
t[94863]={n="Taming the Beast",l=10,m=10,x=770,t=2,v=301,r=4294967373,c=4,p={94792},g={0,-9472,105},e={0,-9472,105},o={0,-9428,-548,0,-9413,-899,0,-9423,-780},gn="Josephine Carson",f=12}
t[94864]={n="Taming the Beast",l=10,m=10,x=770,t=1,v=350,r=4294967373,c=4,p={94863},g={0,-9472,105},e={0,-9472,105},o={0,-9427,-1480,0,-9741,-652,0,-9752,-76},gn="Josephine Carson",f=12}
t[94872]={n="Buying Friendship: Magram",l=45,m=30,x=6930,t=2,v=1066,r=8589934770,p={93224,93225},ex={93226,93227,94873},g={1,-1337,1703},e={1,-1928,1257},gn="Gurda Wildmane",en="Gorhak",f=40}
t[94873]={n="Buying Friendship: Gelkis",l=45,m=30,x=390,t=4,v=60,r=8589934770,p={93224,93225},ex={93226,93227,94872},g={1,-1337,1703},e={1,-2312,2628},gn="Gurda Wildmane",en="Molkar",f=32}
t[94877]={n="Saving Sunnyglade",l=40,m=36,x=5720,t=1,v=1600,r=4294967373,g={0,-9086,-5127},e={0,-9086,-5127},o={0,-7983,-4253,0,-8102,-4141,0,-7978,-4140},gn="Demar Brant",f=8}
t[94879]={n="Scraps of Knowledge",l=40,m=36,x=5720,t=2,v=1444,r=4294967373,g={0,-9089,-5131},e={0,-9089,-5131},o={0,-8100,-4068,0,-7974,-4222,0,-8122,-4144},gn="Ashe Amberhall",f=8}
t[94881]={n="Curious Trinkets",l=38,m=36,x=5266,t=2,v=1194,r=4294967373,g={0,-9089,-5131},e={0,-9089,-5131},o={0,-7974,-4140,0,-8106,-4130,0,-7994,-4023},gn="Ashe Amberhall",f=8}
t[94884]={n="An Unsettling Discovery",l=41,m=36,x=5953,t=2,v=916,r=4294967373,p={95562},g={0,-7996,-4205},e={0,-9089,-5131},gn="Apprentice Claire",en="Ashe Amberhall",f=40}
t[94885]={n="Field Marshal's Log",l=40,m=36,x=5720,t=1,v=1759,r=4294967373,e={0,-9086,-5127},o={0,-8102,-4130,0,-7980,-4125,0,-7988,-4010},en="Demar Brant",si="Field Marshal's Log",f=8}
t[94886]={n="The Western Front",l=44,m=38,x=6679,t=1,v=2966,r=4294967373,p={94879},g={0,-9086,-5127},e={0,-8054,-3381},gn="Demar Brant",en="Sergeant Riftan",f=40}
t[94887]={n="Saving Marshal Ryan",l=47,m=36,x=7444,t=2,v=1787,r=4294967373,p={94885},g={0,-9086,-5127},e={0,-7786,-3162},gn="Demar Brant",en="Marshal Ryan",f=40}
t[94888]={n="No Soldier Left Behind",l=44,m=38,x=6679,t=1,v=1952,r=4294967373,p={94886},g={0,-8054,-3381},e={0,-8054,-3381},gn="Sergeant Riftan",f=40}
t[94889]={n="Carving a Path",l=44,m=38,x=6679,t=1,v=2131,r=4294967373,p={94886},g={0,-8054,-3381},e={0,-8054,-3381},o={0,-7749,-3297,0,-7863,-3296,0,-7977,-3193},gn="Sergeant Riftan",f=8}
t[94890]={n="Bring Me His Head",l=46,m=38,x=7185,t=1,v=3474,r=4294967373,pg={94888,94889},g={0,-8054,-3381},e={0,-8054,-3381},o={0,-7896,-3153},gn="Sergeant Riftan",f=8}
t[94891]={n="News to Farholde",l=46,m=38,x=7185,t=2,v=1532,r=4294967373,p={94890},g={0,-8054,-3381},e={0,-9089,-5131},gn="Sergeant Riftan",en="Ashe Amberhall",f=40}
t[94892]={n="Dying Wish",l=47,m=36,x=7444,t=2,v=1603,r=4294967373,p={94887},g={0,-7786,-3162},e={0,-9086,-5127},gn="Marshal Ryan",en="Demar Brant",f=40}
t[94893]={n="Delivering Closure",l=47,m=36,x=7444,t=3,v=821,r=4294967373,p={94892},g={0,-9086,-5127},e={0,-8594,852},gn="Demar Brant",en="Abigail Lawson",f=40}
t[94894]={n="The Twilight Threat",l=45,m=38,x=6930,t=3,v=830,r=4294967373,p={94891},g={0,-9086,-5127},e={0,-8440,329},gn="Demar Brant",en="Highlord Bolvar Fordragon",f=40}
t[94895]={n="Lost Shipping Crate",l=38,m=36,x=5266,t=2,v=810,r=8589934770,ex={93443,94841,94930},g={1,-1724,3181},e={0,-8177,-5631},gn="Lost Shipping Crate",en="Friz Frazzlespark",f=40}
t[94896]={n="Aid For The Refugees",l=11,m=8,x=871,t=4,v=91,g={2991,2201,560},e={2991,2201,560},o={2991,3775,1008,2991,3914,1036,2991,3682,941},gn="Ealaane Nimbuswalker",f=8}
t[94897]={n="The Fate of a Loved One",l=11,m=8,x=871,t=4,v=86,g={2991,2201,560},e={2991,2201,560},o={2991,3866,1061},gn="Ealaane Nimbuswalker",f=8}
t[94907]={n="A Small Favor",l=44,m=36,x=6679,t=2,v=999,r=4294967373,p={94881},g={0,-9089,-5131},e={0,-9089,-5131},o={0,-8012,-3182},gn="Ashe Amberhall",f=8}
t[94911]={n="Child of Nature",l=10,m=10,x=770,t=3,v=118,r=8589934592,g={1,-660,424},e={1,-1039,-282},gn="Muln Earthfury",en="Turak Runetotem",f=40}
t[94912]={n="Child of Nature",l=10,m=10,x=770,t=4,v=59,r=4294967296,g={0,35,256},e={0,-8776,1100},ga={{0,35,256,"Archmage Ansirem Runeweaver"},{0,443,453,"Alfina Nightgaze"}},gn="Archmage Ansirem Runeweaver",en="Sheldras Moontree",f=40}
t[94913]={n="Moonglade",l=10,m=10,x=770,t=4,v=55,r=8589934592,c=1024,g={1,-1039,-282},e={1,8020,-2679},gn="Turak Runetotem",en="Dendrite Starblaze",f=44}
t[94914]={n="Moonglade",l=10,m=10,x=770,t=3,v=118,r=4294967296,c=1024,g={0,-8776,1100},e={1,8020,-2679},gn="Sheldras Moontree",en="Dendrite Starblaze",f=44}
t[94923]={n="Hats Off",l=38,m=36,x=5266,t=2,v=866,r=4294967373,g={0,-9141,-3992},e={0,-9141,-3992},o={0,-9008,-4283},gn="Robbie Holmsby",f=8}
t[94924]={n="Hunting the Hunters",l=39,m=36,x=5491,t=1,v=4805,r=4294967373,g={0,-8536,-4777},e={0,-8536,-4777},o={0,-8452,-4734,0,-8096,-4729,0,-8321,-4608},gn="Watcher Cornelius",f=8}
t[94925]={n="A Fur Trade",l=39,m=36,x=5491,t=1,v=3001,r=4294967373,g={0,-8536,-4777},e={0,-8536,-4777},o={0,-8108,-4732,0,-8218,-4627,0,-8327,-4725},gn="Watcher Cornelius",f=8}
t[94926]={n="Drop the Hammer",l=45,m=38,x=6930,t=2,v=953,r=4294967373,e={0,-9086,-5127},o={0,-7865,-5093,0,-7629,-5104,0,-7499,-5118},en="Demar Brant",si="Komuk's Warmaul",f=8}
t[94927]={n="Dunston Checks Out",l=44,m=38,x=6679,t=2,v=1028,r=4294967373,p={96126},g={0,-6881,-5214},e={0,-8536,-4777},gn="Dunston Willis",en="Watcher Cornelius",f=40}
t[94928]={n="A Few Furs for Friz",l=39,m=36,x=5491,t=2,v=1135,r=4294967373,p={94925},g={0,-8536,-4777},e={0,-8177,-5631},gn="Watcher Cornelius",en="Friz Frazzlespark",f=40}
t[94929]={n="Deliver the Second Shipment",l=38,m=36,x=5266,t=2,v=810,r=4294967373,p={1398},g={0,-10536,-2836},e={0,-9086,-5127},gn="Watcher Biggs",en="Demar Brant",f=40}
t[94930]={n="Lost Shipping Crate",l=38,m=36,x=5266,t=2,v=810,r=8589934770,ex={93443,94841,94895},g={1,-5410,-2427},e={0,-8177,-5631},gn="Lost Shipping Crate",en="Friz Frazzlespark",f=40}
t[94931]={n="Stolen Saws",l=38,m=36,x=5266,t=3,v=667,r=4294967373,g={0,-8500,-3890},e={0,-8500,-3890},o={0,-8742,-2815,0,-8555,-2936,0,-8588,-2867},gn="Halligan Turner",f=8}
t[94946]={n="The Magical City of Dalaran",l=13,m=7,x=1086,t=3,v=167,r=4294967373,p={93089},g={2991,1993,527},e={0,449,439},gn="Elaadrin Evengale",en="Denaaris Stargale",f=40}
t[94947]={n="Welcome to Azeroth",l=13,m=7,x=1086,t=4,v=135,r=4294967296,g={0,449,439},e={0,-8440,329},o={0,451,447},gn="Denaaris Stargale",en="Highlord Bolvar Fordragon",f=8}
t[94961]={n="Biting the Hand",l=40,m=36,x=2375,t=2,v=975,g={0,-8129,-4186},e={0,-8129,-4186},ga={{0,-8129,-4186,"Fuzzle"},{0,-7986,-3880,"Fuzzle"}},ea={{0,-8129,-4186,"Fuzzle"},{0,-7986,-3880,"Fuzzle"}},o={0,-8072,-4154,0,-8035,-4200},gn="Fuzzle"}
t[94962]={n="Bloodmaster's Ring",l=42,m=36,x=4312,t=1,v=5456,r=8589934770,p={94739},g={0,-7155,-5073},e={0,-7155,-5073},o={0,-7104,-5064},gn="Jezap Jinglesprocket",f=18}
t[94963]={n="Biting the Hand",l=40,m=36,x=3125,t=1,v=1860,p={94961},g={0,-8129,-4186},e={0,-8009,-3909},ga={{0,-8129,-4186,"Fuzzle"},{0,-7986,-3880,"Fuzzle"}},o={0,-8009,-3909},gn="Fuzzle",en="Fuzzle's Treasure"}
t[94964]={n="Bloodmaster's Ring",l=43,m=36,x=4450,t=1,v=4441,r=8589934770,p={94962},g={0,-7155,-5073},e={0,-7155,-5073},o={0,-7104,-5064},gn="Jezap Jinglesprocket",f=18}
t[94965]={n="Bloodmaster's Ring",l=44,m=36,x=4650,t=1,v=4161,r=8589934770,p={94737},g={0,-7155,-5073},e={0,-7155,-5073},o={0,-7104,-5064},gn="Jezap Jinglesprocket",f=18}
t[94968]={n="Eye of Mugg",l=45,m=40,x=11845,t=5,v=15793,r=8589934770,p={95278},g={0,-7941,-4773},e={0,-7941,-4773},gn="Krom'rosh",f=17}
t[94969]={n="Krol'dok No More!",l=42,m=40,x=6190,t=2,v=952,r=4294967373,f=40}
t[94971]={n="A Paladin's Steed",l=40,m=40,x=5720,t=2,v=880,r=48,p={97022},g={0,2491,2035},e={0,2491,2035},gn="Danitha Morr",f=168}
t[94972]={n="Tome of Twilight",l=44,m=39,x=11381,t=5,v=15175,r=8589934770,p={95278},g={0,-7889,-4777},e={0,-7889,-4777},gn="Tran'gul",f=17}
t[94973]={n="Krol'dok Moulding",l=41,m=38,x=3433,t=2,v=894,r=8589934770,e={0,-7954,-4797},en="Kreza Darkthorn",si="Krol'dok Moulding",f=32}
t[94974]={n="Key Ingredients",l=41,m=38,x=5953,t=5,v=499,r=8589934770,p={94973},g={0,-7954,-4797},e={0,-7954,-4797},o={1,-7746,-1732,1,-7754,-1960,1,-7486,-1955},gn="Kreza Darkthorn",f=9}
t[94975]={n="A Token of Vengeance",l=42,m=38,x=8432,t=5,v=4113,r=8589934770,p={94768},g={0,-7692,-3516},e={0,-7692,-3516},gn="Da'grosh",f=17}
t[94978]={n="Taming the Beast",l=10,m=10,x=770,t=1,v=315,r=12884901888,c=4,g={2991,2264,916},e={2991,2264,916},o={2991,2578,1481,2991,3183,1518,2991,2704,1500},gn="Quel'ana Quickgale",f=12}
t[94979]={n="Taming the Beast",l=10,m=10,x=770,t=2,v=309,r=12884901888,c=4,p={94978},g={2991,2264,916},e={2991,2264,916},o={2991,2099,1511,2991,1844,1501,2991,1977,1497},gn="Quel'ana Quickgale",f=12}
t[94980]={n="Krol'dok Moulding",l=41,m=38,x=5953,t=2,v=1282,r=4294967373,e={0,-9118,-5020},en="Alphonse Dumas",si="Krol'dok Moulding",f=40}
t[94981]={n="Key Ingredients",l=41,m=38,x=5953,t=5,v=499,r=4294967373,p={94980},g={0,-9118,-5020},e={0,-9118,-5020},o={1,-7746,-1732,1,-7754,-1960,1,-7486,-1955},gn="Alphonse Dumas",f=9}
t[94982]={n="Eye of Mugg",l=45,m=40,x=6930,t=5,v=1961,r=4294967373,g={0,-9086,-5127},e={0,-9086,-5127},gn="Demar Brant",f=9}
t[94983]={n="Twilight Mementos",l=42,m=38,x=6190,t=5,v=2733,r=4294967373,p={94890},g={0,-8054,-3381},e={0,-8054,-3381},gn="Sergeant Riftan",f=9}
t[94984]={n="Tome of Twilight",l=44,m=39,x=6679,t=5,v=1890,r=4294967373,p={94907},g={0,-9089,-5131},e={0,-9089,-5131},gn="Ashe Amberhall",f=9}
t[94992]={n="Rescue Roundup",l=38,m=36,x=5266,t=2,v=810,r=4294967373,p={94618},g={0,-8827,-4554},e={0,-8827,-4554},ga={{0,-8827,-4554,"Lost Horse"},{0,-8614,-4482,"Lost Horse"}},gn="Lost Horse",en="Benjy Wheeler",f=40}
t[94997]={n="Lingering Essence",l=42,m=38,x=6190,t=2,v=1333,r=4294967373,p={94983},g={0,-8054,-3381},e={0,-9089,-5131},gn="Sergeant Riftan",en="Ashe Amberhall",f=40}
t[94998]={n="Curios of Curiosity",l=42,m=38,x=6190,t=2,v=952,r=4294967373,p={94997},g={0,-9089,-5131},e={0,-9163,-5102},gn="Ashe Amberhall",en="Melanie Sable",f=40}
t[94999]={n="Eyes for the Watchman",l=36,m=36,x=4831,t=3,v=743,r=4294967373,g={0,-9131,-3997},e={0,-8918,-3657},gn="Eleanor Holmsby",en="Watcher Fredericks",f=40}
t[95006]={n="Stolen Power",l=58,m=54,x=10590,t=3,v=3176,p={96209},g={1,7820,-2337},e={1,8020,-2679},gn="Orokai",en="Dendrite Starblaze",f=40}
t[95026]={n="Blight No More",l=58,m=54,x=10590,t=3,v=5415,r=8589934770,ex={92449},g={1,5036,-1402},e={1,5036,-1402},o={1,5098,-1746,1,5007,-1736,1,5197,-1724},gn="Zet'gan",f=8}
t[95027]={n="Feathers in Flight",l=57,m=54,x=10282,t=4,v=1082,r=4294967373,ex={92609},g={1,5147,-1465},e={1,5147,-1465},o={1,4492,-3449,1,4402,-3422,1,4508,-3525},gn="Hnaz Blunderflame",f=8}
t[95033]={n="On the Other Side",l=41,m=40,x=325,t=4,v=50,r=8589934770,g={0,-7931,-4710},e={1,-4376,270},gn="Tan'jani",en="Witch Doctor Uzer'i",f=32}
t[95034]={n="The Debt",l=24,m=18,x=2587,t=1,v=1458,r=16,p={96204},g={0,519,1627},e={0,519,1627},o={0,519,1627},gn="Lumina Windsinger",f=136}
t[95036]={n="A Moon-Kissed Blade",l=25,m=20,x=2750,t=5,v=687,r=16,p={95034},g={0,519,1627},e={0,516,1627},ea={{0,516,1627,"Trevan Rol"},{0,-161,-866,"Trevan Rol"}},gn="Lumina Windsinger",en="Trevan Rol",f=137}
t[95041]={n="Data Hoarders",l=10,m=7,x=770,t=4,v=76,r=4294967373,g={0,-4802,-1248},e={0,-4802,-1248},o={0,-5224,530,0,-5315,546,0,-5212,455},gn="Jemma Quikswitch",f=8}
t[95056]={n="Krol'dok No More!",l=42,m=40,x=6190,t=2,v=952,r=8589934770,f=40}
t[95059]={n="Frazzlespark's Crate",l=36,m=36,x=4831,t=2,v=743,r=4294967373,g={0,-8177,-5631},e={0,-9086,-5127},gn="Friz Frazzlespark",en="Demar Brant",f=40}
t[95062]={n="Frazzlespark's Crate",l=36,m=36,x=4831,t=2,v=743,r=8589934770,g={0,-8177,-5631},e={0,-7941,-4773},gn="Friz Frazzlespark",en="Krom'rosh",f=40}
t[95063]={n="Bloodmaster's Ring",l=45,m=36,x=4850,t=2,v=913,r=8589934770,p={94965},g={0,-7155,-5073},e={0,-6942,-5020},o={0,-7121,-5059},gn="Jezap Jinglesprocket",en="Clugfist",f=2}
t[95064]={n="Preventative Measures",l=39,m=36,x=5491,t=1,v=1746,r=4294967373,p={94924},g={0,-8536,-4777},e={0,-8536,-4777},o={0,-7740,-4735,0,-7626,-4631,0,-7630,-4741},gn="Watcher Cornelius",f=8}
t[95065]={n="Fishin' Time",l=12,m=7,x=976,t=5,v=61,r=4294967373,g={0,-8541,1269},e={0,-8541,1269},o={0,-10338,-1902,1,-6894,-4876,1,-995,-3822},gn="Gilbert Gray",f=9}
t[95066]={n="The Rog'mar Situation",l=39,m=36,x=5491,t=2,v=845,r=4294967373,pg={95064,95426},g={0,-8536,-4777},e={0,-9086,-5127},gn="Watcher Cornelius",en="Demar Brant",f=40}
t[95107]={n="Deeproar Down",l=58,m=54,x=10590,t=4,v=1179,g={1,4476,-1680},e={1,4466,-1680},o={1,4928,-1880,1,4885,-1880,1,4957,-1961},gn="Elder Mistpaw",en="Elder Pinespeaker",f=8}
t[95108]={n="Mystic Mix",l=58,m=54,x=10590,t=4,v=1629,g={1,4466,-1680},e={1,4476,-1680},gn="Elder Pinespeaker",en="Elder Mistpaw",f=40}
t[95111]={n="An Underrated Talent",l=25,m=20,x=2750,t=2,v=689,r=8589934770,p={95036},g={0,516,1627},e={0,-159,-867},ga={{0,516,1627,"Trevan Rol"},{0,-161,-866,"Trevan Rol"}},gn="Trevan Rol",en="Ott",f=40}
t[95118]={n="Saltwater Savages",l=41,m=36,x=5953,t=2,v=1121,g={0,-8171,-5743},e={0,-8171,-5743},o={0,-8714,-5318,0,-8546,-5345},gn="Wharfmaster Whizzbuzz",f=8}
t[95119]={n="Unfriendly Competition",l=43,m=38,x=3600,t=1,v=2175,g={0,-8171,-5743},e={0,-8171,-5743},o={0,-7852,-5917,0,-7728,-6060,0,-7944,-5922},gn="Wharfmaster Whizzbuzz"}
t[95120]={n="WANTED: Old Rot-Chum",l=42,m=36,x=6190,t=2,v=891,g={0,-8209,-5699},e={0,-8171,-5743},o={0,-8811,-5660},gn="WANTED!",en="Wharfmaster Whizzbuzz",f=8}
t[95121]={n="A Taste of the Sea",l=40,m=36,x=5720,t=2,v=938,g={0,-8219,-5723},e={0,-8219,-5723},o={0,-8701,-5304,0,-8785,-5325,0,-8555,-5350},gn="Fimbo Greasemitz",f=8}
t[95122]={n="Unchecked Expansion",l=44,m=38,x=3750,t=3,v=521,p={95119},g={0,-8171,-5743},e={0,-8171,-5743},o={0,-7518,-5733,0,-7576,-5738},gn="Wharfmaster Whizzbuzz"}
t[95123]={n="A Blast Ye Scurvy Dogs!",l=44,m=38,x=6679,t=1,v=1817,p={95119},g={0,-8171,-5743},e={0,-8171,-5743},o={0,-7644,-5715,0,-7503,-5695,0,-7534,-5777},gn="Wharfmaster Whizzbuzz",f=8}
t[95124]={n="Admiral Lamora",l=45,m=38,x=6930,t=3,v=676,p={95123},g={0,-8171,-5743},e={0,-8171,-5743},o={0,-7446,-6286,0,-7414,-6281},gn="Wharfmaster Whizzbuzz",f=8}
t[95125]={n="Ott's Masterwork",l=25,m=20,x=2750,t=1,v=1439,r=8589934770,p={95111},g={0,-159,-867},e={0,-159,-867},o={0,-159,-867},gn="Ott",f=8}
t[95126]={n="The Moonsilver Blade",l=25,m=20,x=2750,t=2,v=603,r=8589934770,p={95125},g={0,-159,-867},e={0,516,1627},ea={{0,516,1627,"Trevan Rol"},{0,-161,-866,"Trevan Rol"}},gn="Ott",en="Trevan Rol",f=40}
t[95140]={n="Old Fire-Eye",l=26,m=20,x=2917,t=4,v=259,r=16,p={95126},g={0,519,1627},e={0,519,1627},o={0,-771,1370,0,-697,1386,0,-755,1270},gn="Lumina Windsinger",f=138}
t[95141]={n="Report to Rog'mar",l=38,m=36,x=5266,t=3,v=526,r=8589934770,g={0,-12398,168},e={0,-7941,-4773},gn="Commander Aggro'gosh",en="Krom'rosh",f=40}
t[95143]={n="Finding Tan'jani",l=38,m=36,x=5266,t=3,v=500,r=8589934770,g={0,-1004,-3556},e={0,-7931,-4710},gn="Tor'gan",en="Tan'jani",f=40}
t[95144]={n="Overseas Delivery",l=38,m=36,x=5266,t=2,v=810,g={1,-7159,-3842},e={0,-8177,-5631},gn="Innkeeper Fizzgrimble",en="Friz Frazzlespark",f=40}
t[95147]={n="The Lost Scout",l=37,m=36,x=5046,t=2,v=1087,r=4294967373,g={0,-8659,-3041},e={0,-8882,-3812},gn="Scout Bolain",en="Cedric Dalton",f=40}
t[95148]={n="Southern Watch Gnoll Report",l=37,m=36,x=5046,t=2,v=776,r=4294967373,p={95147},g={0,-8882,-3812},e={0,-9086,-5127},gn="Cedric Dalton",en="Demar Brant",f=40}
t[95156]={n="Stuff 'Em and Stick 'Em",l=37,m=36,x=5046,t=2,v=1080,r=4294967373,g={0,-9040,-5102},e={0,-9040,-5102},o={0,-8928,-4526,0,-8876,-4559,0,-8940,-4603},gn="Ember Bladewhisper",f=8}
t[95161]={n="Remember That I Love You",l=22,m=15,x=2274,t=3,v=350,r=4294967373,p={92415},g={0,-8621,744},e={0,-10516,-1139},gn="Orphan Matron Nightingale",en="Avette Fellwood",f=40}
t[95162]={n="Paletusk Harvesting",l=41,m=38,x=3300,t=3,v=544,r=8589934770,g={0,-7375,-5321},e={0,-7375,-5321},o={0,-8083,-5374,0,-8129,-5505,0,-7317,-5883},gn="Na'zok",f=16}
t[95163]={n="Drive Them Back",l=40,m=38,x=3125,t=4,v=268,r=8589934770,g={0,-7375,-5321},e={0,-7375,-5321},o={0,-8466,-3082,0,-8454,-3189,0,-8801,-3579},gn="Na'zok",f=16}
t[95165]={n="See Ya, Scallywags!",l=44,m=38,x=6679,t=2,v=1067,p={95123},g={0,-8171,-5743},e={0,-8171,-5743},o={0,-7301,-6174,0,-7417,-6286,0,-7741,-6300},gn="Wharfmaster Whizzbuzz",f=8}
t[95181]={n="Twilight Scouting Report",l=42,m=36,x=6190,t=2,v=952,r=8589934770,f=40}
t[95183]={n="Step One: Rock",l=41,m=38,x=1667,t=3,v=843,r=8589934770,p={95420},pg={95424,95425},g={0,-7304,-5267},e={0,-7172,-5151},ga={{0,-7304,-5267,"Gorgegut"},{0,-7172,-5151,"Hamur"}},o={0,-7291,-5112,0,-7401,-5141,0,-7453,-5098},gn="Gorgegut",en="Hamur",f=16}
t[95184]={n="The Sharpest of Blades",l=38,m=36,x=5266,t=1,v=2633,r=4294967373,p={95156},g={0,-9040,-5102},e={0,-9040,-5102},gn="Ember Bladewhisper",f=8}
t[95189]={n="Crest of Lordaeron",l=22,m=15,x=2274,t=3,v=350,r=4294967373,ex={95204},e={0,-8322,531},en="Lady Dena Kennedy",si="Crest of Lordaeron",f=40}
t[95194]={n="Our Man in Theramore",l=53,m=48,x=9094,t=2,v=2397,r=4294967373,g={0,-8815,362},e={1,-3612,-4450},gn="Master Mathias Shaw",en="Sully McCleary",f=40}
t[95195]={n="Bloodied Insignia",l=22,m=15,x=2274,t=5,v=585,r=4294967373,e={0,-8954,521},en="General Marcus Jonathan",si="Bloodied Insignia",f=9}
t[95196]={n="Watch Yer Back",l=53,m=48,x=9094,t=2,v=2532,r=4294967373,p={95194},g={1,-3612,-4450},e={1,-3514,-4304},gn="Sully McCleary",f=40}
t[95198]={n="The Return of the King?",l=53,m=48,x=9094,t=2,v=2832,r=4294967373,p={95196},g={1,-3514,-4304},e={1,-3514,-4304},gn="Sully McCleary",f=40}
t[95204]={n="Crest of Lordaeron",l=22,m=15,x=2274,t=3,v=350,r=8589934770,ex={95189},e={0,1668,172},en="Oran Snakewrithe",si="Crest of Lordaeron",f=40}
t[95212]={n="Never Saddle on Quality",l=10,m=7,x=770,t=3,v=119,r=4294967373,g={0,-5514,-1305},e={0,-5514,-1305},o={0,-5691,-1856,0,-5679,-1736,0,-5586,-1851},gn="Rudra Amberstill",f=8}
t[95213]={n="Stolen Blasting Powder",l=10,m=7,x=770,t=2,v=266,r=4294967373,e={0,-5676,-1604},o={0,-5587,-1731,0,-5676,-1716,0,-5807,-1625},en="Quarrymaster Thesten",si="Empty Powder Keg",f=8}
t[95214]={n="Stolen Blasting Powder",l=10,m=7,x=770,t=2,v=195,r=4294967373,p={95213},g={0,-5676,-1604},e={0,-5676,-1604},o={0,-5674,-2112,0,-5675,-1752,0,-5718,-1862},gn="Quarrymaster Thesten",f=8}
t[95216]={n="The New Plague",l=22,m=15,x=2274,t=5,v=440,r=8589934770,p={451},g={0,1418,429},e={0,1418,429},gn="Theodore Griffs",f=9}
t[95217]={n="The Quarry's Smith",l=10,m=7,x=770,t=2,v=145,r=4294967373,g={0,-5714,-1590},e={0,-5714,-1590},o={0,-5578,-1830,0,-5484,-1869,0,-5796,-2100},gn="Frast Dokner",sk={164,1},f=72}
t[95218]={n="More of the Same",l=56,m=54,x=9979,t=3,v=2448,r=4294967373,p={90750},g={1,5098,-1465},e={1,5038,-1468},gn="Daythor Brellan",en="Sefira Everbright",f=40}
t[95219]={n="From Port to Port",l=41,m=40,x=5953,t=2,v=916,r=4294967373,g={0,-8177,-5631},e={1,-4364,3284},gn="Friz Frazzlespark",en="Mardrack Greenwell",f=40}
t[95248]={n="To the Summit of Eternity",l=59,m=54,x=10903,t=4,v=1677,r=8589934770,pg={92592,94782,95026},ex={91688},g={1,5036,-1402},e={1,5147,-3319},gn="Zet'gan",en="Thisalee Crow",f=40}
t[95250]={n="Abominable Creatures",l=21,m=15,x=2125,t=5,v=385,r=4294967373,gn="Captain Truman",f=9}
t[95254]={n="WANTED: Trapclaw",l=42,m=36,x=6190,t=2,v=1111,g={0,-8209,-5699},e={0,-8219,-5723},o={0,-8125,-5820},gn="WANTED!",en="Fimbo Greasemitz",f=8}
t[95260]={n="Terrors From the Deep",l=42,m=38,x=6190,t=2,v=1250,g={0,-8468,-5403},e={0,-8164,-5772},gn="Painted Hide",en="Argo Brinewhistle",f=40}
t[95261]={n="It Takes Guts",l=42,m=38,x=3450,t=2,v=1095,p={95260},g={0,-8164,-5772},e={0,-8164,-5772},o={0,-8378,-4865,0,-8125,-5820,0,-8100,-5379},gn="Argo Brinewhistle",f=16}
t[95262]={n="The Secret Prison",l=53,m=48,x=9094,t=5,v=3454,r=4294967373,p={95198},g={1,-3514,-4304},gn="Sully McCleary",en="Perfumed Note",f=9}
t[95263]={n="Somber News",l=53,m=48,x=9094,t=3,v=1959,r=4294967373,p={95262},e={1,-3514,-4304},gn="Perfumed Note",en="Sully McCleary",f=40}
t[95264]={n="Shaw Needs To Know",l=53,m=48,x=9094,t=3,v=1399,r=4294967373,p={95263},g={1,-3514,-4304},e={0,-8815,362},gn="Sully McCleary",en="Master Mathias Shaw",f=40}
t[95267]={n="The Monster Surfaces",l=42,m=38,x=3450,t=2,v=1053,p={95261},g={0,-8164,-5772},e={0,-8164,-5772},o={0,-8817,-5481},gn="Argo Brinewhistle",f=16}
t[95273]={n="Water of Hyjal",l=59,m=54,x=10903,t=4,v=1677,g={1,4499,-1624},e={1,4499,-1624},gn="Fennar Mossmane",f=40}
t[95278]={n="It Is Time, Brother...",l=45,m=38,x=390,t=2,v=1489,r=8589934770,p={94768},g={0,-7692,-3516},e={0,-7941,-4773},gn="Da'grosh",en="Krom'rosh",f=32}
t[95283]={n="The Missing Kor'kron",l=53,m=48,x=1300,t=4,v=164,r=8589934770,g={1,1906,-4161},e={1,-3106,-2824},gn="Eitrigg",en="Nazeer Bloodpike",f=32}
t[95284]={n="The Elite of the Elite",l=53,m=48,x=1300,t=3,v=1557,r=8589934770,g={1,-3106,-2824},e={1,-2691,-4666},gn="Nazeer Bloodpike",en="Sergeant Ulka",f=32}
t[95285]={n="Right Place, Wrong Time",l=53,m=48,x=9094,t=2,v=3427,r=8589934770,p={95284},g={1,-2691,-4666},e={1,-2691,-4666},gn="Sergeant Ulka",f=40}
t[95288]={n="Smuggler's Paradise",l=43,m=38,x=3600,t=3,v=782,p={93976,94928},g={0,-8177,-5631},e={0,-8177,-5631},o={0,-7750,-5971,0,-7611,-6043,0,-7815,-5985},gn="Friz Frazzlespark",f=16}
t[95293]={n="Smuggler's Special",l=42,m=38,x=1700,t=3,v=589,p={95288},g={0,-8177,-5631},e={0,-7750,-6320},gn="Friz Frazzlespark",en="Captain Bentcoin",f=32}
t[95294]={n="Smuggler's Bargain",l=42,m=38,x=350,t=3,v=864,p={95293},g={0,-7754,-6315},e={0,-8177,-5631},gn="Captain Haynes",en="Friz Frazzlespark",f=32}
t[95295]={n="I Know a Guy",l=40,m=36,x=317,t=4,v=312,p={95294},g={0,-8177,-5631},e={0,-14320,474},gn="Friz Frazzlespark",en="Caravaneer Ruzzgot",f=32}
t[95296]={n="Shipping and Handling",l=40,m=36,x=5720,t=1,v=1452,p={95294},g={0,-8177,-5631},e={1,-6942,-4883},gn="Friz Frazzlespark",en="Wharfmaster Steamfizzle",f=40}
t[95309]={n="No Orc Left Behind",l=53,m=48,x=9094,t=5,v=5950,r=8589934770,p={95285},g={1,-2691,-4666},gn="Sergeant Ulka",en="Commander Folkar",f=9}
t[95312]={n="Coming to Collect",l=40,m=36,x=5720,t=2,v=1373,p={95383},g={1,-6979,-4869},e={1,-7154,-3786},gn="Tazzik",en="Fizbuz Mithril",f=40}
t[95314]={n="That Shadowvale Green Elixir",l=10,m=7,x=850,t=4,v=74,r=8589934770,g={0,2265,348},e={0,2265,348},o={0,1834,2500,0,1885,2613,0,1937,2600},gn="Carolai Anise"}
t[95315]={n="The Riverglades Report",l=38,m=36,x=5266,t=3,v=429,r=4294967373,g={0,-1275,-2517},e={0,-9086,-5127},gn="Captain Nials",en="Demar Brant",f=40}
t[95316]={n="The Experimental Method",l=57,m=54,x=10282,t=3,v=3116,pg={95380,96262},g={1,4321,-2600},e={1,4321,-2600},gn="Curious Crow",f=40}
t[95317]={n="Notation, Notation, Notation",l=57,m=54,x=10282,t=2,v=6081,g={1,4321,-2600},e={1,4321,-2600},o={1,4615,-2601,1,4701,-2595,1,4522,-2590},gn="Curious Crow",f=8}
t[95318]={n="Taste of Ash",l=57,m=54,x=10282,t=2,v=8643,p={95320},g={1,4603,-2611},e={1,4603,-2611},o={1,4615,-2601,1,4701,-2595,1,4522,-2590},gn="Felflick",f=8}
t[95319]={n="Crystalline Collection",l=57,m=54,x=10282,t=3,v=2118,p={95318},g={1,4603,-2611},e={1,4603,-2611},o={1,4367,-2448,1,4513,-2585,1,4392,-2592},gn="Felflick",f=8}
t[95320]={n="A Curious Question",l=57,m=54,x=10282,t=3,v=2718,g={1,4321,-2600},e={1,4603,-2611},gn="Curious Crow",en="Felflick",f=40}
t[95321]={n="Tazzik's Dues",l=40,m=36,x=5720,t=1,v=1753,p={95312},g={1,-7154,-3786},e={1,-6979,-4869},o={1,-6979,-4869},gn="Fizbuz Mithril",en="Tazzik",f=8}
t[95322]={n="Get the Goods",l=40,m=36,x=5720,t=1,v=3973,p={95295},g={0,-14320,474},e={0,-14320,474},o={0,-14189,319},gn="Caravaneer Ruzzgot",f=8}
t[95325]={n="We've Been Robbed!",l=40,m=36,x=5720,t=2,v=1359,p={95322},g={0,-14320,474},e={0,-11956,-510},gn="Caravaneer Ruzzgot",en="Venture Co. Ledger",f=40}
t[95326]={n="The Big Payback",l=39,m=36,x=5491,t=2,v=877,p={95325},g={0,-11956,-510},e={0,-14320,474},o={0,-12037,-549},gn="Venture Co. Ledger",en="Caravaneer Ruzzgot",f=8}
t[95327]={n="All's Well That Ends Well",l=40,m=36,x=5720,t=3,v=444,p={95326},g={0,-14320,474},e={0,-8177,-5631},gn="Caravaneer Ruzzgot",en="Friz Frazzlespark",f=40}
t[95328]={n="Whispering Horror Residue",l=13,m=7,x=1086,t=4,v=124,r=8589934770,e={0,1776,400},o={0,2027,2640},en="Father Lankester",si="Whispering Horror Residue",f=8}
t[95329]={n="Out in the Field",l=38,m=36,x=5266,t=2,v=810,r=4294967373,p={94877},g={0,-9086,-5127},e={0,-8536,-4777},gn="Demar Brant",en="Watcher Cornelius",f=40}
t[95330]={n="Love Thy Neighbor",l=37,m=36,x=5046,t=2,v=776,r=4294967373,g={0,-9147,-5025},e={0,-8500,-3890},gn="Cassandra Wheeler",en="Halligan Turner",f=40}
t[95349]={n="The Earthen Ring",l=13,m=7,x=1086,t=3,v=167,r=8589934770,p={93090},g={2991,1997,938},e={1,-660,424},gn="Ayessa Dawnsinger",en="Alaana Stormwalker",f=40}
t[95350]={n="Welcome to Azeroth",l=13,m=7,x=1086,t=2,v=245,r=8589934592,g={1,-660,424},e={1,1920,-4126},gn="Alaana Stormwalker",en="Thrall",f=40}
t[95378]={n="The Hydra's Head",l=58,m=54,x=10590,t=4,v=1157,p={95319},g={1,4603,-2611},e={1,4603,-2611},o={1,4713,-2473,1,4720,-2558,1,4655,-2445},gn="Felflick",f=8}
t[95379]={n="A Revenge So Sweet",l=58,m=54,x=10590,t=3,v=3377,p={95319},g={1,4603,-2611},e={1,4603,-2611},o={1,4643,-2673,1,4708,-2576,1,4650,-2620},gn="Felflick",f=8}
t[95380]={n="A Prolific Source",l=57,m=54,x=10282,t=3,v=3438,p={95317},g={1,4321,-2600},e={1,4321,-2600},o={1,4383,-2451,1,4383,-2590,1,4491,-2578},gn="Curious Crow",f=8}
t[95383]={n="Shipping and Handling",l=40,m=36,x=5720,t=2,v=1429,p={95296},g={1,-6942,-4883},e={1,-6979,-4869},gn="Wharfmaster Steamfizzle",en="Tazzik",f=40}
t[95384]={n="Partial Mystical Notes",l=40,m=32,x=5720,t=3,v=479,e={0,-14419,415},o={0,-12667,-536,0,-12541,-758,0,-12704,-465},en="Dudd Fizzlescroll",f=8}
t[95385]={n="Torn Mystical Scroll",l=43,m=35,x=6432,t=2,v=990,e={0,-14419,415},en="Dudd Fizzlescroll",f=40}
t[95417]={n="The Purple Ones",l=40,m=36,x=400,t=3,v=395,r=8589934770,p={94727},g={0,-7986,-4317},e={0,-8019,-4220},ea={{0,-8112,-4138,"Twilight Brute"},{0,-7998,-4237,"Twilight Brute"}},gn="Clubtoe",en="Twilight Brute",f=32}
t[95418]={n="Spread the Word",l=40,m=36,x=400,t=3,v=451,r=8589934770,p={95427},g={0,-7986,-4317},e={0,-7889,-4777},gn="Clubtoe",en="Tran'gul",f=32}
t[95420]={n="Land of Giants",l=40,m=36,x=400,t=2,v=1067,r=8589934770,p={95418},g={0,-7889,-4777},e={0,-6942,-5020},gn="Tran'gul",en="Clugfist",f=32}
t[95424]={n="Might Makes Right",l=41,m=36,x=3333,t=3,v=658,r=8589934770,p={95420},g={0,-6942,-5020},e={0,-6942,-5020},o={0,-7353,-5597,0,-7521,-5447},gn="Clugfist",f=16}
t[95425]={n="Unworthy Champion",l=42,m=36,x=3438,t=1,v=2386,r=8589934770,p={95420},g={0,-6942,-5020},e={0,-6942,-5020},o={0,-7333,-5486},gn="Clugfist",f=16}
t[95426]={n="Rog'mar Supplies",l=39,m=36,x=5491,t=2,v=1043,r=4294967373,p={94924},g={0,-8536,-4777},e={0,-8536,-4777},o={0,-7605,-4855,0,-7708,-4785,0,-7766,-4826},gn="Watcher Cornelius",f=8}
t[95427]={n="Twilight No More!",l=41,m=36,x=3333,t=1,v=1807,r=8589934770,p={95433},pg={95601,95602},g={0,-7986,-4317},e={0,-7986,-4317},o={0,-8125,-4094},gn="Clubtoe",f=16}
t[95428]={n="Clugfist's Decree",l=41,m=36,x=333,t=4,v=473,r=8589934770,pg={95424,95425},g={0,-6942,-5020},e={0,-7941,-4773},gn="Clugfist",en="Krom'rosh",f=32}
t[95431]={n="Rumblings of Discontent",l=41,m=38,x=333,t=4,v=324,r=8589934770,p={94744},g={0,-7692,-3516},e={0,-7663,-3216},gn="Da'grosh",en="Crag'rog",f=32}
t[95432]={n="Rise Up!",l=43,m=36,x=1800,t=1,v=3695,r=8589934770,p={95431},g={0,-7663,-3216},e={0,-7663,-3216},o={0,-7621,-3211},gn="Crag'rog",f=16}
t[95433]={n="Death to the Executioner",l=46,m=36,x=5201,t=2,v=1348,r=8589934770,p={95432},g={0,-7663,-3216},e={0,-6942,-5020},o={0,-7799,-3337},gn="Crag'rog",en="Clugfist",f=16}
t[95454]={n="The Honor of the Kor'kron",l=53,m=48,x=9094,t=5,v=4306,r=8589934770,p={95309},gn="Commander Folkar",en="Perfumed Note",f=9}
t[95472]={n="Consolation Prize",l=40,m=36,x=5720,t=2,v=880,p={95321},g={1,-6979,-4869},e={0,-8177,-5631},gn="Tazzik",en="Friz Frazzlespark",f=40}
t[95483]={n="Thrall Needs to Know",l=53,m=48,x=9094,t=3,v=1399,r=8589934770,p={96369},e={1,1920,-4126},gn="Commander Folkar",en="Thrall",f=40}
t[95494]={n="Bruised Pride and Lion Hides",l=18,m=14,x=1702,t=3,v=282,r=8589934770,g={1,787,-1815},e={1,787,-1815},o={1,-632,-3662,1,-582,-3643,1,-789,-3340},gn="Vrang Wildgore",f=8}
t[95495]={n="The Hermit Tanner",l=18,m=14,x=1702,t=2,v=408,r=8589934770,pg={95494,95507},g={1,787,-1815},e={1,842,-1633},gn="Vrang Wildgore",en="Walton",f=40}
t[95507]={n="Vrang's Game",l=18,m=14,x=1702,t=2,v=496,r=8589934770,g={1,787,-1815},e={1,787,-1815},o={1,532,-1719,1,656,-1755,1,758,-2109},gn="Vrang Wildgore",f=8}
t[95508]={n="Unwelcome Guests",l=18,m=14,x=1702,t=2,v=562,r=8589934770,p={95621},g={1,842,-1633},e={1,842,-1633},o={1,842,-1623},gn="Walton",f=8}
t[95511]={n="Your First Feline Friend",l=40,m=40,x=5720,t=3,v=544,r=8,p={97074},ex={96982,96989,96994,96996,96997,97017,97045,97046,97171,97446,98166,99326},g={1,10130,2533},e={1,10130,2533},o={1,10128,2528},gn="Lelanai",f=136}
t[95534]={n="Strahnbrad Mystery",l=36,m=25,x=4831,t=2,v=762,e={0,-859,-490},ea={{0,-859,-490,"Kundric Zanden"},{0,-51,-970,"Shara Blazen"}},o={0,649,-899},en="Kundric Zanden",si="Singed Note",f=8}
t[95561]={n="Apple of My Eye",l=38,m=36,x=5266,t=1,v=1643,r=4294967373,p={94877},g={0,-9124,-4986},e={0,-9124,-4986},o={0,-9252,-4874,0,-9167,-4988,0,-9157,-4855},gn="Tessa Dawnbright",f=8}
t[95562]={n="Cut Off the Heads",l=41,m=36,x=5953,t=2,v=1173,r=4294967373,pg={95642,95643},g={0,-7996,-4205},e={0,-7996,-4205},o={0,-8122,-4064},gn="Apprentice Claire",f=8}
t[95568]={n="Seeds for a New Season",l=56,m=54,x=9979,t=3,v=4031,g={1,4409,-3469},e={1,4409,-3469},o={1,4638,-3666,1,4698,-3640,1,4492,-3458},gn="Ketharas",f=8}
t[95569]={n="Hope for Hatchlings",l=56,m=54,x=9979,t=3,v=3044,g={1,4409,-3469},e={1,4409,-3469},o={1,4506,-3540,1,4614,-3665,1,4397,-3415},gn="Ketharas",f=8}
t[95599]={n="The Old Key",l=42,m=35,x=6190,t=2,v=952,e={1,-4656,-63},en="Old Chest",f=40}
t[95601]={n="The Purple Ones",l=40,m=36,x=4000,t=2,v=1227,r=8589934770,p={95417},g={0,-8019,-4220},e={0,-7986,-4317},ga={{0,-8112,-4138,"Twilight Brute"},{0,-7998,-4237,"Twilight Brute"}},o={0,-7977,-4263,0,-8070,-4249},gn="Twilight Brute",en="Clubtoe",f=16}
t[95602]={n="Sickening Lights",l=40,m=36,x=4000,t=1,v=1521,r=8589934770,p={94727},g={0,-7986,-4317},e={0,-7986,-4317},o={0,-8057,-4331,0,-8080,-4176},gn="Clubtoe",f=16}
t[95603]={n="Bats in the Belfry",l=38,m=36,x=5266,t=1,v=2596,r=4294967373,g={0,-9154,-4889},e={0,-9154,-4889},o={0,-9204,-4862,0,-9254,-4807},gn="Sister Rowland",f=8}
t[95611]={n="Rites of Respect",l=56,m=54,x=9979,t=3,v=2149,p={93759},g={1,4409,-3469},e={1,4409,-3469},gn="Ketharas",f=40}
t[95613]={n="Keeping the Light On",l=38,m=36,x=5266,t=1,v=3686,r=4294967373,p={95603},g={0,-9154,-4889},e={0,-9154,-4889},gn="Sister Rowland",f=8}
t[95615]={n="In Memoriam",l=38,m=36,x=5266,t=2,v=810,r=4294967373,p={95613},g={0,-9154,-4889},e={0,-9154,-4889},gn="Sister Rowland",f=40}
t[95621]={n="Trouble in the Valley",l=18,m=14,x=1702,t=2,v=396,r=8589934770,p={95495},g={1,842,-1633},e={1,842,-1633},o={1,545,-1613},gn="Walton",f=8}
t[95642]={n="Abominable Magics",l=40,m=36,x=5720,t=2,v=1393,r=4294967373,g={0,-7996,-4205},e={0,-7996,-4205},gn="Apprentice Claire",f=40}
t[95643]={n="Indiscriminate Purge",l=40,m=36,x=5720,t=1,v=2315,r=4294967373,g={0,-7996,-4205},e={0,-7996,-4205},o={0,-8087,-4260,0,-8113,-4155,0,-7995,-4262},gn="Apprentice Claire",f=8}
t[95646]={n="Horrors in the Highland",l=31,m=24,x=3819,t=5,v=558,r=4294967373,p={275},g={0,-3261,-2721},e={0,-3261,-2721},o={0,-3792,-2468,0,-3877,-2387,0,-3802,-2397},gn="Rethiel the Greenwarden",f=9}
t[95647]={n="Lost in the Thicket Things",l=31,m=24,x=3819,t=5,v=1593,r=4294967373,p={95737},g={0,-3769,-881},gn="Caitlin Grassman",en="Ardin Grassman",f=9}
t[95663]={n="Dragonmaw Rumors",l=31,m=24,x=3819,t=2,v=823,r=8589934770,g={0,-989,-3550},e={0,-3782,-2519},gn="Zaruk",en="Deathstalker Agent",f=40}
t[95664]={n="Elder Knowledge",l=31,m=24,x=3819,t=5,v=1374,r=8589934770,e={1,-1088,-225},en="Bashana Runetotem",si="Titan Relic",f=9}
t[95682]={n="Open the Maw",l=31,m=24,x=3819,t=5,v=376,r=8589934770,p={95663},g={0,-3782,-2519},e={0,-3782,-2519},gn="Deathstalker Agent",f=9}
t[95697]={n="Changing Tastes",l=31,m=24,x=3819,t=5,v=1081,r=8589934770,g={1,1775,-4483},e={1,1775,-4483},gn="Borstan",f=9}
t[95737]={n="Seeking Caitlin",l=31,m=24,x=3819,t=2,v=917,r=4294967373,g={1,2810,-317},e={0,-3769,-881},gn="Llana",en="Caitlin Grassman",f=40}
t[95748]={n="The Gurubashi Legends of Old",l=40,m=30,x=5720,t=1,v=3108,r=8589934770,p={629},g={0,-12347,161},e={0,-12347,161},o={0,-11680,756},gn="Kin'weelay",f=8}
t[95753]={n="Challenge of the Desert Wolf",l=45,m=37,x=1950,t=2,v=1339,g={1,-7775,-3186},e={1,-7609,-3372},o={1,-7609,-3372},gn="Odd Totem",f=16}
t[95766]={n="Fine Feathered Friend",l=56,m=54,x=9979,t=4,v=1535,p={91770},g={1,4353,-2774},e={1,4321,-2600},gn="Fraxinus",en="Curious Crow",f=40}
t[95769]={n="Threading a Solution",l=57,m=54,x=10282,t=4,v=907,g={1,5075,-1402},e={1,5075,-1402},gn="Kal'tinzan",f=8}
t[95770]={n="Locating the Lost City",l=40,m=30,x=5720,t=1,v=3614,r=8589934770,p={95748},g={0,-12347,161},e={0,-12347,161},o={0,-12326,791},gn="Kin'weelay",f=8}
t[95771]={n="A Taste of Darkness",l=10,m=6,x=770,t=3,v=118,r=4294967373,g={0,-10228,715},e={0,-10228,715},gn="Ada Gelhardt",f=40}
t[95772]={n="Songblade Search",l=31,m=24,x=3819,t=5,v=823,r=4294967373,g={0,-9247,-2241},gn="Dorin Songblade",en="Daewyn Songblade",f=41}
t[95773]={n="Enemies in the Water",l=37,m=30,x=5046,t=2,v=1058,r=8589934770,p={95748},g={0,-12398,168},e={0,-12398,168},o={0,-12421,772,0,-12314,899,0,-12180,680},gn="Commander Aggro'gosh",f=8}
t[95774]={n="Her Name Is Olgra",l=20,m=14,x=1980,t=3,v=223,r=8589934770,p={4921},g={1,-521,-2641},e={1,-521,-2641},o={1,-1745,-2217,1,-1858,-2315,1,-1945,-2140},gn="Mankrik",f=8}
t[95775]={n="The Drowned City",l=40,m=30,x=5720,t=5,v=634,r=8589934770,p={95770},g={0,-12347,161},e={0,-12347,161},gn="Kin'weelay",f=9}
t[95776]={n="The Only Good Brinescale...",l=38,m=30,x=5266,t=5,v=1755,r=8589934770,pg={95770,95773},g={0,-12398,168},e={0,-12398,168},gn="Commander Aggro'gosh",f=9}
t[95786]={n="An Acquaintance in Southshore",l=40,m=30,x=5720,t=2,v=782,r=4294967373,p={205},g={0,-11320,-193},e={0,-818,-552},gn="Brother Nimetz",en="Loremaster Dibbs",f=40}
t[95787]={n="Take Two With Water",l=40,m=30,x=5720,t=5,v=634,r=4294967373,p={95786},g={0,-818,-552},e={0,-818,-552},gn="Loremaster Dibbs",f=9}
t[95788]={n="Magics of the Drowned City",l=40,m=30,x=5720,t=5,v=1550,r=4294967373,p={95786},g={0,-818,-552},e={0,-818,-552},gn="Loremaster Dibbs",f=9}
t[95789]={n="Shady Saltseers",l=40,m=34,x=5720,t=5,v=1619,g={0,-14453,501},e={0,-14453,501},gn="Krazek",f=9}
t[95790]={n="Digestible Research",l=60,m=55,x=11220,t=3,v=2884,r=4294967373,e={0,-4654,-1282},en="Curator Thorius",f=8}
t[95791]={n="The Saltseer Captain",l=40,m=34,x=5720,t=5,v=1525,g={0,-14453,501},e={0,-14453,501},gn="Krazek",f=9}
t[95792]={n="Clear 'em Out",l=42,m=36,x=3450,t=2,v=1017,g={0,-8701,-3356},e={0,-8701,-3356},o={0,-8821,-3327,0,-8733,-3356},gn="Gelinda Coppergleam",f=16}
t[95793]={n="Stemming the Demon Tide",l=59,m=54,x=10903,t=3,v=3182,g={1,5566,-2441},e={1,5566,-2441},o={1,5702,-2972,1,5564,-2590,1,5462,-2691},gn="Witherbeard",f=8}
t[95795]={n="Fallen in the Fen",l=31,m=24,x=3819,t=3,v=588,r=4294967373,p={95772},e={0,-9247,-2241},gn="Daewyn Songblade",en="Dorin Songblade",f=40}
t[95798]={n="The Web of Magic",l=40,m=30,x=5720,t=2,v=880,r=4294967373,p={95788},g={0,-818,-552},e={0,186,447},gn="Loremaster Dibbs",en="Abra Cadabra",f=40}
t[95799]={n="Findings for the Explorer's League",l=40,m=30,x=5720,t=2,v=880,r=4294967373,p={95787},g={0,-818,-552},e={0,-4632,-1327},gn="Loremaster Dibbs",en="Historian Karnik",f=40}
t[95803]={n="A Token of Good Faith",l=12,m=9,x=900,t=3,v=138,r=16,p={91317},g={0,2491,2035},e={0,1290,316},gn="Danitha Morr",en="Lady Sylvanas Windrunner",f=160}
t[95805]={n="Grace of An'she and Mu'sha",l=4,m=1,x=255,t=3,v=39,r=48,p={755},g={1,-3430,-139},e={1,-3372,-1004},gn="Seer Graytongue",en="Ritual Fire",f=168}
t[95809]={n="Heartwoven",l=31,m=24,x=3819,t=3,v=588,r=4294967373,p={95647},e={0,-3769,-881},gn="Ardin Grassman",en="Caitlin Grassman",f=40}
t[95810]={n="Lost Relic Carry",l=31,m=24,x=3819,t=5,v=1374,r=4294967373,e={0,-3592,-1994},en="Prospector Whelgar",si="Titan Relic",f=9}
t[95816]={n="Sign Me Up!",l=60,m=1,x=11220,t=3,v=5610,r=4294967373,g={0,-9602,-1903},e={0,-9602,-1903},gn="Elaine Compton",f=8}
t[95817]={n="Rotgath Stonebeard",l=60,m=1,x=11220,t=4,v=1726,r=4294967373,g={0,-9602,-1903},gn="Elaine Compton",f=40}
t[95819]={n="Sign Me Up!",l=60,m=1,x=11220,t=3,v=5610,r=8589934770,g={1,-374,-2434},e={1,-374,-2434},gn="Jornah",f=8}
t[95882]={n="WANTED: Scoutmaster Vargas",l=43,m=38,x=6432,t=3,v=844,r=8589934770,g={0,-7986,-4782},e={0,-8015,-4826},o={0,-7566,-5544},gn="Wanted",en="Neza Bloodsnout",f=8}
t[95883]={n="The Tortured Soul",l=23,m=20,x=2428,t=1,v=941,r=8589934770,p={95884},g={0,-288,1010},e={0,-288,1010},o={0,-314,1017,0,-331,933,0,-388,909},gn="Offering Stone",f=8}
t[95884]={n="The Offering Stone",l=23,m=20,x=2428,t=3,v=323,r=8589934770,e={0,-288,1010},o={0,-318,1016,0,-319,940},en="Offering Stone",si="Note Scrap",f=8}
t[95885]={n="The Offering of Blood",l=23,m=20,x=2428,t=3,v=335,r=8589934770,p={95883},g={0,-288,1010},e={0,-288,1010},o={0,-288,1008},gn="Offering Stone",f=10}
t[95912]={n="WANTED: Blademaster Kaijo",l=42,m=38,x=6190,t=3,v=680,r=4294967373,g={0,-9089,-5088},e={0,-9040,-5102},o={0,-7731,-4743,0,-7745,-4646,0,-7652,-4656},gn="Wanted",en="Ember Bladewhisper",f=8}
t[95913]={n="Fit for a Princess",l=38,m=36,x=5266,t=2,v=1335,r=4294967373,p={95561},g={0,-9124,-4986},e={0,-9124,-4986},o={0,-9181,-4516,0,-9170,-4387,0,-9152,-4280},gn="Tessa Dawnbright",f=8}
t[95924]={n="Panic at the Digsite",l=60,m=55,x=11220,t=3,v=2087,r=4294967373,g={0,-4654,-1282},e={0,-4654,-1282},gn="Curator Thorius",f=8}
t[95925]={n="Mapping the Way Forward",l=60,m=55,x=11220,t=4,v=1726,r=4294967373,g={0,-4654,-1282},e={0,-4654,-1282},gn="Curator Thorius",f=40}
t[95926]={n="The Dark Crystal",l=60,m=55,x=11220,t=3,v=2172,r=8589934770,g={0,1434,405},e={0,1434,405},gn="Master Apothecary Faranell",f=8}
t[95928]={n="Crystalline Elements",l=60,m=55,x=11220,t=4,v=585,r=8589934770,g={1,-640,325},e={1,-640,325},gn="Mayena Earthseeker",f=8}
t[95934]={n="Proof of Profit",l=42,m=36,x=6190,t=2,v=1112,g={0,-8701,-3356},e={0,-8701,-3356},o={0,-8840,-3352},gn="Gelinda Coppergleam",f=8}
t[95935]={n="Hail the Dragonslayer",l=43,m=36,x=6432,t=2,v=1430,r=4294967373,e={0,-8882,-3812},o={0,-8817,-3393},en="Cedric Dalton",f=8}
t[95936]={n="Hail the Dragonslayer",l=43,m=36,x=6432,t=2,v=1033,r=8589934770,e={0,-7941,-4773},o={0,-8817,-3393},en="Krom'rosh",f=8}
t[95943]={n="Foreman's Plight",l=38,m=36,x=5266,t=2,v=931,r=4294967373,g={0,-9073,-4967},e={0,-9073,-4967},o={0,-8316,-4370},gn="Bertrand Ironbrow",f=8}
t[95951]={n="Fetch 'n' Fletch",l=38,m=36,x=5266,t=1,v=3731,r=8589934770,g={0,-7931,-4710},e={0,-7931,-4710},gn="Tan'jani",f=8}
t[95955]={n="Stick 'Em",l=39,m=36,x=5491,t=2,v=1093,r=8589934770,p={95951},g={0,-7931,-4710},e={0,-7931,-4710},o={0,-8338,-4021,0,-8345,-4134,0,-8228,-4002},gn="Tan'jani",f=8}
t[95957]={n="Drink Up!",l=38,m=36,x=5266,t=2,v=1176,r=4294967373,p={95988},g={0,-8213,-5713},e={0,-8219,-5713},gn="Innkeeper Zizplink",en="Gray Dawnbright",f=40}
t[95961]={n="Stepped Out",l=38,m=36,x=5266,t=2,v=1322,r=4294967373,p={95913},g={0,-9124,-4986},e={0,-8219,-5713},gn="Tessa Dawnbright",en="Gray Dawnbright",f=40}
t[95975]={n="Her World",l=41,m=36,x=5953,t=3,v=742,r=4294967373,p={95957},g={0,-8219,-5713},e={0,-9124,-4986},o={0,-8922,-4462,0,-8321,-4603,0,-8227,-4656},gn="Gray Dawnbright",en="Tessa Dawnbright",f=8}
t[95981]={n="Watching the Roads",l=20,m=10,x=1980,t=2,v=327,r=8589934770,p={482},g={0,521,1603},e={0,521,1603},o={0,44,769,0,-439,794,0,52,697},gn="Shadow Priest Allister",f=8}
t[95982]={n="Not My Circus",l=38,m=36,x=5266,t=1,v=2633,g={0,-8167,-5578},e={0,-8167,-5578},gn="Jasper Geartoggle",f=8}
t[95983]={n="A Feast for Buzzards",l=38,m=36,x=5266,t=2,v=1295,r=4294967373,g={0,-8368,-4879},e={0,-8536,-4777},gn="Picked Carcass",en="Watcher Cornelius",f=40}
t[95984]={n="Song of the Strider",l=39,m=36,x=5491,t=1,v=2097,r=4294967373,p={95983},g={0,-8536,-4777},e={0,-8536,-4777},o={0,-8339,-4628,0,-8343,-4738,0,-8462,-4757},gn="Watcher Cornelius",f=8}
t[95986]={n="King of the Wild Plains",l=41,m=36,x=5953,t=2,v=1333,r=4294967373,p={95984},g={0,-8536,-4777},e={0,-8536,-4777},o={0,-8209,-4773},gn="Watcher Cornelius",f=8}
t[95988]={n="Goes Down Smooth",l=38,m=36,x=5266,t=3,v=641,r=4294967373,p={95961},g={0,-8213,-5713},e={0,-8213,-5713},o={0,-8089,-5707,0,-7125,-5819,0,-8100,-5805},gn="Innkeeper Zizplink",f=8}
t[95991]={n="WANTED: Ghostmaw",l=42,m=38,x=6190,t=2,v=887,r=4294967373,g={0,-9079,-5073},e={0,-9218,-4971},o={0,-8325,-4147,0,-8572,-3934,0,-8443,-4010},gn="WANTED!",en="Wheatley",f=8}
t[95992]={n="WANTED: Ghostmaw",l=42,m=38,x=4300,t=2,v=1071,r=8589934770,g={0,-7986,-4777},e={0,-7931,-4710},o={0,-7896,-4588},gn="WANTED!",en="Tan'jani"}
t[95998]={n="The Great Outdoors",l=6,m=4,x=409,t=1,v=1496,r=4294967373,p={96627},ex={96101,96604,96605,96606,96607,96608},g={0,-9407,-23},e={0,-9407,-23},o={1,137,-4717,1,-2494,-364,0,2163,449},gn="Sam Sarsaparilla",f=8}
t[95999]={n="WANTED: Incinerator Gar'im",l=25,m=16,x=2750,t=3,v=320,r=4294967373,g={0,-9244,-2209},e={0,-9219,-2222},o={0,-9825,-3262},gn="Wanted: Incinerator Gar'im",en="Magistrate Solomon",f=8}
t[96003]={n="Drawing Down the Malevolent",l=60,m=54,x=11220,t=3,v=2231,p={92960},g={1,5559,-2444},e={1,5559,-2444},o={1,5432,-2694,1,5443,-2633,1,5384,-2658},gn="Elaena Moonwhisper",f=10}
t[96009]={n="High Stakes",l=38,m=36,x=5266,t=3,v=603,r=4294967373,p={95943},g={0,-9073,-4967},e={0,-9073,-4967},o={0,-8460,-3765,0,-8449,-3885,0,-8481,-3703},gn="Bertrand Ironbrow",f=8}
t[96010]={n="Fragments of the Pylons",l=41,m=35,x=5953,t=5,v=897,p={92914},g={1,-2536,1308},e={1,-2536,1308},o={1,-1913,1172,1,-2114,2606},gn="Mordent Evenshade",f=9}
t[96015]={n="A Miner Problem",l=43,m=38,x=6432,t=2,v=1299,r=4294967373,p={94886},g={0,-8054,-3381},e={0,-8054,-3381},o={0,-7615,-3185,0,-7536,-3183,0,-7649,-3269},gn="Sergeant Riftan",f=8}
t[96016]={n="The Tempest's Weapons",l=40,m=30,x=5720,t=2,v=880,r=4294967373,p={79366,96135},ex={79442},g={0,-796,-3019},e={0,251,-1471},gn="Veyric Thunderhame",en="Bath'rah the Windwatcher",f=40}
t[96018]={n="Powering the Pylons",l=43,m=35,x=6432,t=5,v=1832,p={96010},g={1,-2536,1308},e={1,-2536,1308},gn="Mordent Evenshade",f=41}
t[96025]={n="As the Crow Flies",l=59,m=54,x=10903,t=4,v=1677,p={96003},g={1,5559,-2444},e={1,5147,-3319},gn="Elaena Moonwhisper",en="Thisalee Crow",f=40}
t[96026]={n="Step Two: More Rock",l=41,m=38,x=5953,t=1,v=2976,r=8589934770,p={95183},g={0,-7172,-5151},e={0,-7172,-5151},gn="Hamur",f=8}
t[96027]={n="Might Over Magic",l=41,m=38,x=5953,t=2,v=1401,r=8589934770,o={0,-7283,-5083,0,-7404,-5146,0,-7411,-5209},f=8}
t[96028]={n="Magic Over Might",l=40,m=38,x=5720,t=1,v=2015,r=8589934770,o={0,-7736,-5461,0,-7740,-5341,0,-7638,-5214},f=8}
t[96031]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=3,v=91,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97906,97922,97934,97946,97958,97969},g={0,-5647,-498},e={0,-4743,-1020},o={0,-4743,-1020},gn="Eric Brighthammer",en="Gretta Finespindle",sk={165,1},f=72}
t[96044]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=3,v=131,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97900,97916,97928,97939,97952,97964},g={0,-5647,-498},e={0,-5582,-431},o={0,-5582,-431},gn="Eric Brighthammer",en="Tognus Flintfire",sk={164,1},f=72}
t[96045]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=2,v=136,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97899,97915,97927,97938,97951,97963},g={0,-4863,-1238},e={0,-4863,-1238},ga={{0,-4863,-1238,"Vosur Brakthel"},{0,-5647,-498,"Eric Brighthammer"}},o={0,-4863,-1238},gn="Vosur Brakthel",sk={171,1},f=72}
t[96046]={n="Camping 101: Mining",l=6,m=4,x=409,t=3,v=124,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97907,97923,97935,97948,97959,97970},g={0,-5647,-498},e={0,-5529,-661},o={0,-5529,-661},gn="Eric Brighthammer",en="Yarr Hammerstone",sk={186,1},f=72}
t[96047]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=133,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97903,97919,97931,97942,97955,97965},g={0,-5647,-498},e={0,-5604,-521},o={0,-5604,-521},gn="Eric Brighthammer",en="Thamner Pol",sk={129,1},f=72}
t[96050]={n="Camping 101: Fishing",l=6,m=4,x=409,t=3,v=102,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97904,97920,97932,97943,97956,97967},g={0,-5647,-498},e={0,-5198,55},o={0,-5198,55},gn="Eric Brighthammer",en="Paxton Ganter",sk={356,1},f=72}
t[96055]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=3,v=92,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97905,97921,97933,97944,97957,97968},g={0,-5647,-498},e={0,-4881,-1156},o={0,-4881,-1156},gn="Eric Brighthammer",en="Reyna Stonebranch",sk={182,1},f=72}
t[96056]={n="Camping 101: Skinning",l=6,m=4,x=409,t=3,v=91,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97908,97924,97936,97949,97960,97971},g={0,-5647,-498},e={0,-4741,-1029},o={0,-4741,-1029},gn="Eric Brighthammer",en="Balthus Stoneflayer",sk={393,1},f=72}
t[96057]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=4,v=90,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96102,97925,97937,97950,97961,97972,97973},g={0,-5647,-498},e={0,-4716,-1060},o={0,-4716,-1060},gn="Eric Brighthammer",en="Uthrar Threx",sk={197,1},f=72}
t[96058]={n="Camping 101: Engineering",l=6,m=4,x=409,t=3,v=124,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97902,97918,97930,97941,97954,98285,98287},g={0,-5647,-498},e={0,-5531,-669},o={0,-5531,-669},gn="Eric Brighthammer",en="Bronk Guzzlegear",sk={202,1},f=72}
t[96059]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=2,v=136,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={97901,97917,97929,97940,97953,98284,98286},g={0,-4809,-1190},e={0,-4809,-1190},ga={{0,-4809,-1190,"Thonys Pillarstone"},{0,-5647,-498,"Eric Brighthammer"}},o={0,-4809,-1190},gn="Thonys Pillarstone",sk={333,1},f=72}
t[96060]={n="Tempered Expectations",l=42,m=35,x=6190,t=5,v=952,p={93546},g={1,-2977,1164},e={1,-2977,1164},gn="Vindael",f=41}
t[96063]={n="Gaseous Gold",l=38,m=36,x=3625,t=2,v=760,g={0,-8038,-5199},e={0,-8038,-5199},o={0,-8366,-4867,0,-8239,-4976,0,-8429,-4894},gn="Sleebo Fizzlespout"}
t[96067]={n="Rock 'em and Sock 'em",l=40,m=36,x=2375,t=2,v=789,p={96063},g={0,-8038,-5199},e={0,-8038,-5199},o={0,-8041,-5199},gn="Sleebo Fizzlespout"}
t[96075]={n="In Demand - Blackrock Legal Records",l=60,m=60,x=11220,t=5,v=1169,g={0,-14398,402},e={0,-14398,402},gn="Pix Xizzix",f=9}
t[96076]={n="In Demand - Ancient Elven Curiosities",l=60,m=60,x=11220,t=5,v=1169,g={0,-14398,402},e={0,-14398,402},gn="Pix Xizzix",f=9}
t[96077]={n="Belle's Ring",l=58,m=54,x=10590,t=4,v=1629,r=4294967373,p={94832},g={1,5098,-1465},e={0,-9457,29},gn="Daythor Brellan",en="Michelle Belle",f=40}
t[96078]={n="A Tale Spun Around the Fire",l=40,m=30,x=5720,t=2,v=880,r=8589934770,p={95775},g={0,-12347,161},e={1,-826,-4921},gn="Kin'weelay",en="Master Gadrin",f=40}
t[96081]={n="Wound Dressings",l=40,m=36,x=5720,t=3,v=503,r=4294967373,p={94877},g={0,-9021,-5073},e={0,-9021,-5073},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Brother Lowley",f=8}
t[96082]={n="Doctor's Orderly",l=40,m=36,x=5720,t=1,v=3072,r=4294967373,p={96081},g={0,-9021,-5073},e={0,-9021,-5073},o={0,-9027,-5064},gn="Brother Lowley",f=8}
t[96083]={n="Clerical Quarantine",l=40,m=36,x=5720,t=2,v=1384,r=4294967373,p={96082},g={0,-9021,-5073},e={0,-9154,-4889},gn="Brother Lowley",en="Sister Rowland",f=40}
t[96084]={n="Something's in the Water",l=40,m=36,x=5720,t=1,v=4098,r=4294967373,p={96083},g={0,-9154,-4889},e={0,-9154,-4889},gn="Sister Rowland",f=8}
t[96085]={n="Upstream Contamination",l=42,m=36,x=6190,t=2,v=952,r=4294967373,p={96084},g={0,-9154,-4889},e={0,-9154,-4889},gn="Sister Rowland",f=40}
t[96088]={n="In Demand - Titan Relics",l=60,m=60,x=11220,t=5,v=1169,g={0,-14398,402},e={0,-14398,402},gn="Pix Xizzix",f=9}
t[96101]={n="The Great Outdoors",l=6,m=4,x=409,t=1,v=1496,p={96638},ex={95998,96604,96605,96606,96607,96608},g={2991,3295,1912},e={2991,3295,1912},o={1,137,-4717,1,-2494,-364,0,2163,449},gn="Raan Wildwind",f=8}
t[96102]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=4,v=76,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,97925,97937,97950,97961,97972,97973},g={1,141,-4712},e={1,1813,-4563},o={1,1813,-4563},gn="Brakk",en="Snang",sk={197,1},f=72}
t[96103]={n="A Feast for Buzzards",l=38,m=36,x=900,t=3,v=404,r=8589934770,g={0,-8368,-4879},e={0,-8015,-4826},gn="Picked Carcass",en="Neza Bloodsnout",f=32}
t[96104]={n="Song of the Strider",l=39,m=36,x=3000,t=2,v=945,r=8589934770,p={96103},g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8326,-4637},gn="Neza Bloodsnout"}
t[96105]={n="King of the Wild Plains",l=41,m=36,x=3300,t=3,v=816,r=8589934770,p={96104},g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8190,-4787},gn="Neza Bloodsnout"}
t[96107]={n="Feathers for Fletching",l=40,m=36,x=5720,t=2,v=1244,r=8589934770,g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8064,-5219,0,-8355,-5136,0,-8426,-5068},gn="Neza Bloodsnout",f=8}
t[96108]={n="Poison Tips",l=40,m=36,x=2375,t=2,v=903,r=8589934770,p={96107},g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8232,-4928,0,-8365,-4821},gn="Neza Bloodsnout"}
t[96109]={n="A Hunter's Quiver",l=40,m=36,x=3125,t=1,v=1789,r=8589934770,p={96108},g={0,-8015,-4826},e={0,-8015,-4826},o={0,-8119,-4671,0,-8184,-4656,0,-8268,-4748},gn="Neza Bloodsnout"}
t[96125]={n="In Need of Relief",l=43,m=38,x=6432,t=2,v=1565,r=4294967373,pg={94924,94925},g={0,-8536,-4777},e={0,-6881,-5214},gn="Watcher Cornelius",en="Dunston Willis",f=40}
t[96126]={n="An Ogre's Captive",l=44,m=38,x=6679,t=2,v=1640,r=4294967373,p={96125},g={0,-6881,-5214},e={0,-6881,-5214},o={0,-7028,-5099,0,-7129,-5112,0,-7108,-5177},gn="Dunston Willis",f=8}
t[96130]={n="Chakuyak",l=5,m=4,x=330,t=3,v=50,r=8589934770,c=4,p={757},g={1,-2180,-409},e={1,-2180,-409},o={1,-2449,48,1,-2318,79},gn="Yaw Sharpmane",f=12}
t[96131]={n="An Oldstone But An Old Friend",l=58,m=54,x=10590,t=3,v=2688,p={96321},g={1,4321,-2600},e={1,4409,-3469},gn="Curious Crow",en="Ketharas",f=40}
t[96135]={n="Heed My Call",l=40,m=30,x=5720,t=2,v=863,r=4294967373,p={79358},ex={79366},g={0,-796,-3019},e={0,-796,-3019},o={1,-5220,-1996,1,-5095,-2082,1,-4991,-1994},gn="Veyric Thunderhame",f=8}
t[96136]={n="Call of Air",l=35,m=30,x=4620,t=2,v=970,r=8589934592,c=64,ex={1531,1532},g={1,-660,424},e={1,-5218,-2789},gn="Alaana Stormwalker",en="Prate Cloudseer",f=44}
t[96137]={n="Ira's Dagger",l=25,m=18,x=2750,t=4,v=143,r=4294967373,g={0,251,-1471},e={0,-10574,-1127},ga={{0,251,-1471,"Bath'rah the Windwatcher"},{0,-10574,-1127,"Sirra Von'Indi"}},o={0,-10271,-1013,0,-10872,-658,0,-10772,-787},gn="Bath'rah the Windwatcher",en="Sirra Von'Indi",f=8}
t[96138]={n="Merrick's Bow",l=30,m=18,x=3630,t=3,v=421,r=4294967373,g={0,-10574,-1127},e={0,-10574,-1127},o={0,-10973,-58,0,-11096,-89,0,-11117,-176},gn="Sirra Von'Indi",f=8}
t[96139]={n="The Valor Family",l=23,m=18,x=2428,t=4,v=265,r=4294967373,g={0,-10574,-1127},e={0,-10574,-1127},o={0,-10717,264},gn="Sirra Von'Indi",f=8}
t[96145]={n="Past Wing and Claw",l=58,m=55,x=10590,t=4,v=1629,g={1,5098,-2385},e={1,4825,-2816},gn="Lisbael Highfeather",en="Phoebe Highfeather",f=40}
t[96204]={n="The Windshaper's Wrath",l=22,m=18,x=2274,t=2,v=760,r=8589934770,p={91862},g={0,1014,695},e={0,519,1627},ga={{0,1014,695,"Lumina Windsinger"},{0,715,762,"Lumina Windsinger"}},o={0,792,697,0,1014,695,0,715,762},gn="Lumina Windsinger",f=8}
t[96209]={n="The Ancient, Orokai",l=58,m=54,x=10590,t=3,v=2834,p={92612},g={1,8020,-2679},e={1,7820,-2337},gn="Dendrite Starblaze",en="Orokai",f=40}
t[96222]={n="Khan Hratha",l=42,m=35,x=6190,t=2,v=1363,g={1,-1913,2278},e={1,-1913,2278},o={1,-1107,2903},gn="Umarak",f=8}
t[96241]={n="Talkin' bout Toxins, Mon",l=29,m=23,x=3445,t=2,v=577,r=8589934770,g={1,-582,479},e={1,-582,479},o={1,-187,433,1,-90,407,1,-304,442},gn="Mazu'kon",f=8}
t[96243]={n="Call of Earth",l=4,m=4,x=255,t=3,v=39,r=68,c=64,g={0,-5584,-532},e={0,-6051,384},ga={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},gn="Eldrun Stormbreaker",en="Teo Hammerstorm",f=172}
t[96246]={n="Blackmaw Pouches",l=60,m=55,x=11220,t=5,v=2726,p={97327},g={1,4026,-5407},e={1,4026,-5407},o={1,4506,-5075,1,4399,-5111,1,4182,-5275},gn="Ekkal",f=9}
t[96252]={n="Tarnished Treasures",l=58,m=55,x=10590,t=3,v=1894,g={1,4825,-2816},e={1,4825,-2816},o={1,4977,-2484,1,4957,-2595,1,4922,-2703},gn="Phoebe Highfeather",f=8}
t[96255]={n="Amalgamated Marrow",l=58,m=54,x=10590,t=3,v=2716,p={96435},g={1,4446,-2340},e={1,4603,-2611},o={1,4443,-2336},gn="Bone Pile",en="Felflick",f=10}
t[96259]={n="Defending the Dead",l=29,m=23,x=3445,t=2,v=743,r=8589934770,g={1,-660,424},e={1,-660,424},o={1,-182,420,1,-68,432,1,-280,431},gn="Muln Earthfury",f=8}
t[96260]={n="Stronger than Steel",l=29,m=23,x=3445,t=2,v=553,r=8589934770,g={1,-554,479},e={1,-554,479},o={1,-184,528,1,-154,418,1,-63,411},gn="Yorn Grimtotem",f=8}
t[96261]={n="The Broodmother",l=30,m=23,x=3630,t=2,v=530,r=8589934770,p={96259},g={1,-660,424},e={1,-660,424},o={1,-12,405},gn="Muln Earthfury",f=10}
t[96262]={n="Prickly Pinecones",l=57,m=54,x=10282,t=3,v=3359,p={95317},g={1,4321,-2600},e={1,4321,-2600},o={1,4375,-2693,1,4363,-2316,1,4250,-2454},gn="Curious Crow",f=8}
t[96264]={n="Elemental Aid",l=33,m=30,x=4210,t=5,v=2386,r=4294967373,p={94789},g={0,-796,-3019},e={0,-796,-3019},gn="Veyric Thunderhame",f=9}
t[96294]={n="A Darker Truth",l=30,m=23,x=3630,t=2,v=558,r=8589934770,g={1,-660,424},e={1,-660,424},gn="Muln Earthfury",f=40}
t[96296]={n="Fetid Corruption",l=58,m=55,x=10590,t=3,v=4950,g={1,5001,-2607},e={1,4825,-2816},o={1,5001,-2607},gn="Corrupted Growth",en="Phoebe Highfeather",f=8}
t[96301]={n="Power Wash",l=60,m=54,x=11220,t=2,v=5687,g={1,5223,-3295},e={1,5223,-3295},o={1,5397,-3479},gn="Marn Euhorn",f=8}
t[96302]={n="Arch Absolution",l=60,m=56,x=11220,t=4,v=1726,p={92017},g={1,5223,-3295},e={1,5223,-3295},gn="Marn Euhorn",f=40}
t[96303]={n="Memory Mist",l=60,m=54,x=11220,t=4,v=1726,p={93584},g={1,5147,-3319},e={1,5147,-3319},gn="Thisalee Crow",f=40}
t[96321]={n="The Dying God",l=58,m=54,x=10590,t=3,v=2688,g={1,4494,-2197},e={1,4321,-2600},gn="Velician",en="Curious Crow",f=40}
t[96322]={n="A Revenge Now Bitter",l=58,m=54,x=10590,t=4,v=1629,p={96255},g={1,4603,-2611},e={1,4321,-2600},gn="Felflick",en="Curious Crow",f=40}
t[96332]={n="A Little Payback",l=53,m=48,x=9094,t=3,v=1399,r=8589934770,p={95285},g={1,-2691,-4666},e={1,-2691,-4666},gn="Sergeant Ulka",f=40}
t[96334]={n="Blood Red Bandanas",l=53,m=48,x=9094,t=5,v=897,r=8589934770,p={95285},g={1,-2691,-4666},e={1,1906,-4161},gn="Sergeant Ulka",en="Eitrigg",f=9}
t[96335]={n="The Man in the Iron Chains",l=53,m=48,x=9094,t=5,v=3273,gn="Mason Connery",f=9}
t[96337]={n="More Valuable Than Gold",l=53,m=48,x=9094,t=2,v=4309,p={96335},e={0,-10984,1498},o={0,-10982,1498},gn="Mason Connery",en="Connery's Trunk",f=8}
t[96339]={n="Legacy Reward: Replica Ironforge Air Rifle",l=60,m=1,x=11220,t=4,v=1726,g={1,-1050,-3665},e={1,-1050,-3665},gn="Innkeeper Wiley",f=40}
t[96369]={n="Bad News for Folkar",l=53,m=48,x=9094,t=5,v=1959,r=8589934770,p={95454},gn="Perfumed Note",en="Commander Folkar",f=41}
t[96376]={n="State Secrets",l=53,m=48,x=9094,t=2,v=4547,r=8589934770,ex={96377,96379},g={1,1939,-4133},e={1,1939,-4133},gn="Nazgrel",f=8}
t[96377]={n="State Secrets",l=53,m=48,x=9094,t=2,v=4547,r=4294967373,ex={96376,96379},g={0,-8820,363},e={0,-8820,363},gn="Renzik \"The Shiv\"",f=8}
t[96379]={n="State Secrets",l=53,m=48,x=9094,t=3,v=1399,ex={96376,96377},g={0,-14393,402},e={0,-14393,402},gn="Rix Xizzix",f=40}
t[96381]={n="A Bit of Wet Work",l=53,m=48,x=9094,t=3,v=1399,r=4294967373,p={95198},g={1,-3514,-4304},e={1,-3514,-4304},gn="Sully McCleary",f=40}
t[96383]={n="Legacy Reward: Spectral Bear Cub",l=60,m=1,x=11220,t=4,v=1726,g={1,-1050,-3665},e={1,-1050,-3665},gn="Innkeeper Wiley",f=40}
t[96390]={n="Nip 'Em in the Bud",l=13,m=9,x=1086,t=2,v=281,r=4294967373,p={96392},g={0,-5798,-1394},e={0,-5798,-1394},o={0,-5852,-2000,0,-5913,-2006,0,-5896,-2044},gn="Earthseer Farsen",f=8}
t[96391]={n="Underground Map",l=15,m=9,x=1320,t=2,v=292,r=4294967373,e={0,-5798,-1394},en="Earthseer Farsen",si="Dark Iron Map",f=40}
t[96392]={n="Farsen's Watch",l=13,m=9,x=1086,t=1,v=507,r=4294967373,p={96408},g={0,-5798,-1394},e={0,-5798,-1394},o={0,-5798,-1394},gn="Earthseer Farsen",f=8}
t[96393]={n="Old Ironforge Incursion",l=16,m=9,x=1443,t=5,v=219,r=4294967373,p={96391},g={0,-5798,-1394},e={0,-4866,-1023},gn="Earthseer Farsen",en="King Magni Bronzebeard",f=9}
t[96394]={n="The Restless Dead",l=15,m=10,x=1320,t=5,v=240,r=4294967373,g={0,-4824,-974},e={0,-4824,-974},gn="Afadra Dunwall",f=9}
t[96395]={n="An Ancient Grudge",l=15,m=10,x=1320,t=5,v=393,gn="Ghostly Attendant",f=9}
t[96403]={n="Important Heirlooms",l=15,m=10,x=1320,t=5,v=255,r=4294967373,g={0,-4804,-968},e={0,-4804,-968},gn="Thom Filch",f=9}
t[96408]={n="A Visitor to Dun Morogh",l=13,m=9,x=1086,t=2,v=261,r=4294967373,g={0,-5489,-682},e={0,-5798,-1394},gn="Beldin Steelgrill",en="Earthseer Farsen",f=40}
t[96435]={n="A Fitting End",l=58,m=54,x=10590,t=3,v=2542,p={95378},g={1,4603,-2611},e={1,4446,-2340},gn="Felflick",en="Bone Pile",f=40}
t[96438]={n="Battle at the Mannoroc Coven",l=40,m=35,x=5720,t=2,v=880,r=4294967373,g={0,-8564,881},e={1,-2090,1864},gn="Katherine the Pure",en="Broken Warhammer",f=40}
t[96449]={n="Aeonas's Secret Refuge",l=40,m=35,x=5720,t=2,v=880,r=4294967373,g={0,-3763,-724},e={0,-6363,1241},gn="Harold Riggs",en="Slain Scarlet Crusader",f=40}
t[96476]={n="In Search of Aeonas",l=53,m=45,x=9094,t=3,v=1575,r=4294967373,g={0,-8564,881},e={1,5136,-952},o={1,4944,-831},gn="Katherine the Pure",en="Aeonas the Vindicated",f=8}
t[96494]={n="Gathering Storm",l=59,m=54,x=10903,t=3,v=4123,r=4294967373,p={92593},g={1,5429,-2448},e={1,5429,-2448},o={1,5184,-3423},gn="Johun \"Punchy\" Dillas",f=8}
t[96529]={n="A Shaw Deal",l=59,m=54,x=10903,t=3,v=2348,r=4294967373,p={96494},g={1,5429,-2448},e={0,-8815,362},gn="Johun \"Punchy\" Dillas",en="Master Mathias Shaw",f=40}
t[96550]={n="Battle Recall",l=58,m=54,x=10590,t=3,v=2933,p={92100},g={1,5228,-1229},e={1,5228,-1229},gn="Embroidered Scabbard",en="Veteran of the Third War",f=40}
t[96558]={n="Soldier's Solace",l=60,m=56,x=11220,t=4,v=1726,p={93567},g={1,5126,-1878},e={1,5082,-1930},gn="Veteran of the Third War",en="Battle Cache",f=40}
t[96559]={n="Supply Drop",l=57,m=54,x=10282,t=3,v=2215,r=4294967373,p={92064},g={1,4547,-1802},e={1,4577,-1809},gn="Fenwick Togglespring",en="Personal Survival Pack",f=40}
t[96561]={n="Last Wishes",l=60,m=56,x=11220,t=3,v=4760,e={1,5258,-2163},en="Broken Fishing Basket",f=8}
t[96602]={n="More Unstable Magic",l=58,m=48,x=10590,t=3,v=5295,r=4294967373,p={96603},g={0,380,386},e={0,380,386},gn="Archmage Celindra",f=8}
t[96603]={n="Unstable Magic",l=60,m=48,x=11220,t=2,v=7728,r=4294967373,g={0,380,386},e={0,380,386},gn="Archmage Celindra",f=8}
t[96604]={n="The Great Outdoors",l=6,m=4,x=409,t=1,v=10920,r=8589934770,p={96652},ex={95998,96101,96605,96606,96607,96608},g={1,141,-4712},e={1,141,-4712},o={1,137,-4717,1,-2494,-364,0,2163,449},gn="Brakk",f=8}
t[96605]={n="The Great Outdoors",l=6,m=4,x=409,t=1,v=10896,r=8589934770,p={96659},ex={95998,96101,96604,96606,96607,96608},g={1,-2498,-358},e={1,-2498,-358},o={1,137,-4717,1,-2494,-364,0,2163,449},gn="Kaga Wildhoof",f=8}
t[96606]={n="The Great Outdoors",l=6,m=4,x=409,t=1,v=1496,r=4294967373,p={96630},ex={95998,96101,96604,96605,96607,96608},g={1,9910,882},e={1,9910,882},o={1,137,-4717,1,-2494,-364,0,2163,449},gn="Lyreena Duskblade",f=8}
t[96607]={n="The Great Outdoors",l=6,m=4,x=410,t=1,v=10943,r=8589934770,p={96656},ex={95998,96101,96604,96605,96606,96608},g={0,2166,444},e={0,2166,444},o={0,2163,449},gn="Eleanor Shackleton"}
t[96608]={n="The Great Outdoors",l=6,m=4,x=409,t=1,v=1496,r=68,p={96628},ex={95998,96101,96604,96605,96606,96607},g={0,-5647,-498},e={0,-5647,-498},o={1,137,-4717,1,-2494,-364,0,2163,449},gn="Eric Brighthammer",f=136}
t[96609]={n="A Taste of Home",l=52,m=44,x=8808,t=4,v=738,r=4294967373,g={0,274,265},e={0,274,265},o={1,4375,-6165,1,4372,-6098,1,4376,-6264},gn="Arille Azuregaze",f=8}
t[96616]={n="Herbs for the Bruised and Weary",l=57,m=54,x=10282,t=3,v=2073,r=8589934770,g={1,5082,-1371},e={1,5082,-1371},o={1,5303,-1953,1,5318,-2083,1,5146,-2109},gn="Ortak Lomgok",f=8}
t[96622]={n="A Rest Without Pain",l=57,m=54,x=10282,t=4,v=1582,r=8589934770,p={96616},g={1,5082,-1371},e={1,5082,-1371},gn="Ortak Lomgok",f=40}
t[96626]={n="Camping 101: Cooking",l=6,m=4,x=409,t=3,v=132,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96629,96634,96646,96655,96658,96661},g={0,-9407,-23},e={0,-9467,-5},o={0,-9467,-5},gn="Sam Sarsaparilla",en="Tomas",f=8}
t[96627]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,r=4294967373,p={21},ex={96628,96630,96638,96652,96656,96659},g={0,-8903,-163},e={0,-9407,-23},gn="Marshal McBride",en="Sam Sarsaparilla",f=40}
t[96628]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,r=4294967373,p={282},ex={96627,96630,96638,96652,96656,96659},g={0,-6236,153},e={0,-5647,-498},gn="Mountaineer Thalos",en="Eric Brighthammer",f=40}
t[96629]={n="Camping 101: Cooking",l=6,m=4,x=409,t=3,v=132,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96626,96634,96646,96655,96658,96661},g={0,-5647,-498},e={0,-5594,-546},o={0,-5594,-546},gn="Eric Brighthammer",en="Gremlock Pilsnor",f=8}
t[96630]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,r=4294967373,p={921},ex={96627,96628,96638,96652,96656,96659},g={1,10487,805},e={1,9910,882},gn="Lost Journal",en="Lyreena Duskblade",f=40}
t[96634]={n="Camping 101: Cooking",l=6,m=4,x=409,t=3,v=127,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96626,96629,96646,96655,96658,96661},g={1,9910,882},e={1,9751,906},o={1,9751,906},gn="Lyreena Duskblade",en="Zarrin",f=8}
t[96638]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,p={92470},ex={96627,96628,96630,96652,96656,96659},g={2991,4077,1850},e={2991,3295,1912},gn="Aetheen of the Gales",en="Raan Wildwind",f=40}
t[96646]={n="Camping 101: Cooking",l=6,m=4,x=409,t=3,v=129,p={95998,96101,96604,96605,96606,96607,96608},ex={96626,96629,96634,96655,96658,96661},g={2991,3295,1912},e={2991,3332,1795},o={2991,3332,1795},gn="Raan Wildwind",en="Zerril Softbreeze",f=8}
t[96652]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,r=8589934770,p={794},ex={96627,96628,96630,96638,96656,96659},g={1,-627,-4226},e={1,141,-4712},gn="Lost Journal",en="Brakk",f=40}
t[96655]={n="Camping 101: Cooking",l=6,m=4,x=409,t=3,v=126,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96626,96629,96634,96646,96658,96661},g={1,141,-4712},e={1,312,-4665},o={1,312,-4665},gn="Brakk",en="Cook Torka",f=8}
t[96656]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,r=8589934770,p={382},ex={96627,96628,96630,96638,96652,96659},g={0,1849,1580},e={0,2166,444},gn="Executor Arren",en="Eleanor Shackleton",f=40}
t[96658]={n="Camping 101: Cooking",l=6,m=4,x=270,t=4,v=81,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96626,96629,96634,96646,96655,96661},g={0,2166,444},e={0,2289,241},o={0,2286,241},gn="Eleanor Shackleton",en="William Pickman"}
t[96659]={n="The Adventurer",l=6,m=4,x=409,t=1,v=957,r=8589934770,p={757},ex={96627,96628,96630,96638,96652,96656},g={1,-2878,-222},e={1,-2498,-358},gn="Chief Hawkwind",en="Kaga Wildhoof",f=40}
t[96661]={n="Camping 101: Cooking",l=6,m=4,x=409,t=3,v=122,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96626,96629,96634,96646,96655,96658},g={1,-2498,-358},e={1,-2263,-285},o={1,-2263,-285},gn="Kaga Wildhoof",en="Pyall Silentstride",f=8}
t[96666]={n="Burrow Bonding",l=57,m=54,x=10282,t=4,v=1582,g={1,4466,-1680},e={1,4466,-1680},gn="Elder Pinespeaker",f=40}
t[96674]={n="Ewe Wandered Off",l=56,m=54,x=9979,t=3,v=3238,r=4294967373,g={1,5084,-1475},e={1,5084,-1475},o={1,5117,-1375,1,5181,-1379,1,5106,-1457},gn="Mirt",f=8}
t[96676]={n="Unsealing Blackthorne Pact",l=59,m=54,x=10903,t=4,v=1677,r=4294967373,p={96529},g={0,-8815,362},e={1,5429,-2448},gn="Master Mathias Shaw",en="Johun \"Punchy\" Dillas",f=40}
t[96770]={n="The Witch Doctor's Head",l=46,m=39,x=7185,t=5,v=2033,r=4294967373,g={0,121,355},e={0,121,355},gn="Archmage Lan'dalock",f=9}
t[96771]={n="Vengeance of the Highborne",l=45,m=37,x=6930,t=5,v=3261,r=4294967373,g={0,268,285},e={0,268,285},gn="Ranath Nightstride",f=9}
t[96772]={n="The Dragon's Journal",l=53,m=46,x=9094,t=5,v=2574,r=4294967373,g={0,121,355},e={0,121,355},gn="Archmage Lan'dalock",f=9}
t[96773]={n="The Coldbringer's Eye",l=41,m=34,x=5953,t=1,v=1685,r=4294967373,g={0,121,355},e={0,121,355},gn="Archmage Lan'dalock",f=8}
t[96774]={n="Ancient Gurubashi Idol",l=40,m=30,x=5720,t=5,v=1619,r=8589934770,g={1,-582,479},e={1,-582,479},gn="Mazu'kon",f=9}
t[96775]={n="Zum'rah's Head",l=46,m=42,x=10100,t=5,v=2858,r=8589934770,g={1,-582,479},e={1,-582,479},gn="Mazu'kon",f=1}
t[96776]={n="An'she's Radiance",l=51,m=43,x=12138,t=2,v=2349,r=8589934770,g={1,-726,473},e={1,-726,473},gn="Olana Brighthoof"}
t[96779]={n="Syndicate Sabotage",l=24,m=24,x=2587,t=2,v=557,p={6681},g={0,0,-1595},e={0,0,-1595},o={0,-578,-1487,0,-554,-1436,0,-615,-1493},gn="Myrokos Silentform",f=8}
t[96781]={n="What's the Big Idea?",l=36,m=24,x=4831,t=2,v=875,p={6681},g={0,0,-1595},e={0,0,-1595},o={0,655,-983,0,646,-927},gn="Myrokos Silentform",f=8}
t[96782]={n="Covert Extraction",l=36,m=24,x=4831,t=4,v=352,r=4294967373,p={96781},g={0,0,-1595},e={0,0,-1595},o={0,419,-295,0,750,-376},gn="Myrokos Silentform",f=8}
t[96783]={n="A Way In",l=36,m=24,x=4831,t=2,v=1207,p={6681},g={0,0,-1595},e={0,-772,-2029},gn="Myrokos Silentform",en="Syndicate Footlocker",f=40}
t[96784]={n="Master of Disguise",l=36,m=24,x=4831,t=2,v=1159,p={96783},g={0,-772,-2029},e={0,-1679,-1831},gn="Syndicate Footlocker",en="Anastasia Miller",f=40}
t[96785]={n="Ain't No Telling",l=36,m=24,x=4831,t=2,v=1242,p={96784},g={0,-1679,-1831},e={0,-1679,-1831},o={0,-1693,-1929},gn="Anastasia Miller",f=8}
t[96786]={n="The Syndicate Sting",l=36,m=24,x=4831,t=3,v=621,p={96785},g={0,-1679,-1831},e={0,0,-1595},o={0,-1163,-1425},gn="Anastasia Miller",en="Myrokos Silentform",f=8}
t[96796]={n="Woods Workshop",l=56,m=54,x=9979,t=4,v=1535,p={94479},g={1,4409,-3469},e={1,4888,-3010},gn="Ketharas",en="Kaylaena Springwhisper",f=40}
t[96797]={n="The Orphan",l=54,m=45,x=9385,t=4,v=898,r=4294967373,g={0,134,179},e={0,-11000,-3456},gn="Orphan Matron Aria",en="Lieutenant Connar",f=40}
t[96798]={n="Into the Darkness",l=54,m=45,x=9385,t=2,v=2345,r=4294967373,p={96797},g={0,-11000,-3456},e={0,-11275,-3476},gn="Lieutenant Connar",en="Sergeant Danneth",f=40}
t[96799]={n="A Heavy Responsibility",l=54,m=45,x=9385,t=3,v=2021,r=4294967373,p={96811},g={0,-11000,-3456},e={0,-10908,-3426},gn="Lieutenant Connar",en="Sergeant Danneth",f=40}
t[96800]={n="Past Due",l=38,m=30,x=5266,t=2,v=1019,r=4294967373,g={0,339,517},e={0,339,517},gn="Magus Olvek",f=8}
t[96811]={n="Escaping the Shadows",l=54,m=45,x=9385,t=3,v=2252,r=4294967373,p={96798},g={0,-11275,-3476},e={0,-11000,-3456},gn="Sergeant Danneth",en="Lieutenant Connar",f=40}
t[96812]={n="Thicker Than Water",l=54,m=45,x=9385,t=4,v=549,r=4294967373,p={96799},g={0,-10908,-3426},e={0,134,179},gn="Sergeant Danneth",en="Orphan Matron Aria",f=40}
t[96821]={n="Legging It",l=6,m=1,x=409,t=4,v=58,r=8589934770,g={1,-798,-4921},e={1,275,-4709},o={1,-295,-4743,1,-179,-4723,1,-397,-4746},gn="Vel'rin Fang",en="Gar'Thok",f=8}
t[96822]={n="For Honor",l=7,m=3,x=492,t=4,v=32,r=8589934770,g={1,307,-4818},e={1,307,-4818},o={1,-180,-5103,1,-180,-4998,1,-60,-4950},gn="Turroc",f=8}
t[96825]={n="This Fruit Could Bite Back",l=6,m=3,x=409,t=4,v=68,r=8589934770,g={1,312,-4665},e={1,312,-4665},o={1,76,-4493,1,63,-4379,1,25,-4268},gn="Cook Torka",f=8}
t[96830]={n="Farsight Guided",l=57,m=54,x=10282,t=4,v=1582,r=8589934770,ex={96833},g={1,4668,-3698},e={1,5082,-1371},gn="Thark Gorax",en="Ortak Lomgok",f=40}
t[96833]={n="Venom Maws",l=56,m=54,x=9979,t=4,v=1535,r=4294967373,ex={96830},g={1,4668,-3694},e={1,4409,-3469},gn="Quintus Wainworth",en="Ketharas",f=40}
t[96873]={n="A Pain in the Neck",l=8,m=5,x=580,t=2,v=290,r=8589934770,g={1,-790,-4961},e={1,-790,-4961},gn="Pa'zula",sk={333,1},f=72}
t[96874]={n="This Is Spinal Axe",l=10,m=6,x=770,t=3,v=94,r=8589934770,g={1,2052,-4813},e={1,2052,-4813},o={1,775,-4038,1,772,-4104,1,953,-4133},gn="Ug'thok",sk={164,1},f=72}
t[96875]={n="Beasts of Thunder Ridge",l=10,m=6,x=770,t=3,v=104,r=8589934770,g={1,1855,-4568},e={1,1855,-4568},o={1,775,-4038,1,772,-4104,1,953,-4133},gn="Kamari",sk={165,1},f=72}
t[96876]={n="Ukor's Lost Pack",l=8,m=5,x=580,t=4,v=89,r=8589934770,e={1,-599,-4715},en="Ukor",si="Ukor's Lost Pack",f=40}
t[96877]={n="Halikor's Hoof",l=12,m=6,x=976,t=3,v=150,r=8589934770,e={1,1855,-4568},en="Kamari",si="Halikor's Hoof",f=40}
t[96895]={n="The Argent Emissary",l=12,m=10,x=976,t=2,v=361,r=8589934770,g={0,2050,161},e={0,1997,55},gn="Deathguard Terrence",en="Hadric Harlson",f=40}
t[96896]={n="A Righteous Cause",l=12,m=10,x=976,t=2,v=330,r=16,p={96899},g={0,2491,2039},e={0,2491,2039},gn="Leonid Barthalomew the Revered",f=168}
t[96897]={n="The Cult of the Damned",l=12,m=10,x=976,t=2,v=445,r=8589934770,p={96895},g={0,1997,55},e={0,1997,55},o={0,1967,46,0,1850,-78,0,1849,28},gn="Hadric Harlson",f=8}
t[96898]={n="Remnants of War",l=12,m=10,x=976,t=1,v=469,r=8589934770,p={96895},g={0,1997,55},e={0,1997,55},o={0,1855,-62,0,1960,43,0,1951,-57},gn="Hadric Harlson",f=8}
t[96899]={n="Bandarion Keep",l=12,m=10,x=976,t=2,v=282,r=8589934770,pg={96897,96898},g={0,1997,55},e={0,2491,2039},gn="Hadric Harlson",en="Leonid Barthalomew the Revered",f=40}
t[96912]={n="Field of Honor: Week 1",l=60,m=60,x=11220,t=4,v=1726,g={1,-7126,-3800},e={1,-7126,-3800},gn="Wizzik Dustfizz",f=40}
t[96913]={n="Field of Honor: Week 2",l=60,m=60,x=11220,t=4,v=1726,g={1,-7126,-3800},e={1,-7126,-3800},gn="Wizzik Dustfizz",f=40}
t[96914]={n="Field of Honor: Week 3",l=60,m=60,x=11220,t=4,v=1726,g={1,-7126,-3800},e={1,-7126,-3800},gn="Wizzik Dustfizz",f=40}
t[96915]={n="Field of Honor: Week 4",l=60,m=60,x=11220,t=4,v=1726,g={1,-7126,-3800},e={1,-7126,-3800},gn="Wizzik Dustfizz",f=40}
t[96930]={n="The Capricious Corvid",l=58,m=54,x=10590,t=3,v=3669,p={93773},g={1,4409,-3469},e={1,4321,-2600},gn="Ketharas",en="Curious Crow",f=40}
t[96931]={n="Heading Up the Mountain",l=58,m=54,x=10590,t=3,v=5184,p={96930},g={1,4321,-2600},e={1,5258,-2354},gn="Curious Crow",en="Jereman",f=40}
t[96939]={n="The Balance of Life and Death",l=58,m=54,x=10590,t=3,v=3337,p={96931},g={1,5258,-2354},e={1,5147,-1864},gn="Jereman",en="Marrosis",f=40}
t[96957]={n="Bone Sweet Bone",l=58,m=54,x=10590,t=3,v=1929,p={96939},g={1,5147,-1864},e={1,5147,-1864},o={1,5115,-1756,1,5000,-1735,1,5198,-1739},gn="Marrosis",f=8}
t[96959]={n="Blademaster's Bonfires",l=59,m=56,x=10903,t=3,v=2368,g={1,5550,-2635},e={1,5550,-2635},gn="Yashiro",f=40}
t[96964]={n="A Clever Creature",l=59,m=54,x=10903,t=3,v=3424,p={96931},g={1,5258,-2354},e={1,5161,-3007},gn="Jereman",en="Renalard",f=40}
t[96971]={n="To Outfox a Demon",l=59,m=54,x=10903,t=3,v=1920,p={96964},g={1,5161,-3007},e={1,5161,-3007},o={1,5442,-2683,1,5455,-2953,1,5320,-2924},gn="Renalard",f=8}
t[96978]={n="Violent Venison",l=57,m=54,x=10282,t=3,v=2215,p={96931},g={1,5258,-2354},e={1,5309,-1920},gn="Jereman",en="Kala'th",f=40}
t[96979]={n="Sacred Refreshment",l=57,m=54,x=10282,t=3,v=2253,g={1,5045,-2066},e={1,5045,-2066},gn="Galvinquam Leafsyre",f=40}
t[96982]={n="Your First Riding Kodo",l=40,m=40,x=5720,t=3,v=712,r=32,ex={95511,96989,96994,96996,96997,97017,97045,97046,97171,97446,98166,99326},g={1,-2280,-392},e={1,-2280,-392},o={1,-2277,-405},gn="Harb Clawhoof",f=136}
t[96983]={n="Yashiro's Windwalk",l=60,m=56,x=11220,t=3,v=2577,p={96959},g={1,5550,-2635},e={1,5550,-2635},o={1,5579,-3059,1,5617,-2953,1,5678,-3079},gn="Yashiro",f=10}
t[96984]={n="Heart of Disruption",l=33,m=24,x=4210,t=5,v=1322,r=8589934770,p={92434},ex={92458},g={0,404,569},e={0,-45,-905},gn="Image of Archmage Modera",en="Magus Wordeen Voidglare",f=9}
t[96986]={n="The Grave Knight",l=33,m=24,x=4210,t=5,v=1403,r=8589934770,g={0,-40,-937},e={0,-40,-937},gn="Melisara",f=9}
t[96987]={n="Opportunistic Education",l=33,m=24,x=4210,t=5,v=762,r=8589934770,gn="Rexxie Copperclutch",f=9}
t[96988]={n="Source of Power",l=33,m=24,x=4210,t=5,v=815,r=8589934770,g={0,1404,426},e={0,1404,426},gn="Doctor Martin Felben",f=9}
t[96989]={n="Your First Riding Raptor",l=40,m=40,x=5720,t=3,v=714,r=128,ex={95511,96982,96994,96996,96997,97017,97045,97046,97171,97446,98166,99326},g={1,-858,-4883},e={1,-858,-4883},o={1,-855,-4879},gn="Zjolnir",f=136}
t[96991]={n="Trail Assist",l=59,m=56,x=10903,t=4,v=1677,p={96979},g={1,5045,-2066},e={1,5223,-3295},gn="Galvinquam Leafsyre",en="Marn Euhorn",f=40}
t[96992]={n="Resupply",l=57,m=54,x=10282,t=4,v=1593,r=4294967373,p={92014},g={1,5429,-2448},e={1,5429,-2448},o={1,5274,-2013,1,5182,-2097,1,5338,-2085},gn="Johun \"Punchy\" Dillas",f=8}
t[96994]={n="Your First Riding Wolf",l=40,m=40,x=5720,t=3,v=544,r=2,ex={95511,96982,96989,96996,96997,97017,97045,97046,97171,97446,98166,99326},g={1,2159,-4654},e={1,2159,-4654},o={1,2157,-4656,1,2162,-4656},gn="Ogunaro Wolfrunner",f=136}
t[96996]={n="Your First Riding Galestrider",l=40,m=40,x=5720,t=3,v=713,r=12884901888,ex={95511,96982,96989,96994,96997,97017,97045,97046,97171,97446,98166,99326},g={2991,1941,1239},e={2991,1941,1239},o={2991,1941,1246},gn="Genn Fairweather",f=8}
t[96997]={n="A Steed in Death as They Were in Life",l=40,m=40,x=5720,t=3,v=544,r=16,ex={95511,96982,96989,96994,96996,97017,97045,97046,97171,97446,98166,99326},g={0,2250,328},e={0,2250,328},o={0,2253,325},gn="Zachariah Post",f=136}
t[96998]={n="Tribal Colors",l=58,m=54,x=10590,t=3,v=2281,r=8589934770,g={1,5344,-3062},e={1,5036,-1402},gn="Troll Remains",en="Zet'gan",f=40}
t[96999]={n="Wrap Return",l=58,m=54,x=10590,t=4,v=1034,r=8589934770,p={96998},g={1,5036,-1402},e={1,-793,-4945},gn="Zet'gan",en="Tai'tasi",f=40}
t[97000]={n="Grain of Memory",l=57,m=54,x=10282,t=4,v=1582,r=8589934770,g={0,1630,348},e={1,5355,-2079},gn="Abigail Sawyer",en="Old Wardrobe",f=40}
t[97001]={n="Sawyer's Legacy",l=57,m=54,x=10282,t=4,v=1582,r=8589934770,g={1,5355,-2079},e={0,1630,348},gn="Old Wardrobe",en="Abigail Sawyer",f=40}
t[97003]={n="Chol'aruk the Ravener",l=21,m=15,x=2125,t=2,v=425,r=8589934770,g={1,-354,-2707},e={1,-354,-2707},o={1,-218,-3204},gn="Gur'ak",f=8}
t[97005]={n="Chol'aruk the Ravener",l=21,m=15,x=2125,t=3,v=341,r=4294967373,g={1,-1049,-3650},e={1,-1049,-3650},o={1,-218,-3204},gn="Bainham",f=8}
t[97006]={n="Notarized Claim",l=60,m=54,x=11220,t=4,v=1726,r=8589934770,g={0,1630,348},e={0,1602,204},gn="Abigail Sawyer",en="Royal Overseer Bauhaus",f=40}
t[97007]={n="Wood Remains",l=57,m=54,x=10282,t=4,v=1582,r=8589934770,g={0,1602,204},e={0,1630,348},gn="Royal Overseer Bauhaus",en="Abigail Sawyer",f=40}
t[97009]={n="Maerion's Misery",l=59,m=56,x=10903,t=3,v=4156,g={1,5700,-3125},e={1,5700,-3125},ga={{1,5700,-3125,"Maerion Thaelemaches"},{1,5531,-2777,"Maerion Thaelemaches"}},ea={{1,5700,-3125,"Maerion Thaelemaches"},{1,5531,-2777,"Maerion Thaelemaches"}},o={1,5448,-2955,1,5702,-3076,1,5332,-2937},gn="Maerion Thaelemaches",f=8}
t[97010]={n="Blind Vengeance",l=59,m=56,x=10903,t=4,v=1677,p={97009},g={1,5700,-3125},e={1,5700,-3125},ga={{1,5700,-3125,"Maerion Thaelemaches"},{1,5531,-2777,"Maerion Thaelemaches"}},ea={{1,5700,-3125,"Maerion Thaelemaches"},{1,5531,-2777,"Maerion Thaelemaches"}},gn="Maerion Thaelemaches",f=40}
t[97017]={n="Your First Riding Ram",l=40,m=40,x=5720,t=3,v=706,r=4,ex={95511,96982,96989,96994,96996,96997,97045,97046,97171,97446,98166,99326},g={0,-5537,-1324},e={0,-5537,-1324},o={0,-5528,-1356},gn="Veron Amberstill",f=136}
t[97018]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1881,r=4,ex={97074,97170,97188,97194,97200,97203,97204,97205},g={0,-5522,-1347},e={0,-5537,-1324},o={0,-5522,-1340},gn="Ultham Ironhorn",en="Veron Amberstill",f=136}
t[97022]={n="Report to Danitha",l=40,m=40,x=5720,t=2,v=1232,r=16,c=2,g={0,2476,2048},e={0,2491,2035},ga={{0,2476,2048,"Alodan the Hopeful"},{1,-952,252,"Alodan the Hopeful"},{0,1782,417,"Garen Largo"}},gn="Alodan the Hopeful",en="Danitha Morr",f=172}
t[97045]={n="Your First Horse",l=40,m=40,x=5720,t=3,v=711,r=1,ex={95511,96982,96989,96994,96996,96997,97017,97046,97171,97446,98166,99326},g={0,-9455,-1385},e={0,-9455,-1385},o={0,-9439,-1392},gn="Katie Hunter",f=136}
t[97046]={n="Your First Mechanostrider",l=40,m=40,x=5720,t=3,v=544,r=64,ex={95511,96982,96989,96994,96996,96997,97017,97045,97171,97446,98166,99326},g={0,-5452,-617},e={0,-5452,-617},o={0,-5458,-617},gn="Milli Featherwhistle",f=136}
t[97047]={n="The Cook in the Cage",l=38,m=30,x=5266,t=2,v=1031,g={0,-11505,-606},e={0,-11505,-606},o={0,-11459,-923,0,-11447,-803,0,-11355,-920},gn="Wendel Mathers",f=8}
t[97048]={n="Returning to Port",l=38,m=30,x=5266,t=2,v=810,p={97047},g={0,-11505,-606},e={0,-14432,453},gn="Wendel Mathers",en="Captain Aransas",f=40}
t[97049]={n="Essence of Seeping Slimes",l=60,m=55,x=11220,t=3,v=2172,r=8589934770,g={0,1408,418},e={0,1408,418},gn="Chemist Fuely",f=8}
t[97074]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=2662,r=8,ex={97018,97170,97188,97194,97200,97203,97204,97205},g={1,10126,2529},e={1,10130,2533},o={1,10126,2529},gn="Jartsam",en="Lelanai",f=136}
t[97119]={n="Now We're Cooking",l=57,m=54,x=10282,t=3,v=5141,r=8589934770,g={1,5082,-1371},e={1,5082,-1371},gn="Ortak Lomgok",f=8}
t[97130]={n="Ancient Gurubashi Secrets",l=40,m=34,x=5720,t=5,v=1619,r=4294967373,g={0,117,352},e={0,117,352},gn="Archmage Timear",f=9}
t[97168]={n="Material Assistance",l=60,m=58,x=11220,t=5,v=367,r=4294967373,c=64,g={0,-5584,-532},e={0,-5584,-532},ga={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},ea={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},o={1,-6333,-1996,1,-6310,-1900,1,-6384,-1872},gn="Eldrun Stormbreaker",f=13}
t[97169]={n="The Darkreaver Menace",l=60,m=58,x=11220,t=2,v=6898,c=64,g={0,-5584,-532},e={0,-5584,-532},ga={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},ea={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},gn="Eldrun Stormbreaker",f=12}
t[97170]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1893,r=1,ex={97018,97074,97188,97194,97200,97203,97204,97205},g={0,-9441,-1391},e={0,-9455,-1385},o={0,-9441,-1391},gn="Randal Hunter",en="Katie Hunter",f=136}
t[97171]={n="Your First Horse",l=40,m=40,x=5720,t=3,v=542,r=1,ex={95511,96982,96989,96994,96996,96997,97017,97045,97046,97446,98166,99326},g={0,-3646,-744},e={0,-3646,-744},o={0,-3642,-724},gn="Unger Statforth",f=136}
t[97173]={n="Blackmaw Magic",l=59,m=52,x=10903,t=5,v=3086,r=4294967373,g={0,117,352},e={0,117,352},gn="Archmage Timear",f=9}
t[97174]={n="A Worthy Endeavor",l=60,m=60,x=11220,t=4,v=1726,r=8589934770,c=2,g={0,2476,2048},e={0,2491,2035},ga={{0,2476,2048,"Alodan the Hopeful"},{1,-952,252,"Alodan the Hopeful"},{0,1782,417,"Garen Largo"}},gn="Alodan the Hopeful",en="Danitha Morr",f=44}
t[97175]={n="Due Sacrifice",l=60,m=60,x=11220,t=3,v=1726,r=8589934770,g={0,2491,2035},e={1,1461,-4182},gn="Danitha Morr",en="Zayus",f=40}
t[97176]={n="Exorcising Terrordale",l=60,m=60,x=11220,t=4,v=710,c=2,g={0,2491,2035},e={0,2491,2035},o={0,3080,-2719,0,3185,-2724,0,3068,-2816},gn="Danitha Morr",f=12}
t[97177]={n="Acts of Mercy",l=60,m=60,x=11220,t=3,v=1726,r=8589934770,g={1,1461,-4182},e={0,2491,2035},gn="Zayus",en="Danitha Morr",f=40}
t[97178]={n="Ott of Tarren Mill",l=60,m=60,x=11220,t=3,v=1726,r=8589934770,g={0,2491,2035},e={0,-159,-867},gn="Danitha Morr",en="Ott",f=40}
t[97179]={n="Collection of Goods",l=60,m=60,x=11220,t=5,v=846,r=8589934770,c=2,g={0,-159,-867},e={0,-159,-867},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Ott",f=13}
t[97180]={n="Ott's Finest Work",l=60,m=60,x=11220,t=3,v=1726,g={0,-159,-867},e={0,2491,2035},gn="Ott",en="Danitha Morr",f=40}
t[97182]={n="An Offering of Vengeance",l=60,m=60,x=11220,t=3,v=4760,g={0,2491,2035},gn="Danitha Morr",f=8}
t[97183]={n="Blessed Arcanite Barding",l=60,m=60,x=11220,t=3,v=1726,c=2,e={0,2491,2035},en="Danitha Morr",f=44}
t[97184]={n="The Divination Scryer",l=60,m=60,x=11220,t=5,v=367,c=2,g={0,2491,2035},e={0,2491,2035},o={1,-6333,-1996,1,-6310,-1900,1,-6384,-1872},gn="Danitha Morr",f=13}
t[97185]={n="Justice and Retribution",l=60,m=60,x=11220,t=5,v=3792,g={0,2491,2035},gn="Danitha Morr",f=9}
t[97186]={n="Manna-Enriched Horse Feed",l=60,m=60,x=11220,t=4,v=1154,c=2,g={0,1871,-3213},e={0,1871,-3213},o={0,2251,-5345},gn="Nathanos Blightcaller",f=12}
t[97188]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1902,r=64,ex={97018,97074,97170,97194,97200,97203,97204,97205},g={0,-5457,-618},e={0,-5452,-617},o={0,-5457,-618},gn="Binjy Featherwhistle",en="Milli Featherwhistle",f=136}
t[97194]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1899,r=2,ex={97018,97074,97170,97188,97200,97203,97204,97205},g={1,2151,-4654},e={1,2159,-4654},o={1,2151,-4654},gn="Kildar",en="Ogunaro Wolfrunner",f=136}
t[97196]={n="The Coldbringer's Eye",l=41,m=34,x=5953,t=1,v=1685,r=8589934770,g={1,-677,350},e={1,-677,350},gn="Sutara Plainstalker",f=8}
t[97197]={n="Fragment of the Firelands",l=55,m=46,x=9680,t=5,v=1874,r=8589934770,g={1,-660,424},e={1,-660,424},gn="Alaana Stormwalker",f=9}
t[97198]={n="Blackmaw Magic",l=59,m=52,x=10903,t=5,v=3086,r=8589934770,g={1,-660,424},e={1,-660,424},gn="Muln Earthfury",f=9}
t[97200]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1902,r=128,ex={97018,97074,97170,97188,97194,97203,97204,97205},g={1,-853,-4885},e={1,-858,-4883},o={1,-853,-4885},gn="Xar'Ti",en="Zjolnir",f=136}
t[97203]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1897,r=16,ex={97018,97074,97170,97188,97194,97200,97204,97205},g={0,2254,318},e={0,2250,328},o={0,2254,318},gn="Velma Warnam",en="Zachariah Post",f=136}
t[97204]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1899,r=32,ex={97018,97074,97170,97188,97194,97200,97203,97205},g={1,-2276,-400},e={1,-2280,-392},o={1,-2276,-400},gn="Kar Stormsinger",en="Harb Clawhoof",f=136}
t[97205]={n="Learning to Ride",l=40,m=40,x=5720,t=1,v=1907,r=12884901888,ex={97018,97074,97170,97188,97194,97200,97203,97204},g={2991,1941,1239},e={2991,1941,1239},o={2991,1941,1239},gn="Genn Fairweather",f=8}
t[97220]={n="Philmor's Favor",l=15,m=9,x=1320,t=2,v=284,r=4294967373,g={0,-8329,1193},e={0,-8846,566},gn="Manifest Clerk Philmor",en="Elaine Trias",f=40}
t[97222]={n="Gatehouse Goods",l=15,m=9,x=1320,t=1,v=735,r=4294967373,p={97220},g={0,-8846,566},e={0,-8846,566},o={0,-8862,567},gn="Elaine Trias",f=8}
t[97223]={n="Bloodtalon Matriarch",l=9,m=5,x=673,t=3,v=97,r=8589934770,g={1,-853,-4885},e={1,-853,-4885},o={1,-723,-5600,1,-765,-5505},gn="Xar'Ti",f=8}
t[97225]={n="Forgotten Loa Idols",l=9,m=4,x=673,t=3,v=98,r=8589934770,g={1,-814,-4921},e={1,-826,-4921},o={1,-1267,-5459,1,-1129,-5442,1,-1112,-5577},gn="Master Vornal",en="Master Gadrin",f=8}
t[97234]={n="Reading Room",l=18,m=13,x=1702,t=2,v=367,r=4294967373,g={0,-8719,1049},e={0,-8345,419},gn="Roy Lewells",en="Donyal Tovald",f=40}
t[97236]={n="Fang of Githyiss",l=5,m=1,x=330,t=3,v=51,r=4294967373,e={1,10418,871},en="Gilshalan Windwalker",si="Fang of Githyiss",f=40}
t[97237]={n="Shelf Picked",l=18,m=13,x=1702,t=4,v=84,r=4294967373,p={97234},g={0,-8345,419},e={0,-8719,1049},o={0,-8347,401},gn="Donyal Tovald",en="Roy Lewells",f=8}
t[97242]={n="Yelmak's Medley",l=15,m=9,x=1320,t=3,v=179,r=8589934770,g={1,1955,-4467},e={1,1955,-4467},o={1,1985,-4645,1,1990,-4683},gn="Kor'geld",f=8}
t[97243]={n="Call of Fire",l=10,m=10,x=770,t=2,v=192,r=8589934592,c=64,p={98517},ex={1524},g={2991,2045,988},e={2991,1760,1383},ga={{2991,2045,988,"Sessaria Skystride"},{2991,3291,1817,"Aarnor Galestrike"}},gn="Sessaria Skystride",en="Olariaan Swiftburn",f=44}
t[97244]={n="Call of Fire",l=10,m=10,x=770,t=2,v=144,r=8589934770,c=64,p={97243},g={2991,1760,1383},e={2991,1760,1383},o={2991,2594,649},gn="Olariaan Swiftburn",f=12}
t[97245]={n="Call of Fire",l=10,m=10,x=770,t=2,v=144,r=8589934770,c=64,p={97244},g={2991,1760,1383},e={2991,1760,1383},o={2991,2405,1873},gn="Olariaan Swiftburn",f=12}
t[97246]={n="Meal Appeal",l=15,m=5,x=1320,t=2,v=317,r=8589934770,g={1,1599,-4462},e={1,1775,-4483},gn="Thatog",en="Borstan",f=40}
t[97249]={n="Favorite Food",l=15,m=5,x=1320,t=2,v=284,r=8589934770,p={97246},g={1,1775,-4483},e={1,2002,-4193},gn="Borstan",en="Migi",f=40}
t[97250]={n="Wrongly Blamed, Justly Corrected",l=23,m=18,x=2428,t=4,v=184,r=8589934770,g={1,-2392,-1899},e={1,-2392,-1899},o={1,-3590,-2358},gn="Grunt Logmar",f=10}
t[97253]={n="Parts and Pieces",l=15,m=9,x=1320,t=3,v=195,g={1,-841,-3768},e={1,-841,-3768},o={1,-1397,-3665,1,-1374,-3599,1,-1691,-3609},gn="Wrenix the Wretched",f=8}
t[97257]={n="Call of Fire",l=10,m=10,x=770,t=3,v=124,r=8589934770,c=64,p={97245},g={2991,1760,1383},e={2991,2045,988},o={2991,2034,983,2991,1771,1383},gn="Olariaan Swiftburn",en="Sessaria Skystride",f=12}
t[97263]={n="Your Package Has Arrived",l=2,m=1,x=118,t=4,v=18,r=4294967373,g={0,-4826,-1285},e={0,-5584,-532},ea={{0,-4638,-1086,"Eldrun Stormbreaker"},{0,-5584,-532,"Eldrun Stormbreaker"}},gn="Misplaced Packages",en="Eldrun Stormbreaker",f=40}
t[97264]={n="Shardtooth Pulling",l=58,m=55,x=10590,t=2,v=6297,r=8589934770,g={1,7928,-4456},e={1,7928,-4456},o={1,7854,-4502,1,7850,-4609,1,7381,-4609},gn="Sar Browneye",f=8}
t[97265]={n="Hate the Hatefury",l=33,m=28,x=4210,t=4,v=265,r=8589934770,g={1,-1557,3096},e={1,-1557,3096},o={1,-172,901,1,-62,667,1,-289,897},gn="Aka'rai",f=8}
t[97270]={n="Brawl at the Maul",l=60,m=55,x=11220,t=3,v=1726,e={1,-3763,1135},en="Griniblix the Spectator",f=40}
t[97275]={n="Whuut's the Rush",l=15,m=9,x=1320,t=3,v=203,r=8589934770,p={97242},g={1,1965,-4478},e={1,1966,-4463},gn="Yelmak",en="Whuut",f=40}
t[97277]={n="Grund and Gozwin",l=6,m=4,x=409,t=4,v=50,r=4294967373,g={0,-6093,389},e={0,-6093,389},o={0,-5942,455},gn="Grund Drokda",f=8}
t[97279]={n="Wayward Weapons",l=2,m=1,x=118,t=4,v=21,r=8589934770,g={1,-600,-4186},e={1,-589,-4102},o={1,-557,-4289},gn="Gornek",en="Kzan Thornslash",f=8}
t[97281]={n="A Simmering Storm",l=11,m=7,x=871,t=3,v=181,e={1,1000,-4414},en="Rezlak",si="Dull Storm Orb",f=40}
t[97282]={n="Stormy Potential",l=10,m=6,x=770,t=2,v=177,p={97281},g={1,1000,-4414},e={1,1000,-4414},o={1,775,-4038,1,772,-4104,1,953,-4133},gn="Rezlak",f=8}
t[97284]={n="Vahlarriel's Vengeance",l=33,m=30,x=4210,t=3,v=476,r=4294967373,p={1465},g={1,98,1246},e={1,98,1246},o={1,-417,1738,1,-414,1854,1,-314,1747},gn="Vahlarriel Demonslayer",f=8}
t[97286]={n="Research Access",l=20,m=1,x=1980,t=2,v=305,p={78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,84395,84396,84397,84398,84399,84400,84401,84402},g={0,1667,169},e={0,1667,169},ga={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"}},ea={{0,1667,169,"Owen Thadd"},{0,-8998,873,"Garion Wendell"}},gn="Owen Thadd",f=40}
t[97287]={n="Shrewd Negotiations",l=33,m=24,x=4210,t=2,v=648,r=8589934770,p={92458,96984},g={0,-45,-905},e={0,380,386},ea={{0,380,386,"Archmage Celindra"},{0,404,569,"Image of Archmage Modera"}},gn="Magus Wordeen Voidglare",en="Archmage Celindra",f=40}
t[97288]={n="Unending Torment",l=21,m=15,x=2125,t=2,v=539,r=8589934770,e={0,1434,405},en="Master Apothecary Faranell",si="Abominable Head",f=40}
t[97289]={n="Unending Torment",l=21,m=15,x=2125,t=2,v=531,r=8589934770,p={97288},g={0,1434,405},e={0,1483,433},gn="Master Apothecary Faranell",en="Unfinished Abomination",f=40}
t[97290]={n="Unending Torment",l=21,m=15,x=2125,t=2,v=510,r=8589934770,p={97289},g={0,1483,433},e={0,1434,405},gn="Unfinished Abomination",en="Master Apothecary Faranell",f=40}
t[97291]={n="Unending Torment",l=21,m=15,x=2125,t=3,v=348,r=8589934770,p={97290},g={0,1434,405},e={0,1434,405},o={0,1562,355},gn="Master Apothecary Faranell",f=8}
t[97292]={n="Unending Torment",l=21,m=15,x=2125,t=1,v=1115,r=8589934770,p={97291},g={0,1434,405},e={0,1434,405},o={0,1482,432},gn="Master Apothecary Faranell",f=8}
t[97319]={n="A Cousin Abroad",l=55,m=55,x=9680,t=3,v=1489,r=8589934770,ex={92842},g={0,1775,-726},e={1,4668,-3698},gn="Argent Officer Garush",en="Thark Gorax",f=40}
t[97326]={n="Rocks to Rests",l=15,m=5,x=1320,t=2,v=245,r=8589934770,p={97249},g={1,2007,-4193},e={1,2007,-4193},o={1,1982,-4267,1,1906,-4299,1,1905,-4347},gn="Thra",f=8}
t[97327]={n="Blackmaw Pouches",l=60,m=55,x=11220,t=5,v=3816,g={1,4026,-5407},e={1,4026,-5407},o={1,4506,-5075,1,4399,-5111,1,4182,-5275},gn="Ekkal",f=9}
t[97328]={n="Anything of Value",l=35,m=30,x=4620,t=2,v=735,g={0,-11718,211},e={0,-14298,540},o={0,-11572,653,0,-11684,755,0,-11698,657},gn="Thoroughly Scavenged Supplies",en="Wharfmaster Lozgil",f=8}
t[97329]={n="Where's the Key?",l=35,m=30,x=4620,t=1,v=1897,g={0,-11713,721},e={0,-11713,721},o={0,-11590,674,0,-11575,749,0,-11568,577},gn="Zimmix Sputterspark",f=8}
t[97331]={n="Zimmix's Great Escape",l=35,m=30,x=4620,t=1,v=1311,p={97329},g={0,-11713,721},e={0,-14298,540},o={0,-11654,511},gn="Zimmix Sputterspark",en="Wharfmaster Lozgil",f=8}
t[97332]={n="Twice Misplaced Trust",l=41,m=36,x=5953,t=4,v=457,pg={97328,97331},g={0,-14298,540},e={0,-8171,-5743},gn="Wharfmaster Lozgil",en="Wharfmaster Whizzbuzz",f=40}
t[97378]={n="Mirrorscale",l=50,m=45,x=8250,t=3,v=520,r=8589934770,p={1205},g={1,-1413,-126},e={1,-1413,-126},o={1,-4502,2110,1,-4608,1997,1,-4513,1964},gn="Melor Stonehoof",f=8}
t[97386]={n="The Offense of Grom'gol",l=44,m=38,x=6679,t=4,v=429,r=8589934770,p={569},g={0,-12398,168},e={0,-12398,168},o={0,-12335,-1024,0,-12411,-1016,0,-12330,-1094},gn="Commander Aggro'gosh",f=10}
t[97403]={n="Two-Headed Ravagers",l=59,m=55,x=10903,t=3,v=3229,r=8589934770,g={1,7924,-4453},e={1,7924,-4453},o={1,7511,-4600,1,7380,-4493,1,7485,-4396},gn="Rilan Howard",f=8}
t[97404]={n="Too Bad to Bear",l=59,m=55,x=10903,t=4,v=1087,r=8589934770,p={97264},g={1,7928,-4456},e={1,7928,-4456},o={1,7972,-4511,1,7968,-4597,1,8058,-4529},gn="Sar Browneye",f=8}
t[97405]={n="Noise Complaints",l=44,m=38,x=6679,t=3,v=516,r=4294967373,g={0,-12668,-1037},e={0,-12668,-1037},o={0,-12335,-1024,0,-12411,-1016,0,-12330,-1094},gn="Knaz Blunderflame",f=10}
t[97411]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=378,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},o={1,-7746,1624,1,-7771,1756,1,-7865,1502},gn="Mokvar",f=13}
t[97412]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=758,r=8589934770,c=1024,g={1,1916,-4172},e={1,1916,-4172},gn="Mokvar",f=13}
t[97413]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=3,v=1726,r=8589934770,c=1024,g={1,1916,-4172},gn="Mokvar",f=44}
t[97420]={n="Reduce, Reuse, Reconcile",l=36,m=31,x=4831,t=3,v=629,r=4294967373,g={0,-12667,-1032},e={0,-12667,-1032},o={0,-11964,-501,0,-11956,-466,0,-11492,394},gn="Gnaz Blunderflame",f=8}
t[97446]={n="Your First Riding Kodo",l=40,m=40,x=5720,t=3,v=544,r=32,ex={95511,96982,96989,96994,96996,96997,97017,97045,97046,97171,98166,99326},g={1,966,995},e={1,966,995},o={1,969,987},gn="Tylana Clawhoof",f=136}
t[97447]={n="An Earnest Proposition",l=60,m=58,x=11220,t=5,v=536,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},o={1,7854,-4502,1,5209,-4370,1,5128,-4502},gn="Deliana",f=13}
t[97448]={n="Just Compensation",l=60,m=58,x=11220,t=5,v=758,r=4294967373,c=1024,g={0,-4846,-1059},e={0,-4846,-1059},gn="Deliana",f=13}
t[97449]={n="Anthion's Parting Words",l=60,m=58,x=11220,t=5,v=785,r=4294967373,c=1024,g={0,-4846,-1059},gn="Deliana",f=13}
t[97453]={n="Weed Whacked",l=38,m=33,x=5266,t=1,v=1608,r=8589934770,g={0,-12377,128},e={0,-12412,134},o={0,-12438,46,0,-12295,79,0,-12518,58},gn="Gemmil",en="Nerrist",f=8}
t[97485]={n="Traditions of the Bluff",l=10,m=3,x=770,t=2,v=191,r=8589934770,g={1,-1239,120},e={1,-1239,120},o={1,-1461,-37},gn="Eylah Sunhorn",f=8}
t[97490]={n="Halt the Hail",l=60,m=56,x=11220,t=4,v=1481,g={1,6724,-4709},e={1,6724,-4709},o={1,5808,-4997,1,5927,-4987,1,5722,-5116},gn="Umaron Stragarelm",f=8}
t[97530]={n="Dunemaul Dues",l=47,m=40,x=7444,t=3,v=761,g={1,-6974,-4846},e={1,-6974,-4846},o={1,-8484,-3061,1,-8920,-3415,1,-8349,-3147},gn="Security Chief Bilgewhizzle",f=8}
t[97534]={n="Gritty Business",l=45,m=40,x=6930,t=3,v=617,r=8589934770,ex={97536},g={1,-7157,-3746},e={1,-7157,-3746},o={1,-8827,-2210,1,-9060,-2154,1,-8734,-2327},gn="Quinn",f=8}
t[97536]={n="Gnomish Garbage",l=45,m=40,x=6930,t=2,v=1066,r=4294967373,ex={97534},g={1,-7112,-3827},e={1,-7112,-3827},gn="Jhordy Lapforge",f=40}
t[97538]={n="Pigments for Paints",l=26,m=20,x=2917,t=4,v=218,r=8589934770,g={1,-1177,-48},e={1,-1177,-48},o={1,1638,909,1,1544,902,1,1613,829},gn="Tah Winterhoof",f=8}
t[97539]={n="Silky Sutures",l=36,m=30,x=4831,t=2,v=897,r=8589934770,g={0,-1019,-3509},e={0,-1019,-3509},o={0,-1737,-3050,0,-1726,-2937,0,-1483,-2820},gn="Doctor Gregory Victor",f=8}
t[97540]={n="Oasis",l=50,m=40,x=8250,t=2,v=1269,g={1,-9286,-2413},e={1,-9286,-2413},gn="Tooga",f=40}
t[97558]={n="Hides for the Forsaken",l=11,m=6,x=650,t=4,v=65,r=8589934770,g={0,2026,77},e={0,2026,77},o={0,2123,137,0,2184,150,0,2328,769},gn="Shelene Rhobart"}
t[97617]={n="Safety Checks",l=40,m=35,x=5720,t=3,v=542,r=4294967373,g={0,-6104,-3437},e={0,-6104,-3437},o={0,-6434,-3405,0,-7025,-3318,0,-7083,-3315},gn="Dorgaron",f=8}
t[97663]={n="Supplies and Studies",l=40,m=34,x=5720,t=2,v=880,g={0,-6656,-2181},e={0,-6656,-2181},gn="Mus'hale",f=40}
t[97821]={n="Mirage Mirror",l=42,m=37,x=6190,t=3,v=872,e={0,-6104,-3437},ea={{0,-6104,-3437,"Dorgaron"},{0,-6656,-2181,"Mus'hale"}},o={0,-7110,-2832,0,-7138,-2465,0,-7023,-2834},en="Dorgaron",f=8}
t[97883]={n="End of the Dark Horde",l=60,m=60,x=11220,t=3,v=1726,g={0,-8815,362},e={0,-8986,556},gn="Master Mathias Shaw",en="Major Mattingly",f=40}
t[97884]={n="Armory of Sunnyglade",l=40,m=36,x=5720,t=4,v=256,r=8589934770,g={0,1693,282},e={0,1693,282},o={0,-8080,-4166},gn="Mirelle Tremayne",f=8}
t[97891]={n="Prompt Potion Runner",l=16,m=9,x=1443,t=3,v=222,r=8589934770,g={0,1528,311},e={0,1404,426},gn="Alessandro Luca",en="Doctor Martin Felben",f=40}
t[97894]={n="Business in Auberdine",l=17,m=13,x=1570,t=2,v=322,r=4294967373,g={0,-8393,691},e={1,6536,446},gn="Borgus Steelhand",en="Gorbold Steelhand",f=40}
t[97899]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=4,v=73,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96045,97915,97927,97938,97951,97963},g={1,141,-4712},e={1,1966,-4463},o={1,1966,-4463},gn="Brakk",en="Whuut",sk={171,1},f=72}
t[97900]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=3,v=123,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96044,97916,97928,97939,97952,97964},g={1,141,-4712},e={1,373,-4714},o={1,373,-4714},gn="Brakk",en="Dwukk",sk={164,1},f=72}
t[97901]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=4,v=74,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97917,97929,97940,97953,98284,98286},g={1,141,-4712},e={1,1913,-4431},o={1,1913,-4431},gn="Brakk",en="Jhag",sk={333,1},f=72}
t[97902]={n="Camping 101: Engineering",l=6,m=4,x=409,t=3,v=123,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97918,97930,97941,97954,98285,98287},g={1,141,-4712},e={1,370,-4722},o={1,370,-4722},gn="Brakk",en="Mukdrak",sk={202,1},f=72}
t[97903]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=123,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96047,97919,97931,97942,97955,97965},g={1,141,-4712},e={1,330,-4827},o={1,330,-4827},gn="Brakk",en="Rawrk",sk={129,1},f=72}
t[97904]={n="Camping 101: Fishing",l=6,m=4,x=409,t=4,v=86,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96050,97920,97932,97943,97956,97967},g={1,141,-4712},e={1,-1068,-4778},o={1,-1068,-4778},gn="Brakk",en="Lau'Tiki",sk={356,1},f=72}
t[97905]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=4,v=74,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96055,97921,97933,97944,97957,97968},g={1,141,-4712},e={1,1905,-4461},o={1,1905,-4461},gn="Brakk",en="Jandi",sk={182,1},f=72}
t[97906]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=4,v=75,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96031,97922,97934,97946,97958,97969},g={1,141,-4712},e={1,1861,-4562},o={1,1861,-4562},gn="Brakk",en="Karolek",sk={165,1},f=72}
t[97907]={n="Camping 101: Mining",l=6,m=4,x=409,t=3,v=123,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96046,97923,97935,97948,97959,97970},g={1,141,-4712},e={1,367,-4702},o={1,367,-4702},gn="Brakk",en="Krunn",sk={186,1},f=72}
t[97908]={n="Camping 101: Skinning",l=6,m=4,x=409,t=4,v=75,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96056,97924,97936,97949,97960,97971},g={1,141,-4712},e={1,1849,-4569},o={1,1849,-4569},gn="Brakk",en="Thuwd",sk={393,1},f=72}
t[97914]={n="Expanding Horizons",l=17,m=13,x=1570,t=2,v=338,r=4294967373,g={1,6581,492},e={0,-8550,720},gn="Thundris Windweaver",en="Baros Alexston",f=40}
t[97915]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=3,v=115,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96045,97899,97927,97938,97951,97963},g={0,-9407,-23},e={0,-9056,153},o={0,-9056,153},gn="Sam Sarsaparilla",en="Alchemist Mallory",sk={171,1},f=72}
t[97916]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=3,v=129,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96044,97900,97928,97939,97952,97964},g={0,-9407,-23},e={0,-9457,88},o={0,-9457,88},gn="Sam Sarsaparilla",en="Smith Argus",sk={164,1},f=72}
t[97917]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=3,v=93,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97901,97929,97940,97953,98284,98286},g={0,-9407,-23},e={0,-8850,801},o={0,-8850,801},gn="Sam Sarsaparilla",en="Betty Quin",sk={333,1},f=72}
t[97918]={n="Camping 101: Engineering",l=6,m=4,x=409,t=3,v=105,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97902,97930,97941,97954,98285,98287},g={0,-9407,-23},e={0,-8350,648},o={0,-8350,648},gn="Sam Sarsaparilla",en="Sprite Jumpsprocket",sk={202,1},f=72}
t[97919]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=132,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96047,97903,97931,97942,97955,97965},g={0,-9407,-23},e={0,-9457,29},o={0,-9457,29},gn="Sam Sarsaparilla",en="Michelle Belle",sk={129,1},f=72}
t[97920]={n="Camping 101: Fishing",l=6,m=4,x=409,t=3,v=130,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96050,97904,97932,97943,97956,97967},g={0,-9407,-23},e={0,-9382,-117},o={0,-9382,-117},gn="Sam Sarsaparilla",en="Lee Brown",sk={356,1},f=72}
t[97921]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=3,v=115,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96055,97905,97933,97944,97957,97968},g={0,-9407,-23},e={0,-9060,149},o={0,-9060,149},gn="Sam Sarsaparilla",en="Herbalist Pomeroy",sk={182,1},f=72}
t[97922]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=3,v=133,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96031,97906,97934,97946,97958,97969},g={0,-9407,-23},e={0,-9376,-74},o={0,-9376,-74},gn="Sam Sarsaparilla",en="Adele Fielder",sk={165,1},f=72}
t[97923]={n="Camping 101: Mining",l=6,m=4,x=409,t=4,v=87,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96046,97907,97935,97948,97959,97970},g={0,-9407,-23},e={0,-8434,693},o={0,-8434,693},gn="Sam Sarsaparilla",en="Gelman Stonehand",sk={186,1},f=72}
t[97924]={n="Camping 101: Skinning",l=6,m=4,x=409,t=3,v=133,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96056,97908,97936,97949,97960,97971},g={0,-9407,-23},e={0,-9380,-70},o={0,-9380,-70},gn="Sam Sarsaparilla",en="Helene Peltskinner",sk={393,1},f=72}
t[97925]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=4,v=87,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,96102,97937,97950,97961,97972,97973},g={0,-9407,-23},e={0,-9537,-1214},o={0,-9537,-1214},gn="Sam Sarsaparilla",en="Eldrin",sk={197,1},f=72}
t[97926]={n="Making Do",l=17,m=13,x=1570,t=3,v=242,r=4294967373,p={97914},g={0,-8550,720},e={1,6581,492},gn="Baros Alexston",en="Thundris Windweaver",f=40}
t[97927]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=4,v=80,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96045,97899,97915,97938,97951,97963},g={1,-2498,-358},e={1,-1090,29},o={1,-1090,29},gn="Kaga Wildhoof",en="Kray",sk={171,1},f=72}
t[97928]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=4,v=83,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96044,97900,97916,97939,97952,97964},g={1,-2498,-358},e={1,-1244,105},o={1,-1244,105},gn="Kaga Wildhoof",en="Thrag Stonehoof",sk={164,1},f=72}
t[97929]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=4,v=81,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97901,97917,97940,97953,98284,98286},g={1,-2498,-358},e={1,-1118,51},o={1,-1118,51},gn="Kaga Wildhoof",en="Mot Dawnstrider",sk={333,1},f=72}
t[97930]={n="Camping 101: Engineering",l=6,m=4,x=409,t=4,v=82,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97902,97918,97941,97954,98285,98287},g={1,-2498,-358},e={1,-1349,-1130},o={1,-1349,-1130},gn="Kaga Wildhoof",en="Twizwick Sprocketgrind",sk={202,1},f=72}
t[97931]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=128,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96047,97903,97919,97942,97955,97965},g={1,-2498,-358},e={1,-2357,-357},o={1,-2357,-357},gn="Kaga Wildhoof",en="Vira Younghoof",sk={129,1},f=72}
t[97932]={n="Camping 101: Fishing",l=6,m=4,x=409,t=3,v=125,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96050,97904,97920,97943,97956,97967},g={1,-2498,-358},e={1,-2351,-239},o={1,-2351,-239},gn="Kaga Wildhoof",en="Uthan Stillwater",sk={356,1},f=72}
t[97933]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=4,v=82,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96055,97905,97921,97944,97957,97968},g={1,-2498,-358},e={1,-1131,-5},o={1,-1131,-5},gn="Kaga Wildhoof",en="Komin Winterhoof",sk={182,1},f=72}
t[97934]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=3,v=122,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96031,97906,97922,97946,97958,97969},g={1,-2498,-358},e={1,-2255,-287},o={1,-2255,-287},gn="Kaga Wildhoof",en="Chaw Stronghide",sk={165,1},f=72}
t[97935]={n="Camping 101: Mining",l=6,m=4,x=409,t=4,v=83,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96046,97907,97923,97948,97959,97970},g={1,-2498,-358},e={1,-1253,158},o={1,-1253,158},gn="Kaga Wildhoof",en="Brek Stonehoof",sk={186,1},f=72}
t[97936]={n="Camping 101: Skinning",l=6,m=4,x=409,t=3,v=122,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96056,97908,97924,97949,97960,97971},g={1,-2498,-358},e={1,-2252,-288},o={1,-2252,-288},gn="Kaga Wildhoof",en="Yonn Deepcut",sk={393,1},f=72}
t[97937]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=4,v=82,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,96102,97925,97950,97961,97972,97973},g={1,-2498,-358},e={1,-1159,55},o={1,-1159,55},gn="Kaga Wildhoof",en="Vhan",sk={197,1},f=72}
t[97938]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=3,v=128,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96045,97899,97915,97927,97951,97963},g={1,9910,882},e={1,9768,880},o={1,9768,880},gn="Lyreena Duskblade",en="Cyndra Kindwhisper",sk={171,1},f=72}
t[97939]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=4,v=52,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96044,97900,97916,97928,97952,97964},g={1,9910,882},e={1,6538,443},o={1,6538,443},gn="Lyreena Duskblade",en="Elisa Steelhand",sk={164,1},f=72}
t[97940]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=4,v=84,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97901,97917,97929,97953,98284,98286},g={1,9910,882},e={1,10672,1945},o={1,10672,1945},gn="Lyreena Duskblade",en="Alanna Raveneye",sk={333,1},f=72}
t[97941]={n="Camping 101: Engineering",l=6,m=4,x=409,t=4,v=52,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97902,97918,97930,97954,98285,98287},g={1,9910,882},e={1,6538,433},o={1,6538,433},gn="Lyreena Duskblade",en="Jenna Lemkenilli",sk={202,1},f=72}
t[97942]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=129,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96047,97903,97919,97931,97955,97965},g={1,9910,882},e={1,9903,1000},o={1,9903,1000},gn="Lyreena Duskblade",en="Byancie",sk={129,1},f=72}
t[97943]={n="Camping 101: Fishing",l=6,m=4,x=409,t=4,v=78,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96050,97904,97920,97932,97956,97967},g={1,9910,882},e={1,9838,2432},o={1,9838,2432},gn="Lyreena Duskblade",en="Astaia",sk={356,1},f=72}
t[97944]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=3,v=128,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96055,97905,97921,97933,97957,97968},g={1,9910,882},e={1,9773,876},o={1,9773,876},gn="Lyreena Duskblade",en="Malorne Bladeleaf",sk={182,1},f=72}
t[97946]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=3,v=98,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96031,97906,97922,97934,97958,97969},g={1,9910,882},e={1,10153,1682},o={1,10153,1682},gn="Lyreena Duskblade",en="Nadyia Maneweaver",sk={165,1},f=72}
t[97948]={n="Camping 101: Mining",l=6,m=4,x=409,t=4,v=52,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96046,97907,97923,97935,97959,97970},g={1,9910,882},e={1,6543,436},o={1,6543,436},gn="Lyreena Duskblade",en="Kurdram Stonehammer",sk={186,1},f=72}
t[97949]={n="Camping 101: Skinning",l=6,m=4,x=409,t=3,v=98,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96056,97908,97924,97936,97960,97971},g={1,9910,882},e={1,10136,1671},o={1,10136,1671},gn="Lyreena Duskblade",en="Radnaal Maneweaver",sk={393,1},f=72}
t[97950]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=4,v=82,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,96102,97925,97937,97961,97972,97973},g={1,9910,882},e={1,10089,2266},o={1,10089,2266},gn="Lyreena Duskblade",en="Trianna",sk={197,1},f=72}
t[97951]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=3,v=128,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96045,97899,97915,97927,97938,97963},g={0,2166,444},e={0,2265,348},o={0,2265,348},gn="Eleanor Shackleton",en="Carolai Anise",sk={171,1},f=72}
t[97952]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=3,v=110,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96044,97900,97916,97928,97939,97964},g={0,2166,444},e={0,1692,296},o={0,1692,296},gn="Eleanor Shackleton",en="Basil Frye",sk={164,1},f=72}
t[97953]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=3,v=123,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97901,97917,97929,97940,98284,98286},g={0,2166,444},e={0,2284,242},o={0,2284,242},gn="Eleanor Shackleton",en="Vance Undergloom",sk={333,1},f=72}
t[97954]={n="Camping 101: Engineering",l=6,m=4,x=409,t=3,v=98,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97902,97918,97930,97941,98285,98287},g={0,2166,444},e={0,1410,150},o={0,1410,150},gn="Eleanor Shackleton",en="Graham Van Talen",sk={202,1},f=72}
t[97955]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=123,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96047,97903,97919,97931,97942,97965},g={0,2166,444},e={0,2246,240},o={0,2246,240},gn="Eleanor Shackleton",en="Nurse Neela",sk={129,1},f=72}
t[97956]={n="Camping 101: Fishing",l=6,m=4,x=409,t=3,v=112,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96050,97904,97920,97932,97943,97967},g={0,2166,444},e={0,2302,-2},o={0,2302,-2},gn="Eleanor Shackleton",en="Clyde Kellen",sk={356,1},f=72}
t[97957]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=3,v=127,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96055,97905,97921,97933,97944,97968},g={0,2166,444},e={0,2267,332},o={0,2267,332},gn="Eleanor Shackleton",en="Faruza",sk={182,1},f=72}
t[97958]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=3,v=115,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96031,97906,97922,97934,97946,97969},g={0,2166,444},e={0,2026,77},o={0,2026,77},gn="Eleanor Shackleton",en="Shelene Rhobart",sk={165,1},f=72}
t[97959]={n="Camping 101: Mining",l=6,m=4,x=270,t=4,v=72,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96046,97907,97923,97935,97948,97970},g={0,2166,444},e={0,1638,336},o={0,1638,336},gn="Eleanor Shackleton",en="Brom Killian",sk={186,1},f=64}
t[97960]={n="Camping 101: Skinning",l=6,m=4,x=409,t=3,v=115,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96056,97908,97924,97936,97949,97971},g={0,2166,444},e={0,2029,70},o={0,2029,70},gn="Eleanor Shackleton",en="Rand Rhobart",sk={393,1},f=72}
t[97961]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=3,v=124,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,96102,97925,97937,97950,97972,97973},g={0,2166,444},e={0,2165,657},o={0,2165,657},gn="Eleanor Shackleton",en="Bowen Brisboise",sk={197,1},f=72}
t[97963]={n="Camping 101: Alchemy",l=6,m=4,x=409,t=3,v=129,p={95998,96101,96604,96605,96606,96607,96608},ex={96045,97899,97915,97927,97938,97951},g={2991,3295,1912},e={2991,3347,1800},o={2991,3347,1800},gn="Raan Wildwind",en="Nyassa Swiftdraught",sk={171,1},f=72}
t[97964]={n="Camping 101: Blacksmithing",l=6,m=4,x=409,t=3,v=126,p={95998,96101,96604,96605,96606,96607,96608},ex={96044,97900,97916,97928,97939,97952},g={2991,3295,1912},e={2991,3310,1734},o={2991,3310,1734},gn="Raan Wildwind",en="Aedi Thriceforged",sk={164,1},f=72}
t[97965]={n="Camping 101: First Aid",l=6,m=4,x=409,t=3,v=130,p={95998,96101,96604,96605,96606,96607,96608},ex={96047,97903,97919,97931,97942,97955},g={2991,3295,1912},e={2991,3239,1834},o={2991,3239,1834},gn="Raan Wildwind",en="Naleeia Tattermend",sk={129,1},f=72}
t[97967]={n="Camping 101: Fishing",l=6,m=4,x=409,t=3,v=123,p={95998,96101,96604,96605,96606,96607,96608},ex={96050,97904,97920,97932,97943,97956},g={2991,3295,1912},e={2991,3161,1728},o={2991,3161,1728},gn="Raan Wildwind",en="Fenn Fairweather",sk={356,1},f=72}
t[97968]={n="Camping 101: Herbalism",l=6,m=4,x=409,t=4,v=57,p={95998,96101,96604,96605,96606,96607,96608},ex={96055,97905,97921,97933,97944,97957},g={2991,3295,1912},e={2991,3343,1839},o={2991,2156,1011},gn="Raan Wildwind",en="Halassa Fernbreeze",sk={182,1},f=72}
t[97969]={n="Camping 101: Leatherworking",l=6,m=4,x=409,t=3,v=126,p={95998,96101,96604,96605,96606,96607,96608},ex={96031,97906,97922,97934,97946,97958},g={2991,3295,1912},e={2991,3306,1745},o={2991,3306,1745},gn="Raan Wildwind",en="Indari Sunseam",sk={165,1},f=72}
t[97970]={n="Camping 101: Mining",l=6,m=4,x=409,t=3,v=126,p={95998,96101,96604,96605,96606,96607,96608},ex={96046,97907,97923,97935,97948,97959},g={2991,3295,1912},e={2991,3302,1739},o={2991,3302,1739},gn="Raan Wildwind",en="Messana Crestwind",sk={186,1},f=72}
t[97971]={n="Camping 101: Skinning",l=6,m=4,x=409,t=3,v=130,p={95998,96101,96604,96605,96606,96607,96608},ex={96056,97908,97924,97936,97949,97960},g={2991,3295,1912},e={2991,3347,1823},o={2991,3347,1823},gn="Raan Wildwind",en="Mendalass Tattermend",sk={393,1},f=72}
t[97972]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=2,v=172,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,96102,97925,97937,97950,97961,97973},g={2991,3295,1912},e={2991,3317,1734},ea={{2991,3317,1734,"Taleen Shimmerthread"},{2991,3054,-69,"Taleen Shimmerthread"}},o={2991,3317,1734,2991,3054,-69},gn="Raan Wildwind",en="Taleen Shimmerthread",sk={197,1},f=72}
t[97973]={n="Camping 101: Tailoring",l=6,m=4,x=409,t=2,v=172,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96057,96102,97925,97937,97950,97961,97972},g={2991,3295,1912},e={2991,3317,1734},ea={{2991,3317,1734,"Taleen Shimmerthread"},{2991,3054,-69,"Taleen Shimmerthread"}},o={2991,3317,1734,2991,3054,-69},gn="Raan Wildwind",en="Taleen Shimmerthread",sk={197,1},f=72}
t[97977]={n="Nature's Call",l=3,m=1,x=184,t=3,v=34,r=8,p={458},g={1,10297,870},e={1,10297,870},o={1,10514,1034,1,10338,1018,1,10282,976},gn="Tarindrella",f=136}
t[97979]={n="The Goddess Provides",l=1,m=1,x=57,t=4,v=9,r=8,c=16,p={456},g={1,10459,802},e={1,10459,802},gn="Shanda",f=172}
t[97985]={n="Thundering Hearts",l=33,m=25,x=4210,t=4,v=310,r=8589934770,g={0,1429,402},e={0,1429,402},o={1,-5551,-2809,1,-5662,-3095,1,-5287,-2853},gn="Calder Gray",f=8}
t[97986]={n="Argent Arbiter",l=57,m=53,x=10282,t=3,v=2721,p={8152},g={0,2310,-5306},e={0,2677,-4003},ga={{0,2310,-5306,"Argent Medic"},{0,2678,-3999,"Argent Medic"}},gn="Argent Medic",f=40}
t[97987]={n="Stormwind's High Order",l=57,m=53,x=10282,t=4,v=583,r=4294967373,p={98109},g={0,3363,-4447},e={0,-8553,357},gn="Adon",en="Saera Wirraway",f=40}
t[97988]={n="Orgrimmar's Windshapers",l=57,m=53,x=10282,t=4,v=1582,r=8589934770,p={98109},g={0,3363,-4447},e={1,1909,-4215},gn="Adon",en="Corswyn Aseril",f=40}
t[98013]={n="Swelling Forces",l=20,m=12,x=1980,t=4,v=131,r=4294967373,p={950},g={1,4993,73},e={1,4993,73},o={1,7271,-907,1,7364,-1030,1,7501,-1028},gn="Arbal",f=8}
t[98021]={n="Journey to Sentinel Hill",l=13,m=7,x=1086,t=3,v=167,r=4294967296,p={94947},g={0,-8440,329},e={0,-10509,1045},gn="Highlord Bolvar Fordragon",en="Gryan Stoutmantle",f=40}
t[98024]={n="Journey to the Crossroads",l=13,m=7,x=1086,t=3,v=167,r=8589934592,p={95350},g={1,1920,-4126},e={1,-473,-2596},gn="Thrall",en="Thork",f=40}
t[98025]={n="WANTED: Jai'vhanel",l=13,m=10,x=1086,t=3,v=150,r=4294967373,g={1,6402,504},e={1,6438,472},o={1,5793,69,1,5720,53,1,5888,7},gn="WANTED: Murkdeep!",en="Sentinel Glynda Nal'Shea",f=8}
t[98027]={n="Gleaming Crescent Necklace",l=26,m=22,x=2917,t=2,v=449,r=4294967373,g={1,1921,-1933},e={1,2752,-412},gn="Gleaming Crescent Pendant",en="Maliynn",f=40}
t[98028]={n="Baron Marinous",l=21,m=17,x=2125,t=3,v=327,r=4294967373,e={1,5002,89},en="Onu",si="Clouded Water Globe",f=40}
t[98042]={n="It's All Fun and Games Until...",l=17,m=12,x=1570,t=3,v=195,r=4294967373,p={949},g={1,4576,417},e={1,6581,492},o={1,4518,403,1,4583,415,1,4588,352},gn="Twilight Tome",en="Thundris Windweaver",f=8}
t[98046]={n="Crown of the Earth",l=11,m=1,x=871,t=3,v=188,r=4294967373,c=16,p={935},g={1,10173,2570},e={1,9612,2511},gn="Arch Druid Fandral Staghelm",en="Lariia",f=44}
t[98059]={n="Hillsbrad's Hoard",l=27,m=23,x=3088,t=2,v=475,r=4294967373,g={0,-671,-418},e={0,-671,-418},gn="Captain McManus",f=40}
t[98065]={n="Crown of the Earth",l=11,m=1,x=871,t=4,v=134,r=8,c=16,p={98046},g={1,9612,2511},e={1,9663,2525},gn="Lariia",en="Tyrande Whisperwind",f=172}
t[98067]={n="Eyes of the Sentinels",l=11,m=1,x=871,t=2,v=337,r=4294967373,g={1,9606,2519},e={1,9606,2519},o={1,10120,2585,1,9931,2504,1,10130,2235},gn="Sentinel Dalia Sunblade",f=8}
t[98069]={n="Stolen Freewind Supplies",l=30,m=25,x=3630,t=2,v=479,r=8589934770,g={1,-5477,-2466},e={1,-5477,-2466},o={1,-5574,-1604,1,-5462,-1623,1,-5372,-1628},gn="Jandia",f=8}
t[98070]={n="Stop the Screeching",l=30,m=25,x=3630,t=3,v=350,r=8589934770,g={1,-5477,-2466},e={1,-5477,-2466},o={1,-5580,-1600,1,-5480,-1621,1,-5369,-1641},gn="Jandia",f=8}
t[98071]={n="Brewer's Trade",l=27,m=23,x=3088,t=2,v=475,r=4294967373,g={0,-853,-602},e={0,-853,-602},gn="Brewmeister Bilger",f=40}
t[98072]={n="Crocs of the Sky",l=27,m=19,x=3088,t=2,v=455,r=4294967373,p={471},g={0,-3684,-743},e={0,-3684,-743},o={0,-3298,-3047,0,-3537,-3186,0,-3530,-3058},gn="James Halloran",f=8}
t[98093]={n="Field to Clear",l=23,m=18,x=2428,t=3,v=412,r=8589934770,g={1,-3630,-2231},e={1,-3630,-2231},ga={{1,-6354,-250,"Sulhasa"},{1,-3630,-2231,"Sulhasa"}},ea={{1,-6354,-250,"Sulhasa"},{1,-3630,-2231,"Sulhasa"}},o={1,-3530,-2328,1,-3547,-1872,1,-3415,-1869},gn="Sulhasa",f=8}
t[98094]={n="Scout Support",l=25,m=19,x=2750,t=2,v=592,r=8589934770,p={528},g={0,-33,-928},e={0,-748,-981},gn="High Executor Darthalia",en="Deathstalker Masoj",f=40}
t[98095]={n="Valuable Vantages",l=25,m=19,x=2750,t=3,v=289,r=8589934770,p={98094},g={0,-748,-981},e={0,-748,-981},o={0,-275,-297,0,-249,-1221,0,-1166,-1308},gn="Deathstalker Masoj",f=8}
t[98096]={n="Sisters In Duty",l=47,m=45,x=7444,t=3,v=533,p={98067},g={1,9606,2519},e={1,2691,-3875},gn="Sentinel Dalia Sunblade",en="Commander Truesong",f=40}
t[98109]={n="Bleeding Edge",l=57,m=53,x=10282,t=3,v=2847,p={97986},g={0,2677,-4003},e={0,3363,-4447},gn="Argent Medic",en="Adon",f=40}
t[98155]={n="Pristine Pesterhide Pelts",l=29,m=24,x=3445,t=2,v=816,r=4294967373,g={1,-4508,-767},e={1,-4508,-767},o={1,-5467,-3292,1,-4398,-1002,1,-5656,-3051},gn="Kristy Grant",f=8}
t[98156]={n="Packaged Pristine Pelts",l=29,m=24,x=3445,t=2,v=530,r=4294967373,p={98155},g={1,-4508,-767},e={0,-8744,1060},gn="Kristy Grant",en="Kimberly Grant",f=40}
t[98166]={n="Your First Horse",l=40,m=40,x=5720,t=3,v=714,r=1,ex={95511,96982,96989,96994,96996,96997,97017,97045,97046,97171,97446,99326},g={1,-3836,-4398},e={1,-3836,-4398},o={1,-3848,-4395,1,-3832,-4398},gn="Gregor MacVince",f=136}
t[98189]={n="Return the Statuette",l=25,m=20,x=2750,t=2,v=703,r=4294967373,p={286},g={0,-3762,-734},e={0,-3732,-797},gn="Karl Boran",en="Captain Stoutfist",f=40}
t[98190]={n="A Friend of the Family",l=25,m=20,x=2750,t=2,v=623,r=4294967373,p={98189},g={0,-3732,-797},e={0,-8440,329},gn="Captain Stoutfist",en="Highlord Bolvar Fordragon",f=40}
t[98191]={n="A Friend of the Family",l=25,m=20,x=2750,t=2,v=720,r=4294967373,p={98190},g={0,-8440,329},e={0,-8578,881},gn="Highlord Bolvar Fordragon",en="Lord Grayson Shadowbreaker",f=40}
t[98192]={n="Skin Careful, Skin Sharp",l=43,m=38,x=6432,t=3,v=750,r=8589934770,g={1,-3113,-2886},e={1,-3113,-2886},o={1,-4294,-2704,1,-4342,-2676,1,-4510,-2816},gn="Krak",f=8}
t[98197]={n="Spoils of War",l=22,m=18,x=2274,t=4,v=219,r=4294967373,g={0,-3716,-807},e={0,-3716,-807},o={0,-3652,-1004,0,-3902,-680,0,-3659,-620},gn="Valstag Ironjaw",f=8}
t[98203]={n="Witch Doctor Ti'ik",l=49,m=45,x=7977,t=3,v=725,r=8589934770,g={0,-530,-4578},e={0,-530,-4578},o={0,-208,-2561,0,-250,-2553},gn="Qujo",f=8}
t[98205]={n="Whelps are the Worst!",l=44,m=39,x=6679,t=1,v=1695,g={1,-4683,-3128},e={1,-4683,-3128},o={1,-4732,-3173,1,-4856,-3198,1,-4613,-3044},gn="Drazzit Dripvalve",f=8}
t[98208]={n="Bloom of the Heavens",l=29,m=22,x=3445,t=2,v=807,r=4294967373,g={0,-3686,-716},e={0,-3686,-716},o={0,-3906,-894},gn="Sylessa Duskwhisper",f=8}
t[98209]={n="Bloom of the Heavens",l=29,m=22,x=3445,t=2,v=530,r=4294967373,p={98208},g={0,-3686,-716},e={1,6581,492},gn="Sylessa Duskwhisper",en="Thundris Windweaver",f=40}
t[98215]={n="Dragon Scales, Post Burnt Tails",l=44,m=39,x=6679,t=2,v=1582,g={1,-4683,-3128},e={1,-4683,-3128},o={1,-4353,-3308,1,-4358,-3020,1,-4501,-3286},gn="Drazzit Dripvalve",f=8}
t[98216]={n="Understanding Our Present",l=31,m=23,x=3819,t=2,v=1083,r=4294967373,p={299},g={0,-3592,-1994},e={0,-3592,-1994},o={0,-3546,-1848,0,-3539,-1775,0,-3457,-1839},gn="Prospector Whelgar",f=8}
t[98219]={n="The Shamed Lieutenant",l=30,m=20,x=3630,t=3,v=411,r=4294967373,c=2,p={98191},g={0,-8578,881},e={0,-846,-580},gn="Lord Grayson Shadowbreaker",en="Lieutenant Farren Orinelle",f=44}
t[98221]={n="From the Ashes",l=28,m=23,x=3264,t=2,v=717,r=4294967373,g={0,-3732,-797},e={0,-3732,-797},gn="Captain Stoutfist",f=40}
t[98223]={n="Old Habits",l=31,m=23,x=3819,t=2,v=800,r=4294967373,g={0,-3653,-2602},e={0,-3732,-797},gn="Tattered Spellbook",en="Captain Stoutfist",f=40}
t[98230]={n="This Land Was Their Land",l=29,m=22,x=3445,t=2,v=530,r=4294967373,pg={474,98223},g={0,-3732,-797},e={0,-3308,-2432},gn="Captain Stoutfist",en="Howin Kindfeather",f=40}
t[98231]={n="Active Ingredient",l=44,m=39,x=6679,t=2,v=1182,g={1,-4683,-3128},e={1,-4683,-3128},o={1,-4610,-3281,1,-4749,-3433,1,-4486,-3565},gn="Gizzix Grimegurgle",f=8}
t[98233]={n="Sword in the Slime",l=42,m=36,x=6190,t=3,v=862,r=4294967373,g={1,-3622,-4414},e={1,-3622,-4414},o={1,-4029,-3671,1,-3900,-3766,1,-4044,-3771},gn="Guard Jameson",f=8}
t[98240]={n="Crimson Crate Delivery",l=29,m=19,x=3445,t=1,v=892,r=4294967373,p={98072},g={0,-3684,-743},e={0,-3308,-2432},gn="James Halloran",en="Howin Kindfeather",f=40}
t[98245]={n="Razormaw Needling",l=29,m=21,x=3445,t=2,v=791,r=4294967373,p={98240},g={0,-3308,-2432},e={0,-3308,-2432},o={0,-3055,-3266,0,-2959,-3278,0,-3040,-3183},gn="Howin Kindfeather",f=8}
t[98246]={n="Trying Times",l=29,m=21,x=3445,t=1,v=828,r=4294967373,g={0,-3308,-2432},e={0,-3308,-2432},o={0,-3041,-3096,0,-2676,-1846,0,-2807,-1974},gn="Howin Kindfeather",f=8}
t[98247]={n="Shipping Label",l=60,m=10,x=11220,t=3,v=5610,r=4294967373,ex={98248},g={0,-9602,-1892},e={0,-9602,-1892},gn="Marcy Baker",f=8}
t[98248]={n="Shipping Label",l=60,m=10,x=11220,t=3,v=5610,r=8589934770,ex={98247},g={1,-374,-2454},e={1,-374,-2454},gn="Dokimi",f=8}
t[98251]={n="Never Coming Back",l=23,m=18,x=2428,t=2,v=569,r=8589934770,g={1,2313,-636},e={1,2313,-636},o={1,2586,-1259,1,2234,-893,1,2224,-777},gn="Va'xug Firefure",f=8}
t[98252]={n="A Void Path",l=23,m=18,x=2428,t=1,v=1455,r=8589934770,p={98251},g={1,2313,-636},e={1,2501,-860},o={1,2501,-860},gn="Va'xug Firefure",en="Eye of Kilrogg",f=8}
t[98282]={n="Alchemical Hazards",l=22,m=20,x=2274,t=4,v=244,r=4294967373,g={0,-3769,-881},e={0,-3769,-881},o={0,-3897,-2703,0,-3877,-2332,0,-3799,-2462},gn="Caitlin Grassman",f=8}
t[98283]={n="Carnage",l=30,m=22,x=3630,t=3,v=364,r=4294967373,p={275},g={0,-3261,-2721},e={0,-3261,-2721},o={0,-2839,-2693,0,-3311,-2711,0,-2949,-2721},gn="Rethiel the Greenwarden",f=8}
t[98284]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=2,v=180,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97901,97917,97929,97940,97953,98286},g={2991,3295,1912},e={2991,3354,1828},ea={{2991,3354,1828,"Nasalanna Windsinger"},{2991,3317,849,"Nasalanna Windsinger"}},o={2991,3354,1828,2991,3317,849},gn="Raan Wildwind",en="Nasalanna Windsinger",sk={333,1},f=72}
t[98285]={n="Camping 101: Engineering",l=6,m=4,x=409,t=2,v=136,r=8589934770,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97902,97918,97930,97941,97954,98287},g={2991,3514,1228},e={2991,3514,1228},ga={{2991,3514,1228,"Strange Hermit"},{2991,3295,1912,"Raan Wildwind"}},o={2991,3514,1228},gn="Strange Hermit",sk={202,1},f=72}
t[98286]={n="Camping 101: Enchanting",l=6,m=4,x=409,t=2,v=180,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96059,97901,97917,97929,97940,97953,98284},g={2991,3295,1912},e={2991,3354,1828},ea={{2991,3354,1828,"Nasalanna Windsinger"},{2991,3317,849,"Nasalanna Windsinger"}},o={2991,3354,1828,2991,3317,849},gn="Raan Wildwind",en="Nasalanna Windsinger",sk={333,1},f=72}
t[98287]={n="Camping 101: Engineering",l=6,m=4,x=409,t=2,v=144,r=4294967373,p={95998,96101,96604,96605,96606,96607,96608},ex={96058,97902,97918,97930,97941,97954,98285},o={0,-8350,648},sk={202,1},f=72}
t[98291]={n="Death to the Dragonmaw",l=30,m=22,x=3630,t=3,v=403,r=4294967373,pg={98245,98246},g={0,-3308,-2432},e={0,-3308,-2432},o={0,-3415,-2822,0,-3420,-3053,0,-3410,-2936},gn="Howin Kindfeather",f=10}
t[98293]={n="Forced Disarmament",l=30,m=22,x=3630,t=3,v=428,r=4294967373,g={0,-3394,-2825},e={0,-3732,-797},o={0,-3452,-3306,0,-3381,-2956,0,-3440,-3514},gn="Dragonmaw Armaments",en="Captain Stoutfist",f=8}
end)()
;(function() local t = ns.Lib
t[98297]={n="Stopping the Cycle",l=34,m=24,x=4413,t=2,v=776,r=4294967373,p={98291},g={0,-3308,-2432},e={0,-3308,-2432},o={0,-3414,-3549,0,-3330,-3544,0,-3431,-3462},gn="Howin Kindfeather",f=10}
t[98298]={n="Arugal's Folly",l=16,m=9,x=1443,t=3,v=204,r=8589934770,p={99},g={0,552,1594},e={0,552,1594},o={0,-543,1498,0,-428,1272,0,512,925},gn="Dalar Dawnweaver",f=8}
t[98299]={n="Stop the Spread",l=20,m=9,x=1980,t=3,v=220,r=8589934770,p={99},g={0,552,1594},e={0,552,1594},o={0,-740,1497,0,-679,1581,0,-705,1524},gn="Dalar Dawnweaver",f=8}
t[98300]={n="Word to Ironforge",l=34,m=24,x=4413,t=2,v=679,r=4294967373,p={98297},g={0,-3308,-2432},e={0,-4866,-1023},gn="Howin Kindfeather",en="King Magni Bronzebeard",f=40}
t[98310]={n="Gleaning Our Future",l=32,m=24,x=4012,t=4,v=251,r=4294967373,p={98216},g={0,-3592,-1994},e={0,-3592,-1994},o={0,-3418,-3553,0,-2589,-2469,0,-4151,-3154},gn="Prospector Whelgar",f=8}
t[98313]={n="For Further Study",l=32,m=24,x=4012,t=3,v=617,r=4294967373,p={98310},g={0,-3592,-1994},e={0,-4632,-1327},gn="Prospector Whelgar",en="Historian Karnik",f=40}
t[98319]={n="Secure the Mountain",l=8,m=4,x=580,t=2,v=235,r=4294967373,p={98322},g={0,-5752,-370},e={0,-5752,-370},o={0,-5506,-316},gn="Mountaineer Gretchen",f=8}
t[98321]={n="Flintfire's Shipment",l=7,m=4,x=492,t=4,v=88,r=4294967373,g={0,-5582,-431},e={0,-5582,-431},o={0,-5455,-278,0,-5581,-280,0,-5447,-191},gn="Tognus Flintfire",f=8}
t[98322]={n="Secure the Mountain",l=8,m=4,x=580,t=2,v=143,r=4294967373,g={0,-5644,-499},e={0,-5752,-370},gn="Senir Whitebeard",en="Mountaineer Gretchen",f=40}
t[98323]={n="Secure the Mountain",l=8,m=4,x=580,t=3,v=114,r=4294967373,p={98319},g={0,-5752,-370},e={0,-5644,-499},gn="Mountaineer Gretchen",en="Senir Whitebeard",f=40}
t[98325]={n="Blood and Thunder",l=60,m=55,x=11220,t=3,v=1726,r=8589934770,g={0,-6678,-2224},e={0,-6678,-2224},gn="Warlord Goretooth",f=40}
t[98326]={n="Frosthowl",l=9,m=5,x=673,t=3,v=106,r=4294967373,g={0,-5343,249},e={0,-5343,249},o={0,-5479,-133},gn="Gretta Ganter",f=8}
t[98338]={n="REUSE ME",l=33,m=30,x=4210,t=2,v=648,p={79360},ex={79364},f=40}
t[98340]={n="The Great Cat Spirit",l=20,m=20,x=1980,t=2,v=431,r=8589934624,c=1024,ex={98393},g={1,-1039,-282},e={1,8020,-2679},gn="Turak Runetotem",en="Dendrite Starblaze",f=172}
t[98341]={n="The Great Windborne Cat Spirit",l=20,m=20,x=1980,t=2,v=514,r=12884901888,p={98340,98393},ex={98394,98405},g={1,8020,-2679},e={1,7362,-2395},gn="Dendrite Starblaze",en="Avatar of Saeyleenan",f=40}
t[98342]={n="The Great Cat Spirit",l=20,m=20,x=1980,t=2,v=319,r=32,c=1024,p={98405},ex={98396,98404},g={1,7355,-2729},e={1,7355,-2729},o={1,7473,-3089},gn="Great Cat Spirit",f=140}
t[98362]={n="To Thunder Bluff",l=20,m=20,x=1980,t=4,v=143,r=8589934624,p={98731,98738,98739},ex={98397},g={1,8020,-2679},e={1,-1039,-282},gn="Dendrite Starblaze",en="Turak Runetotem",f=168}
t[98372]={n="An Unfortunate End",l=60,m=1,x=11220,t=3,v=1726,g={0,-10336,269},e={0,-10336,269},ga={{0,-10336,269,"Night Watch Guard"},{0,-11023,245,"Night Watch Guard"},{0,-10930,23,"Night Watch Guard"}},ea={{0,-10336,269,"Night Watch Guard"},{0,-11023,245,"Night Watch Guard"},{0,-10930,23,"Night Watch Guard"}},gn="Night Watch Guard",f=40}
t[98386]={n="Alther's Mill",l=21,m=15,x=2125,t=4,v=201,r=4294967373,c=8,p={89},g={0,-9279,-2269},e={0,-9279,-2269},o={0,-9175,-2711,0,-9191,-2795,0,-9111,-2714},gn="Foreman Oslow",f=12}
t[98387]={n="Blackrock Blockade",l=21,m=18,x=2125,t=3,v=324,r=4294967373,g={0,-9284,-2298},e={0,-9284,-2298},o={0,-9751,-3183,0,-9686,-3185,0,-9552,-3263},gn="Marshal Marris",f=8}
t[98389]={n="A Light in the Darkness",l=4,m=2,x=360,t=2,v=150,r=16,c=2,p={376},g={0,1837,1628},e={0,1837,1628},o={0,2045,1831,0,2021,1926},gn="Aramis Hammerhand",f=148}
t[98391]={n="The Sisterhood of Elune",l=10,m=5,x=770,t=2,v=163,r=4294967373,c=16,ex={2518},g={1,9905,985},e={1,9915,2632},gn="Laurna Morninglight",en="Sister Aquinne",f=44}
t[98392]={n="Darkness in the Glade",l=12,m=6,x=976,t=4,v=99,r=4294967373,p={937},g={1,10665,1864},e={1,10665,1864},o={1,10498,2032,1,10606,2124,1,10884,2073},gn="Sentinel Arynia Cloudsbreak",f=8}
t[98393]={n="The Great Cat Spirit",l=20,m=20,x=1980,t=1,v=697,r=4294967304,c=1024,ex={98340},g={1,10179,2564},e={1,8020,-2679},gn="Mathrengyl Bearwalker",en="Dendrite Starblaze",f=172}
t[98394]={n="The Great Cat Spirit",l=20,m=20,x=1980,t=2,v=514,r=8,c=1024,p={98340,98393},ex={98341,98405},g={1,8020,-2679},e={1,7355,-2729},gn="Dendrite Starblaze",en="Great Cat Spirit",f=172}
t[98396]={n="The Great Cat Spirit",l=20,m=20,x=1980,t=2,v=319,r=8,c=1024,p={98394},ex={98342,98404},g={1,7355,-2729},e={1,7355,-2729},o={1,7473,-3089},gn="Great Cat Spirit",f=140}
t[98397]={n="To Darnassus",l=20,m=20,x=1980,t=3,v=230,r=4294967304,p={98731,98738,98739},ex={98362},g={1,8020,-2679},e={1,10179,2564},gn="Dendrite Starblaze",en="Mathrengyl Bearwalker",f=168}
t[98398]={n="The Oracle Tree",l=12,m=6,x=976,t=3,v=200,r=4294967373,p={98392},g={1,10665,1864},e={1,10677,1931},gn="Sentinel Arynia Cloudsbreak",en="Oracle Tree Bark",f=40}
t[98403]={n="Twisted Hatred",l=12,m=4,x=976,t=4,v=109,r=4294967373,p={932},g={1,9899,985},e={1,9899,985},o={1,10370,1254,1,10134,1365,1,10296,1197},gn="Tallonkai Swiftroot",f=8}
t[98404]={n="The Great Windborne Cat Spirit",l=20,m=20,x=1980,t=3,v=293,r=12884901888,p={98341},ex={98342,98396},g={1,7362,-2395},e={1,7362,-2395},o={1,7473,-3089},gn="Avatar of Saeyleenan",f=8}
t[98405]={n="The Great Cat Spirit",l=20,m=20,x=1980,t=2,v=514,r=32,c=1024,p={98340,98393},ex={98341,98394},g={1,8020,-2679},e={1,7355,-2729},gn="Dendrite Starblaze",en="Great Cat Spirit",f=172}
t[98407]={n="Show of Force",l=17,m=11,x=1570,t=3,v=261,r=4294967373,p={244},g={0,-9444,-2238},e={0,-9444,-2238},o={0,-9740,-2213,0,-9538,-1898,0,-9506,-1932},gn="Deputy Feldon",f=8}
t[98417]={n="Vengeful Trail",l=28,m=23,x=3264,t=2,v=774,r=4294967373,g={1,2909,-3271},e={1,2909,-3271},o={1,2770,-2977},gn="Maseara Autumnmoon",f=8}
t[98418]={n="Shared Fury",l=30,m=23,x=3630,t=3,v=308,r=4294967373,p={98417},g={1,2909,-3271},e={1,2909,-3271},o={1,2928,-2818,1,3037,-2809,1,2860,-2827},gn="Maseara Autumnmoon",f=8}
t[98423]={n="The Treaty of Understanding",l=16,m=9,x=1443,t=3,v=222,r=4294967373,e={0,-4866,-1023},en="King Magni Bronzebeard",si="Treaty of Understanding",f=40}
t[98424]={n="Fizsprocket's Notes",l=10,m=5,x=770,t=4,v=72,r=8589934770,e={1,-2313,-617},ea={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},o={1,-1655,-1139,1,-1674,-1318},en="Morin Cloudstalker",si="Mulgore Expansion Plans",f=8}
t[98426]={n="REUSEME",l=38,m=36,x=5266,t=2,v=810,r=8589934770,f=40}
t[98427]={n="Ceasing Operations",l=12,m=5,x=976,t=4,v=125,r=8589934770,p={98424},g={1,-2313,-617},e={1,-2313,-617},ga={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},ea={{1,-2313,-617,"Morin Cloudstalker"},{1,-2370,-891,"Morin Cloudstalker"}},o={1,-1489,-1016},gn="Morin Cloudstalker",f=8}
t[98430]={n="The Longwalkers",l=8,m=1,x=580,t=2,v=173,r=8589934770,g={1,-2437,442},e={1,-1210,-113},o={1,-2383,190},gn="Perith Stormhoof",en="Cairne Bloodhoof",f=8}
t[98435]={n="Thunderhorn's Report",l=10,m=4,x=770,t=3,v=118,r=8589934770,p={760},g={1,-2341,-445},e={1,-1049,-304},gn="Mull Thunderhorn",en="Arch Druid Hamuul Runetotem",f=40}
t[98459]={n="A Lack of Virtue",l=21,m=18,x=2125,t=3,v=327,r=4294967373,g={0,-1017,-572},e={0,-3769,-777},gn="Tom \"Half-fish\" Wilson",en="Bart Tidewater",f=40}
t[98461]={n="Unrequited Love",l=21,m=18,x=2125,t=3,v=398,r=4294967373,g={1,6506,489},e={0,-3586,-865},gn="Archaeologist Hollee",en="Tarrel Rockweaver",f=40}
t[98462]={n="Shroud of the Winter Wilds",l=60,m=55,x=11220,t=4,v=1279,p={92859},g={1,6745,-4630},e={1,6745,-4630},o={1,7517,-4613,1,5940,-4738,1,5698,-4618},gn="Evie Whirlbrew",f=8}
t[98463]={n="Talk of the Town",l=33,m=28,x=4210,t=4,v=239,r=4294967373,g={0,-849,-583},e={0,-14452,495},gn="Barkeep Kelly",en="Nixxrax Fillamug",f=40}
t[98476]={n="More Unstable Magic",l=58,m=48,x=10590,t=3,v=5295,r=8589934770,p={98477},g={1,-665,418},e={1,-665,418},gn="Nuara Tremorhoof",f=8}
t[98477]={n="Unstable Magic",l=60,m=48,x=11220,t=2,v=7728,r=8589934770,g={1,-665,418},e={1,-665,418},gn="Nuara Tremorhoof",f=8}
t[98512]={n="Al'Aketh Assassins",l=11,m=6,x=871,t=2,v=273,g={2991,2690,1072},e={2991,2690,1072},o={2991,2697,1138,2991,2705,1220,2991,2786,1144},gn="Fendaal Windstone",f=8}
t[98517]={n="Call of Fire",l=10,m=10,x=770,t=2,v=195,r=8589934592,c=64,g={1,307,-4840},e={2991,2045,988},ga={{1,307,-4840,"Swart"},{1,1934,-4225,"Kardris Dreamseeker"},{1,-981,287,"Beram Skychaser"}},gn="Swart",en="Sessaria Skystride",f=44}
t[98529]={n="Junkboxes Needed",l=60,m=50,x=11220,t=3,v=1726,g={0,1,-1581},e={0,1,-1581},gn="Fahrad",f=40}
t[98545]={n="Leonid's Letter",l=12,m=10,x=976,t=3,v=150,r=18,p={96896},g={0,2491,2039},e={0,1575,202},gn="Leonid Barthalomew the Revered",en="Glix Xizzix",f=168}
t[98574]={n="Hallowed Memorandum",l=1,m=1,x=57,t=4,v=9,r=64,p={179},g={0,-6215,328},e={0,-6057,394},gn="Sten Stoutarm",en="Branstock Khalder",f=168}
t[98575]={n="Tainted Tablet",l=1,m=1,x=57,t=4,v=9,r=128,p={788},g={1,-600,-4186},e={1,-607,-4112},gn="Gornek",en="Nartok",f=168}
t[98576]={n="Glyphic Parchment",l=1,m=1,x=57,t=4,v=9,r=2,p={788},g={1,-600,-4186},e={1,-625,-4210},gn="Gornek",en="Mai'ah",f=168}
t[98581]={n="Archaic Rune",l=1,m=1,x=57,t=4,v=9,r=4,p={179},g={0,-6215,328},e={0,-6051,384},gn="Sten Stoutarm",en="Teo Hammerstorm",f=168}
t[98601]={n="A Difficult Path",l=1,m=1,x=40,t=4,v=6,r=16,p={364},g={0,1843,1640},e={0,1837,1628},gn="Shadow Priest Sarvis",en="Aramis Hammerhand",f=160}
t[98731]={n="Blessings of the Great Cat Spirit",l=20,m=20,x=1980,t=2,v=548,r=8,p={98396},ex={98738,98739},g={1,7355,-2729},e={1,8020,-2679},gn="Great Cat Spirit",en="Dendrite Starblaze",f=168}
t[98738]={n="Blessings of the Great Windborne Cat Spirit",l=20,m=20,x=1980,t=2,v=548,r=12884901888,p={98404},ex={98731,98739},g={1,7362,-2395},e={1,8020,-2679},gn="Avatar of Saeyleenan",en="Dendrite Starblaze",f=40}
t[98739]={n="Blessings of the Great Cat Spirit",l=20,m=20,x=1980,t=2,v=548,r=32,p={98342},ex={98731,98738},g={1,7355,-2729},e={1,8020,-2679},gn="Great Cat Spirit",en="Dendrite Starblaze",f=168}
t[98815]={n="Highland Hides",l=28,m=24,x=3264,t=5,v=924,r=4294967373,p={484},g={0,-3684,-743},e={0,-3684,-743},gn="James Halloran",f=9}
t[98823]={n="Earthen Echo",l=31,m=24,x=3819,t=3,v=588,r=8589934770,p={95664},g={1,-1088,-225},e={1,-660,424},gn="Bashana Runetotem",en="Muln Earthfury",f=40}
t[98824]={n="Prehistoric Prism",l=31,m=24,x=3819,t=3,v=588,r=4294967373,p={95810},g={0,-3592,-1994},e={0,-4667,-1266},gn="Prospector Whelgar",en="High Explorer Magellas",f=40}
t[98887]={n="Conflict at Darkspear Islands",l=39,m=30,x=5491,t=1,v=2746,r=8589934770,ex={98889,98891,98893},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer",f=8}
t[98889]={n="Conflict at Darkspear Islands",l=49,m=40,x=7977,t=1,v=3988,r=8589934770,ex={98887,98891,98893},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer",f=8}
t[98891]={n="Conflict at Darkspear Islands",l=59,m=50,x=10903,t=3,v=5452,r=8589934770,ex={98887,98889,98893},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer",f=8}
t[98893]={n="Conflict at Darkspear Islands",l=60,m=60,x=11220,t=2,v=5610,r=8589934770,ex={98887,98889,98891},g={1,-1381,-87},e={1,-1381,-87},ga={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},ea={{1,-1381,-87,"Horde Warbringer"},{1,1988,-4812,"Horde Warbringer"},{1,1026,-2111,"Horde Warbringer"},{0,1251,314,"Horde Warbringer"}},gn="Horde Warbringer",f=8}
t[98895]={n="Darkspear Islands Clash",l=39,m=30,x=5491,t=1,v=2746,r=4294967373,ex={98897,98899,98901},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General",f=8}
t[98897]={n="Darkspear Islands Clash",l=49,m=40,x=7977,t=1,v=3988,r=4294967373,ex={98895,98899,98901},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General",f=8}
t[98899]={n="Darkspear Islands Clash",l=59,m=50,x=10903,t=3,v=5452,r=4294967373,ex={98895,98897,98901},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General",f=8}
t[98901]={n="Darkspear Islands Clash",l=60,m=60,x=11220,t=2,v=5610,r=4294967373,ex={98895,98897,98899},g={0,-5050,-1270},e={0,-5050,-1270},ga={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},ea={{0,-5050,-1270,"Alliance Brigadier General"},{0,-8442,312,"Alliance Brigadier General"},{0,-1231,-2510,"Alliance Brigadier General"},{0,-37,-317,"Alliance Brigadier General"}},gn="Alliance Brigadier General",f=8}
t[98903]={n="The Battle for Darkspear Islands!",l=39,m=30,x=5491,t=1,v=2584,r=4294967373,ex={98904,98905},g={1,-2360,-3791},e={1,-2360,-3791},gn="Brelinda McFarry",f=8}
t[98904]={n="The Battle for Darkspear Islands!",l=49,m=40,x=7977,t=1,v=3754,r=4294967373,ex={98903,98905},g={1,-2360,-3791},e={1,-2360,-3791},gn="Brelinda McFarry",f=8}
t[98905]={n="The Battle for Darkspear Islands!",l=60,m=50,x=11220,t=3,v=5280,r=4294967373,ex={98903,98904},g={1,-2360,-3791},e={1,-2360,-3791},gn="Brelinda McFarry",f=8}
t[98906]={n="The Battle for Darkspear Islands!",l=39,m=30,x=5491,t=1,v=2584,r=8589934770,ex={98907,98908},g={1,-745,-3964},e={1,-745,-3964},gn="Nizook Boof",f=8}
t[98907]={n="The Battle for Darkspear Islands!",l=49,m=40,x=7977,t=1,v=3754,r=8589934770,ex={98906,98908},g={1,-745,-3964},e={1,-745,-3964},gn="Nizook Boof",f=8}
t[98908]={n="The Battle for Darkspear Islands!",l=60,m=50,x=11220,t=3,v=5280,r=8589934770,ex={98906,98907},g={1,-745,-3964},e={1,-745,-3964},gn="Nizook Boof",f=8}
t[98910]={n="Darkspear's Basic Care Package",l=39,m=30,x=5491,t=2,v=845,r=8589934770,ex={98911,98912},f=40}
t[98911]={n="Darkspear's Standard Care Package",l=49,m=40,x=7977,t=2,v=1227,r=8589934770,ex={98910,98912},g={1,-725,-3964},e={1,-725,-3964},gn="Creeg Bothunk",f=40}
t[98912]={n="Darkspear's Advanced Care Package",l=60,m=50,x=11220,t=3,v=1726,r=8589934770,ex={98910,98911},f=40}
t[98913]={n="Theramore Basic Care Package",l=39,m=30,x=5491,t=2,v=845,r=4294967373,ex={98914,98915},f=40}
t[98914]={n="Darkspear's Standard Care Package",l=49,m=40,x=7977,t=2,v=1227,r=4294967373,ex={98913,98915},f=40}
t[98915]={n="Darkspear's Advanced Care Package",l=60,m=50,x=11220,t=3,v=1726,r=4294967373,ex={98913,98914},f=40}
t[98919]={n="Conquering the Island",l=60,m=50,x=11220,t=3,v=1726,f=40}
t[99046]={n="The Lost Runner",l=9,m=4,x=673,t=2,v=171,r=4294967373,g={1,9811,963},e={1,10582,1905},gn="Sentinel Kyra Starsong",en="Sentinel Eralya Leafshadow",f=40}
t[99047]={n="Not Dead Yet",l=9,m=4,x=673,t=2,v=170,r=4294967373,p={99046},g={1,10582,1905},e={1,9903,1000},gn="Sentinel Eralya Leafshadow",en="Byancie",f=40}
t[99048]={n="A Missing Hand",l=9,m=8,x=673,t=2,v=175,r=8589934770,g={1,287,-4725},e={1,201,-5061},gn="Orgnil Soulscar",en="Heglan Shadeeye",f=40}
t[99049]={n="Threat from Below",l=9,m=8,x=673,t=4,v=77,r=8589934770,p={99048},g={1,201,-5061},e={1,287,-4725},o={1,278,-5106,1,229,-5140},gn="Heglan Shadeeye",en="Orgnil Soulscar",f=8}
t[99050]={n="The Great Tree Provides",l=10,m=4,x=770,t=3,v=114,r=4294967304,p={99047},g={1,9903,1000},e={1,9903,1000},o={1,9543,1006,1,9436,1118,1,9438,1007},gn="Byancie",f=136}
t[99051]={n="Threat from Below",l=11,m=8,x=871,t=3,v=177,r=8589934770,p={99049},g={1,287,-4725},e={1,287,-4725},o={1,900,-5103,1,771,-5090,1,1005,-5109},gn="Orgnil Soulscar",f=8}
t[99052]={n="Threat from Below",l=11,m=8,x=871,t=4,v=110,r=8589934770,p={99051},g={1,287,-4725},e={1,287,-4725},o={1,1188,-5093},gn="Orgnil Soulscar",f=8}
t[99053]={n="Escaping Ban'ethil",l=10,m=4,x=770,t=2,v=292,r=4294967373,g={1,9832,1539},e={1,9811,963},o={1,10080,1620},gn="Sentinel Lynessa Duskblossom",en="Sentinel Kyra Starsong",f=8}
t[99073]={n="Easing Suffering",l=10,m=4,x=770,t=3,v=118,r=4294967304,p={99050},g={1,9903,1000},e={1,10582,1905},gn="Byancie",en="Sentinel Eralya Leafshadow",f=168}
t[99079]={n="Longwalker Malah",l=9,m=4,x=673,t=2,v=174,r=8589934770,g={1,-2352,-394},e={1,-2326,-1066},gn="Brave Wildrunner",en="Malah Longwind",f=40}
t[99080]={n="Drive Them Out",l=11,m=4,x=871,t=4,v=97,r=8589934770,p={99101},g={1,-2334,-393},e={1,-2334,-393},o={1,-2210,-1240,1,-2227,-1386,1,-2261,-1457},gn="Baine Bloodhoof",f=8}
t[99081]={n="Grim Tidings",l=9,m=4,x=673,t=2,v=175,r=8589934770,p={99079},g={1,-2326,-1066},e={1,-2352,-394},gn="Malah Longwind",en="Brave Wildrunner",f=40}
t[99082]={n="The High Chieftain",l=11,m=4,x=871,t=4,v=134,r=8589934770,p={99080},g={1,-2334,-393},e={1,-1210,-113},gn="Baine Bloodhoof",en="Cairne Bloodhoof",f=40}
t[99101]={n="Our Ancient Enemy",l=9,m=4,x=673,t=2,v=179,r=48,p={99081},g={1,-2352,-394},e={1,-2334,-393},gn="Brave Wildrunner",en="Baine Bloodhoof",f=168}
t[99108]={n="Sparring Match",l=6,m=4,x=409,t=3,v=134,r=8589934770,c=1,g={1,-2348,-496},e={1,-2348,-496},o={1,-2345,-514},gn="Krang Stonehoof",f=12}
t[99123]={n="Lost in the Shadows",l=8,m=4,x=580,t=2,v=282,r=8589934770,g={1,-962,-4411},e={1,-814,-4921},o={1,-987,-4680},gn="Pal'juh",en="Master Vornal",f=8}
t[99127]={n="A Net Disaster",l=7,m=4,x=492,t=2,v=152,r=4294967373,g={0,-9379,-112},e={0,-9379,-112},o={0,-9438,-156,0,-9496,-161,0,-9319,-139},gn="Jason Mathers",f=8}
t[99128]={n="Slimy Menace",l=7,m=4,x=492,t=2,v=182,r=4294967373,p={99127},g={0,-9379,-112},e={0,-9379,-112},o={0,-9504,-412,0,-9524,-286,0,-9442,-410},gn="Jason Mathers",f=8}
t[99129]={n="A Man About a Murloc",l=7,m=4,x=492,t=3,v=118,r=4294967373,p={99128},g={0,-9379,-112},e={0,-9496,73},gn="Jason Mathers",en="Remy \"Two Times\"",f=40}
t[99130]={n="An Enticing Offer",l=7,m=4,x=492,t=4,v=88,r=4294967373,p={99129},g={0,-9496,73},e={0,-9496,73},o={0,-9913,417,0,-10023,205,0,-9922,92},gn="Remy \"Two Times\"",f=8}
t[99131]={n="Baited for Success",l=7,m=4,x=492,t=4,v=76,r=4294967373,p={99130},g={0,-9496,73},e={0,-9379,-112},gn="Remy \"Two Times\"",en="Jason Mathers",f=40}
t[99134]={n="Discipline",l=6,m=4,x=410,t=4,v=11,r=8589934770,g={0,2278,296},e={0,2278,296},o={0,2271,290,0,2286,385},gn="Executor Zygand"}
t[99141]={n="Patience",l=6,m=4,x=410,t=4,v=41,r=8589934770,g={0,2278,296},e={0,2278,296},o={0,2286,399,0,2256,498,0,2027,87},gn="Executor Zygand"}
t[99142]={n="Tomb Weed",l=11,m=5,x=875,t=4,v=115,r=8589934770,p={5482},g={0,2366,438},e={0,2366,438},o={0,1989,-408,0,1999,-339,0,2010,-485},gn="Junior Apothecary Holland"}
t[99143]={n="Bottles and Baubles",l=7,m=4,x=492,t=4,v=84,r=4294967373,g={0,-9382,-117},e={0,-9382,-117},o={0,-9470,-426,0,-9495,-428,0,-9486,-346},gn="Lee Brown",f=8}
t[99144]={n="Seeking Refuge",l=7,m=5,x=625,t=2,v=202,r=18,g={0,2443,1587},e={0,2250,313},o={0,2367,1271},gn="Bareth Dawnstone",en="Shari Stilwell",f=128}
t[99152]={n="As Above, So Below",l=12,m=10,x=976,t=4,v=135,r=8589934770,c=2,p={96896},g={0,2416,2039},e={0,2416,2039},o={0,1856,2590,0,1851,2486,0,1959,2609},gn="Hilda the Breaker",f=12}
t[99153]={n="The One That Got Away",l=12,m=10,x=976,t=4,v=129,r=8589934770,p={96896},g={0,2437,2121},e={0,2437,2121},o={0,1747,2595},gn="Ephram Barbaro",f=8}
t[99156]={n="Rear Guard Patrol",l=13,m=6,x=1086,t=2,v=261,r=18,p={356},g={0,2022,74},e={0,2022,74},o={0,2474,-666,0,2465,-765,0,2577,-674},gn="Deathguard Linnea",f=136}
t[99158]={n="Dawn in the Mountains",l=8,m=5,x=580,t=2,v=159,r=4294967373,c=16,g={0,-5591,-530},e={0,-5351,-1041},gn="Maxan Anvol",en="Father Gavin",f=44}
t[99159]={n="Finding Warmth",l=8,m=5,x=580,t=2,v=194,r=4294967373,p={99158},g={0,-5351,-1041},e={0,-5351,-1041},o={0,-5692,-1035,0,-5559,-747,0,-5590,-1018},gn="Father Gavin",f=8}
t[99160]={n="Rime's Wrath",l=8,m=5,x=580,t=2,v=263,r=4294967373,p={99159},g={0,-5351,-1041},e={0,-5351,-1041},o={0,-5344,-903,0,-5330,-788,0,-5342,-1011},gn="Father Gavin",f=8}
t[99161]={n="Rime's Wrath",l=8,m=5,x=580,t=3,v=107,r=4294967373,p={99160},g={0,-5351,-1041},e={0,-5351,-1041},o={0,-5259,-1069},gn="Father Gavin",f=8}
t[99162]={n="Treacherous Cold",l=8,m=5,x=580,t=4,v=38,r=4294967373,p={99159},g={0,-5351,-1041},e={0,-5351,-1041},o={0,-5322,-764,0,-5522,-1148,0,-5808,-818},gn="Father Gavin",f=8}
t[99187]={n="The Reliquary of Tyr",l=58,m=50,x=10590,t=5,v=2997,r=8589934770,g={0,1801,2238},e={0,1801,2238},gn="Knight of Mourning",f=9}
t[99191]={n="A Donation of Wool",l=60,m=12,x=11220,t=4,v=1085,r=4294967373,g={0,421,459},e={0,421,459},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Belanaa Windveil",f=8}
t[99192]={n="A Donation of Silk",l=60,m=26,x=11220,t=4,v=837,r=4294967373,g={0,421,459},e={0,421,459},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Belanaa Windveil",f=8}
t[99193]={n="A Donation of Mageweave",l=60,m=40,x=11220,t=4,v=951,r=4294967373,g={0,421,459},e={0,421,459},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Belanaa Windveil",f=8}
t[99194]={n="A Donation of Runecloth",l=60,m=50,x=11220,t=5,v=1119,r=4294967373,pg={99191,99192,99193},g={0,421,459},e={0,421,459},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Belanaa Windveil",f=9}
t[99196]={n="A Donation of Wool",l=60,m=12,x=11220,t=4,v=1549,r=8589934770,g={1,-652,374},e={1,-652,374},o={0,-10499,-1155,0,-3906,-609,0,-5350,-2981},gn="Oura Stormspinner",f=8}
t[99197]={n="A Donation of Silk",l=60,m=26,x=11220,t=4,v=1567,r=8589934770,g={1,-652,374},e={1,-652,374},o={0,-8710,-2820,0,-8595,-2932,0,-8797,-2849},gn="Oura Stormspinner",f=8}
t[99198]={n="A Donation of Mageweave",l=60,m=40,x=11220,t=4,v=1567,r=8589934770,g={1,-652,374},e={1,-652,374},o={0,1990,-4509,0,2090,-4518,0,2080,-4593},gn="Oura Stormspinner",f=8}
t[99199]={n="A Donation of Runecloth",l=60,m=50,x=11220,t=5,v=3052,r=4294967373,pg={99196,99197,99198},g={1,-652,374},e={1,-652,374},o={0,-8437,327,1,-1218,-125,1,-1209,-78},gn="Oura Stormspinner",f=9}
t[99201]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3730,r=128,g={1,-853,-4885},e={1,-858,-4883},o={1,-853,-4885},gn="Xar'Ti",en="Zjolnir",f=136}
t[99202]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3724,r=32,g={1,-2276,-400},e={1,-2280,-392},o={1,-2276,-400},gn="Kar Stormsinger",en="Harb Clawhoof",f=136}
t[99203]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3740,r=12884901888,g={2991,1941,1239},e={2991,1941,1239},o={2991,1941,1239},gn="Genn Fairweather",f=8}
t[99204]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3726,r=2,g={1,2151,-4654},e={1,2159,-4654},o={1,2151,-4654},gn="Kildar",en="Ogunaro Wolfrunner",f=136}
t[99205]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3730,r=8,g={1,10126,2529},e={1,10130,2533},o={1,10126,2529},gn="Jartsam",en="Lelanai",f=136}
t[99206]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3713,r=1,g={0,-9441,-1391},e={0,-9455,-1385},o={0,-9441,-1391},gn="Randal Hunter",en="Katie Hunter",f=136}
t[99207]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3731,r=64,g={0,-5457,-618},e={0,-5452,-617},o={0,-5457,-618},gn="Binjy Featherwhistle",en="Milli Featherwhistle",f=136}
t[99208]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3721,r=16,g={0,2254,318},e={0,2250,328},o={0,2254,318},gn="Velma Warnam",en="Zachariah Post",f=136}
t[99209]={n="Swift as the Wind",l=60,m=60,x=11220,t=3,v=3690,r=4,g={0,-5522,-1347},e={0,-5537,-1324},o={0,-5522,-1340},gn="Ultham Ironhorn",en="Veron Amberstill",f=136}
t[99210]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1387,r=4,g={0,-5537,-1324},e={0,-5537,-1324},o={0,-5533,-1355},gn="Veron Amberstill",f=136}
t[99211]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1402,r=16,g={0,2250,328},e={0,2250,328},o={0,2251,330},gn="Zachariah Post",f=136}
t[99212]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1402,r=64,g={0,-5452,-617},e={0,-5452,-617},o={0,-5451,-616},gn="Milli Featherwhistle",f=136}
t[99213]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1393,r=1,g={0,-9455,-1385},e={0,-9455,-1385},o={0,-9446,-1401},gn="Katie Hunter",f=136}
t[99214]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1401,r=8,g={1,10130,2533},e={1,10130,2533},o={1,10127,2534},gn="Lelanai",f=136}
t[99215]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1401,r=2,g={1,2159,-4654},e={1,2159,-4654},o={1,2158,-4651,1,2162,-4651},gn="Ogunaro Wolfrunner",f=136}
t[99216]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1388,r=12884901888,g={2991,1941,1239},e={2991,1941,1239},o={2991,1967,1224},gn="Genn Fairweather",f=8}
t[99217]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1401,r=32,g={1,-2280,-392},e={1,-2280,-392},o={1,-2282,-391},gn="Harb Clawhoof",f=136}
t[99218]={n="An Epic Ride",l=60,m=60,x=11220,t=4,v=1399,r=128,g={1,-858,-4883},e={1,-858,-4883},o={1,-851,-4881},gn="Zjolnir",f=136}
t[99233]={n="Brawl at the Maul",l=60,m=55,x=11220,t=3,v=1726,e={1,-3763,1135},en="Griniblix the Spectator",f=40}
t[99234]={n="Brawl at the Maul",l=60,m=55,x=11220,t=3,v=1726,f=40}
t[99257]={n="A Heart of Crystal",l=43,m=35,x=6432,t=5,v=1329,p={93394},g={1,-2969,1086},e={1,-2969,1086},o={1,-2369,1130,1,-2201,508,1,-2406,1062},gn="Historian Biraxas",f=9}
t[99258]={n="Mana Mania",l=43,m=35,x=6432,t=5,v=1286,p={99257},g={1,-2969,1086},e={1,-2969,1086},gn="Historian Biraxas",f=11}
t[99260]={n="Fillion's Mission",l=10,m=5,x=770,t=2,v=233,r=4294967373,p={92850},g={2991,1993,549},e={2991,1993,527},gn="Fillion Flamebreeze",en="Elaadrin Evengale",f=40}
t[99267]={n="An Unfortunate End",l=60,m=1,x=11220,t=3,v=1726,r=4294967373,g={0,-10336,269},e={0,-10336,269},ga={{0,-10336,269,"Night Watch Guard"},{0,-11023,245,"Night Watch Guard"},{0,-10930,23,"Night Watch Guard"}},ea={{0,-10336,269,"Night Watch Guard"},{0,-11023,245,"Night Watch Guard"},{0,-10930,23,"Night Watch Guard"}},gn="Night Watch Guard",f=40}
t[99326]={n="Your First Horse",l=40,m=40,x=5720,t=3,v=684,r=1,ex={95511,96982,96989,96994,96996,96997,97017,97045,97046,97171,97446,98166},g={0,-784,-603},o={0,-782,-606},gn="Merideth Carlson",f=136}
t[99411]={n="Kyle's Gone Missing!",l=7,m=5,x=492,t=2,v=137,r=8589934770,g={1,-2096,-432},e={1,-2096,-432},o={1,-2289,-370},gn="Ahab Wheathoof",f=8}
t[99435]={n="The Great Masquerade",l=60,m=50,x=11220,t=3,v=1726,r=4294967373,p={6402},ex={6403},g={0,-9042,434},e={0,-8440,329},gn="Squire Rowe",en="Highlord Bolvar Fordragon",f=40}
t[99670]={n="Return to Jereman",l=60,m=54,x=11220,t=3,v=1726,g={1,5133,-3312},e={1,5258,-2354},gn="Tiala Whitemane",en="Jereman",f=40}
end)()
