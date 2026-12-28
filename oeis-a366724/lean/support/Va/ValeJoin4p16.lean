import ValeWitness4
import ValeSeal4p16
import ValeRun4p16m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p16m0 : Pane 3703800 4 16 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1032) (r₀:=3) (m:=1027) (j:=2059)
      (stitch (l:=(-1029)) (n:=852) (r₀:=(-177)) (m:=180) (j:=1032)
      (stitch (l:=(-1029)) (n:=762) (r₀:=(-267)) (m:=90) (j:=852)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=762) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j0 localValeRun4p16m0)
      (rows (h:=3703800) (g:=4) (b:=(-267)) (n:=90) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j1 localValeRun4p16m0) (by decide) (by decide))
      (stitch (l:=(-177)) (n:=90) (r₀:=(-87)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-177)) (n:=90) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j2 localValeRun4p16m0)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j3 localValeRun4p16m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=3) (n:=180) (r₀:=183) (m:=847) (j:=1027)
      (stitch (l:=3) (n:=90) (r₀:=93) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j4 localValeRun4p16m0)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=90) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j5 localValeRun4p16m0) (by decide) (by decide))
      (stitch (l:=183) (n:=90) (r₀:=273) (m:=757) (j:=847)
      (rows (h:=3703800) (g:=4) (b:=183) (n:=90) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j6 localValeRun4p16m0)
      (rows (h:=3703800) (g:=4) (b:=273) (n:=757) (k:=16) (by decide) tested4p16 checkedValeRun4p16m0j7 localValeRun4p16m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p16 : Strip 3703800 4 16 1 (tested 4) :=
  of_pane spanValeRun4p16m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p16
