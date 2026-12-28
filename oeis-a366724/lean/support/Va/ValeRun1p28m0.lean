import ValePage1p28
namespace A366724.Vale

def hitsValeRun1p28m0 : Ark.Hits := [
  (-1068171,-84,28)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p28m0j0 : Ark.batch (row 1469900 1 28 hitsValeRun1p28m0 stored1p28) (-409) 354=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p28m0j1 : Ark.batch (row 1469900 1 28 hitsValeRun1p28m0 stored1p28) (-55) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p28m0j2 : Ark.batch (row 1469900 1 28 hitsValeRun1p28m0 stored1p28) 2 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p28m0j3 : Ark.batch (row 1469900 1 28 hitsValeRun1p28m0 stored1p28) 59 351=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p28m0j0
#print axioms A366724.Vale.checkedValeRun1p28m0j1
#print axioms A366724.Vale.checkedValeRun1p28m0j2
#print axioms A366724.Vale.checkedValeRun1p28m0j3
