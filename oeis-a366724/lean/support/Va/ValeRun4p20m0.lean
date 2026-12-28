import ValePage4p20
namespace A366724.Vale

def hitsValeRun4p20m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p20m0j0 : Ark.batch (row 3703800 4 80 hitsValeRun4p20m0 stored4p20) (-1029) 942=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p20m0j1 : Ark.batch (row 3703800 4 80 hitsValeRun4p20m0 stored4p20) (-87) 90=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p20m0j2 : Ark.batch (row 3703800 4 80 hitsValeRun4p20m0 stored4p20) 3 90=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p20m0j3 : Ark.batch (row 3703800 4 80 hitsValeRun4p20m0 stored4p20) 93 937=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun4p20m0j0
#print axioms A366724.Vale.checkedValeRun4p20m0j1
#print axioms A366724.Vale.checkedValeRun4p20m0j2
#print axioms A366724.Vale.checkedValeRun4p20m0j3
