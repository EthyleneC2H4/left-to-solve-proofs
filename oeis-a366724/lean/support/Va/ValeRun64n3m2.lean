import ValePage64n3
namespace A366724.Vale

def hitsValeRun64n3m2 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64n3m2j0 : Ark.batch (row 23517600 64 (-192) hitsValeRun64n3m2 stored64n3) 3989 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64n3m2j1 : Ark.batch (row 23517600 64 (-192) hitsValeRun64n3m2 stored64n3) 4217 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64n3m2j2 : Ark.batch (row 23517600 64 (-192) hitsValeRun64n3m2 stored64n3) 4445 228=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64n3m2j3 : Ark.batch (row 23517600 64 (-192) hitsValeRun64n3m2 stored64n3) 4673 1861=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun64n3m2j0
#print axioms A366724.Vale.checkedValeRun64n3m2j1
#print axioms A366724.Vale.checkedValeRun64n3m2j2
#print axioms A366724.Vale.checkedValeRun64n3m2j3
