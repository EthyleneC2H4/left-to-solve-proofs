import ValePage1p33
namespace A366724.Vale

def hitsValeRun1p33m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p33m0j0 : Ark.batch (row 1469900 1 33 hitsValeRun1p33m0 stored1p33) (-409) 410=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p33m0j1 : Ark.batch (row 1469900 1 33 hitsValeRun1p33m0 stored1p33) 1 409=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p33m0j0
#print axioms A366724.Vale.checkedValeRun1p33m0j1
