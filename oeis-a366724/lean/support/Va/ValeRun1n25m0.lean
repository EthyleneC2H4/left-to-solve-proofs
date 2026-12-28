import ValePage1n25
namespace A366724.Vale

def hitsValeRun1n25m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n25m0j0 : Ark.batch (row 1469900 1 (-25) hitsValeRun1n25m0 stored1n25) (-409) 472=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n25m0j1 : Ark.batch (row 1469900 1 (-25) hitsValeRun1n25m0 stored1n25) 63 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n25m0j2 : Ark.batch (row 1469900 1 (-25) hitsValeRun1n25m0 stored1n25) 120 290=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n25m0j0
#print axioms A366724.Vale.checkedValeRun1n25m0j1
#print axioms A366724.Vale.checkedValeRun1n25m0j2
