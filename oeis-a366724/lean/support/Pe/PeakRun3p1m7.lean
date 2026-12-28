import PeakPage3p1
namespace A366724.Peak

def hitsPeakRun3p1m7 : Ark.Hits := [
  (133887,186,3),(135370,187,3),(138360,189,3),(139867,190,3),(142905,192,3),
  (144436,193,3),(147522,195,3),(149077,196,3),(152211,198,3),(153790,199,3),
  (156972,201,3),(158575,202,3),(161805,204,3),(163432,205,3),(166710,207,3),
  (168361,208,3),(171687,210,3),(173362,211,3),(176736,213,3),(178435,214,3),
  (181857,216,3),(183580,217,3),(187050,219,3),(188797,220,3),(192315,222,3),
  (194086,223,3),(197652,225,3),(199447,226,3),(203061,228,3),(204880,229,3),
  (208542,231,3),(210385,232,3),(214095,234,3),(215962,235,3),(219720,237,3),
  (221611,238,3),(225417,240,3),(227332,241,3),(231186,243,3),(233125,244,3),
  (237027,246,3),(238990,247,3),(242940,249,3),(244927,250,3),(248925,252,3),
  (250936,253,3),(254982,255,3),(257017,256,3),(261111,258,3),(263170,259,3),
  (267312,261,3),(269395,262,3),(273585,264,3),(275692,265,3),(279930,267,3),
  (282061,268,3),(286347,270,3),(288502,271,3),(292836,273,3),(295015,274,3),
  (299397,276,3),(301600,277,3),(306030,279,3),(308257,280,3),(312735,282,3),
  (-3445934,283,3),(314986,283,3),(319512,285,3),(321787,286,3),(326361,288,3),
  (328660,289,3),(333282,291,3),(335605,292,3),(340275,294,3),(342622,295,3),
  (347340,297,3),(349711,298,3),(354477,300,3),(356872,301,3),(361686,303,3),
  (364105,304,3),(368967,306,3),(-3380390,307,3),(371410,307,3),(376320,309,3),
  (378787,310,3),(383745,312,3),(386236,313,3),(391242,315,3),(393757,316,3),
  (398811,318,3),(401350,319,3),(406452,321,3),(409015,322,3),(414165,324,3),
  (416752,325,3),(421950,327,3),(424561,328,3),(429807,330,3),(432442,331,3),
  (437736,333,3),(440395,334,3),(445737,336,3),(448420,337,3),(453810,339,3),
  (456517,340,3),(461955,342,3),(464686,343,3),(470172,345,3),(472927,346,3),
  (478461,348,3),(481240,349,3),(486822,351,3),(489625,352,3),(-3594388,353,3),
  (495255,354,3),(498082,355,3),(503760,357,3),(506611,358,3),(512337,360,3),
  (515212,361,3),(520986,363,3),(523885,364,3),(529707,366,3),(532630,367,3),
  (538500,369,3),(541447,370,3),(547365,372,3),(550336,373,3),(556302,375,3),
  (559297,376,3),(565311,378,3),(568330,379,3),(574392,381,3),(577435,382,3),
  (583545,384,3),(586612,385,3),(592770,387,3),(595861,388,3),(602067,390,3),
  (605182,391,3),(611436,393,3),(614575,394,3),(620877,396,3),(624040,397,3),
  (630390,399,3),(633577,400,3),(639975,402,3),(643186,403,3),(649632,405,3),
  (652867,406,3),(659361,408,3),(662620,409,3),(669162,411,3),(672445,412,3),
  (679035,414,3),(682342,415,3),(688980,417,3),(692311,418,3),(698997,420,3),
  (702352,421,3),(709086,423,3),(712465,424,3),(719247,426,3),(722650,427,3),
  (729480,429,3),(732907,430,3),(739785,432,3),(743236,433,3),(750162,435,3),
  (753637,436,3),(760611,438,3),(764110,439,3),(771132,441,3),(774655,442,3),
  (781725,444,3),(785272,445,3),(792390,447,3),(795961,448,3),(803127,450,3),
  (806722,451,3),(813936,453,3),(817555,454,3),(824817,456,3),(828460,457,3),
  (835770,459,3),(839437,460,3),(846795,462,3),(850486,463,3),(857892,465,3),
  (861607,466,3),(869061,468,3),(872800,469,3),(880302,471,3),(884065,472,3),
  (891615,474,3),(895402,475,3),(903000,477,3),(906811,478,3),(914457,480,3),
  (918292,481,3),(925986,483,3),(929845,484,3),(937587,486,3),(941470,487,3),
  (949260,489,3),(953167,490,3),(961005,492,3),(964936,493,3),(972822,495,3),
  (976777,496,3),(984711,498,3),(988690,499,3),(996672,501,3),(1000675,502,3),
  (1553897,503,3),(1008705,504,3),(1012732,505,3),(1020810,507,3),(1024861,508,3),
  (1032987,510,3),(1037062,511,3),(1045236,513,3),(1049335,514,3),(1057557,516,3),
  (1061680,517,3),(1069950,519,3),(1074097,520,3),(1082415,522,3),(1086586,523,3),
  (1094952,525,3),(1099147,526,3),(1107561,528,3),(1111780,529,3),(1120242,531,3),
  (1124485,532,3),(1132995,534,3),(1137262,535,3)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j0 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 186 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j1 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 213 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j2 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 240 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j3 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 267 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j4 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 294 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j5 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 321 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j6 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 348 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j7 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 375 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j8 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 402 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j9 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 429 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j10 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 456 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j11 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 483 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p1m7j12 : Ark.batch (row 9551700 3 3 hitsPeakRun3p1m7 stored3p1) 510 27=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun3p1m7j0
#print axioms A366724.Peak.checkedPeakRun3p1m7j1
#print axioms A366724.Peak.checkedPeakRun3p1m7j2
#print axioms A366724.Peak.checkedPeakRun3p1m7j3
#print axioms A366724.Peak.checkedPeakRun3p1m7j4
#print axioms A366724.Peak.checkedPeakRun3p1m7j5
#print axioms A366724.Peak.checkedPeakRun3p1m7j6
#print axioms A366724.Peak.checkedPeakRun3p1m7j7
#print axioms A366724.Peak.checkedPeakRun3p1m7j8
#print axioms A366724.Peak.checkedPeakRun3p1m7j9
#print axioms A366724.Peak.checkedPeakRun3p1m7j10
#print axioms A366724.Peak.checkedPeakRun3p1m7j11
#print axioms A366724.Peak.checkedPeakRun3p1m7j12
