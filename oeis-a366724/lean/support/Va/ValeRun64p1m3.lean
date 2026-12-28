import ValePage64p1
namespace A366724.Vale

def hitsValeRun64p1m3 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p1m3j0 : Ark.batch (row 23517600 64 64 hitsValeRun64p1m3 stored64p1) 4451 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p1m3j1 : Ark.batch (row 23517600 64 64 hitsValeRun64p1m3 stored64p1) 4679 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p1m3j2 : Ark.batch (row 23517600 64 64 hitsValeRun64p1m3 stored64p1) 4907 1627=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun64p1m3j0
#print axioms A366724.Vale.checkedValeRun64p1m3j1
#print axioms A366724.Vale.checkedValeRun64p1m3j2
