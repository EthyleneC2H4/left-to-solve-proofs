import ValeWitness1
import ValeSeal1n20
import ValeRun1n20m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n20m0 : Pane 1469900 1 (-20) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=480) (r₀:=71) (m:=339) (j:=819)
      (stitch (l:=(-409)) (n:=423) (r₀:=14) (m:=57) (j:=480)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=423) (k:=(-20)) (by decide) tested1n20 checkedValeRun1n20m0j0 localValeRun1n20m0)
      (rows (h:=1469900) (g:=1) (b:=14) (n:=57) (k:=(-20)) (by decide) tested1n20 checkedValeRun1n20m0j1 localValeRun1n20m0) (by decide) (by decide))
      (stitch (l:=71) (n:=57) (r₀:=128) (m:=282) (j:=339)
      (rows (h:=1469900) (g:=1) (b:=71) (n:=57) (k:=(-20)) (by decide) tested1n20 checkedValeRun1n20m0j2 localValeRun1n20m0)
      (stitch (l:=128) (n:=57) (r₀:=185) (m:=225) (j:=282)
      (rows (h:=1469900) (g:=1) (b:=128) (n:=57) (k:=(-20)) (by decide) tested1n20 checkedValeRun1n20m0j3 localValeRun1n20m0)
      (rows (h:=1469900) (g:=1) (b:=185) (n:=225) (k:=(-20)) (by decide) tested1n20 checkedValeRun1n20m0j4 localValeRun1n20m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n20 : Strip 1469900 1 (-20) 1 (tested 1) :=
  of_pane spanValeRun1n20m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n20
