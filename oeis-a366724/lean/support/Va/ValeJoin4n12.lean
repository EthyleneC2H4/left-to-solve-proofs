import ValeWitness4
import ValeSeal4n12
import ValeRun4n12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n12m0 : Pane 3703800 4 (-12) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1258) (r₀:=229) (m:=801) (j:=2059)
      (stitch (l:=(-1029)) (n:=1078) (r₀:=49) (m:=180) (j:=1258)
      (stitch (l:=(-1029)) (n:=988) (r₀:=(-41)) (m:=90) (j:=1078)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=988) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j0 localValeRun4n12m0)
      (rows (h:=3703800) (g:=4) (b:=(-41)) (n:=90) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j1 localValeRun4n12m0) (by decide) (by decide))
      (stitch (l:=49) (n:=90) (r₀:=139) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=49) (n:=90) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j2 localValeRun4n12m0)
      (rows (h:=3703800) (g:=4) (b:=139) (n:=90) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j3 localValeRun4n12m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=229) (n:=180) (r₀:=409) (m:=621) (j:=801)
      (stitch (l:=229) (n:=90) (r₀:=319) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=229) (n:=90) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j4 localValeRun4n12m0)
      (rows (h:=3703800) (g:=4) (b:=319) (n:=90) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j5 localValeRun4n12m0) (by decide) (by decide))
      (stitch (l:=409) (n:=90) (r₀:=499) (m:=531) (j:=621)
      (rows (h:=3703800) (g:=4) (b:=409) (n:=90) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j6 localValeRun4n12m0)
      (rows (h:=3703800) (g:=4) (b:=499) (n:=531) (k:=(-12)) (by decide) tested4n12 checkedValeRun4n12m0j7 localValeRun4n12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n12 : Strip 3703800 4 (-12) 1 (tested 4) :=
  of_pane spanValeRun4n12m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n12
