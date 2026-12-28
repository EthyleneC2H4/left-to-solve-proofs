import ValePage64p7
namespace A366724.Vale

def hitsValeRun64p7m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p7m1j0 : Ark.batch (row 23517600 64 448 hitsValeRun64p7m1 stored64p7) 1164 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun64p7m1j1 : Ark.batch (row 23517600 64 448 hitsValeRun64p7m1 stored64p7) 4764 1770=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun64p7m1j0
#print axioms A366724.Vale.checkedValeRun64p7m1j1
