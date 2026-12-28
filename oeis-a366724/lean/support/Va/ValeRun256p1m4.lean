import ValePage256p1
namespace A366724.Vale

def hitsValeRun256p1m4 : Ark.Hits := [
  (-5535888,437,256),(-12086256,851,256),(-26171184,1111,256),(-37625616,2077,256)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j0 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) (-534) 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j1 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) (-172) 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j2 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) 190 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j3 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) 552 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j4 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) 914 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j5 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) 1276 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j6 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) 1638 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p1m4j7 : Ark.batch (row 59260500 256 256 hitsValeRun256p1m4 stored256p1) 2000 362=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun256p1m4j0
#print axioms A366724.Vale.checkedValeRun256p1m4j1
#print axioms A366724.Vale.checkedValeRun256p1m4j2
#print axioms A366724.Vale.checkedValeRun256p1m4j3
#print axioms A366724.Vale.checkedValeRun256p1m4j4
#print axioms A366724.Vale.checkedValeRun256p1m4j5
#print axioms A366724.Vale.checkedValeRun256p1m4j6
#print axioms A366724.Vale.checkedValeRun256p1m4j7
