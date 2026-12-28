import ValeWitness1
import ValeSeal1p6
import ValeRun1p6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p6m0 : Pane 1469900 1 6 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=397) (r₀:=(-12)) (m:=422) (j:=819)
      (stitch (l:=(-409)) (n:=226) (r₀:=(-183)) (m:=171) (j:=397)
      (stitch (l:=(-409)) (n:=169) (r₀:=(-240)) (m:=57) (j:=226)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=169) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j0 localValeRun1p6m0)
      (rows (h:=1469900) (g:=1) (b:=(-240)) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j1 localValeRun1p6m0) (by decide) (by decide))
      (stitch (l:=(-183)) (n:=57) (r₀:=(-126)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-183)) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j2 localValeRun1p6m0)
      (stitch (l:=(-126)) (n:=57) (r₀:=(-69)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-126)) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j3 localValeRun1p6m0)
      (rows (h:=1469900) (g:=1) (b:=(-69)) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j4 localValeRun1p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-12)) (n:=171) (r₀:=159) (m:=251) (j:=422)
      (stitch (l:=(-12)) (n:=57) (r₀:=45) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-12)) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j5 localValeRun1p6m0)
      (stitch (l:=45) (n:=57) (r₀:=102) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=45) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j6 localValeRun1p6m0)
      (rows (h:=1469900) (g:=1) (b:=102) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j7 localValeRun1p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=159) (n:=57) (r₀:=216) (m:=194) (j:=251)
      (rows (h:=1469900) (g:=1) (b:=159) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j8 localValeRun1p6m0)
      (stitch (l:=216) (n:=57) (r₀:=273) (m:=137) (j:=194)
      (rows (h:=1469900) (g:=1) (b:=216) (n:=57) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j9 localValeRun1p6m0)
      (rows (h:=1469900) (g:=1) (b:=273) (n:=137) (k:=6) (by decide) tested1p6 checkedValeRun1p6m0j10 localValeRun1p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p6 : Strip 1469900 1 6 1 (tested 1) :=
  of_pane spanValeRun1p6m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p6
