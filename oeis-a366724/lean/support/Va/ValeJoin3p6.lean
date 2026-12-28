import ValeWitness3
import ValeSeal3p6
import ValeRun3p6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p6m0 : Pane 3057500 3 6 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=834) (r₀:=(-16)) (m:=867) (j:=1701)
      (stitch (l:=(-850)) (n:=506) (r₀:=(-344)) (m:=328) (j:=834)
      (stitch (l:=(-850)) (n:=342) (r₀:=(-508)) (m:=164) (j:=506)
      (stitch (l:=(-850)) (n:=260) (r₀:=(-590)) (m:=82) (j:=342)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=260) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j0 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=(-590)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j1 localValeRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-508)) (n:=82) (r₀:=(-426)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-508)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j2 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=(-426)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j3 localValeRun3p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-344)) (n:=164) (r₀:=(-180)) (m:=164) (j:=328)
      (stitch (l:=(-344)) (n:=82) (r₀:=(-262)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-344)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j4 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=(-262)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j5 localValeRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-180)) (n:=82) (r₀:=(-98)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-180)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j6 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=(-98)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j7 localValeRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-16)) (n:=328) (r₀:=312) (m:=539) (j:=867)
      (stitch (l:=(-16)) (n:=164) (r₀:=148) (m:=164) (j:=328)
      (stitch (l:=(-16)) (n:=82) (r₀:=66) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-16)) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j8 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=66) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j9 localValeRun3p6m0) (by decide) (by decide))
      (stitch (l:=148) (n:=82) (r₀:=230) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=148) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j10 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=230) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j11 localValeRun3p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=312) (n:=164) (r₀:=476) (m:=375) (j:=539)
      (stitch (l:=312) (n:=82) (r₀:=394) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=312) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j12 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=394) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j13 localValeRun3p6m0) (by decide) (by decide))
      (stitch (l:=476) (n:=82) (r₀:=558) (m:=293) (j:=375)
      (rows (h:=3057500) (g:=3) (b:=476) (n:=82) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j14 localValeRun3p6m0)
      (rows (h:=3057500) (g:=3) (b:=558) (n:=293) (k:=6) (by decide) tested3p6 checkedValeRun3p6m0j15 localValeRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p6 : Strip 3057500 3 6 1 (tested 3) :=
  of_pane spanValeRun3p6m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p6
