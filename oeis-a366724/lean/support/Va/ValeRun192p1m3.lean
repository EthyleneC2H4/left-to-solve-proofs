import ValePage192p1
namespace A366724.Vale

def hitsValeRun192p1m3 : Ark.Hits := [
  (2784192,-768,192),(-9050880,-652,192),(1585536,-576,192),(-8184576,-420,192),(681792,-384,192),
  (72960,-192,192),(-240960,0,192),(-14880144,9,192),(-7996224,44,192),(-259968,192,192),
  (-13063296,240,192),(15936,384,192),(-7014144,396,192),(586752,576,192),(1452480,768,192),
  (-22059408,837,192),(24117936,837,192),(-3119808,912,192),(5911296,912,192),(2613120,960,192),
  (4068672,1152,192),(-24778560,1164,192),(22610688,1164,192),(5819136,1344,192),(7864512,1536,192)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j0 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) (-931) 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j1 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) (-602) 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j2 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) (-273) 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j3 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) 56 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j4 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) 385 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j5 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) 714 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j6 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) 1043 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p1m3j7 : Ark.batch (row 48918500 192 192 hitsValeRun192p1m3 stored192p1) 1372 329=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun192p1m3j0
#print axioms A366724.Vale.checkedValeRun192p1m3j1
#print axioms A366724.Vale.checkedValeRun192p1m3j2
#print axioms A366724.Vale.checkedValeRun192p1m3j3
#print axioms A366724.Vale.checkedValeRun192p1m3j4
#print axioms A366724.Vale.checkedValeRun192p1m3j5
#print axioms A366724.Vale.checkedValeRun192p1m3j6
#print axioms A366724.Vale.checkedValeRun192p1m3j7
