import ValePage768p0
namespace A366724.Vale

def hitsValeRun768p0m5 : Ark.Hits := [
  (52608000,-6400,0),(42612480,-5184,0),(88965888,-5104,0)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m5j0 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m5 stored768p0) (-6766) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m5j1 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m5 stored768p0) (-6243) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m5j2 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m5 stored768p0) (-5720) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m5j3 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m5 stored768p0) (-5197) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p0m5j4 : Ark.batch (row 123266800 768 0 hitsValeRun768p0m5 stored768p0) (-4674) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p0m5j0
#print axioms A366724.Vale.checkedValeRun768p0m5j1
#print axioms A366724.Vale.checkedValeRun768p0m5j2
#print axioms A366724.Vale.checkedValeRun768p0m5j3
#print axioms A366724.Vale.checkedValeRun768p0m5j4
