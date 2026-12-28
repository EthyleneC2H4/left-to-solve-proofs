import ValeWitness12
import ValeSeal12n9
import ValeRun12n9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n9m0 : Pane 7704200 12 (-9) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2597) (r₀:=456) (m:=1686) (j:=4283)
      (stitch (l:=(-2141)) (n:=2207) (r₀:=66) (m:=390) (j:=2597)
      (stitch (l:=(-2141)) (n:=2077) (r₀:=(-64)) (m:=130) (j:=2207)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=2077) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j0 localValeRun12n9m0)
      (rows (h:=7704200) (g:=12) (b:=(-64)) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j1 localValeRun12n9m0) (by decide) (by decide))
      (stitch (l:=66) (n:=130) (r₀:=196) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=66) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j2 localValeRun12n9m0)
      (stitch (l:=196) (n:=130) (r₀:=326) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=196) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j3 localValeRun12n9m0)
      (rows (h:=7704200) (g:=12) (b:=326) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j4 localValeRun12n9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=456) (n:=260) (r₀:=716) (m:=1426) (j:=1686)
      (stitch (l:=456) (n:=130) (r₀:=586) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=456) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j5 localValeRun12n9m0)
      (rows (h:=7704200) (g:=12) (b:=586) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j6 localValeRun12n9m0) (by decide) (by decide))
      (stitch (l:=716) (n:=130) (r₀:=846) (m:=1296) (j:=1426)
      (rows (h:=7704200) (g:=12) (b:=716) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j7 localValeRun12n9m0)
      (stitch (l:=846) (n:=130) (r₀:=976) (m:=1166) (j:=1296)
      (rows (h:=7704200) (g:=12) (b:=846) (n:=130) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j8 localValeRun12n9m0)
      (rows (h:=7704200) (g:=12) (b:=976) (n:=1166) (k:=(-9)) (by decide) tested12n9 checkedValeRun12n9m0j9 localValeRun12n9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n9 : Strip 7704200 12 (-9) 1 (tested 12) :=
  of_pane spanValeRun12n9m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n9
