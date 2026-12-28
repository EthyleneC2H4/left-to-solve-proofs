import ValeWitness12
import ValeSeal12p10
import ValeRun12p10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p10m0 : Pane 7704200 12 10 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2030) (r₀:=(-111)) (m:=2253) (j:=4283)
      (stitch (l:=(-2141)) (n:=1640) (r₀:=(-501)) (m:=390) (j:=2030)
      (stitch (l:=(-2141)) (n:=1380) (r₀:=(-761)) (m:=260) (j:=1640)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1380) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j0 localValeRun12p10m0)
      (stitch (l:=(-761)) (n:=130) (r₀:=(-631)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-761)) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j1 localValeRun12p10m0)
      (rows (h:=7704200) (g:=12) (b:=(-631)) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j2 localValeRun12p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-501)) (n:=130) (r₀:=(-371)) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=(-501)) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j3 localValeRun12p10m0)
      (stitch (l:=(-371)) (n:=130) (r₀:=(-241)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-371)) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j4 localValeRun12p10m0)
      (rows (h:=7704200) (g:=12) (b:=(-241)) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j5 localValeRun12p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-111)) (n:=390) (r₀:=279) (m:=1863) (j:=2253)
      (stitch (l:=(-111)) (n:=130) (r₀:=19) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=(-111)) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j6 localValeRun12p10m0)
      (stitch (l:=19) (n:=130) (r₀:=149) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=19) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j7 localValeRun12p10m0)
      (rows (h:=7704200) (g:=12) (b:=149) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j8 localValeRun12p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=279) (n:=260) (r₀:=539) (m:=1603) (j:=1863)
      (stitch (l:=279) (n:=130) (r₀:=409) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=279) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j9 localValeRun12p10m0)
      (rows (h:=7704200) (g:=12) (b:=409) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j10 localValeRun12p10m0) (by decide) (by decide))
      (stitch (l:=539) (n:=130) (r₀:=669) (m:=1473) (j:=1603)
      (rows (h:=7704200) (g:=12) (b:=539) (n:=130) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j11 localValeRun12p10m0)
      (rows (h:=7704200) (g:=12) (b:=669) (n:=1473) (k:=10) (by decide) tested12p10 checkedValeRun12p10m0j12 localValeRun12p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p10 : Strip 7704200 12 10 1 (tested 12) :=
  of_pane spanValeRun12p10m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p10
