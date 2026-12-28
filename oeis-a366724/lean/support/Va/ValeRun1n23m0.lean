import ValePage1n23
namespace A366724.Vale

def hitsValeRun1n23m0 : Ark.Hits := [
  (2013450,13,-23),(1840725,100,-23)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n23m0j0 : Ark.batch (row 1469900 1 (-23) hitsValeRun1n23m0 stored1n23) (-409) 453=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n23m0j1 : Ark.batch (row 1469900 1 (-23) hitsValeRun1n23m0 stored1n23) 44 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n23m0j2 : Ark.batch (row 1469900 1 (-23) hitsValeRun1n23m0 stored1n23) 101 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n23m0j3 : Ark.batch (row 1469900 1 (-23) hitsValeRun1n23m0 stored1n23) 158 252=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n23m0j0
#print axioms A366724.Vale.checkedValeRun1n23m0j1
#print axioms A366724.Vale.checkedValeRun1n23m0j2
#print axioms A366724.Vale.checkedValeRun1n23m0j3
