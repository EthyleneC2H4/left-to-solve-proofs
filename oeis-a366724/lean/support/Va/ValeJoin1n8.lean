import ValeWitness1
import ValeSeal1n8
import ValeRun1n8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n8m0 : Pane 1469900 1 (-8) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=477) (r₀:=68) (m:=342) (j:=819)
      (stitch (l:=(-409)) (n:=363) (r₀:=(-46)) (m:=114) (j:=477)
      (stitch (l:=(-409)) (n:=306) (r₀:=(-103)) (m:=57) (j:=363)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=306) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j0 localValeRun1n8m0)
      (rows (h:=1469900) (g:=1) (b:=(-103)) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j1 localValeRun1n8m0) (by decide) (by decide))
      (stitch (l:=(-46)) (n:=57) (r₀:=11) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-46)) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j2 localValeRun1n8m0)
      (rows (h:=1469900) (g:=1) (b:=11) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j3 localValeRun1n8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=68) (n:=114) (r₀:=182) (m:=228) (j:=342)
      (stitch (l:=68) (n:=57) (r₀:=125) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=68) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j4 localValeRun1n8m0)
      (rows (h:=1469900) (g:=1) (b:=125) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j5 localValeRun1n8m0) (by decide) (by decide))
      (stitch (l:=182) (n:=57) (r₀:=239) (m:=171) (j:=228)
      (rows (h:=1469900) (g:=1) (b:=182) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j6 localValeRun1n8m0)
      (stitch (l:=239) (n:=57) (r₀:=296) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=239) (n:=57) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j7 localValeRun1n8m0)
      (rows (h:=1469900) (g:=1) (b:=296) (n:=114) (k:=(-8)) (by decide) tested1n8 checkedValeRun1n8m0j8 localValeRun1n8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n8 : Strip 1469900 1 (-8) 1 (tested 1) :=
  of_pane spanValeRun1n8m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n8
