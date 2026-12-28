import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m15 : Ark.Hits := [
  (-131388240,13665,768),(-73580736,14076,768),(-66184128,14204,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m15j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m15 stored768p1) 12184 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m15j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m15 stored768p1) 12707 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m15j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m15 stored768p1) 13230 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m15j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m15 stored768p1) 13753 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m15j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m15 stored768p1) 14276 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m15j0
#print axioms A366724.Vale.checkedValeRun768p1m15j1
#print axioms A366724.Vale.checkedValeRun768p1m15j2
#print axioms A366724.Vale.checkedValeRun768p1m15j3
#print axioms A366724.Vale.checkedValeRun768p1m15j4
