import ValeWitness1
import ValeSeal1n25
import ValeRun1n25m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n25m0 : Pane 1469900 1 (-25) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=472) (r₀:=63) (m:=347) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=472) (k:=(-25)) (by decide) tested1n25 checkedValeRun1n25m0j0 localValeRun1n25m0)
      (stitch (l:=63) (n:=57) (r₀:=120) (m:=290) (j:=347)
      (rows (h:=1469900) (g:=1) (b:=63) (n:=57) (k:=(-25)) (by decide) tested1n25 checkedValeRun1n25m0j1 localValeRun1n25m0)
      (rows (h:=1469900) (g:=1) (b:=120) (n:=290) (k:=(-25)) (by decide) tested1n25 checkedValeRun1n25m0j2 localValeRun1n25m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n25 : Strip 1469900 1 (-25) 1 (tested 1) :=
  of_pane spanValeRun1n25m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n25
