import ValeWitness3
import ValeSeal3n4
import ValeRun3n4m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n4m0 : Pane 3057500 3 (-4) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1046) (r₀:=196) (m:=655) (j:=1701)
      (stitch (l:=(-850)) (n:=718) (r₀:=(-132)) (m:=328) (j:=1046)
      (stitch (l:=(-850)) (n:=554) (r₀:=(-296)) (m:=164) (j:=718)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=554) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j0 localValeRun3n4m0)
      (stitch (l:=(-296)) (n:=82) (r₀:=(-214)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-296)) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j1 localValeRun3n4m0)
      (rows (h:=3057500) (g:=3) (b:=(-214)) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j2 localValeRun3n4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-132)) (n:=164) (r₀:=32) (m:=164) (j:=328)
      (stitch (l:=(-132)) (n:=82) (r₀:=(-50)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-132)) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j3 localValeRun3n4m0)
      (rows (h:=3057500) (g:=3) (b:=(-50)) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j4 localValeRun3n4m0) (by decide) (by decide))
      (stitch (l:=32) (n:=82) (r₀:=114) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=32) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j5 localValeRun3n4m0)
      (rows (h:=3057500) (g:=3) (b:=114) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j6 localValeRun3n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=196) (n:=246) (r₀:=442) (m:=409) (j:=655)
      (stitch (l:=196) (n:=82) (r₀:=278) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=196) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j7 localValeRun3n4m0)
      (stitch (l:=278) (n:=82) (r₀:=360) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=278) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j8 localValeRun3n4m0)
      (rows (h:=3057500) (g:=3) (b:=360) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j9 localValeRun3n4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=442) (n:=164) (r₀:=606) (m:=245) (j:=409)
      (stitch (l:=442) (n:=82) (r₀:=524) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=442) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j10 localValeRun3n4m0)
      (rows (h:=3057500) (g:=3) (b:=524) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j11 localValeRun3n4m0) (by decide) (by decide))
      (stitch (l:=606) (n:=82) (r₀:=688) (m:=163) (j:=245)
      (rows (h:=3057500) (g:=3) (b:=606) (n:=82) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j12 localValeRun3n4m0)
      (rows (h:=3057500) (g:=3) (b:=688) (n:=163) (k:=(-4)) (by decide) tested3n4 checkedValeRun3n4m0j13 localValeRun3n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n4 : Strip 3057500 3 (-4) 1 (tested 3) :=
  of_pane spanValeRun3n4m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n4
