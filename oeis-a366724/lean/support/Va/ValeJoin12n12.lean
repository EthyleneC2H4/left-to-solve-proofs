import ValeWitness12
import ValeSeal12n12
import ValeRun12n12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n12m0 : Pane 7704200 12 (-12) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2559) (r₀:=418) (m:=1724) (j:=4283)
      (stitch (l:=(-2141)) (n:=2429) (r₀:=288) (m:=130) (j:=2559)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=2429) (k:=(-12)) (by decide) tested12n12 checkedValeRun12n12m0j0 localValeRun12n12m0)
      (rows (h:=7704200) (g:=12) (b:=288) (n:=130) (k:=(-12)) (by decide) tested12n12 checkedValeRun12n12m0j1 localValeRun12n12m0) (by decide) (by decide))
      (stitch (l:=418) (n:=130) (r₀:=548) (m:=1594) (j:=1724)
      (rows (h:=7704200) (g:=12) (b:=418) (n:=130) (k:=(-12)) (by decide) tested12n12 checkedValeRun12n12m0j2 localValeRun12n12m0)
      (rows (h:=7704200) (g:=12) (b:=548) (n:=1594) (k:=(-12)) (by decide) tested12n12 checkedValeRun12n12m0j3 localValeRun12n12m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n12 : Strip 7704200 12 (-12) 1 (tested 12) :=
  of_pane spanValeRun12n12m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n12
