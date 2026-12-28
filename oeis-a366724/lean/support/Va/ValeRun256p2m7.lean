import ValePage256p2
namespace A366724.Vale

def hitsValeRun256p2m7 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p2m7j0 : Ark.batch (row 59260500 256 512 hitsValeRun256p2m7 stored256p2) 8786 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p2m7j1 : Ark.batch (row 59260500 256 512 hitsValeRun256p2m7 stored256p2) 9148 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p2m7j2 : Ark.batch (row 59260500 256 512 hitsValeRun256p2m7 stored256p2) 12748 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p2m7j3 : Ark.batch (row 59260500 256 512 hitsValeRun256p2m7 stored256p2) 16348 115=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun256p2m7j0
#print axioms A366724.Vale.checkedValeRun256p2m7j1
#print axioms A366724.Vale.checkedValeRun256p2m7j2
#print axioms A366724.Vale.checkedValeRun256p2m7j3
