import ValeWitness12
import ValeSeal12n11
import ValeRun12n11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n11m0 : Pane 7704200 12 (-11) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2571) (r₀:=430) (m:=1712) (j:=4283)
      (stitch (l:=(-2141)) (n:=2311) (r₀:=170) (m:=260) (j:=2571)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=2311) (k:=(-11)) (by decide) tested12n11 checkedValeRun12n11m0j0 localValeRun12n11m0)
      (stitch (l:=170) (n:=130) (r₀:=300) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=170) (n:=130) (k:=(-11)) (by decide) tested12n11 checkedValeRun12n11m0j1 localValeRun12n11m0)
      (rows (h:=7704200) (g:=12) (b:=300) (n:=130) (k:=(-11)) (by decide) tested12n11 checkedValeRun12n11m0j2 localValeRun12n11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=430) (n:=130) (r₀:=560) (m:=1582) (j:=1712)
      (rows (h:=7704200) (g:=12) (b:=430) (n:=130) (k:=(-11)) (by decide) tested12n11 checkedValeRun12n11m0j3 localValeRun12n11m0)
      (stitch (l:=560) (n:=130) (r₀:=690) (m:=1452) (j:=1582)
      (rows (h:=7704200) (g:=12) (b:=560) (n:=130) (k:=(-11)) (by decide) tested12n11 checkedValeRun12n11m0j4 localValeRun12n11m0)
      (rows (h:=7704200) (g:=12) (b:=690) (n:=1452) (k:=(-11)) (by decide) tested12n11 checkedValeRun12n11m0j5 localValeRun12n11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n11 : Strip 7704200 12 (-11) 1 (tested 12) :=
  of_pane spanValeRun12n11m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n11
