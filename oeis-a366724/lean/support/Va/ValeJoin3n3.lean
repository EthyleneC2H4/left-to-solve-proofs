import ValeWitness3
import ValeSeal3n3
import ValeRun3n3m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n3m0 : Pane 3057500 3 (-3) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1016) (r₀:=166) (m:=685) (j:=1701)
      (stitch (l:=(-850)) (n:=688) (r₀:=(-162)) (m:=328) (j:=1016)
      (stitch (l:=(-850)) (n:=524) (r₀:=(-326)) (m:=164) (j:=688)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=524) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j0 localValeRun3n3m0)
      (stitch (l:=(-326)) (n:=82) (r₀:=(-244)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-326)) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j1 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=(-244)) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j2 localValeRun3n3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-162)) (n:=164) (r₀:=2) (m:=164) (j:=328)
      (stitch (l:=(-162)) (n:=82) (r₀:=(-80)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-162)) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j3 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=(-80)) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j4 localValeRun3n3m0) (by decide) (by decide))
      (stitch (l:=2) (n:=82) (r₀:=84) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=2) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j5 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=84) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j6 localValeRun3n3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=166) (n:=328) (r₀:=494) (m:=357) (j:=685)
      (stitch (l:=166) (n:=164) (r₀:=330) (m:=164) (j:=328)
      (stitch (l:=166) (n:=82) (r₀:=248) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=166) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j7 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=248) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j8 localValeRun3n3m0) (by decide) (by decide))
      (stitch (l:=330) (n:=82) (r₀:=412) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=330) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j9 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=412) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j10 localValeRun3n3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=494) (n:=164) (r₀:=658) (m:=193) (j:=357)
      (stitch (l:=494) (n:=82) (r₀:=576) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=494) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j11 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=576) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j12 localValeRun3n3m0) (by decide) (by decide))
      (stitch (l:=658) (n:=82) (r₀:=740) (m:=111) (j:=193)
      (rows (h:=3057500) (g:=3) (b:=658) (n:=82) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j13 localValeRun3n3m0)
      (rows (h:=3057500) (g:=3) (b:=740) (n:=111) (k:=(-3)) (by decide) tested3n3 checkedValeRun3n3m0j14 localValeRun3n3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n3 : Strip 3057500 3 (-3) 1 (tested 3) :=
  of_pane spanValeRun3n3m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n3
