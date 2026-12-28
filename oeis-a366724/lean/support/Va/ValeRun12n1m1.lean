import ValePage12n1
namespace A366724.Vale

def hitsValeRun12n1m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12n1m1j0 : Ark.batch (row 7704200 12 (-12) hitsValeRun12n1m1 stored12n1) 1858 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12n1m1j1 : Ark.batch (row 7704200 12 (-12) hitsValeRun12n1m1 stored12n1) 1988 154=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12n1m1j0
#print axioms A366724.Vale.checkedValeRun12n1m1j1
