import ValePage3p25
namespace A366724.Vale

def hitsValeRun3p25m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p25m0j0 : Ark.batch (row 3057500 3 75 hitsValeRun3p25m0 stored3p25) (-850) 1701=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p25m0j0
