import ValeWitness4
import ValeSeal4p22
import ValeRun4p22m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p22m0 : Pane 3703800 4 22 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1032) (r₀:=3) (m:=1027) (j:=2059)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1032) (k:=22) (by decide) tested4p22 checkedValeRun4p22m0j0 localValeRun4p22m0)
      (rows (h:=3703800) (g:=4) (b:=3) (n:=1027) (k:=22) (by decide) tested4p22 checkedValeRun4p22m0j1 localValeRun4p22m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p22 : Strip 3703800 4 22 1 (tested 4) :=
  of_pane spanValeRun4p22m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p22
