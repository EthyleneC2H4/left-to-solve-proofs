import ValePage12n13
namespace A366724.Vale

def hitsValeRun12n13m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12n13m0j0 : Ark.batch (row 7704200 12 (-156) hitsValeRun12n13m0 stored12n13) (-2141) 2546=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun12n13m0j1 : Ark.batch (row 7704200 12 (-156) hitsValeRun12n13m0 stored12n13) 405 1737=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun12n13m0j0
#print axioms A366724.Vale.checkedValeRun12n13m0j1
