import ValePage1p32
namespace A366724.Vale

def hitsValeRun1p32m0 : Ark.Hits := [
  (-1172692,-9,32)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p32m0j0 : Ark.batch (row 1469900 1 32 hitsValeRun1p32m0 stored1p32) (-409) 399=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p32m0j1 : Ark.batch (row 1469900 1 32 hitsValeRun1p32m0 stored1p32) (-10) 420=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p32m0j0
#print axioms A366724.Vale.checkedValeRun1p32m0j1
