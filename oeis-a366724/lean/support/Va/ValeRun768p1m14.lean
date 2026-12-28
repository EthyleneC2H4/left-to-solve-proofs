import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m14 : Ark.Hits := [
  (-139356336,9855,768),(-62865072,10751,768),(-77738448,11369,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m14j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m14 stored768p1) 9569 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m14j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m14 stored768p1) 10092 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m14j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m14 stored768p1) 10615 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m14j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m14 stored768p1) 11138 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m14j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m14 stored768p1) 11661 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m14j0
#print axioms A366724.Vale.checkedValeRun768p1m14j1
#print axioms A366724.Vale.checkedValeRun768p1m14j2
#print axioms A366724.Vale.checkedValeRun768p1m14j3
#print axioms A366724.Vale.checkedValeRun768p1m14j4
