import ValePage1p37
namespace A366724.Vale

def hitsValeRun1p37m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p37m0j0 : Ark.batch (row 1469900 1 37 hitsValeRun1p37m0 stored1p37) (-409) 819=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p37m0j0
