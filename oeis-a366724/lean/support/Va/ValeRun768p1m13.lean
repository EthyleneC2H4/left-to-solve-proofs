import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m13 : Ark.Hits := [
  (-13193904,6975,768),(-115518864,7365,768),(-103677744,7527,768),(-82167024,7923,768),(-20690928,8099,768),
  (-132164400,8583,768),(-48147648,9404,768),(-68095344,9435,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m13j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m13 stored768p1) 6954 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m13j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m13 stored768p1) 7477 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m13j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m13 stored768p1) 8000 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m13j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m13 stored768p1) 8523 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m13j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m13 stored768p1) 9046 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m13j0
#print axioms A366724.Vale.checkedValeRun768p1m13j1
#print axioms A366724.Vale.checkedValeRun768p1m13j2
#print axioms A366724.Vale.checkedValeRun768p1m13j3
#print axioms A366724.Vale.checkedValeRun768p1m13j4
