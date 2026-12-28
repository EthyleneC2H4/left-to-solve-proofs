import ValePage3p27
namespace A366724.Vale

def hitsValeRun3p27m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p27m0j0 : Ark.batch (row 3057500 3 81 hitsValeRun3p27m0 stored3p27) (-850) 1701=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p27m0j0
