import ValeWitness1
import ValeSeal1n29
import ValeRun1n29m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n29m0 : Pane 1469900 1 (-29) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=511) (r₀:=102) (m:=308) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=511) (k:=(-29)) (by decide) tested1n29 checkedValeRun1n29m0j0 localValeRun1n29m0)
      (rows (h:=1469900) (g:=1) (b:=102) (n:=308) (k:=(-29)) (by decide) tested1n29 checkedValeRun1n29m0j1 localValeRun1n29m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n29 : Strip 1469900 1 (-29) 1 (tested 1) :=
  of_pane spanValeRun1n29m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n29
