import ValeWitness1
import ValeSeal1p20
import ValeRun1p20m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p20m0 : Pane 1469900 1 20 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=378) (r₀:=(-31)) (m:=441) (j:=819)
      (stitch (l:=(-409)) (n:=264) (r₀:=(-145)) (m:=114) (j:=378)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=264) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j0 localValeRun1p20m0)
      (stitch (l:=(-145)) (n:=57) (r₀:=(-88)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-145)) (n:=57) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j1 localValeRun1p20m0)
      (rows (h:=1469900) (g:=1) (b:=(-88)) (n:=57) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j2 localValeRun1p20m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-31)) (n:=114) (r₀:=83) (m:=327) (j:=441)
      (stitch (l:=(-31)) (n:=57) (r₀:=26) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-31)) (n:=57) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j3 localValeRun1p20m0)
      (rows (h:=1469900) (g:=1) (b:=26) (n:=57) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j4 localValeRun1p20m0) (by decide) (by decide))
      (stitch (l:=83) (n:=57) (r₀:=140) (m:=270) (j:=327)
      (rows (h:=1469900) (g:=1) (b:=83) (n:=57) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j5 localValeRun1p20m0)
      (rows (h:=1469900) (g:=1) (b:=140) (n:=270) (k:=20) (by decide) tested1p20 checkedValeRun1p20m0j6 localValeRun1p20m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p20 : Strip 1469900 1 20 1 (tested 1) :=
  of_pane spanValeRun1p20m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p20
