import ValeWitness1
import ValeSeal1n21
import ValeRun1n21m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n21m0 : Pane 1469900 1 (-21) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=490) (r₀:=81) (m:=329) (j:=819)
      (stitch (l:=(-409)) (n:=433) (r₀:=24) (m:=57) (j:=490)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=433) (k:=(-21)) (by decide) tested1n21 checkedValeRun1n21m0j0 localValeRun1n21m0)
      (rows (h:=1469900) (g:=1) (b:=24) (n:=57) (k:=(-21)) (by decide) tested1n21 checkedValeRun1n21m0j1 localValeRun1n21m0) (by decide) (by decide))
      (stitch (l:=81) (n:=57) (r₀:=138) (m:=272) (j:=329)
      (rows (h:=1469900) (g:=1) (b:=81) (n:=57) (k:=(-21)) (by decide) tested1n21 checkedValeRun1n21m0j2 localValeRun1n21m0)
      (rows (h:=1469900) (g:=1) (b:=138) (n:=272) (k:=(-21)) (by decide) tested1n21 checkedValeRun1n21m0j3 localValeRun1n21m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n21 : Strip 1469900 1 (-21) 1 (tested 1) :=
  of_pane spanValeRun1n21m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n21
