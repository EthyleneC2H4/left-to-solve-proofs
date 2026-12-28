import ValeWitness4
import ValeSeal4n15
import ValeRun4n15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n15m0 : Pane 3703800 4 (-15) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1195) (r₀:=166) (m:=864) (j:=2059)
      (stitch (l:=(-1029)) (n:=1105) (r₀:=76) (m:=90) (j:=1195)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1105) (k:=(-15)) (by decide) tested4n15 checkedValeRun4n15m0j0 localValeRun4n15m0)
      (rows (h:=3703800) (g:=4) (b:=76) (n:=90) (k:=(-15)) (by decide) tested4n15 checkedValeRun4n15m0j1 localValeRun4n15m0) (by decide) (by decide))
      (stitch (l:=166) (n:=90) (r₀:=256) (m:=774) (j:=864)
      (rows (h:=3703800) (g:=4) (b:=166) (n:=90) (k:=(-15)) (by decide) tested4n15 checkedValeRun4n15m0j2 localValeRun4n15m0)
      (stitch (l:=256) (n:=90) (r₀:=346) (m:=684) (j:=774)
      (rows (h:=3703800) (g:=4) (b:=256) (n:=90) (k:=(-15)) (by decide) tested4n15 checkedValeRun4n15m0j3 localValeRun4n15m0)
      (rows (h:=3703800) (g:=4) (b:=346) (n:=684) (k:=(-15)) (by decide) tested4n15 checkedValeRun4n15m0j4 localValeRun4n15m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n15 : Strip 3703800 4 (-15) 1 (tested 4) :=
  of_pane spanValeRun4n15m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n15
