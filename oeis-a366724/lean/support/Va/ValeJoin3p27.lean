import ValeWitness3
import ValeSeal3p27
import ValeRun3p27m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p27m0 : Pane 3057500 3 27 (-850) 1701 (tested 3) :=
  (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=1701) (k:=27) (by decide) tested3p27 checkedValeRun3p27m0j0 localValeRun3p27m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p27 : Strip 3057500 3 27 1 (tested 3) :=
  of_pane spanValeRun3p27m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p27
