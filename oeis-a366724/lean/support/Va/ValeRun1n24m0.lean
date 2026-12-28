import ValePage1n24
namespace A366724.Vale

def hitsValeRun1n24m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n24m0j0 : Ark.batch (row 1469900 1 (-24) hitsValeRun1n24m0 stored1n24) (-409) 463=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n24m0j1 : Ark.batch (row 1469900 1 (-24) hitsValeRun1n24m0 stored1n24) 54 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n24m0j2 : Ark.batch (row 1469900 1 (-24) hitsValeRun1n24m0 stored1n24) 111 299=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n24m0j0
#print axioms A366724.Vale.checkedValeRun1n24m0j1
#print axioms A366724.Vale.checkedValeRun1n24m0j2
