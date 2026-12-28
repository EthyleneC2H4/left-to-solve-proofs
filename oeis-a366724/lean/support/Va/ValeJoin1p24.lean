import ValeWitness1
import ValeSeal1p24
import ValeRun1p24m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p24m0 : Pane 1469900 1 24 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=366) (r₀:=(-43)) (m:=453) (j:=819)
      (stitch (l:=(-409)) (n:=309) (r₀:=(-100)) (m:=57) (j:=366)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=309) (k:=24) (by decide) tested1p24 checkedValeRun1p24m0j0 localValeRun1p24m0)
      (rows (h:=1469900) (g:=1) (b:=(-100)) (n:=57) (k:=24) (by decide) tested1p24 checkedValeRun1p24m0j1 localValeRun1p24m0) (by decide) (by decide))
      (stitch (l:=(-43)) (n:=57) (r₀:=14) (m:=396) (j:=453)
      (rows (h:=1469900) (g:=1) (b:=(-43)) (n:=57) (k:=24) (by decide) tested1p24 checkedValeRun1p24m0j2 localValeRun1p24m0)
      (stitch (l:=14) (n:=57) (r₀:=71) (m:=339) (j:=396)
      (rows (h:=1469900) (g:=1) (b:=14) (n:=57) (k:=24) (by decide) tested1p24 checkedValeRun1p24m0j3 localValeRun1p24m0)
      (rows (h:=1469900) (g:=1) (b:=71) (n:=339) (k:=24) (by decide) tested1p24 checkedValeRun1p24m0j4 localValeRun1p24m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p24 : Strip 1469900 1 24 1 (tested 1) :=
  of_pane spanValeRun1p24m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p24
