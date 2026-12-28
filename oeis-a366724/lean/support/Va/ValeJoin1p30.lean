import ValeWitness1
import ValeSeal1p30
import ValeRun1p30m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p30m0 : Pane 1469900 1 30 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=376) (r₀:=(-33)) (m:=443) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=376) (k:=30) (by decide) tested1p30 checkedValeRun1p30m0j0 localValeRun1p30m0)
      (stitch (l:=(-33)) (n:=57) (r₀:=24) (m:=386) (j:=443)
      (rows (h:=1469900) (g:=1) (b:=(-33)) (n:=57) (k:=30) (by decide) tested1p30 checkedValeRun1p30m0j1 localValeRun1p30m0)
      (rows (h:=1469900) (g:=1) (b:=24) (n:=386) (k:=30) (by decide) tested1p30 checkedValeRun1p30m0j2 localValeRun1p30m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p30 : Strip 1469900 1 30 1 (tested 1) :=
  of_pane spanValeRun1p30m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p30
