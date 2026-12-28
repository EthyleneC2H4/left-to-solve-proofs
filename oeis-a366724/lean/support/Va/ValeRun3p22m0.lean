import ValePage3p22
namespace A366724.Vale

def hitsValeRun3p22m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p22m0j0 : Ark.batch (row 3057500 3 66 hitsValeRun3p22m0 stored3p22) (-850) 786=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p22m0j1 : Ark.batch (row 3057500 3 66 hitsValeRun3p22m0 stored3p22) (-64) 82=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p22m0j2 : Ark.batch (row 3057500 3 66 hitsValeRun3p22m0 stored3p22) 18 82=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p22m0j3 : Ark.batch (row 3057500 3 66 hitsValeRun3p22m0 stored3p22) 100 751=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p22m0j0
#print axioms A366724.Vale.checkedValeRun3p22m0j1
#print axioms A366724.Vale.checkedValeRun3p22m0j2
#print axioms A366724.Vale.checkedValeRun3p22m0j3
