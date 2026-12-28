import ValeWitness1
import ValeSeal1p8
import ValeRun1p8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p8m0 : Pane 1469900 1 8 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=378) (r₀:=(-31)) (m:=441) (j:=819)
      (stitch (l:=(-409)) (n:=207) (r₀:=(-202)) (m:=171) (j:=378)
      (stitch (l:=(-409)) (n:=150) (r₀:=(-259)) (m:=57) (j:=207)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=150) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j0 localValeRun1p8m0)
      (rows (h:=1469900) (g:=1) (b:=(-259)) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j1 localValeRun1p8m0) (by decide) (by decide))
      (stitch (l:=(-202)) (n:=57) (r₀:=(-145)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-202)) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j2 localValeRun1p8m0)
      (stitch (l:=(-145)) (n:=57) (r₀:=(-88)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-145)) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j3 localValeRun1p8m0)
      (rows (h:=1469900) (g:=1) (b:=(-88)) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j4 localValeRun1p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-31)) (n:=171) (r₀:=140) (m:=270) (j:=441)
      (stitch (l:=(-31)) (n:=57) (r₀:=26) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-31)) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j5 localValeRun1p8m0)
      (stitch (l:=26) (n:=57) (r₀:=83) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=26) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j6 localValeRun1p8m0)
      (rows (h:=1469900) (g:=1) (b:=83) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j7 localValeRun1p8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=140) (n:=57) (r₀:=197) (m:=213) (j:=270)
      (rows (h:=1469900) (g:=1) (b:=140) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j8 localValeRun1p8m0)
      (stitch (l:=197) (n:=57) (r₀:=254) (m:=156) (j:=213)
      (rows (h:=1469900) (g:=1) (b:=197) (n:=57) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j9 localValeRun1p8m0)
      (rows (h:=1469900) (g:=1) (b:=254) (n:=156) (k:=8) (by decide) tested1p8 checkedValeRun1p8m0j10 localValeRun1p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p8 : Strip 1469900 1 8 1 (tested 1) :=
  of_pane spanValeRun1p8m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p8
