import ValePage768p2
namespace A366724.Vale

def hitsValeRun768p2m8 : Ark.Hits := [
  (-124216464,3749,1536),(-145966656,4724,1536)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p2m8j0 : Ark.batch (row 123266800 768 1536 hitsValeRun768p2m8 stored768p2) 2334 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p2m8j1 : Ark.batch (row 123266800 768 1536 hitsValeRun768p2m8 stored768p2) 2857 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p2m8j2 : Ark.batch (row 123266800 768 1536 hitsValeRun768p2m8 stored768p2) 3380 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p2m8j3 : Ark.batch (row 123266800 768 1536 hitsValeRun768p2m8 stored768p2) 3903 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p2m8j4 : Ark.batch (row 123266800 768 1536 hitsValeRun768p2m8 stored768p2) 4426 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p2m8j0
#print axioms A366724.Vale.checkedValeRun768p2m8j1
#print axioms A366724.Vale.checkedValeRun768p2m8j2
#print axioms A366724.Vale.checkedValeRun768p2m8j3
#print axioms A366724.Vale.checkedValeRun768p2m8j4
