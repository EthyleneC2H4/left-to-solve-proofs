import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m2 : Ark.Hits := [
  (125245968,-21741,768),(124183824,-21645,768),(123126288,-21549,768),(122073360,-21453,768),(121025040,-21357,768),
  (119981328,-21261,768),(118942224,-21165,768),(117907728,-21069,768),(116877840,-20973,768),(115852560,-20877,768),
  (114831888,-20781,768),(113815824,-20685,768),(112804368,-20589,768),(111797520,-20493,768),(146221008,-20457,768),
  (110795280,-20397,768),(109797648,-20301,768),(108804624,-20205,768),(113988624,-20173,768),(107816208,-20109,768),
  (106832400,-20013,768),(109404048,-19957,768),(105853200,-19917,768),(104878608,-19821,768),(103908624,-19725,768),
  (102943248,-19629,768),(101982480,-19533,768),(101026320,-19437,768),(100074768,-19341,768),(99127824,-19245,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m2j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m2 stored768p1) (-21811) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m2j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m2 stored768p1) (-21288) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m2j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m2 stored768p1) (-20765) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m2j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m2 stored768p1) (-20242) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m2j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m2 stored768p1) (-19719) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m2j0
#print axioms A366724.Vale.checkedValeRun768p1m2j1
#print axioms A366724.Vale.checkedValeRun768p1m2j2
#print axioms A366724.Vale.checkedValeRun768p1m2j3
#print axioms A366724.Vale.checkedValeRun768p1m2j4
