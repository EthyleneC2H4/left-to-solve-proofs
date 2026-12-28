import ValeWitness4
import ValeSeal4p24
import ValeRun4p24m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p24m0 : Pane 3703800 4 24 (-1029) 2059 (tested 4) :=
  (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=2059) (k:=24) (by decide) tested4p24 checkedValeRun4p24m0j0 localValeRun4p24m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p24 : Strip 3703800 4 24 1 (tested 4) :=
  of_pane spanValeRun4p24m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p24
