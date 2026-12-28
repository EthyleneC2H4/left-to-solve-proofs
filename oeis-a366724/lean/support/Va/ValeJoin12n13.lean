import ValeWitness12
import ValeSeal12n13
import ValeRun12n13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n13m0 : Pane 7704200 12 (-13) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2546) (r₀:=405) (m:=1737) (j:=4283)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=2546) (k:=(-13)) (by decide) tested12n13 checkedValeRun12n13m0j0 localValeRun12n13m0)
      (rows (h:=7704200) (g:=12) (b:=405) (n:=1737) (k:=(-13)) (by decide) tested12n13 checkedValeRun12n13m0j1 localValeRun12n13m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n13 : Strip 7704200 12 (-13) 1 (tested 12) :=
  of_pane spanValeRun12n13m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n13
