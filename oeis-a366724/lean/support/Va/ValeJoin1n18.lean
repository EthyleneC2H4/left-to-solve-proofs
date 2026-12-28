import ValeWitness1
import ValeSeal1n18
import ValeRun1n18m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n18m0 : Pane 1469900 1 (-18) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=518) (r₀:=109) (m:=301) (j:=819)
      (stitch (l:=(-409)) (n:=404) (r₀:=(-5)) (m:=114) (j:=518)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=404) (k:=(-18)) (by decide) tested1n18 checkedValeRun1n18m0j0 localValeRun1n18m0)
      (stitch (l:=(-5)) (n:=57) (r₀:=52) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-5)) (n:=57) (k:=(-18)) (by decide) tested1n18 checkedValeRun1n18m0j1 localValeRun1n18m0)
      (rows (h:=1469900) (g:=1) (b:=52) (n:=57) (k:=(-18)) (by decide) tested1n18 checkedValeRun1n18m0j2 localValeRun1n18m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=109) (n:=57) (r₀:=166) (m:=244) (j:=301)
      (rows (h:=1469900) (g:=1) (b:=109) (n:=57) (k:=(-18)) (by decide) tested1n18 checkedValeRun1n18m0j3 localValeRun1n18m0)
      (stitch (l:=166) (n:=57) (r₀:=223) (m:=187) (j:=244)
      (rows (h:=1469900) (g:=1) (b:=166) (n:=57) (k:=(-18)) (by decide) tested1n18 checkedValeRun1n18m0j4 localValeRun1n18m0)
      (rows (h:=1469900) (g:=1) (b:=223) (n:=187) (k:=(-18)) (by decide) tested1n18 checkedValeRun1n18m0j5 localValeRun1n18m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n18 : Strip 1469900 1 (-18) 1 (tested 1) :=
  of_pane spanValeRun1n18m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n18
