import ValeWitness12
import ValeSeal12n6
import ValeRun12n6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n6m0 : Pane 7704200 12 (-6) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2635) (r₀:=494) (m:=1648) (j:=4283)
      (stitch (l:=(-2141)) (n:=2115) (r₀:=(-26)) (m:=520) (j:=2635)
      (stitch (l:=(-2141)) (n:=1855) (r₀:=(-286)) (m:=260) (j:=2115)
      (stitch (l:=(-2141)) (n:=1725) (r₀:=(-416)) (m:=130) (j:=1855)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1725) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j0 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=(-416)) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j1 localValeRun12n6m0) (by decide) (by decide))
      (stitch (l:=(-286)) (n:=130) (r₀:=(-156)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-286)) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j2 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=(-156)) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j3 localValeRun12n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-26)) (n:=260) (r₀:=234) (m:=260) (j:=520)
      (stitch (l:=(-26)) (n:=130) (r₀:=104) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-26)) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j4 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=104) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j5 localValeRun12n6m0) (by decide) (by decide))
      (stitch (l:=234) (n:=130) (r₀:=364) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=234) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j6 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=364) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j7 localValeRun12n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=494) (n:=520) (r₀:=1014) (m:=1128) (j:=1648)
      (stitch (l:=494) (n:=260) (r₀:=754) (m:=260) (j:=520)
      (stitch (l:=494) (n:=130) (r₀:=624) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=494) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j8 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=624) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j9 localValeRun12n6m0) (by decide) (by decide))
      (stitch (l:=754) (n:=130) (r₀:=884) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=754) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j10 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=884) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j11 localValeRun12n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1014) (n:=260) (r₀:=1274) (m:=868) (j:=1128)
      (stitch (l:=1014) (n:=130) (r₀:=1144) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=1014) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j12 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=1144) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j13 localValeRun12n6m0) (by decide) (by decide))
      (stitch (l:=1274) (n:=130) (r₀:=1404) (m:=738) (j:=868)
      (rows (h:=7704200) (g:=12) (b:=1274) (n:=130) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j14 localValeRun12n6m0)
      (rows (h:=7704200) (g:=12) (b:=1404) (n:=738) (k:=(-6)) (by decide) tested12n6 checkedValeRun12n6m0j15 localValeRun12n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n6 : Strip 7704200 12 (-6) 1 (tested 12) :=
  of_pane spanValeRun12n6m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n6
