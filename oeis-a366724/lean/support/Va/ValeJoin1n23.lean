import ValeWitness1
import ValeSeal1n23
import ValeRun1n23m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n23m0 : Pane 1469900 1 (-23) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=510) (r₀:=101) (m:=309) (j:=819)
      (stitch (l:=(-409)) (n:=453) (r₀:=44) (m:=57) (j:=510)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=453) (k:=(-23)) (by decide) tested1n23 checkedValeRun1n23m0j0 localValeRun1n23m0)
      (rows (h:=1469900) (g:=1) (b:=44) (n:=57) (k:=(-23)) (by decide) tested1n23 checkedValeRun1n23m0j1 localValeRun1n23m0) (by decide) (by decide))
      (stitch (l:=101) (n:=57) (r₀:=158) (m:=252) (j:=309)
      (rows (h:=1469900) (g:=1) (b:=101) (n:=57) (k:=(-23)) (by decide) tested1n23 checkedValeRun1n23m0j2 localValeRun1n23m0)
      (rows (h:=1469900) (g:=1) (b:=158) (n:=252) (k:=(-23)) (by decide) tested1n23 checkedValeRun1n23m0j3 localValeRun1n23m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n23 : Strip 1469900 1 (-23) 1 (tested 1) :=
  of_pane spanValeRun1n23m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n23
