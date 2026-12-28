import ValeWitness1
import ValeSeal1n36
import ValeRun1n36m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n36m0 : Pane 1469900 1 (-36) (-409) 819 (tested 1) :=
  (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=819) (k:=(-36)) (by decide) tested1n36 checkedValeRun1n36m0j0 localValeRun1n36m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n36 : Strip 1469900 1 (-36) 1 (tested 1) :=
  of_pane spanValeRun1n36m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n36
