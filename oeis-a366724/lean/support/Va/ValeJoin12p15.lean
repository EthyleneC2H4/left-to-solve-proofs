import ValeWitness12
import ValeSeal12p15
import ValeRun12p15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p15m0 : Pane 7704200 12 15 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2056) (r₀:=(-85)) (m:=2227) (j:=4283)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=2056) (k:=15) (by decide) tested12p15 checkedValeRun12p15m0j0 localValeRun12p15m0)
      (stitch (l:=(-85)) (n:=130) (r₀:=45) (m:=2097) (j:=2227)
      (rows (h:=7704200) (g:=12) (b:=(-85)) (n:=130) (k:=15) (by decide) tested12p15 checkedValeRun12p15m0j1 localValeRun12p15m0)
      (rows (h:=7704200) (g:=12) (b:=45) (n:=2097) (k:=15) (by decide) tested12p15 checkedValeRun12p15m0j2 localValeRun12p15m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p15 : Strip 7704200 12 15 1 (tested 12) :=
  of_pane spanValeRun12p15m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p15
