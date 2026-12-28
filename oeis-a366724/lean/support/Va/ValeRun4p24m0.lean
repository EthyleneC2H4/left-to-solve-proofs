import ValePage4p24
namespace A366724.Vale

def hitsValeRun4p24m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun4p24m0j0 : Ark.batch (row 3703800 4 96 hitsValeRun4p24m0 stored4p24) (-1029) 2059=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun4p24m0j0
