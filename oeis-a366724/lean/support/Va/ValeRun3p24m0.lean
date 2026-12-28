import ValePage3p24
namespace A366724.Vale

def hitsValeRun3p24m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p24m0j0 : Ark.batch (row 3057500 3 72 hitsValeRun3p24m0 stored3p24) (-850) 853=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p24m0j1 : Ark.batch (row 3057500 3 72 hitsValeRun3p24m0 stored3p24) 3 848=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p24m0j0
#print axioms A366724.Vale.checkedValeRun3p24m0j1
