import ValeWitness1
import ValeSeal1n6
import ValeRun1n6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n6m0 : Pane 1469900 1 (-6) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=515) (r₀:=106) (m:=304) (j:=819)
      (stitch (l:=(-409)) (n:=344) (r₀:=(-65)) (m:=171) (j:=515)
      (stitch (l:=(-409)) (n:=287) (r₀:=(-122)) (m:=57) (j:=344)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=287) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j0 localValeRun1n6m0)
      (rows (h:=1469900) (g:=1) (b:=(-122)) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j1 localValeRun1n6m0) (by decide) (by decide))
      (stitch (l:=(-65)) (n:=57) (r₀:=(-8)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-65)) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j2 localValeRun1n6m0)
      (stitch (l:=(-8)) (n:=57) (r₀:=49) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-8)) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j3 localValeRun1n6m0)
      (rows (h:=1469900) (g:=1) (b:=49) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j4 localValeRun1n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=106) (n:=114) (r₀:=220) (m:=190) (j:=304)
      (stitch (l:=106) (n:=57) (r₀:=163) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=106) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j5 localValeRun1n6m0)
      (rows (h:=1469900) (g:=1) (b:=163) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j6 localValeRun1n6m0) (by decide) (by decide))
      (stitch (l:=220) (n:=57) (r₀:=277) (m:=133) (j:=190)
      (rows (h:=1469900) (g:=1) (b:=220) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j7 localValeRun1n6m0)
      (stitch (l:=277) (n:=57) (r₀:=334) (m:=76) (j:=133)
      (rows (h:=1469900) (g:=1) (b:=277) (n:=57) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j8 localValeRun1n6m0)
      (rows (h:=1469900) (g:=1) (b:=334) (n:=76) (k:=(-6)) (by decide) tested1n6 checkedValeRun1n6m0j9 localValeRun1n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n6 : Strip 1469900 1 (-6) 1 (tested 1) :=
  of_pane spanValeRun1n6m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n6
