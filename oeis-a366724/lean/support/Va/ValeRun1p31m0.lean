import ValePage1p31
namespace A366724.Vale

def hitsValeRun1p31m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p31m0j0 : Ark.batch (row 1469900 1 31 hitsValeRun1p31m0 stored1p31) (-409) 388=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p31m0j1 : Ark.batch (row 1469900 1 31 hitsValeRun1p31m0 stored1p31) (-21) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p31m0j2 : Ark.batch (row 1469900 1 31 hitsValeRun1p31m0 stored1p31) 36 374=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p31m0j0
#print axioms A366724.Vale.checkedValeRun1p31m0j1
#print axioms A366724.Vale.checkedValeRun1p31m0j2
