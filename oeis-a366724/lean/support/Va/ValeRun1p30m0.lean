import ValePage1p30
namespace A366724.Vale

def hitsValeRun1p30m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p30m0j0 : Ark.batch (row 1469900 1 30 hitsValeRun1p30m0 stored1p30) (-409) 376=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p30m0j1 : Ark.batch (row 1469900 1 30 hitsValeRun1p30m0 stored1p30) (-33) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p30m0j2 : Ark.batch (row 1469900 1 30 hitsValeRun1p30m0 stored1p30) 24 386=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p30m0j0
#print axioms A366724.Vale.checkedValeRun1p30m0j1
#print axioms A366724.Vale.checkedValeRun1p30m0j2
