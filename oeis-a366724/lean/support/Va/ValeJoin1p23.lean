import ValeWitness1
import ValeSeal1p23
import ValeRun1p23m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p23m0 : Pane 1469900 1 23 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=412) (r₀:=3) (m:=407) (j:=819)
      (stitch (l:=(-409)) (n:=298) (r₀:=(-111)) (m:=114) (j:=412)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=298) (k:=23) (by decide) tested1p23 checkedValeRun1p23m0j0 localValeRun1p23m0)
      (stitch (l:=(-111)) (n:=57) (r₀:=(-54)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-111)) (n:=57) (k:=23) (by decide) tested1p23 checkedValeRun1p23m0j1 localValeRun1p23m0)
      (rows (h:=1469900) (g:=1) (b:=(-54)) (n:=57) (k:=23) (by decide) tested1p23 checkedValeRun1p23m0j2 localValeRun1p23m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=3) (n:=57) (r₀:=60) (m:=350) (j:=407)
      (rows (h:=1469900) (g:=1) (b:=3) (n:=57) (k:=23) (by decide) tested1p23 checkedValeRun1p23m0j3 localValeRun1p23m0)
      (stitch (l:=60) (n:=57) (r₀:=117) (m:=293) (j:=350)
      (rows (h:=1469900) (g:=1) (b:=60) (n:=57) (k:=23) (by decide) tested1p23 checkedValeRun1p23m0j4 localValeRun1p23m0)
      (rows (h:=1469900) (g:=1) (b:=117) (n:=293) (k:=23) (by decide) tested1p23 checkedValeRun1p23m0j5 localValeRun1p23m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p23 : Strip 1469900 1 23 1 (tested 1) :=
  of_pane spanValeRun1p23m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p23
