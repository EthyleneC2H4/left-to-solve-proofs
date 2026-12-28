import ValeWitness3
import ValeSeal3n15
import ValeRun3n15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n15m0 : Pane 3057500 3 (-15) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1040) (r₀:=190) (m:=661) (j:=1701)
      (stitch (l:=(-850)) (n:=876) (r₀:=26) (m:=164) (j:=1040)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=876) (k:=(-15)) (by decide) tested3n15 checkedValeRun3n15m0j0 localValeRun3n15m0)
      (stitch (l:=26) (n:=82) (r₀:=108) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=26) (n:=82) (k:=(-15)) (by decide) tested3n15 checkedValeRun3n15m0j1 localValeRun3n15m0)
      (rows (h:=3057500) (g:=3) (b:=108) (n:=82) (k:=(-15)) (by decide) tested3n15 checkedValeRun3n15m0j2 localValeRun3n15m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=190) (n:=82) (r₀:=272) (m:=579) (j:=661)
      (rows (h:=3057500) (g:=3) (b:=190) (n:=82) (k:=(-15)) (by decide) tested3n15 checkedValeRun3n15m0j3 localValeRun3n15m0)
      (stitch (l:=272) (n:=82) (r₀:=354) (m:=497) (j:=579)
      (rows (h:=3057500) (g:=3) (b:=272) (n:=82) (k:=(-15)) (by decide) tested3n15 checkedValeRun3n15m0j4 localValeRun3n15m0)
      (rows (h:=3057500) (g:=3) (b:=354) (n:=497) (k:=(-15)) (by decide) tested3n15 checkedValeRun3n15m0j5 localValeRun3n15m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n15 : Strip 3057500 3 (-15) 1 (tested 3) :=
  of_pane spanValeRun3n15m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n15
