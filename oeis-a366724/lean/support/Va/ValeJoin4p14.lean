import ValeWitness4
import ValeSeal4p14
import ValeRun4p14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p14m0 : Pane 3703800 4 14 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=942) (r₀:=(-87)) (m:=1117) (j:=2059)
      (stitch (l:=(-1029)) (n:=762) (r₀:=(-267)) (m:=180) (j:=942)
      (stitch (l:=(-1029)) (n:=672) (r₀:=(-357)) (m:=90) (j:=762)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=672) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j0 localValeRun4p14m0)
      (rows (h:=3703800) (g:=4) (b:=(-357)) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j1 localValeRun4p14m0) (by decide) (by decide))
      (stitch (l:=(-267)) (n:=90) (r₀:=(-177)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-267)) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j2 localValeRun4p14m0)
      (rows (h:=3703800) (g:=4) (b:=(-177)) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j3 localValeRun4p14m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-87)) (n:=180) (r₀:=93) (m:=937) (j:=1117)
      (stitch (l:=(-87)) (n:=90) (r₀:=3) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j4 localValeRun4p14m0)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j5 localValeRun4p14m0) (by decide) (by decide))
      (stitch (l:=93) (n:=90) (r₀:=183) (m:=847) (j:=937)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j6 localValeRun4p14m0)
      (stitch (l:=183) (n:=90) (r₀:=273) (m:=757) (j:=847)
      (rows (h:=3703800) (g:=4) (b:=183) (n:=90) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j7 localValeRun4p14m0)
      (rows (h:=3703800) (g:=4) (b:=273) (n:=757) (k:=14) (by decide) tested4p14 checkedValeRun4p14m0j8 localValeRun4p14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p14 : Strip 3703800 4 14 1 (tested 4) :=
  of_pane spanValeRun4p14m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p14
