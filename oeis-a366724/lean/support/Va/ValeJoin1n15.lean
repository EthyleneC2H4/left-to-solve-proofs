import ValeWitness1
import ValeSeal1n15
import ValeRun1n15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n15m0 : Pane 1469900 1 (-15) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=489) (r₀:=80) (m:=330) (j:=819)
      (stitch (l:=(-409)) (n:=375) (r₀:=(-34)) (m:=114) (j:=489)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=375) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j0 localValeRun1n15m0)
      (stitch (l:=(-34)) (n:=57) (r₀:=23) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-34)) (n:=57) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j1 localValeRun1n15m0)
      (rows (h:=1469900) (g:=1) (b:=23) (n:=57) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j2 localValeRun1n15m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=80) (n:=114) (r₀:=194) (m:=216) (j:=330)
      (stitch (l:=80) (n:=57) (r₀:=137) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=80) (n:=57) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j3 localValeRun1n15m0)
      (rows (h:=1469900) (g:=1) (b:=137) (n:=57) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j4 localValeRun1n15m0) (by decide) (by decide))
      (stitch (l:=194) (n:=57) (r₀:=251) (m:=159) (j:=216)
      (rows (h:=1469900) (g:=1) (b:=194) (n:=57) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j5 localValeRun1n15m0)
      (rows (h:=1469900) (g:=1) (b:=251) (n:=159) (k:=(-15)) (by decide) tested1n15 checkedValeRun1n15m0j6 localValeRun1n15m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n15 : Strip 1469900 1 (-15) 1 (tested 1) :=
  of_pane spanValeRun1n15m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n15
