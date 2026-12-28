import ValePage4n18
namespace A366724.Vale

def hitsValeRun4n18m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4n18m0j0 : Ark.batch (row 3703800 4 (-72) hitsValeRun4n18m0 stored4n18) (-1029) 1222=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4n18m0j1 : Ark.batch (row 3703800 4 (-72) hitsValeRun4n18m0 stored4n18) 193 837=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun4n18m0j0
#print axioms A366724.Vale.checkedValeRun4n18m0j1
