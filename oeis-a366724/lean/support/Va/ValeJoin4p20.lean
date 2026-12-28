import ValeWitness4
import ValeSeal4p20
import ValeRun4p20m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p20m0 : Pane 3703800 4 20 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1032) (r₀:=3) (m:=1027) (j:=2059)
      (stitch (l:=(-1029)) (n:=942) (r₀:=(-87)) (m:=90) (j:=1032)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=942) (k:=20) (by decide) tested4p20 checkedValeRun4p20m0j0 localValeRun4p20m0)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=20) (by decide) tested4p20 checkedValeRun4p20m0j1 localValeRun4p20m0) (by decide) (by decide))
      (stitch (l:=3) (n:=90) (r₀:=93) (m:=937) (j:=1027)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=20) (by decide) tested4p20 checkedValeRun4p20m0j2 localValeRun4p20m0)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=937) (k:=20) (by decide) tested4p20 checkedValeRun4p20m0j3 localValeRun4p20m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p20 : Strip 3703800 4 20 1 (tested 4) :=
  of_pane spanValeRun4p20m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p20
