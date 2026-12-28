import ValePage3p23
namespace A366724.Vale

def hitsValeRun3p23m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p23m0j0 : Ark.batch (row 3057500 3 69 hitsValeRun3p23m0 stored3p23) (-850) 820=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p23m0j1 : Ark.batch (row 3057500 3 69 hitsValeRun3p23m0 stored3p23) (-30) 82=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun3p23m0j2 : Ark.batch (row 3057500 3 69 hitsValeRun3p23m0 stored3p23) 52 799=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun3p23m0j0
#print axioms A366724.Vale.checkedValeRun3p23m0j1
#print axioms A366724.Vale.checkedValeRun3p23m0j2
