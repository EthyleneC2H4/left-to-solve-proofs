import ValePage1p34
namespace A366724.Vale

def hitsValeRun1p34m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p34m0j0 : Ark.batch (row 1469900 1 34 hitsValeRun1p34m0 stored1p34) (-409) 422=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p34m0j1 : Ark.batch (row 1469900 1 34 hitsValeRun1p34m0 stored1p34) 13 397=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p34m0j0
#print axioms A366724.Vale.checkedValeRun1p34m0j1
