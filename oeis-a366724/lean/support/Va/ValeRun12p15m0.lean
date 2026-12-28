import ValePage12p15
namespace A366724.Vale

def hitsValeRun12p15m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p15m0j0 : Ark.batch (row 7704200 12 180 hitsValeRun12p15m0 stored12p15) (-2141) 2056=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p15m0j1 : Ark.batch (row 7704200 12 180 hitsValeRun12p15m0 stored12p15) (-85) 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p15m0j2 : Ark.batch (row 7704200 12 180 hitsValeRun12p15m0 stored12p15) 45 2097=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12p15m0j0
#print axioms A366724.Vale.checkedValeRun12p15m0j1
#print axioms A366724.Vale.checkedValeRun12p15m0j2
