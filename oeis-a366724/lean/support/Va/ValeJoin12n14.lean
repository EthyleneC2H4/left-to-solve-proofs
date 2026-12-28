import ValeWitness12
import ValeSeal12n14
import ValeRun12n14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n14m0 : Pane 7704200 12 (-14) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=3600) (r₀:=1459) (m:=683) (j:=4283)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=3600) (k:=(-14)) (by decide) tested12n14 checkedValeRun12n14m0j0 localValeRun12n14m0)
      (rows (h:=7704200) (g:=12) (b:=1459) (n:=683) (k:=(-14)) (by decide) tested12n14 checkedValeRun12n14m0j1 localValeRun12n14m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n14 : Strip 7704200 12 (-14) 1 (tested 12) :=
  of_pane spanValeRun12n14m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n14
