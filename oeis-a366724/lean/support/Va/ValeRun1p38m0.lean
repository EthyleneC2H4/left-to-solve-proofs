import ValePage1p38
namespace A366724.Vale

def hitsValeRun1p38m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p38m0j0 : Ark.batch (row 1469900 1 38 hitsValeRun1p38m0 stored1p38) (-409) 819=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p38m0j0
