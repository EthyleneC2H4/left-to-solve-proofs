import ValeWitness12
import ValeSeal12n8
import ValeRun12n8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n8m0 : Pane 7704200 12 (-8) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2610) (r₀:=469) (m:=1673) (j:=4283)
      (stitch (l:=(-2141)) (n:=2220) (r₀:=79) (m:=390) (j:=2610)
      (stitch (l:=(-2141)) (n:=1960) (r₀:=(-181)) (m:=260) (j:=2220)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1960) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j0 localValeRun12n8m0)
      (stitch (l:=(-181)) (n:=130) (r₀:=(-51)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-181)) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j1 localValeRun12n8m0)
      (rows (h:=7704200) (g:=12) (b:=(-51)) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j2 localValeRun12n8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=79) (n:=130) (r₀:=209) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=79) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j3 localValeRun12n8m0)
      (stitch (l:=209) (n:=130) (r₀:=339) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=209) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j4 localValeRun12n8m0)
      (rows (h:=7704200) (g:=12) (b:=339) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j5 localValeRun12n8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=469) (n:=390) (r₀:=859) (m:=1283) (j:=1673)
      (stitch (l:=469) (n:=130) (r₀:=599) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=469) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j6 localValeRun12n8m0)
      (stitch (l:=599) (n:=130) (r₀:=729) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=599) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j7 localValeRun12n8m0)
      (rows (h:=7704200) (g:=12) (b:=729) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j8 localValeRun12n8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=859) (n:=130) (r₀:=989) (m:=1153) (j:=1283)
      (rows (h:=7704200) (g:=12) (b:=859) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j9 localValeRun12n8m0)
      (stitch (l:=989) (n:=130) (r₀:=1119) (m:=1023) (j:=1153)
      (rows (h:=7704200) (g:=12) (b:=989) (n:=130) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j10 localValeRun12n8m0)
      (rows (h:=7704200) (g:=12) (b:=1119) (n:=1023) (k:=(-8)) (by decide) tested12n8 checkedValeRun12n8m0j11 localValeRun12n8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n8 : Strip 7704200 12 (-8) 1 (tested 12) :=
  of_pane spanValeRun12n8m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n8
