import ValeWitness1
import ValeSeal1p31
import ValeRun1p31m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p31m0 : Pane 1469900 1 31 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=388) (r₀:=(-21)) (m:=431) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=388) (k:=31) (by decide) tested1p31 checkedValeRun1p31m0j0 localValeRun1p31m0)
      (stitch (l:=(-21)) (n:=57) (r₀:=36) (m:=374) (j:=431)
      (rows (h:=1469900) (g:=1) (b:=(-21)) (n:=57) (k:=31) (by decide) tested1p31 checkedValeRun1p31m0j1 localValeRun1p31m0)
      (rows (h:=1469900) (g:=1) (b:=36) (n:=374) (k:=31) (by decide) tested1p31 checkedValeRun1p31m0j2 localValeRun1p31m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p31 : Strip 1469900 1 31 1 (tested 1) :=
  of_pane spanValeRun1p31m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p31
