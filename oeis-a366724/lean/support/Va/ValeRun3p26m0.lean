import ValePage3p26
namespace A366724.Vale

def hitsValeRun3p26m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p26m0j0 : Ark.batch (row 3057500 3 78 hitsValeRun3p26m0 stored3p26) (-850) 1701=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p26m0j0
