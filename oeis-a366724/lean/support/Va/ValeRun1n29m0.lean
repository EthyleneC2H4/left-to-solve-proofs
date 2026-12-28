import ValePage1n29
namespace A366724.Vale

def hitsValeRun1n29m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n29m0j0 : Ark.batch (row 1469900 1 (-29) hitsValeRun1n29m0 stored1n29) (-409) 511=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n29m0j1 : Ark.batch (row 1469900 1 (-29) hitsValeRun1n29m0 stored1n29) 102 308=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n29m0j0
#print axioms A366724.Vale.checkedValeRun1n29m0j1
