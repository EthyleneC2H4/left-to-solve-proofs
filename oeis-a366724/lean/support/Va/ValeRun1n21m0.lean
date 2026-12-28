import ValePage1n21
namespace A366724.Vale

def hitsValeRun1n21m0 : Ark.Hits := [
  (1810795,4,-21)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n21m0j0 : Ark.batch (row 1469900 1 (-21) hitsValeRun1n21m0 stored1n21) (-409) 433=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n21m0j1 : Ark.batch (row 1469900 1 (-21) hitsValeRun1n21m0 stored1n21) 24 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n21m0j2 : Ark.batch (row 1469900 1 (-21) hitsValeRun1n21m0 stored1n21) 81 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n21m0j3 : Ark.batch (row 1469900 1 (-21) hitsValeRun1n21m0 stored1n21) 138 272=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n21m0j0
#print axioms A366724.Vale.checkedValeRun1n21m0j1
#print axioms A366724.Vale.checkedValeRun1n21m0j2
#print axioms A366724.Vale.checkedValeRun1n21m0j3
