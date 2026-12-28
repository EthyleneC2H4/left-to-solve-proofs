import ValeWitness1
import ValeSeal1p17
import ValeRun1p17m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p17m0 : Pane 1469900 1 17 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=401) (r₀:=(-8)) (m:=418) (j:=819)
      (stitch (l:=(-409)) (n:=287) (r₀:=(-122)) (m:=114) (j:=401)
      (stitch (l:=(-409)) (n:=230) (r₀:=(-179)) (m:=57) (j:=287)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=230) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j0 localValeRun1p17m0)
      (rows (h:=1469900) (g:=1) (b:=(-179)) (n:=57) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j1 localValeRun1p17m0) (by decide) (by decide))
      (stitch (l:=(-122)) (n:=57) (r₀:=(-65)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-122)) (n:=57) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j2 localValeRun1p17m0)
      (rows (h:=1469900) (g:=1) (b:=(-65)) (n:=57) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j3 localValeRun1p17m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-8)) (n:=114) (r₀:=106) (m:=304) (j:=418)
      (stitch (l:=(-8)) (n:=57) (r₀:=49) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-8)) (n:=57) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j4 localValeRun1p17m0)
      (rows (h:=1469900) (g:=1) (b:=49) (n:=57) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j5 localValeRun1p17m0) (by decide) (by decide))
      (stitch (l:=106) (n:=57) (r₀:=163) (m:=247) (j:=304)
      (rows (h:=1469900) (g:=1) (b:=106) (n:=57) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j6 localValeRun1p17m0)
      (rows (h:=1469900) (g:=1) (b:=163) (n:=247) (k:=17) (by decide) tested1p17 checkedValeRun1p17m0j7 localValeRun1p17m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p17 : Strip 1469900 1 17 1 (tested 1) :=
  of_pane spanValeRun1p17m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p17
