import ValeWitness12
import ValeSeal12p11
import ValeRun12p11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p11m0 : Pane 7704200 12 11 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2035) (r₀:=(-106)) (m:=2248) (j:=4283)
      (stitch (l:=(-2141)) (n:=1645) (r₀:=(-496)) (m:=390) (j:=2035)
      (stitch (l:=(-2141)) (n:=1515) (r₀:=(-626)) (m:=130) (j:=1645)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1515) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j0 localValeRun12p11m0)
      (rows (h:=7704200) (g:=12) (b:=(-626)) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j1 localValeRun12p11m0) (by decide) (by decide))
      (stitch (l:=(-496)) (n:=130) (r₀:=(-366)) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=(-496)) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j2 localValeRun12p11m0)
      (stitch (l:=(-366)) (n:=130) (r₀:=(-236)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-366)) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j3 localValeRun12p11m0)
      (rows (h:=7704200) (g:=12) (b:=(-236)) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j4 localValeRun12p11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-106)) (n:=390) (r₀:=284) (m:=1858) (j:=2248)
      (stitch (l:=(-106)) (n:=130) (r₀:=24) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=(-106)) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j5 localValeRun12p11m0)
      (stitch (l:=24) (n:=130) (r₀:=154) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=24) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j6 localValeRun12p11m0)
      (rows (h:=7704200) (g:=12) (b:=154) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j7 localValeRun12p11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=284) (n:=130) (r₀:=414) (m:=1728) (j:=1858)
      (rows (h:=7704200) (g:=12) (b:=284) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j8 localValeRun12p11m0)
      (stitch (l:=414) (n:=130) (r₀:=544) (m:=1598) (j:=1728)
      (rows (h:=7704200) (g:=12) (b:=414) (n:=130) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j9 localValeRun12p11m0)
      (rows (h:=7704200) (g:=12) (b:=544) (n:=1598) (k:=11) (by decide) tested12p11 checkedValeRun12p11m0j10 localValeRun12p11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p11 : Strip 7704200 12 11 1 (tested 12) :=
  of_pane spanValeRun12p11m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p11
