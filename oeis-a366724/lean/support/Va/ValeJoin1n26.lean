import ValeWitness1
import ValeSeal1n26
import ValeRun1n26m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n26m0 : Pane 1469900 1 (-26) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=482) (r₀:=73) (m:=337) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=482) (k:=(-26)) (by decide) tested1n26 checkedValeRun1n26m0j0 localValeRun1n26m0)
      (stitch (l:=73) (n:=57) (r₀:=130) (m:=280) (j:=337)
      (rows (h:=1469900) (g:=1) (b:=73) (n:=57) (k:=(-26)) (by decide) tested1n26 checkedValeRun1n26m0j1 localValeRun1n26m0)
      (rows (h:=1469900) (g:=1) (b:=130) (n:=280) (k:=(-26)) (by decide) tested1n26 checkedValeRun1n26m0j2 localValeRun1n26m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n26 : Strip 1469900 1 (-26) 1 (tested 1) :=
  of_pane spanValeRun1n26m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n26
