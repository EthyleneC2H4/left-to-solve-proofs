import ValeWitness4
import ValeSeal4p10
import ValeRun4p10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p10m0 : Pane 3703800 4 10 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=942) (r₀:=(-87)) (m:=1117) (j:=2059)
      (stitch (l:=(-1029)) (n:=672) (r₀:=(-357)) (m:=270) (j:=942)
      (stitch (l:=(-1029)) (n:=492) (r₀:=(-537)) (m:=180) (j:=672)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=492) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j0 localValeRun4p10m0)
      (stitch (l:=(-537)) (n:=90) (r₀:=(-447)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-537)) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j1 localValeRun4p10m0)
      (rows (h:=3703800) (g:=4) (b:=(-447)) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j2 localValeRun4p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-357)) (n:=90) (r₀:=(-267)) (m:=180) (j:=270)
      (rows (h:=3703800) (g:=4) (b:=(-357)) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j3 localValeRun4p10m0)
      (stitch (l:=(-267)) (n:=90) (r₀:=(-177)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-267)) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j4 localValeRun4p10m0)
      (rows (h:=3703800) (g:=4) (b:=(-177)) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j5 localValeRun4p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-87)) (n:=270) (r₀:=183) (m:=847) (j:=1117)
      (stitch (l:=(-87)) (n:=90) (r₀:=3) (m:=180) (j:=270)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j6 localValeRun4p10m0)
      (stitch (l:=3) (n:=90) (r₀:=93) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j7 localValeRun4p10m0)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j8 localValeRun4p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=183) (n:=180) (r₀:=363) (m:=667) (j:=847)
      (stitch (l:=183) (n:=90) (r₀:=273) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=183) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j9 localValeRun4p10m0)
      (rows (h:=3703800) (g:=4) (b:=273) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j10 localValeRun4p10m0) (by decide) (by decide))
      (stitch (l:=363) (n:=90) (r₀:=453) (m:=577) (j:=667)
      (rows (h:=3703800) (g:=4) (b:=363) (n:=90) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j11 localValeRun4p10m0)
      (rows (h:=3703800) (g:=4) (b:=453) (n:=577) (k:=10) (by decide) tested4p10 checkedValeRun4p10m0j12 localValeRun4p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p10 : Strip 3703800 4 10 1 (tested 4) :=
  of_pane spanValeRun4p10m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p10
