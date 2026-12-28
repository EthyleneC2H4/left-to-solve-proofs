import ValePage256n1
namespace A366724.Vale

def hitsValeRun256n1m7 : Ark.Hits := [
  (-63175360,13724,-256)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256n1m7j0 : Ark.batch (row 59260500 256 (-256) hitsValeRun256n1m7 stored256n1) 13158 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256n1m7j1 : Ark.batch (row 59260500 256 (-256) hitsValeRun256n1m7 stored256n1) 13520 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256n1m7j2 : Ark.batch (row 59260500 256 (-256) hitsValeRun256n1m7 stored256n1) 13882 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256n1m7j3 : Ark.batch (row 59260500 256 (-256) hitsValeRun256n1m7 stored256n1) 14244 2219=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun256n1m7j0
#print axioms A366724.Vale.checkedValeRun256n1m7j1
#print axioms A366724.Vale.checkedValeRun256n1m7j2
#print axioms A366724.Vale.checkedValeRun256n1m7j3
