import ValeWitness1
import ValeSeal1n11
import ValeRun1n11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n11m0 : Pane 1469900 1 (-11) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=506) (r₀:=97) (m:=313) (j:=819)
      (stitch (l:=(-409)) (n:=392) (r₀:=(-17)) (m:=114) (j:=506)
      (stitch (l:=(-409)) (n:=335) (r₀:=(-74)) (m:=57) (j:=392)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=335) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j0 localValeRun1n11m0)
      (rows (h:=1469900) (g:=1) (b:=(-74)) (n:=57) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j1 localValeRun1n11m0) (by decide) (by decide))
      (stitch (l:=(-17)) (n:=57) (r₀:=40) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-17)) (n:=57) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j2 localValeRun1n11m0)
      (rows (h:=1469900) (g:=1) (b:=40) (n:=57) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j3 localValeRun1n11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=97) (n:=114) (r₀:=211) (m:=199) (j:=313)
      (stitch (l:=97) (n:=57) (r₀:=154) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=97) (n:=57) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j4 localValeRun1n11m0)
      (rows (h:=1469900) (g:=1) (b:=154) (n:=57) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j5 localValeRun1n11m0) (by decide) (by decide))
      (stitch (l:=211) (n:=57) (r₀:=268) (m:=142) (j:=199)
      (rows (h:=1469900) (g:=1) (b:=211) (n:=57) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j6 localValeRun1n11m0)
      (rows (h:=1469900) (g:=1) (b:=268) (n:=142) (k:=(-11)) (by decide) tested1n11 checkedValeRun1n11m0j7 localValeRun1n11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n11 : Strip 1469900 1 (-11) 1 (tested 1) :=
  of_pane spanValeRun1n11m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n11
