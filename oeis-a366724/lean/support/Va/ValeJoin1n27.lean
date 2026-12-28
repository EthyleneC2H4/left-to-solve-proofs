import ValeWitness1
import ValeSeal1n27
import ValeRun1n27m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n27m0 : Pane 1469900 1 (-27) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=492) (r₀:=83) (m:=327) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=492) (k:=(-27)) (by decide) tested1n27 checkedValeRun1n27m0j0 localValeRun1n27m0)
      (rows (h:=1469900) (g:=1) (b:=83) (n:=327) (k:=(-27)) (by decide) tested1n27 checkedValeRun1n27m0j1 localValeRun1n27m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n27 : Strip 1469900 1 (-27) 1 (tested 1) :=
  of_pane spanValeRun1n27m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n27
