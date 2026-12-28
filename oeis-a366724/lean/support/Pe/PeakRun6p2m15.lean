import PeakPage6p2
namespace A366724.Peak

def hitsPeakRun6p2m15 : Ark.Hits := [
  (83244,312,12),(46324,313,12),(83860,313,12),(85098,315,12),(85720,316,12),
  (86970,318,12),(87598,319,12),(88860,321,12),(89494,322,12),(90768,324,12),
  (48208,325,12),(91408,325,12),(92694,327,12),(93340,328,12),(94638,330,12),
  (95290,331,12),(96600,333,12),(97258,334,12),(98580,336,12),(50164,337,12),
  (99244,337,12),(100578,339,12),(101248,340,12),(102594,342,12),(103270,343,12),
  (104628,345,12),(105310,346,12),(106680,348,12),(52192,349,12),(107368,349,12),
  (108750,351,12),(109444,352,12),(110838,354,12),(111538,355,12),(112944,357,12),
  (113650,358,12),(115068,360,12),(54292,361,12),(115780,361,12),(117210,363,12),
  (117928,364,12),(119370,366,12),(120094,367,12),(121548,369,12),(122278,370,12),
  (123744,372,12),(56464,373,12),(124480,373,12),(125958,375,12),(126700,376,12),
  (128190,378,12),(128938,379,12),(130440,381,12),(131194,382,12),(132708,384,12),
  (58708,385,12),(133468,385,12),(134994,387,12),(135760,388,12),(137298,390,12),
  (138070,391,12),(139620,393,12),(140398,394,12),(141960,396,12),(61024,397,12),
  (142744,397,12),(144318,399,12),(145108,400,12),(146694,402,12),(147490,403,12),
  (149088,405,12),(149890,406,12),(151500,408,12),(63412,409,12),(152308,409,12),
  (153930,411,12),(154744,412,12),(156378,414,12),(157198,415,12),(158844,417,12),
  (159670,418,12),(161328,420,12),(65872,421,12),(162160,421,12),(163830,423,12),
  (164668,424,12),(166350,426,12),(167194,427,12),(168888,429,12),(169738,430,12),
  (171444,432,12),(68404,433,12),(172300,433,12),(174018,435,12),(174880,436,12),
  (176610,438,12),(177478,439,12),(179220,441,12),(180094,442,12),(181848,444,12),
  (71008,445,12),(182728,445,12),(184494,447,12),(185380,448,12),(187158,450,12),
  (188050,451,12),(189840,453,12),(190738,454,12),(192540,456,12),(73684,457,12),
  (193444,457,12),(195258,459,12),(196168,460,12),(197994,462,12),(198910,463,12),
  (200748,465,12),(201670,466,12),(203520,468,12),(76432,469,12),(204448,469,12),
  (206310,471,12),(207244,472,12),(209118,474,12),(210058,475,12),(211944,477,12),
  (212890,478,12),(214788,480,12),(79252,481,12),(215740,481,12),(217650,483,12),
  (218608,484,12),(220530,486,12),(221494,487,12),(223428,489,12),(224398,490,12),
  (226344,492,12),(82144,493,12),(227320,493,12),(229278,495,12),(230260,496,12),
  (232230,498,12),(233218,499,12),(235200,501,12),(236194,502,12),(238188,504,12),
  (85108,505,12),(239188,505,12),(241194,507,12),(242200,508,12),(244218,510,12),
  (245230,511,12),(247260,513,12),(248278,514,12),(250320,516,12),(88144,517,12),
  (251344,517,12),(253398,519,12),(254428,520,12),(256494,522,12),(257530,523,12),
  (259608,525,12),(260650,526,12),(262740,528,12),(91252,529,12),(263788,529,12),
  (265890,531,12),(266944,532,12),(269058,534,12),(270118,535,12),(272244,537,12),
  (273310,538,12),(275448,540,12),(94432,541,12),(276520,541,12),(278670,543,12),
  (279748,544,12),(281910,546,12),(282994,547,12),(285168,549,12),(286258,550,12),
  (288444,552,12),(97684,553,12),(289540,553,12),(291738,555,12),(292840,556,12),
  (295050,558,12),(296158,559,12),(298380,561,12),(299494,562,12),(301728,564,12),
  (101008,565,12),(302848,565,12),(305094,567,12),(306220,568,12),(308478,570,12),
  (309610,571,12),(311880,573,12),(313018,574,12),(315300,576,12),(104404,577,12),
  (316444,577,12),(318738,579,12),(319888,580,12),(322194,582,12),(323350,583,12),
  (325668,585,12),(326830,586,12),(329160,588,12),(107872,589,12),(330328,589,12),
  (332670,591,12),(333844,592,12),(111412,601,12),(115024,613,12),(118708,625,12),
  (122464,637,12),(126292,649,12),(-5722808,775,12)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j0 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 312 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j1 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 346 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j2 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 380 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j3 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 414 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j4 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 448 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j5 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 482 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j6 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 516 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j7 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 550 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j8 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 584 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j9 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 618 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j10 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 652 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j11 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 686 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j12 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 720 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j13 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 754 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j14 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 788 34=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun6p2m15j15 : Ark.batch (row 15162300 6 12 hitsPeakRun6p2m15 stored6p2) 822 34=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun6p2m15j0
#print axioms A366724.Peak.checkedPeakRun6p2m15j1
#print axioms A366724.Peak.checkedPeakRun6p2m15j2
#print axioms A366724.Peak.checkedPeakRun6p2m15j3
#print axioms A366724.Peak.checkedPeakRun6p2m15j4
#print axioms A366724.Peak.checkedPeakRun6p2m15j5
#print axioms A366724.Peak.checkedPeakRun6p2m15j6
#print axioms A366724.Peak.checkedPeakRun6p2m15j7
#print axioms A366724.Peak.checkedPeakRun6p2m15j8
#print axioms A366724.Peak.checkedPeakRun6p2m15j9
#print axioms A366724.Peak.checkedPeakRun6p2m15j10
#print axioms A366724.Peak.checkedPeakRun6p2m15j11
#print axioms A366724.Peak.checkedPeakRun6p2m15j12
#print axioms A366724.Peak.checkedPeakRun6p2m15j13
#print axioms A366724.Peak.checkedPeakRun6p2m15j14
#print axioms A366724.Peak.checkedPeakRun6p2m15j15
