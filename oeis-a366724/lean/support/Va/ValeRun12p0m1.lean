import ValePage12p0
namespace A366724.Vale

def hitsValeRun12p0m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p0m1j0 : Ark.batch (row 7704200 12 0 hitsValeRun12p0m1 stored12p0) 1611 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p0m1j1 : Ark.batch (row 7704200 12 0 hitsValeRun12p0m1 stored12p0) 1741 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p0m1j2 : Ark.batch (row 7704200 12 0 hitsValeRun12p0m1 stored12p0) 1871 271=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12p0m1j0
#print axioms A366724.Vale.checkedValeRun12p0m1j1
#print axioms A366724.Vale.checkedValeRun12p0m1j2
