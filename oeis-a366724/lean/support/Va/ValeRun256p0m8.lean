import ValePage256p0
namespace A366724.Vale

def hitsValeRun256p0m8 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p0m8j0 : Ark.batch (row 59260500 256 0 hitsValeRun256p0m8 stored256p0) 13545 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p0m8j1 : Ark.batch (row 59260500 256 0 hitsValeRun256p0m8 stored256p0) 13907 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p0m8j2 : Ark.batch (row 59260500 256 0 hitsValeRun256p0m8 stored256p0) 14269 2194=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun256p0m8j0
#print axioms A366724.Vale.checkedValeRun256p0m8j1
#print axioms A366724.Vale.checkedValeRun256p0m8j2
