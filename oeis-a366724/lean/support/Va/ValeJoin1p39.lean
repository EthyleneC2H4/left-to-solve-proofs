import ValeWitness1
import ValeSeal1p39
import ValeRun1p39m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p39m0 : Pane 1469900 1 39 (-409) 819 (tested 1) :=
  (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=819) (k:=39) (by decide) tested1p39 checkedValeRun1p39m0j0 localValeRun1p39m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p39 : Strip 1469900 1 39 1 (tested 1) :=
  of_pane spanValeRun1p39m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p39
