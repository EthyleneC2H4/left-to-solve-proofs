import ValeWitness1
import ValeSeal1n12
import ValeRun1n12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n12m0 : Pane 1469900 1 (-12) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=516) (r₀:=107) (m:=303) (j:=819)
      (stitch (l:=(-409)) (n:=402) (r₀:=(-7)) (m:=114) (j:=516)
      (stitch (l:=(-409)) (n:=345) (r₀:=(-64)) (m:=57) (j:=402)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=345) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j0 localValeRun1n12m0)
      (rows (h:=1469900) (g:=1) (b:=(-64)) (n:=57) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j1 localValeRun1n12m0) (by decide) (by decide))
      (stitch (l:=(-7)) (n:=57) (r₀:=50) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-7)) (n:=57) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j2 localValeRun1n12m0)
      (rows (h:=1469900) (g:=1) (b:=50) (n:=57) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j3 localValeRun1n12m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=107) (n:=114) (r₀:=221) (m:=189) (j:=303)
      (stitch (l:=107) (n:=57) (r₀:=164) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=107) (n:=57) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j4 localValeRun1n12m0)
      (rows (h:=1469900) (g:=1) (b:=164) (n:=57) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j5 localValeRun1n12m0) (by decide) (by decide))
      (stitch (l:=221) (n:=57) (r₀:=278) (m:=132) (j:=189)
      (rows (h:=1469900) (g:=1) (b:=221) (n:=57) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j6 localValeRun1n12m0)
      (rows (h:=1469900) (g:=1) (b:=278) (n:=132) (k:=(-12)) (by decide) tested1n12 checkedValeRun1n12m0j7 localValeRun1n12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n12 : Strip 1469900 1 (-12) 1 (tested 1) :=
  of_pane spanValeRun1n12m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n12
