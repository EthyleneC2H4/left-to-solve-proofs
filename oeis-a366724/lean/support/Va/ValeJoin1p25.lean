import ValeWitness1
import ValeSeal1p25
import ValeRun1p25m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p25m0 : Pane 1469900 1 25 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=377) (r₀:=(-32)) (m:=442) (j:=819)
      (stitch (l:=(-409)) (n:=320) (r₀:=(-89)) (m:=57) (j:=377)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=320) (k:=25) (by decide) tested1p25 checkedValeRun1p25m0j0 localValeRun1p25m0)
      (rows (h:=1469900) (g:=1) (b:=(-89)) (n:=57) (k:=25) (by decide) tested1p25 checkedValeRun1p25m0j1 localValeRun1p25m0) (by decide) (by decide))
      (stitch (l:=(-32)) (n:=57) (r₀:=25) (m:=385) (j:=442)
      (rows (h:=1469900) (g:=1) (b:=(-32)) (n:=57) (k:=25) (by decide) tested1p25 checkedValeRun1p25m0j2 localValeRun1p25m0)
      (stitch (l:=25) (n:=57) (r₀:=82) (m:=328) (j:=385)
      (rows (h:=1469900) (g:=1) (b:=25) (n:=57) (k:=25) (by decide) tested1p25 checkedValeRun1p25m0j3 localValeRun1p25m0)
      (rows (h:=1469900) (g:=1) (b:=82) (n:=328) (k:=25) (by decide) tested1p25 checkedValeRun1p25m0j4 localValeRun1p25m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p25 : Strip 1469900 1 25 1 (tested 1) :=
  of_pane spanValeRun1p25m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p25
