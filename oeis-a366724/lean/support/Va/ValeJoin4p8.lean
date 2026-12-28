import ValeWitness4
import ValeSeal4p8
import ValeRun4p8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p8m0 : Pane 3703800 4 8 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=942) (r₀:=(-87)) (m:=1117) (j:=2059)
      (stitch (l:=(-1029)) (n:=582) (r₀:=(-447)) (m:=360) (j:=942)
      (stitch (l:=(-1029)) (n:=402) (r₀:=(-627)) (m:=180) (j:=582)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=402) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j0 localValeRun4p8m0)
      (stitch (l:=(-627)) (n:=90) (r₀:=(-537)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-627)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j1 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=(-537)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j2 localValeRun4p8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-447)) (n:=180) (r₀:=(-267)) (m:=180) (j:=360)
      (stitch (l:=(-447)) (n:=90) (r₀:=(-357)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-447)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j3 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=(-357)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j4 localValeRun4p8m0) (by decide) (by decide))
      (stitch (l:=(-267)) (n:=90) (r₀:=(-177)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-267)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j5 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=(-177)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j6 localValeRun4p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-87)) (n:=360) (r₀:=273) (m:=757) (j:=1117)
      (stitch (l:=(-87)) (n:=180) (r₀:=93) (m:=180) (j:=360)
      (stitch (l:=(-87)) (n:=90) (r₀:=3) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j7 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j8 localValeRun4p8m0) (by decide) (by decide))
      (stitch (l:=93) (n:=90) (r₀:=183) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j9 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=183) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j10 localValeRun4p8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=273) (n:=180) (r₀:=453) (m:=577) (j:=757)
      (stitch (l:=273) (n:=90) (r₀:=363) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=273) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j11 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=363) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j12 localValeRun4p8m0) (by decide) (by decide))
      (stitch (l:=453) (n:=90) (r₀:=543) (m:=487) (j:=577)
      (rows (h:=3703800) (g:=4) (b:=453) (n:=90) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j13 localValeRun4p8m0)
      (rows (h:=3703800) (g:=4) (b:=543) (n:=487) (k:=8) (by decide) tested4p8 checkedValeRun4p8m0j14 localValeRun4p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p8 : Strip 3703800 4 8 1 (tested 4) :=
  of_pane spanValeRun4p8m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p8
