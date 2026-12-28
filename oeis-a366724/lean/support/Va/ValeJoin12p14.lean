import ValeWitness12
import ValeSeal12p14
import ValeRun12p14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p14m0 : Pane 7704200 12 14 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2051) (r₀:=(-90)) (m:=2232) (j:=4283)
      (stitch (l:=(-2141)) (n:=1921) (r₀:=(-220)) (m:=130) (j:=2051)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1921) (k:=14) (by decide) tested12p14 checkedValeRun12p14m0j0 localValeRun12p14m0)
      (rows (h:=7704200) (g:=12) (b:=(-220)) (n:=130) (k:=14) (by decide) tested12p14 checkedValeRun12p14m0j1 localValeRun12p14m0) (by decide) (by decide))
      (stitch (l:=(-90)) (n:=130) (r₀:=40) (m:=2102) (j:=2232)
      (rows (h:=7704200) (g:=12) (b:=(-90)) (n:=130) (k:=14) (by decide) tested12p14 checkedValeRun12p14m0j2 localValeRun12p14m0)
      (stitch (l:=40) (n:=130) (r₀:=170) (m:=1972) (j:=2102)
      (rows (h:=7704200) (g:=12) (b:=40) (n:=130) (k:=14) (by decide) tested12p14 checkedValeRun12p14m0j3 localValeRun12p14m0)
      (rows (h:=7704200) (g:=12) (b:=170) (n:=1972) (k:=14) (by decide) tested12p14 checkedValeRun12p14m0j4 localValeRun12p14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p14 : Strip 7704200 12 14 1 (tested 12) :=
  of_pane spanValeRun12p14m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p14
