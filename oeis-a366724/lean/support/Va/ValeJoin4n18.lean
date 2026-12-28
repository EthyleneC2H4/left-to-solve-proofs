import ValeWitness4
import ValeSeal4n18
import ValeRun4n18m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n18m0 : Pane 3703800 4 (-18) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1222) (r₀:=193) (m:=837) (j:=2059)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1222) (k:=(-18)) (by decide) tested4n18 checkedValeRun4n18m0j0 localValeRun4n18m0)
      (rows (h:=3703800) (g:=4) (b:=193) (n:=837) (k:=(-18)) (by decide) tested4n18 checkedValeRun4n18m0j1 localValeRun4n18m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n18 : Strip 3703800 4 (-18) 1 (tested 4) :=
  of_pane spanValeRun4n18m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n18
