import ValeWitness1
import ValeSeal1p34
import ValeRun1p34m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p34m0 : Pane 1469900 1 34 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=422) (r₀:=13) (m:=397) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=422) (k:=34) (by decide) tested1p34 checkedValeRun1p34m0j0 localValeRun1p34m0)
      (rows (h:=1469900) (g:=1) (b:=13) (n:=397) (k:=34) (by decide) tested1p34 checkedValeRun1p34m0j1 localValeRun1p34m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p34 : Strip 1469900 1 34 1 (tested 1) :=
  of_pane spanValeRun1p34m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p34
