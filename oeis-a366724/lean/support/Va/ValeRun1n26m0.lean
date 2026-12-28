import ValePage1n26
namespace A366724.Vale

def hitsValeRun1n26m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n26m0j0 : Ark.batch (row 1469900 1 (-26) hitsValeRun1n26m0 stored1n26) (-409) 482=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n26m0j1 : Ark.batch (row 1469900 1 (-26) hitsValeRun1n26m0 stored1n26) 73 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1n26m0j2 : Ark.batch (row 1469900 1 (-26) hitsValeRun1n26m0 stored1n26) 130 280=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1n26m0j0
#print axioms A366724.Vale.checkedValeRun1n26m0j1
#print axioms A366724.Vale.checkedValeRun1n26m0j2
