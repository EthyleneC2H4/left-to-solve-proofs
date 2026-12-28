import ValeWitness1
import ValeSeal1p27
import ValeRun1p27m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p27m0 : Pane 1469900 1 27 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=400) (r₀:=(-9)) (m:=419) (j:=819)
      (stitch (l:=(-409)) (n:=343) (r₀:=(-66)) (m:=57) (j:=400)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=343) (k:=27) (by decide) tested1p27 checkedValeRun1p27m0j0 localValeRun1p27m0)
      (rows (h:=1469900) (g:=1) (b:=(-66)) (n:=57) (k:=27) (by decide) tested1p27 checkedValeRun1p27m0j1 localValeRun1p27m0) (by decide) (by decide))
      (stitch (l:=(-9)) (n:=57) (r₀:=48) (m:=362) (j:=419)
      (rows (h:=1469900) (g:=1) (b:=(-9)) (n:=57) (k:=27) (by decide) tested1p27 checkedValeRun1p27m0j2 localValeRun1p27m0)
      (rows (h:=1469900) (g:=1) (b:=48) (n:=362) (k:=27) (by decide) tested1p27 checkedValeRun1p27m0j3 localValeRun1p27m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p27 : Strip 1469900 1 27 1 (tested 1) :=
  of_pane spanValeRun1p27m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p27
