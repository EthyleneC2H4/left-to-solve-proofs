import ValeWitness12
import ValeSeal12n15
import ValeRun12n15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n15m0 : Pane 7704200 12 (-15) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=3600) (r₀:=1459) (m:=683) (j:=4283)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=3600) (k:=(-15)) (by decide) tested12n15 checkedValeRun12n15m0j0 localValeRun12n15m0)
      (rows (h:=7704200) (g:=12) (b:=1459) (n:=683) (k:=(-15)) (by decide) tested12n15 checkedValeRun12n15m0j1 localValeRun12n15m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n15 : Strip 7704200 12 (-15) 1 (tested 12) :=
  of_pane spanValeRun12n15m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n15
