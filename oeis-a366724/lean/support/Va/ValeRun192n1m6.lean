import ValePage192n1
namespace A366724.Vale

def hitsValeRun192n1m6 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192n1m6j0 : Ark.batch (row 48918500 192 (-192) hitsValeRun192n1m6 stored192n1) 11705 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192n1m6j1 : Ark.batch (row 48918500 192 (-192) hitsValeRun192n1m6 stored192n1) 12034 1556=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun192n1m6j0
#print axioms A366724.Vale.checkedValeRun192n1m6j1
