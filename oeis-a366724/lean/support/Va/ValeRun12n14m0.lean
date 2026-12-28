import ValePage12n14
namespace A366724.Vale

def hitsValeRun12n14m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12n14m0j0 : Ark.batch (row 7704200 12 (-168) hitsValeRun12n14m0 stored12n14) (-2141) 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12n14m0j1 : Ark.batch (row 7704200 12 (-168) hitsValeRun12n14m0 stored12n14) 1459 683=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12n14m0j0
#print axioms A366724.Vale.checkedValeRun12n14m0j1
