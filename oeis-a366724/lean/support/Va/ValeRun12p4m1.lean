import ValePage12p4
namespace A366724.Vale

def hitsValeRun12p4m1 : Ark.Hits := [
  (-7792764,995,48)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p4m1j0 : Ark.batch (row 7704200 12 48 hitsValeRun12p4m1 stored12p4) 768 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p4m1j1 : Ark.batch (row 7704200 12 48 hitsValeRun12p4m1 stored12p4) 898 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p4m1j2 : Ark.batch (row 7704200 12 48 hitsValeRun12p4m1 stored12p4) 1028 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p4m1j3 : Ark.batch (row 7704200 12 48 hitsValeRun12p4m1 stored12p4) 1158 130=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12p4m1j4 : Ark.batch (row 7704200 12 48 hitsValeRun12p4m1 stored12p4) 1288 854=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12p4m1j0
#print axioms A366724.Vale.checkedValeRun12p4m1j1
#print axioms A366724.Vale.checkedValeRun12p4m1j2
#print axioms A366724.Vale.checkedValeRun12p4m1j3
#print axioms A366724.Vale.checkedValeRun12p4m1j4
