import ValePage3p21
namespace A366724.Vale

def hitsValeRun3p21m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p21m0j0 : Ark.batch (row 3057500 3 63 hitsValeRun3p21m0 stored3p21) (-850) 752=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p21m0j1 : Ark.batch (row 3057500 3 63 hitsValeRun3p21m0 stored3p21) (-98) 82=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p21m0j2 : Ark.batch (row 3057500 3 63 hitsValeRun3p21m0 stored3p21) (-16) 82=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p21m0j3 : Ark.batch (row 3057500 3 63 hitsValeRun3p21m0 stored3p21) 66 785=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p21m0j0
#print axioms A366724.Vale.checkedValeRun3p21m0j1
#print axioms A366724.Vale.checkedValeRun3p21m0j2
#print axioms A366724.Vale.checkedValeRun3p21m0j3
