import ValeWitness1
import ValeSeal1p28
import ValeRun1p28m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p28m0 : Pane 1469900 1 28 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=411) (r₀:=2) (m:=408) (j:=819)
      (stitch (l:=(-409)) (n:=354) (r₀:=(-55)) (m:=57) (j:=411)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=354) (k:=28) (by decide) tested1p28 checkedValeRun1p28m0j0 localValeRun1p28m0)
      (rows (h:=1469900) (g:=1) (b:=(-55)) (n:=57) (k:=28) (by decide) tested1p28 checkedValeRun1p28m0j1 localValeRun1p28m0) (by decide) (by decide))
      (stitch (l:=2) (n:=57) (r₀:=59) (m:=351) (j:=408)
      (rows (h:=1469900) (g:=1) (b:=2) (n:=57) (k:=28) (by decide) tested1p28 checkedValeRun1p28m0j2 localValeRun1p28m0)
      (rows (h:=1469900) (g:=1) (b:=59) (n:=351) (k:=28) (by decide) tested1p28 checkedValeRun1p28m0j3 localValeRun1p28m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p28 : Strip 1469900 1 28 1 (tested 1) :=
  of_pane spanValeRun1p28m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p28
