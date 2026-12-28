import ValeWitness4
import ValeSeal4p12
import ValeRun4p12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p12m0 : Pane 3703800 4 12 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=942) (r₀:=(-87)) (m:=1117) (j:=2059)
      (stitch (l:=(-1029)) (n:=672) (r₀:=(-357)) (m:=270) (j:=942)
      (stitch (l:=(-1029)) (n:=582) (r₀:=(-447)) (m:=90) (j:=672)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=582) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j0 localValeRun4p12m0)
      (rows (h:=3703800) (g:=4) (b:=(-447)) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j1 localValeRun4p12m0) (by decide) (by decide))
      (stitch (l:=(-357)) (n:=90) (r₀:=(-267)) (m:=180) (j:=270)
      (rows (h:=3703800) (g:=4) (b:=(-357)) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j2 localValeRun4p12m0)
      (stitch (l:=(-267)) (n:=90) (r₀:=(-177)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-267)) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j3 localValeRun4p12m0)
      (rows (h:=3703800) (g:=4) (b:=(-177)) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j4 localValeRun4p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-87)) (n:=270) (r₀:=183) (m:=847) (j:=1117)
      (stitch (l:=(-87)) (n:=90) (r₀:=3) (m:=180) (j:=270)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j5 localValeRun4p12m0)
      (stitch (l:=3) (n:=90) (r₀:=93) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j6 localValeRun4p12m0)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j7 localValeRun4p12m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=183) (n:=90) (r₀:=273) (m:=757) (j:=847)
      (rows (h:=3703800) (g:=4) (b:=183) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j8 localValeRun4p12m0)
      (stitch (l:=273) (n:=90) (r₀:=363) (m:=667) (j:=757)
      (rows (h:=3703800) (g:=4) (b:=273) (n:=90) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j9 localValeRun4p12m0)
      (rows (h:=3703800) (g:=4) (b:=363) (n:=667) (k:=12) (by decide) tested4p12 checkedValeRun4p12m0j10 localValeRun4p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p12 : Strip 3703800 4 12 1 (tested 4) :=
  of_pane spanValeRun4p12m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p12
