import ValeWitness4
import ValeSeal4p18
import ValeRun4p18m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p18m0 : Pane 3703800 4 18 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1032) (r₀:=3) (m:=1027) (j:=2059)
      (stitch (l:=(-1029)) (n:=852) (r₀:=(-177)) (m:=180) (j:=1032)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=852) (k:=18) (by decide) tested4p18 checkedValeRun4p18m0j0 localValeRun4p18m0)
      (stitch (l:=(-177)) (n:=90) (r₀:=(-87)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-177)) (n:=90) (k:=18) (by decide) tested4p18 checkedValeRun4p18m0j1 localValeRun4p18m0)
      (rows (h:=3703800) (g:=4) (b:=(-87)) (n:=90) (k:=18) (by decide) tested4p18 checkedValeRun4p18m0j2 localValeRun4p18m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=3) (n:=90) (r₀:=93) (m:=937) (j:=1027)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=90) (k:=18) (by decide) tested4p18 checkedValeRun4p18m0j3 localValeRun4p18m0)
      (stitch (l:=93) (n:=90) (r₀:=183) (m:=847) (j:=937)
      (rows (h:=3703800) (g:=4) (b:=93) (n:=90) (k:=18) (by decide) tested4p18 checkedValeRun4p18m0j4 localValeRun4p18m0)
      (rows (h:=3703800) (g:=4) (b:=183) (n:=847) (k:=18) (by decide) tested4p18 checkedValeRun4p18m0j5 localValeRun4p18m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p18 : Strip 3703800 4 18 1 (tested 4) :=
  of_pane spanValeRun4p18m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p18
