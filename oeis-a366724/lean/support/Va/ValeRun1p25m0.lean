import ValePage1p25
namespace A366724.Vale

def hitsValeRun1p25m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p25m0j0 : Ark.batch (row 1469900 1 25 hitsValeRun1p25m0 stored1p25) (-409) 320=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p25m0j1 : Ark.batch (row 1469900 1 25 hitsValeRun1p25m0 stored1p25) (-89) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p25m0j2 : Ark.batch (row 1469900 1 25 hitsValeRun1p25m0 stored1p25) (-32) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p25m0j3 : Ark.batch (row 1469900 1 25 hitsValeRun1p25m0 stored1p25) 25 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p25m0j4 : Ark.batch (row 1469900 1 25 hitsValeRun1p25m0 stored1p25) 82 328=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p25m0j0
#print axioms A366724.Vale.checkedValeRun1p25m0j1
#print axioms A366724.Vale.checkedValeRun1p25m0j2
#print axioms A366724.Vale.checkedValeRun1p25m0j3
#print axioms A366724.Vale.checkedValeRun1p25m0j4
