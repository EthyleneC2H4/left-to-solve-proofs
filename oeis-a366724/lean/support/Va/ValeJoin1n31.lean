import ValeWitness1
import ValeSeal1n31
import ValeRun1n31m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n31m0 : Pane 1469900 1 (-31) (-409) 819 (tested 1) :=
  (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=819) (k:=(-31)) (by decide) tested1n31 checkedValeRun1n31m0j0 localValeRun1n31m0)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n31 : Strip 1469900 1 (-31) 1 (tested 1) :=
  of_pane spanValeRun1n31m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n31
