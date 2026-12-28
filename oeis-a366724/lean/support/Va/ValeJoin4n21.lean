import ValeWitness4
import ValeSeal4n21
import ValeRun4n21m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n21m0 : Pane 3703800 4 (-21) (-1029) 2059 (tested 4) :=
  (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=2059) (k:=(-21)) (by decide) tested4n21 checkedValeRun4n21m0j0 localValeRun4n21m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n21 : Strip 3703800 4 (-21) 1 (tested 4) :=
  of_pane spanValeRun4n21m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n21
