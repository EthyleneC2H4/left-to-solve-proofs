import ValeWitness4
import ValeSeal4n17
import ValeRun4n17m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n17m0 : Pane 3703800 4 (-17) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1183) (r₀:=154) (m:=876) (j:=2059)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1183) (k:=(-17)) (by decide) tested4n17 checkedValeRun4n17m0j0 localValeRun4n17m0)
      (stitch (l:=154) (n:=90) (r₀:=244) (m:=786) (j:=876)
      (rows (h:=3703800) (g:=4) (b:=154) (n:=90) (k:=(-17)) (by decide) tested4n17 checkedValeRun4n17m0j1 localValeRun4n17m0)
      (rows (h:=3703800) (g:=4) (b:=244) (n:=786) (k:=(-17)) (by decide) tested4n17 checkedValeRun4n17m0j2 localValeRun4n17m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n17 : Strip 3703800 4 (-17) 1 (tested 4) :=
  of_pane spanValeRun4n17m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n17
