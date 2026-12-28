import ValeWitness1
import ValeSeal1p33
import ValeRun1p33m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p33m0 : Pane 1469900 1 33 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=410) (r₀:=1) (m:=409) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=410) (k:=33) (by decide) tested1p33 checkedValeRun1p33m0j0 localValeRun1p33m0)
      (rows (h:=1469900) (g:=1) (b:=1) (n:=409) (k:=33) (by decide) tested1p33 checkedValeRun1p33m0j1 localValeRun1p33m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p33 : Strip 1469900 1 33 1 (tested 1) :=
  of_pane spanValeRun1p33m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p33
