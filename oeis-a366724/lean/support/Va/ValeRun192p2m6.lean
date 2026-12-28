import ValePage192p2
namespace A366724.Vale

def hitsValeRun192p2m6 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p2m6j0 : Ark.batch (row 48918500 192 384 hitsValeRun192p2m6 stored192p2) 7849 3600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p2m6j1 : Ark.batch (row 48918500 192 384 hitsValeRun192p2m6 stored192p2) 11449 2141=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun192p2m6j0
#print axioms A366724.Vale.checkedValeRun192p2m6j1
