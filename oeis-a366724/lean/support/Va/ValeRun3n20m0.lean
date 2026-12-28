import ValePage3n20
namespace A366724.Vale

def hitsValeRun3n20m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3n20m0j0 : Ark.batch (row 3057500 3 (-60) hitsValeRun3n20m0 stored3n20) (-850) 1023=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3n20m0j1 : Ark.batch (row 3057500 3 (-60) hitsValeRun3n20m0 stored3n20) 173 678=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3n20m0j0
#print axioms A366724.Vale.checkedValeRun3n20m0j1
