import ValeWitness1
import ValeSeal1n28
import ValeRun1n28m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n28m0 : Pane 1469900 1 (-28) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=502) (r₀:=93) (m:=317) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=502) (k:=(-28)) (by decide) tested1n28 checkedValeRun1n28m0j0 localValeRun1n28m0)
      (rows (h:=1469900) (g:=1) (b:=93) (n:=317) (k:=(-28)) (by decide) tested1n28 checkedValeRun1n28m0j1 localValeRun1n28m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n28 : Strip 1469900 1 (-28) 1 (tested 1) :=
  of_pane spanValeRun1n28m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n28
