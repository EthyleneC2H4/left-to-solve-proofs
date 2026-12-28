import ValeWitness1
import ValeSeal1p14
import ValeRun1p14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p14m0 : Pane 1469900 1 14 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=367) (r₀:=(-42)) (m:=452) (j:=819)
      (stitch (l:=(-409)) (n:=253) (r₀:=(-156)) (m:=114) (j:=367)
      (stitch (l:=(-409)) (n:=196) (r₀:=(-213)) (m:=57) (j:=253)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=196) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j0 localValeRun1p14m0)
      (rows (h:=1469900) (g:=1) (b:=(-213)) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j1 localValeRun1p14m0) (by decide) (by decide))
      (stitch (l:=(-156)) (n:=57) (r₀:=(-99)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-156)) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j2 localValeRun1p14m0)
      (rows (h:=1469900) (g:=1) (b:=(-99)) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j3 localValeRun1p14m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-42)) (n:=114) (r₀:=72) (m:=338) (j:=452)
      (stitch (l:=(-42)) (n:=57) (r₀:=15) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-42)) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j4 localValeRun1p14m0)
      (rows (h:=1469900) (g:=1) (b:=15) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j5 localValeRun1p14m0) (by decide) (by decide))
      (stitch (l:=72) (n:=57) (r₀:=129) (m:=281) (j:=338)
      (rows (h:=1469900) (g:=1) (b:=72) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j6 localValeRun1p14m0)
      (stitch (l:=129) (n:=57) (r₀:=186) (m:=224) (j:=281)
      (rows (h:=1469900) (g:=1) (b:=129) (n:=57) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j7 localValeRun1p14m0)
      (rows (h:=1469900) (g:=1) (b:=186) (n:=224) (k:=14) (by decide) tested1p14 checkedValeRun1p14m0j8 localValeRun1p14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p14 : Strip 1469900 1 14 1 (tested 1) :=
  of_pane spanValeRun1p14m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p14
