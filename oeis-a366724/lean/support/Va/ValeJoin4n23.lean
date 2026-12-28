import ValeWitness4
import ValeSeal4n23
import ValeRun4n23m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n23m0 : Pane 3703800 4 (-23) (-1029) 2059 (tested 4) :=
  (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=2059) (k:=(-23)) (by decide) tested4n23 checkedValeRun4n23m0j0 localValeRun4n23m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n23 : Strip 3703800 4 (-23) 1 (tested 4) :=
  of_pane spanValeRun4n23m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n23
