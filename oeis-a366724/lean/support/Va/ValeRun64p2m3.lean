import ValePage64p2
namespace A366724.Vale

def hitsValeRun64p2m3 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p2m3j0 : Ark.batch (row 23517600 64 128 hitsValeRun64p2m3 stored64p2) 3825 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p2m3j1 : Ark.batch (row 23517600 64 128 hitsValeRun64p2m3 stored64p2) 4053 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p2m3j2 : Ark.batch (row 23517600 64 128 hitsValeRun64p2m3 stored64p2) 4281 2253=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun64p2m3j0
#print axioms A366724.Vale.checkedValeRun64p2m3j1
#print axioms A366724.Vale.checkedValeRun64p2m3j2
