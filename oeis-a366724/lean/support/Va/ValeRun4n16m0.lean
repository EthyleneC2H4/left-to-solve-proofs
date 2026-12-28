import ValePage4n16
namespace A366724.Vale

def hitsValeRun4n16m0 : Ark.Hits := [
  (3271760,293,-64)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4n16m0j0 : Ark.batch (row 3703800 4 (-64) hitsValeRun4n16m0 stored4n16) (-1029) 1144=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4n16m0j1 : Ark.batch (row 3703800 4 (-64) hitsValeRun4n16m0 stored4n16) 115 90=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4n16m0j2 : Ark.batch (row 3703800 4 (-64) hitsValeRun4n16m0 stored4n16) 205 90=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4n16m0j3 : Ark.batch (row 3703800 4 (-64) hitsValeRun4n16m0 stored4n16) 295 735=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun4n16m0j0
#print axioms A366724.Vale.checkedValeRun4n16m0j1
#print axioms A366724.Vale.checkedValeRun4n16m0j2
#print axioms A366724.Vale.checkedValeRun4n16m0j3
