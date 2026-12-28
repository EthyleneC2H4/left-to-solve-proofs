import ValeWitness1
import ValeSeal1p1
import ValeRun1p1m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p1m0 : Pane 1469900 1 1 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=446) (r₀:=37) (m:=373) (j:=819)
      (stitch (l:=(-409)) (n:=275) (r₀:=(-134)) (m:=171) (j:=446)
      (stitch (l:=(-409)) (n:=218) (r₀:=(-191)) (m:=57) (j:=275)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=218) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j0 localValeRun1p1m0)
      (rows (h:=1469900) (g:=1) (b:=(-191)) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j1 localValeRun1p1m0) (by decide) (by decide))
      (stitch (l:=(-134)) (n:=57) (r₀:=(-77)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-134)) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j2 localValeRun1p1m0)
      (stitch (l:=(-77)) (n:=57) (r₀:=(-20)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-77)) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j3 localValeRun1p1m0)
      (rows (h:=1469900) (g:=1) (b:=(-20)) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j4 localValeRun1p1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=37) (n:=171) (r₀:=208) (m:=202) (j:=373)
      (stitch (l:=37) (n:=57) (r₀:=94) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=37) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j5 localValeRun1p1m0)
      (stitch (l:=94) (n:=57) (r₀:=151) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=94) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j6 localValeRun1p1m0)
      (rows (h:=1469900) (g:=1) (b:=151) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j7 localValeRun1p1m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=208) (n:=57) (r₀:=265) (m:=145) (j:=202)
      (rows (h:=1469900) (g:=1) (b:=208) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j8 localValeRun1p1m0)
      (stitch (l:=265) (n:=57) (r₀:=322) (m:=88) (j:=145)
      (rows (h:=1469900) (g:=1) (b:=265) (n:=57) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j9 localValeRun1p1m0)
      (rows (h:=1469900) (g:=1) (b:=322) (n:=88) (k:=1) (by decide) tested1p1 checkedValeRun1p1m0j10 localValeRun1p1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p1 : Strip 1469900 1 1 1 (tested 1) :=
  of_pane spanValeRun1p1m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p1
