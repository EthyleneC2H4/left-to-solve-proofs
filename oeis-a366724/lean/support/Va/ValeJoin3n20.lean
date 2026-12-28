import ValeWitness3
import ValeSeal3n20
import ValeRun3n20m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n20m0 : Pane 3057500 3 (-20) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1023) (r₀:=173) (m:=678) (j:=1701)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=1023) (k:=(-20)) (by decide) tested3n20 checkedValeRun3n20m0j0 localValeRun3n20m0)
      (rows (h:=3057500) (g:=3) (b:=173) (n:=678) (k:=(-20)) (by decide) tested3n20 checkedValeRun3n20m0j1 localValeRun3n20m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n20 : Strip 3057500 3 (-20) 1 (tested 3) :=
  of_pane spanValeRun3n20m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n20
