import ValePage1n27
namespace A366724.Vale

def hitsValeRun1n27m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n27m0j0 : Ark.batch (row 1469900 1 (-27) hitsValeRun1n27m0 stored1n27) (-409) 492=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n27m0j1 : Ark.batch (row 1469900 1 (-27) hitsValeRun1n27m0 stored1n27) 83 327=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n27m0j0
#print axioms A366724.Vale.checkedValeRun1n27m0j1
