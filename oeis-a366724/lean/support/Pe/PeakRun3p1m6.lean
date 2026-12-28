import PeakPage3p1
namespace A366724.Peak

def hitsPeakRun3p1m6 : Ark.Hits := [
  (146361,-192,3),(144820,-191,3),(141762,-189,3),(140245,-188,3),(137235,-186,3),
  (135742,-185,3),(132780,-183,3),(131311,-182,3),(128397,-180,3),(126952,-179,3),
  (124086,-177,3),(122665,-176,3),(119847,-174,3),(118450,-173,3),(115680,-171,3),
  (114307,-170,3),(111585,-168,3),(110236,-167,3),(107562,-165,3),(106237,-164,3),
  (103611,-162,3),(102310,-161,3),(99732,-159,3),(98455,-158,3),(95925,-156,3),
  (94672,-155,3),(92190,-153,3),(90961,-152,3),(88527,-150,3),(87322,-149,3),
  (84936,-147,3),(83755,-146,3),(81417,-144,3),(80260,-143,3),(77970,-141,3),
  (76837,-140,3),(74595,-138,3),(73486,-137,3),(71292,-135,3),(70207,-134,3),
  (68061,-132,3),(67000,-131,3),(64902,-129,3),(63865,-128,3),(61815,-126,3),
  (60802,-125,3),(58800,-123,3),(57811,-122,3),(55857,-120,3),(54892,-119,3),
  (52986,-117,3),(52045,-116,3),(50187,-114,3),(49270,-113,3),(47460,-111,3),
  (46567,-110,3),(44805,-108,3),(43936,-107,3),(42222,-105,3),(41377,-104,3),
  (39711,-102,3),(38890,-101,3),(37272,-99,3),(36475,-98,3),(34905,-96,3),
  (34132,-95,3),(32610,-93,3),(31861,-92,3),(30387,-90,3),(29662,-89,3),
  (28236,-87,3),(27535,-86,3),(26157,-84,3),(25480,-83,3),(24150,-81,3),
  (23497,-80,3),(22215,-78,3),(21586,-77,3),(20352,-75,3),(19747,-74,3),
  (18561,-72,3),(17980,-71,3),(16842,-69,3),(16285,-68,3),(15195,-66,3),
  (14662,-65,3),(13620,-63,3),(13111,-62,3),(12117,-60,3),(11632,-59,3),
  (10686,-57,3),(10225,-56,3),(9327,-54,3),(8890,-53,3),(8040,-51,3),
  (7627,-50,3),(6825,-48,3),(6436,-47,3),(4127575,-47,3),(5682,-45,3),
  (5317,-44,3),(4611,-42,3),(4270,-41,3),(3612,-39,3),(3295,-38,3),
  (2685,-36,3),(2392,-35,3),(1830,-33,3),(1561,-32,3),(1047,-30,3),
  (802,-29,3),(336,-27,3),(115,-26,3),(-303,-24,3),(-500,-23,3),
  (-870,-21,3),(-1043,-20,3),(-1365,-18,3),(-1514,-17,3),(-1788,-15,3),
  (-1913,-14,3),(-2139,-12,3),(-2240,-11,3),(-2418,-9,3),(-2495,-8,3),
  (-2625,-6,3),(-2678,-5,3),(-2760,-3,3),(-2789,-2,3),(-2823,0,3),
  (-2828,1,3),(-2814,3,3),(-2795,4,3),(-2733,6,3),(-2690,7,3),
  (-2580,9,3),(-2513,10,3),(-2355,12,3),(-2264,13,3),(-2058,15,3),
  (-1943,16,3),(-1689,18,3),(-1550,19,3),(-1248,21,3),(-1085,22,3),
  (-735,24,3),(-548,25,3),(-150,27,3),(61,28,3),(507,30,3),
  (742,31,3),(1236,33,3),(1495,34,3),(2037,36,3),(2320,37,3),
  (2910,39,3),(3217,40,3),(3855,42,3),(4186,43,3),(4872,45,3),
  (5227,46,3),(5961,48,3),(6340,49,3),(7122,51,3),(7525,52,3),
  (8355,54,3),(8782,55,3),(9660,57,3),(10111,58,3),(11037,60,3),
  (11512,61,3),(12486,63,3),(12985,64,3),(14007,66,3),(14530,67,3),
  (15600,69,3),(16147,70,3),(17265,72,3),(17836,73,3),(19002,75,3),
  (19597,76,3),(20811,78,3),(21430,79,3),(22692,81,3),(23335,82,3),
  (24645,84,3),(25312,85,3),(26670,87,3),(27361,88,3),(28767,90,3),
  (29482,91,3),(30936,93,3),(31675,94,3),(33177,96,3),(33940,97,3),
  (35490,99,3),(36277,100,3),(37875,102,3),(38686,103,3),(40332,105,3),
  (41167,106,3),(42861,108,3),(43720,109,3),(45462,111,3),(46345,112,3),
  (48135,114,3),(49042,115,3),(50880,117,3),(51811,118,3),(53697,120,3),
  (54652,121,3),(56586,123,3),(57565,124,3),(59547,126,3),(60550,127,3),
  (62580,129,3),(63607,130,3),(65685,132,3),(66736,133,3),(68862,135,3),
  (69937,136,3),(72111,138,3),(73210,139,3),(75432,141,3),(76555,142,3),
  (78825,144,3),(79972,145,3),(82290,147,3),(83461,148,3),(85827,150,3),
  (87022,151,3),(89436,153,3),(90655,154,3),(93117,156,3),(94360,157,3),
  (96870,159,3),(98137,160,3),(100695,162,3),(101986,163,3),(104592,165,3),
  (105907,166,3),(108561,168,3),(109900,169,3),(112602,171,3),(113965,172,3),
  (116715,174,3),(118102,175,3),(120900,177,3),(122311,178,3),(125157,180,3),
  (126592,181,3),(129486,183,3),(130945,184,3)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j0 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-192) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j1 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-165) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j2 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-138) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j3 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-111) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j4 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-84) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j5 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-57) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j6 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-30) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j7 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) (-3) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j8 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) 24 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j9 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) 51 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j10 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) 78 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j11 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) 105 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j12 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) 132 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m6j13 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m6 stored3p1) 159 27=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun3p1m6j0
#print axioms A366724.Peak.checkedPeakRun3p1m6j1
#print axioms A366724.Peak.checkedPeakRun3p1m6j2
#print axioms A366724.Peak.checkedPeakRun3p1m6j3
#print axioms A366724.Peak.checkedPeakRun3p1m6j4
#print axioms A366724.Peak.checkedPeakRun3p1m6j5
#print axioms A366724.Peak.checkedPeakRun3p1m6j6
#print axioms A366724.Peak.checkedPeakRun3p1m6j7
#print axioms A366724.Peak.checkedPeakRun3p1m6j8
#print axioms A366724.Peak.checkedPeakRun3p1m6j9
#print axioms A366724.Peak.checkedPeakRun3p1m6j10
#print axioms A366724.Peak.checkedPeakRun3p1m6j11
#print axioms A366724.Peak.checkedPeakRun3p1m6j12
#print axioms A366724.Peak.checkedPeakRun3p1m6j13
