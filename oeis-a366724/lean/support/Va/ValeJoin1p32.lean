import ValeWitness1
import ValeSeal1p32
import ValeRun1p32m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p32m0 : Pane 1469900 1 32 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=399) (r₀:=(-10)) (m:=420) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=399) (k:=32) (by decide) tested1p32 checkedValeRun1p32m0j0 localValeRun1p32m0)
      (rows (h:=1469900) (g:=1) (b:=(-10)) (n:=420) (k:=32) (by decide) tested1p32 checkedValeRun1p32m0j1 localValeRun1p32m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p32 : Strip 1469900 1 32 1 (tested 1) :=
  of_pane spanValeRun1p32m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p32
