import ValeWitness3
import ValeSeal3n26
import ValeRun3n26m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n26m0 : Pane 3057500 3 (-26) (-850) 1701 (tested 3) :=
  (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=1701) (k:=(-26)) (by decide) tested3n26 checkedValeRun3n26m0j0 localValeRun3n26m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n26 : Strip 3057500 3 (-26) 1 (tested 3) :=
  of_pane spanValeRun3n26m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n26
