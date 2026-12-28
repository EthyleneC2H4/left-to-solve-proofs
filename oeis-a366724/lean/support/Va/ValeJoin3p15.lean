import ValeWitness3
import ValeSeal3p15
import ValeRun3p15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p15m0 : Pane 3057500 3 15 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=795) (r₀:=(-55)) (m:=906) (j:=1701)
      (stitch (l:=(-850)) (n:=631) (r₀:=(-219)) (m:=164) (j:=795)
      (stitch (l:=(-850)) (n:=549) (r₀:=(-301)) (m:=82) (j:=631)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=549) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j0 localValeRun3p15m0)
      (rows (h:=3057500) (g:=3) (b:=(-301)) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j1 localValeRun3p15m0) (by decide) (by decide))
      (stitch (l:=(-219)) (n:=82) (r₀:=(-137)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-219)) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j2 localValeRun3p15m0)
      (rows (h:=3057500) (g:=3) (b:=(-137)) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j3 localValeRun3p15m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-55)) (n:=164) (r₀:=109) (m:=742) (j:=906)
      (stitch (l:=(-55)) (n:=82) (r₀:=27) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-55)) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j4 localValeRun3p15m0)
      (rows (h:=3057500) (g:=3) (b:=27) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j5 localValeRun3p15m0) (by decide) (by decide))
      (stitch (l:=109) (n:=82) (r₀:=191) (m:=660) (j:=742)
      (rows (h:=3057500) (g:=3) (b:=109) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j6 localValeRun3p15m0)
      (stitch (l:=191) (n:=82) (r₀:=273) (m:=578) (j:=660)
      (rows (h:=3057500) (g:=3) (b:=191) (n:=82) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j7 localValeRun3p15m0)
      (rows (h:=3057500) (g:=3) (b:=273) (n:=578) (k:=15) (by decide) tested3p15 checkedValeRun3p15m0j8 localValeRun3p15m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p15 : Strip 3057500 3 15 1 (tested 3) :=
  of_pane spanValeRun3p15m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p15
