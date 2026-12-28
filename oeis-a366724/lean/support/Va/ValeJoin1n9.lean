import ValeWitness1
import ValeSeal1n9
import ValeRun1n9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n9m0 : Pane 1469900 1 (-9) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=487) (r₀:=78) (m:=332) (j:=819)
      (stitch (l:=(-409)) (n:=373) (r₀:=(-36)) (m:=114) (j:=487)
      (stitch (l:=(-409)) (n:=316) (r₀:=(-93)) (m:=57) (j:=373)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=316) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j0 localValeRun1n9m0)
      (rows (h:=1469900) (g:=1) (b:=(-93)) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j1 localValeRun1n9m0) (by decide) (by decide))
      (stitch (l:=(-36)) (n:=57) (r₀:=21) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-36)) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j2 localValeRun1n9m0)
      (rows (h:=1469900) (g:=1) (b:=21) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j3 localValeRun1n9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=78) (n:=114) (r₀:=192) (m:=218) (j:=332)
      (stitch (l:=78) (n:=57) (r₀:=135) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=78) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j4 localValeRun1n9m0)
      (rows (h:=1469900) (g:=1) (b:=135) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j5 localValeRun1n9m0) (by decide) (by decide))
      (stitch (l:=192) (n:=57) (r₀:=249) (m:=161) (j:=218)
      (rows (h:=1469900) (g:=1) (b:=192) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j6 localValeRun1n9m0)
      (stitch (l:=249) (n:=57) (r₀:=306) (m:=104) (j:=161)
      (rows (h:=1469900) (g:=1) (b:=249) (n:=57) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j7 localValeRun1n9m0)
      (rows (h:=1469900) (g:=1) (b:=306) (n:=104) (k:=(-9)) (by decide) tested1n9 checkedValeRun1n9m0j8 localValeRun1n9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n9 : Strip 1469900 1 (-9) 1 (tested 1) :=
  of_pane spanValeRun1n9m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n9
