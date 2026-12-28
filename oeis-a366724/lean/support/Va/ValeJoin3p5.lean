import ValeWitness3
import ValeSeal3p5
import ValeRun3p5m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p5m0 : Pane 3057500 3 5 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=864) (r₀:=14) (m:=837) (j:=1701)
      (stitch (l:=(-850)) (n:=536) (r₀:=(-314)) (m:=328) (j:=864)
      (stitch (l:=(-850)) (n:=372) (r₀:=(-478)) (m:=164) (j:=536)
      (stitch (l:=(-850)) (n:=290) (r₀:=(-560)) (m:=82) (j:=372)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=290) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j0 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=(-560)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j1 localValeRun3p5m0) (by decide) (by decide))
      (stitch (l:=(-478)) (n:=82) (r₀:=(-396)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-478)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j2 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=(-396)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j3 localValeRun3p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-314)) (n:=164) (r₀:=(-150)) (m:=164) (j:=328)
      (stitch (l:=(-314)) (n:=82) (r₀:=(-232)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-314)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j4 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=(-232)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j5 localValeRun3p5m0) (by decide) (by decide))
      (stitch (l:=(-150)) (n:=82) (r₀:=(-68)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-150)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j6 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=(-68)) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j7 localValeRun3p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=14) (n:=328) (r₀:=342) (m:=509) (j:=837)
      (stitch (l:=14) (n:=164) (r₀:=178) (m:=164) (j:=328)
      (stitch (l:=14) (n:=82) (r₀:=96) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=14) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j8 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=96) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j9 localValeRun3p5m0) (by decide) (by decide))
      (stitch (l:=178) (n:=82) (r₀:=260) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=178) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j10 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=260) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j11 localValeRun3p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=342) (n:=164) (r₀:=506) (m:=345) (j:=509)
      (stitch (l:=342) (n:=82) (r₀:=424) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=342) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j12 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=424) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j13 localValeRun3p5m0) (by decide) (by decide))
      (stitch (l:=506) (n:=82) (r₀:=588) (m:=263) (j:=345)
      (rows (h:=3057500) (g:=3) (b:=506) (n:=82) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j14 localValeRun3p5m0)
      (rows (h:=3057500) (g:=3) (b:=588) (n:=263) (k:=5) (by decide) tested3p5 checkedValeRun3p5m0j15 localValeRun3p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p5 : Strip 3057500 3 5 1 (tested 3) :=
  of_pane spanValeRun3p5m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p5
