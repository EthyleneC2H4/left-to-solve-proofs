import ValePage4p22
namespace A366724.Vale

def hitsValeRun4p22m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p22m0j0 : Ark.batch (row 3703800 4 88 hitsValeRun4p22m0 stored4p22) (-1029) 1032=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p22m0j1 : Ark.batch (row 3703800 4 88 hitsValeRun4p22m0 stored4p22) 3 1027=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun4p22m0j0
#print axioms A366724.Vale.checkedValeRun4p22m0j1
