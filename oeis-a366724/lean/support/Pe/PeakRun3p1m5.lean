import PeakPage3p1
namespace A366724.Peak

def hitsPeakRun3p1m5 : Ark.Hits := [
  (1181460,-543,3),(5411226,-543,3),(1177111,-542,3),(1168437,-540,3),(1164112,-539,3),
  (1155486,-537,3),(1151185,-536,3),(1142607,-534,3),(1138330,-533,3),(1129800,-531,3),
  (1125547,-530,3),(1117065,-528,3),(1112836,-527,3),(1104402,-525,3),(1100197,-524,3),
  (1091811,-522,3),(1087630,-521,3),(1079292,-519,3),(1075135,-518,3),(1066845,-516,3),
  (1062712,-515,3),(1054470,-513,3),(1050361,-512,3),(1042167,-510,3),(1038082,-509,3),
  (1029936,-507,3),(1025875,-506,3),(1017777,-504,3),(1013740,-503,3),(1005690,-501,3),
  (1001677,-500,3),(993675,-498,3),(989686,-497,3),(981732,-495,3),(977767,-494,3),
  (969861,-492,3),(965920,-491,3),(958062,-489,3),(954145,-488,3),(946335,-486,3),
  (942442,-485,3),(934680,-483,3),(930811,-482,3),(923097,-480,3),(919252,-479,3),
  (911586,-477,3),(907765,-476,3),(900147,-474,3),(896350,-473,3),(888780,-471,3),
  (885007,-470,3),(877485,-468,3),(873736,-467,3),(866262,-465,3),(862537,-464,3),
  (855111,-462,3),(851410,-461,3),(844032,-459,3),(840355,-458,3),(833025,-456,3),
  (829372,-455,3),(822090,-453,3),(818461,-452,3),(811227,-450,3),(807622,-449,3),
  (800436,-447,3),(796855,-446,3),(789717,-444,3),(786160,-443,3),(779070,-441,3),
  (775537,-440,3),(768495,-438,3),(764986,-437,3),(757992,-435,3),(754507,-434,3),
  (747561,-432,3),(744100,-431,3),(737202,-429,3),(733765,-428,3),(726915,-426,3),
  (723502,-425,3),(716700,-423,3),(713311,-422,3),(706557,-420,3),(703192,-419,3),
  (696486,-417,3),(693145,-416,3),(686487,-414,3),(683170,-413,3),(676560,-411,3),
  (673267,-410,3),(666705,-408,3),(663436,-407,3),(656922,-405,3),(653677,-404,3),
  (647211,-402,3),(643990,-401,3),(637572,-399,3),(634375,-398,3),(628005,-396,3),
  (624832,-395,3),(618510,-393,3),(615361,-392,3),(609087,-390,3),(605962,-389,3),
  (599736,-387,3),(596635,-386,3),(590457,-384,3),(587380,-383,3),(581250,-381,3),
  (578197,-380,3),(572115,-378,3),(569086,-377,3),(563052,-375,3),(560047,-374,3),
  (554061,-372,3),(551080,-371,3),(545142,-369,3),(542185,-368,3),(536295,-366,3),
  (533362,-365,3),(527520,-363,3),(524611,-362,3),(518817,-360,3),(515932,-359,3),
  (510186,-357,3),(507325,-356,3),(501627,-354,3),(498790,-353,3),(493140,-351,3),
  (490327,-350,3),(484725,-348,3),(481936,-347,3),(476382,-345,3),(473617,-344,3),
  (468111,-342,3),(465370,-341,3),(459912,-339,3),(457195,-338,3),(451785,-336,3),
  (449092,-335,3),(443730,-333,3),(441061,-332,3),(435747,-330,3),(433102,-329,3),
  (427836,-327,3),(425215,-326,3),(419997,-324,3),(417400,-323,3),(412230,-321,3),
  (409657,-320,3),(404535,-318,3),(401986,-317,3),(396912,-315,3),(394387,-314,3),
  (389361,-312,3),(386860,-311,3),(381882,-309,3),(379405,-308,3),(374475,-306,3),
  (372022,-305,3),(367140,-303,3),(364711,-302,3),(359877,-300,3),(357472,-299,3),
  (352686,-297,3),(350305,-296,3),(345567,-294,3),(343210,-293,3),(338520,-291,3),
  (336187,-290,3),(331545,-288,3),(329236,-287,3),(324642,-285,3),(322357,-284,3),
  (317811,-282,3),(315550,-281,3),(311052,-279,3),(308815,-278,3),(304365,-276,3),
  (302152,-275,3),(297750,-273,3),(295561,-272,3),(-1603942,-271,3),(291207,-270,3),
  (289042,-269,3),(284736,-267,3),(282595,-266,3),(278337,-264,3),(276220,-263,3),
  (272010,-261,3),(269917,-260,3),(265755,-258,3),(263686,-257,3),(259572,-255,3),
  (-1067849,-254,3),(257527,-254,3),(253461,-252,3),(251440,-251,3),(247422,-249,3),
  (245425,-248,3),(241455,-246,3),(239482,-245,3),(235560,-243,3),(233611,-242,3),
  (229737,-240,3),(227812,-239,3),(223986,-237,3),(222085,-236,3),(218307,-234,3),
  (216430,-233,3),(212700,-231,3),(210847,-230,3),(207165,-228,3),(205336,-227,3),
  (201702,-225,3),(199897,-224,3),(196311,-222,3),(194530,-221,3),(190992,-219,3),
  (189235,-218,3),(185745,-216,3),(184012,-215,3),(180570,-213,3),(178861,-212,3),
  (175467,-210,3),(173782,-209,3),(170436,-207,3),(168775,-206,3),(165477,-204,3),
  (163840,-203,3),(160590,-201,3),(158977,-200,3),(155775,-198,3),(154186,-197,3),
  (151032,-195,3),(149467,-194,3)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j0 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-543) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j1 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-516) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j2 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-489) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j3 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-462) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j4 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-435) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j5 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-408) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j6 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-381) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j7 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-354) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j8 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-327) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j9 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-300) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j10 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-273) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j11 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-246) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m5j12 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m5 stored3p1) (-219) 27=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun3p1m5j0
#print axioms A366724.Peak.checkedPeakRun3p1m5j1
#print axioms A366724.Peak.checkedPeakRun3p1m5j2
#print axioms A366724.Peak.checkedPeakRun3p1m5j3
#print axioms A366724.Peak.checkedPeakRun3p1m5j4
#print axioms A366724.Peak.checkedPeakRun3p1m5j5
#print axioms A366724.Peak.checkedPeakRun3p1m5j6
#print axioms A366724.Peak.checkedPeakRun3p1m5j7
#print axioms A366724.Peak.checkedPeakRun3p1m5j8
#print axioms A366724.Peak.checkedPeakRun3p1m5j9
#print axioms A366724.Peak.checkedPeakRun3p1m5j10
#print axioms A366724.Peak.checkedPeakRun3p1m5j11
#print axioms A366724.Peak.checkedPeakRun3p1m5j12
