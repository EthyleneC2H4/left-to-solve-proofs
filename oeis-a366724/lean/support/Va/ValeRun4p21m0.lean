import ValePage4p21
namespace A366724.Vale

def hitsValeRun4p21m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p21m0j0 : Ark.batch (row 3703800 4 84 hitsValeRun4p21m0 stored4p21) (-1029) 987=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p21m0j1 : Ark.batch (row 3703800 4 84 hitsValeRun4p21m0 stored4p21) (-42) 90=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p21m0j2 : Ark.batch (row 3703800 4 84 hitsValeRun4p21m0 stored4p21) 48 982=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun4p21m0j0
#print axioms A366724.Vale.checkedValeRun4p21m0j1
#print axioms A366724.Vale.checkedValeRun4p21m0j2
