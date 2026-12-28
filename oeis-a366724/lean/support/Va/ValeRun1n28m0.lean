import ValePage1n28
namespace A366724.Vale

def hitsValeRun1n28m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n28m0j0 : Ark.batch (row 1469900 1 (-28) hitsValeRun1n28m0 stored1n28) (-409) 502=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n28m0j1 : Ark.batch (row 1469900 1 (-28) hitsValeRun1n28m0 stored1n28) 93 317=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n28m0j0
#print axioms A366724.Vale.checkedValeRun1n28m0j1
