import ValePage12p3
namespace A366724.Vale

def hitsValeRun12p3m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p3m1j0 : Ark.batch (row 7704200 12 36 hitsValeRun12p3m1 stored12p3) 1388 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p3m1j1 : Ark.batch (row 7704200 12 36 hitsValeRun12p3m1 stored12p3) 1518 624=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12p3m1j0
#print axioms A366724.Vale.checkedValeRun12p3m1j1
