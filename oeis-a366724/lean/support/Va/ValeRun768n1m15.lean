import ValePage768n1
namespace A366724.Vale

def hitsValeRun768n1m15 : Ark.Hits := [
  (-85308432,27149,-768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768n1m15j0 : Ark.batch (row 123266800 768 (-768) hitsValeRun768n1m15 stored768n1) 26729 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768n1m15j1 : Ark.batch (row 123266800 768 (-768) hitsValeRun768n1m15 stored768n1) 30329 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768n1m15j2 : Ark.batch (row 123266800 768 (-768) hitsValeRun768n1m15 stored768n1) 33929 313=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768n1m15j0
#print axioms A366724.Vale.checkedValeRun768n1m15j1
#print axioms A366724.Vale.checkedValeRun768n1m15j2
