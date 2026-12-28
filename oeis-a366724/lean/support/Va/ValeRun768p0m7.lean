import ValePage768p0
namespace A366724.Vale

def hitsValeRun768p0m7 : Ark.Hits := [
  (52461744,-1471,0),(22241472,-1276,0),(8417280,-1024,0),(4734720,-576,0),(2104320,-256,0),
  (526080,-64,0),(8506512,491,0),(-7483824,1071,0),(13632336,1071,0)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m7j0 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m7 stored768p0) (-1536) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m7j1 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m7 stored768p0) (-1013) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m7j2 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m7 stored768p0) (-490) 524=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m7j3 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m7 stored768p0) 34 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m7j4 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m7 stored768p0) 557 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p0m7j0
#print axioms A366724.Vale.checkedValeRun768p0m7j1
#print axioms A366724.Vale.checkedValeRun768p0m7j2
#print axioms A366724.Vale.checkedValeRun768p0m7j3
#print axioms A366724.Vale.checkedValeRun768p0m7j4
