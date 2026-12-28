import ValePage12p2
namespace A366724.Vale

def hitsValeRun12p2m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p2m1j0 : Ark.batch (row 7704200 12 24 hitsValeRun12p2m1 stored12p2) 1506 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p2m1j1 : Ark.batch (row 7704200 12 24 hitsValeRun12p2m1 stored12p2) 1636 506=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12p2m1j0
#print axioms A366724.Vale.checkedValeRun12p2m1j1
