import ValeWitness3
import ValeSeal3n12
import ValeRun3n12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n12m0 : Pane 3057500 3 (-12) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1034) (r₀:=184) (m:=667) (j:=1701)
      (stitch (l:=(-850)) (n:=870) (r₀:=20) (m:=164) (j:=1034)
      (stitch (l:=(-850)) (n:=788) (r₀:=(-62)) (m:=82) (j:=870)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=788) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j0 localValeRun3n12m0)
      (rows (h:=3057500) (g:=3) (b:=(-62)) (n:=82) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j1 localValeRun3n12m0) (by decide) (by decide))
      (stitch (l:=20) (n:=82) (r₀:=102) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=20) (n:=82) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j2 localValeRun3n12m0)
      (rows (h:=3057500) (g:=3) (b:=102) (n:=82) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j3 localValeRun3n12m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=184) (n:=164) (r₀:=348) (m:=503) (j:=667)
      (stitch (l:=184) (n:=82) (r₀:=266) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=184) (n:=82) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j4 localValeRun3n12m0)
      (rows (h:=3057500) (g:=3) (b:=266) (n:=82) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j5 localValeRun3n12m0) (by decide) (by decide))
      (stitch (l:=348) (n:=82) (r₀:=430) (m:=421) (j:=503)
      (rows (h:=3057500) (g:=3) (b:=348) (n:=82) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j6 localValeRun3n12m0)
      (rows (h:=3057500) (g:=3) (b:=430) (n:=421) (k:=(-12)) (by decide) tested3n12 checkedValeRun3n12m0j7 localValeRun3n12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n12 : Strip 3057500 3 (-12) 1 (tested 3) :=
  of_pane spanValeRun3n12m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n12
