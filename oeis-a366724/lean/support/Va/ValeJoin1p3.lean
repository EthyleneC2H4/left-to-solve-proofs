import ValeWitness1
import ValeSeal1p3
import ValeRun1p3m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p3m0 : Pane 1469900 1 3 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=427) (r₀:=18) (m:=392) (j:=819)
      (stitch (l:=(-409)) (n:=256) (r₀:=(-153)) (m:=171) (j:=427)
      (stitch (l:=(-409)) (n:=199) (r₀:=(-210)) (m:=57) (j:=256)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=199) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j0 localValeRun1p3m0)
      (rows (h:=1469900) (g:=1) (b:=(-210)) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j1 localValeRun1p3m0) (by decide) (by decide))
      (stitch (l:=(-153)) (n:=57) (r₀:=(-96)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-153)) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j2 localValeRun1p3m0)
      (stitch (l:=(-96)) (n:=57) (r₀:=(-39)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-96)) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j3 localValeRun1p3m0)
      (rows (h:=1469900) (g:=1) (b:=(-39)) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j4 localValeRun1p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=18) (n:=171) (r₀:=189) (m:=221) (j:=392)
      (stitch (l:=18) (n:=57) (r₀:=75) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=18) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j5 localValeRun1p3m0)
      (stitch (l:=75) (n:=57) (r₀:=132) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=75) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j6 localValeRun1p3m0)
      (rows (h:=1469900) (g:=1) (b:=132) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j7 localValeRun1p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=189) (n:=57) (r₀:=246) (m:=164) (j:=221)
      (rows (h:=1469900) (g:=1) (b:=189) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j8 localValeRun1p3m0)
      (stitch (l:=246) (n:=57) (r₀:=303) (m:=107) (j:=164)
      (rows (h:=1469900) (g:=1) (b:=246) (n:=57) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j9 localValeRun1p3m0)
      (rows (h:=1469900) (g:=1) (b:=303) (n:=107) (k:=3) (by decide) tested1p3 checkedValeRun1p3m0j10 localValeRun1p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p3 : Strip 1469900 1 3 1 (tested 1) :=
  of_pane spanValeRun1p3m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p3
