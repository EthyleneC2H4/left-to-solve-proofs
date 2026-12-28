import ValeWitness1
import ValeSeal1p36
import ValeRun1p36m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p36m0 : Pane 1469900 1 36 (-409) 819 (tested 1) :=
  (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=819) (k:=36) (by decide) tested1p36 checkedValeRun1p36m0j0 localValeRun1p36m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p36 : Strip 1469900 1 36 1 (tested 1) :=
  of_pane spanValeRun1p36m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p36
