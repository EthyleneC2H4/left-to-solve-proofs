import ValePage1n32
namespace A366724.Vale

def hitsValeRun1n32m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n32m0j0 : Ark.batch (row 1469900 1 (-32) hitsValeRun1n32m0 stored1n32) (-409) 819=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n32m0j0
