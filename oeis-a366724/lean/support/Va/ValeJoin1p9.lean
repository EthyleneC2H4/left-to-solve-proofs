import ValeWitness1
import ValeSeal1p9
import ValeRun1p9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p9m0 : Pane 1469900 1 9 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=368) (r₀:=(-41)) (m:=451) (j:=819)
      (stitch (l:=(-409)) (n:=197) (r₀:=(-212)) (m:=171) (j:=368)
      (stitch (l:=(-409)) (n:=140) (r₀:=(-269)) (m:=57) (j:=197)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=140) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j0 localValeRun1p9m0)
      (rows (h:=1469900) (g:=1) (b:=(-269)) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j1 localValeRun1p9m0) (by decide) (by decide))
      (stitch (l:=(-212)) (n:=57) (r₀:=(-155)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-212)) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j2 localValeRun1p9m0)
      (stitch (l:=(-155)) (n:=57) (r₀:=(-98)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-155)) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j3 localValeRun1p9m0)
      (rows (h:=1469900) (g:=1) (b:=(-98)) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j4 localValeRun1p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-41)) (n:=171) (r₀:=130) (m:=280) (j:=451)
      (stitch (l:=(-41)) (n:=57) (r₀:=16) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-41)) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j5 localValeRun1p9m0)
      (stitch (l:=16) (n:=57) (r₀:=73) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=16) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j6 localValeRun1p9m0)
      (rows (h:=1469900) (g:=1) (b:=73) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j7 localValeRun1p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=130) (n:=57) (r₀:=187) (m:=223) (j:=280)
      (rows (h:=1469900) (g:=1) (b:=130) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j8 localValeRun1p9m0)
      (stitch (l:=187) (n:=57) (r₀:=244) (m:=166) (j:=223)
      (rows (h:=1469900) (g:=1) (b:=187) (n:=57) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j9 localValeRun1p9m0)
      (rows (h:=1469900) (g:=1) (b:=244) (n:=166) (k:=9) (by decide) tested1p9 checkedValeRun1p9m0j10 localValeRun1p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p9 : Strip 1469900 1 9 1 (tested 1) :=
  of_pane spanValeRun1p9m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p9
