import ValePage64n1
namespace A366724.Vale

def hitsValeRun64n1m3 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64n1m3j0 : Ark.batch (row 23517600 64 (-64) hitsValeRun64n1m3 stored64n1) 5702 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64n1m3j1 : Ark.batch (row 23517600 64 (-64) hitsValeRun64n1m3 stored64n1) 5930 604=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun64n1m3j0
#print axioms A366724.Vale.checkedValeRun64n1m3j1
