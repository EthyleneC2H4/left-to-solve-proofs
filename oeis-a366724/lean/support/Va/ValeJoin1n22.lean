import ValeWitness1
import ValeSeal1n22
import ValeRun1n22m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n22m0 : Pane 1469900 1 (-22) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=500) (r₀:=91) (m:=319) (j:=819)
      (stitch (l:=(-409)) (n:=443) (r₀:=34) (m:=57) (j:=500)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=443) (k:=(-22)) (by decide) tested1n22 checkedValeRun1n22m0j0 localValeRun1n22m0)
      (rows (h:=1469900) (g:=1) (b:=34) (n:=57) (k:=(-22)) (by decide) tested1n22 checkedValeRun1n22m0j1 localValeRun1n22m0) (by decide) (by decide))
      (stitch (l:=91) (n:=57) (r₀:=148) (m:=262) (j:=319)
      (rows (h:=1469900) (g:=1) (b:=91) (n:=57) (k:=(-22)) (by decide) tested1n22 checkedValeRun1n22m0j2 localValeRun1n22m0)
      (rows (h:=1469900) (g:=1) (b:=148) (n:=262) (k:=(-22)) (by decide) tested1n22 checkedValeRun1n22m0j3 localValeRun1n22m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n22 : Strip 1469900 1 (-22) 1 (tested 1) :=
  of_pane spanValeRun1n22m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n22
