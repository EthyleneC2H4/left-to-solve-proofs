import ValeWitness1
import ValeSeal1n19
import ValeRun1n19m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n19m0 : Pane 1469900 1 (-19) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=471) (r₀:=62) (m:=348) (j:=819)
      (stitch (l:=(-409)) (n:=414) (r₀:=5) (m:=57) (j:=471)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=414) (k:=(-19)) (by decide) tested1n19 checkedValeRun1n19m0j0 localValeRun1n19m0)
      (rows (h:=1469900) (g:=1) (b:=5) (n:=57) (k:=(-19)) (by decide) tested1n19 checkedValeRun1n19m0j1 localValeRun1n19m0) (by decide) (by decide))
      (stitch (l:=62) (n:=57) (r₀:=119) (m:=291) (j:=348)
      (rows (h:=1469900) (g:=1) (b:=62) (n:=57) (k:=(-19)) (by decide) tested1n19 checkedValeRun1n19m0j2 localValeRun1n19m0)
      (stitch (l:=119) (n:=57) (r₀:=176) (m:=234) (j:=291)
      (rows (h:=1469900) (g:=1) (b:=119) (n:=57) (k:=(-19)) (by decide) tested1n19 checkedValeRun1n19m0j3 localValeRun1n19m0)
      (rows (h:=1469900) (g:=1) (b:=176) (n:=234) (k:=(-19)) (by decide) tested1n19 checkedValeRun1n19m0j4 localValeRun1n19m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n19 : Strip 1469900 1 (-19) 1 (tested 1) :=
  of_pane spanValeRun1n19m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n19
