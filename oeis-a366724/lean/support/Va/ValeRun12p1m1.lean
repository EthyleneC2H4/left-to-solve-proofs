import ValePage12p1
namespace A366724.Vale

def hitsValeRun12p1m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p1m1j0 : Ark.batch (row 7704200 12 12 hitsValeRun12p1m1 stored12p1) 1363 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p1m1j1 : Ark.batch (row 7704200 12 12 hitsValeRun12p1m1 stored12p1) 1493 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p1m1j2 : Ark.batch (row 7704200 12 12 hitsValeRun12p1m1 stored12p1) 1623 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p1m1j3 : Ark.batch (row 7704200 12 12 hitsValeRun12p1m1 stored12p1) 1753 389=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12p1m1j0
#print axioms A366724.Vale.checkedValeRun12p1m1j1
#print axioms A366724.Vale.checkedValeRun12p1m1j2
#print axioms A366724.Vale.checkedValeRun12p1m1j3
