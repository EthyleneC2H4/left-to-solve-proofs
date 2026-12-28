import PeakPage12p1
namespace A366724.Peak

def hitsPeakRun12p1m16 : Ark.Hits := [
  (48468,-240,12),(37492,-239,12),(47980,-239,12),(46528,-236,12),(44148,-231,12),
  (42744,-228,12),(36064,-227,12),(42280,-227,12),(40900,-224,12),(38640,-219,12),
  (37308,-216,12),(34708,-215,12),(36868,-215,12),(35560,-212,12),(33420,-207,12),
  (32160,-204,12),(31744,-203,12),(33424,-203,12),(30508,-200,12),(28488,-195,12),
  (27300,-192,12),(26908,-191,12),(32212,-191,12),(25744,-188,12),(23844,-183,12),
  (22728,-180,12),(22360,-179,12),(31072,-179,12),(21268,-176,12),(19488,-171,12),
  (18444,-168,12),(18100,-167,12),(30004,-167,12),(17080,-164,12),(15420,-159,12),
  (14448,-156,12),(14128,-155,12),(29008,-155,12),(13180,-152,12),(11640,-147,12),
  (10740,-144,12),(10444,-143,12),(28084,-143,12),(9568,-140,12),(8148,-135,12),
  (7320,-132,12),(7048,-131,12),(27232,-131,12),(6244,-128,12),(4944,-123,12),
  (4188,-120,12),(3940,-119,12),(26452,-119,12),(3208,-116,12),(2028,-111,12),
  (1344,-108,12),(1120,-107,12),(25744,-107,12),(460,-104,12),(-600,-99,12),
  (-1212,-96,12),(-1412,-95,12),(25108,-95,12),(-2000,-92,12),(-2940,-87,12),
  (-3480,-84,12),(-3656,-83,12),(24544,-83,12),(-4172,-80,12),(-4992,-75,12),
  (-5460,-72,12),(-5612,-71,12),(24052,-71,12),(-6056,-68,12),(-6756,-63,12),
  (-7152,-60,12),(-7280,-59,12),(23632,-59,12),(-7652,-56,12),(-8232,-51,12),
  (-8556,-48,12),(-8660,-47,12),(23284,-47,12),(-8960,-44,12),(-9420,-39,12),
  (-9672,-36,12),(-9752,-35,12),(23008,-35,12),(-9980,-32,12),(-10320,-27,12),
  (-10500,-24,12),(-10556,-23,12),(22804,-23,12),(-10712,-20,12),(-10932,-15,12),
  (-11040,-12,12),(-11072,-11,12),(22672,-11,12),(-11156,-8,12),(-11256,-3,12),
  (-10933664,-2,12),(-11292,0,12),(-11300,1,12),(22612,1,12),(-11312,4,12),
  (-11292,9,12),(-11256,12,12),(-11240,13,12),(22624,13,12),(-11180,16,12),
  (-11040,21,12),(-10932,24,12),(-10892,25,12),(22708,25,12),(-10760,28,12),
  (-10500,33,12),(-10320,36,12),(-10256,37,12),(22864,37,12),(-10052,40,12),
  (-9672,45,12),(-9420,48,12),(-9332,49,12),(23092,49,12),(-9056,52,12),
  (-8556,57,12),(-8232,60,12),(-8120,61,12),(23392,61,12),(-7772,64,12),
  (-7152,69,12),(-6756,72,12),(-6620,73,12),(23764,73,12),(-6200,76,12),
  (-5460,81,12),(-4992,84,12),(-4832,85,12),(24208,85,12),(-4340,88,12),
  (-3480,93,12),(-2940,96,12),(-2756,97,12),(24724,97,12),(-2192,100,12),
  (-1212,105,12),(-600,108,12),(-392,109,12),(25312,109,12),(244,112,12),
  (1344,117,12),(2028,120,12),(2260,121,12),(25972,121,12),(4095128,122,12),
  (2968,124,12),(-12782072,127,12),(4188,129,12),(4944,132,12),(5200,133,12),
  (26704,133,12),(5980,136,12),(7320,141,12),(8148,144,12),(8428,145,12),
  (27508,145,12),(9280,148,12),(10740,153,12),(11640,156,12),(11944,157,12),
  (28384,157,12),(12868,160,12),(14448,165,12),(15420,168,12),(15748,169,12),
  (29332,169,12),(16744,172,12),(18444,177,12),(19488,180,12),(19840,181,12),
  (30352,181,12),(20908,184,12),(22728,189,12),(23844,192,12),(24220,193,12),
  (31444,193,12),(25360,196,12),(27300,201,12),(28488,204,12),(28888,205,12),
  (32608,205,12),(30100,208,12),(32160,213,12),(33420,216,12),(33844,217,12),
  (35128,220,12),(37308,225,12),(38640,228,12),(35152,229,12),(39088,229,12),
  (40444,232,12),(42744,237,12),(44148,240,12),(36532,241,12),(44620,241,12),
  (46048,244,12),(48468,249,12),(49944,252,12),(37984,253,12),(50440,253,12),
  (51940,256,12),(54480,261,12),(56028,264,12),(39508,265,12),(56548,265,12),
  (58120,268,12),(60780,273,12)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j0 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) (-240) 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j1 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) (-197) 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j2 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) (-154) 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j3 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) (-111) 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j4 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) (-68) 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j5 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) (-25) 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j6 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) 18 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j7 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) 61 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j8 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) 104 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j9 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) 147 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j10 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) 190 43=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun12p1m16j11 : Ark.batch (row 24068700 12 12 hitsPeakRun12p1m16 stored12p1) 233 43=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun12p1m16j0
#print axioms A366724.Peak.checkedPeakRun12p1m16j1
#print axioms A366724.Peak.checkedPeakRun12p1m16j2
#print axioms A366724.Peak.checkedPeakRun12p1m16j3
#print axioms A366724.Peak.checkedPeakRun12p1m16j4
#print axioms A366724.Peak.checkedPeakRun12p1m16j5
#print axioms A366724.Peak.checkedPeakRun12p1m16j6
#print axioms A366724.Peak.checkedPeakRun12p1m16j7
#print axioms A366724.Peak.checkedPeakRun12p1m16j8
#print axioms A366724.Peak.checkedPeakRun12p1m16j9
#print axioms A366724.Peak.checkedPeakRun12p1m16j10
#print axioms A366724.Peak.checkedPeakRun12p1m16j11
