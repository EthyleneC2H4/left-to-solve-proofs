import ValeWitness3
import ValeSeal3n2
import ValeRun3n2m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n2m0 : Pane 3057500 3 (-2) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1069) (r₀:=219) (m:=632) (j:=1701)
      (stitch (l:=(-850)) (n:=741) (r₀:=(-109)) (m:=328) (j:=1069)
      (stitch (l:=(-850)) (n:=577) (r₀:=(-273)) (m:=164) (j:=741)
      (stitch (l:=(-850)) (n:=495) (r₀:=(-355)) (m:=82) (j:=577)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=495) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j0 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=(-355)) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j1 localValeRun3n2m0) (by decide) (by decide))
      (stitch (l:=(-273)) (n:=82) (r₀:=(-191)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-273)) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j2 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=(-191)) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j3 localValeRun3n2m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-109)) (n:=164) (r₀:=55) (m:=164) (j:=328)
      (stitch (l:=(-109)) (n:=82) (r₀:=(-27)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-109)) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j4 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=(-27)) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j5 localValeRun3n2m0) (by decide) (by decide))
      (stitch (l:=55) (n:=82) (r₀:=137) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=55) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j6 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=137) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j7 localValeRun3n2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=219) (n:=328) (r₀:=547) (m:=304) (j:=632)
      (stitch (l:=219) (n:=164) (r₀:=383) (m:=164) (j:=328)
      (stitch (l:=219) (n:=82) (r₀:=301) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=219) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j8 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=301) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j9 localValeRun3n2m0) (by decide) (by decide))
      (stitch (l:=383) (n:=82) (r₀:=465) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=383) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j10 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=465) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j11 localValeRun3n2m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=547) (n:=164) (r₀:=711) (m:=140) (j:=304)
      (stitch (l:=547) (n:=82) (r₀:=629) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=547) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j12 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=629) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j13 localValeRun3n2m0) (by decide) (by decide))
      (stitch (l:=711) (n:=82) (r₀:=793) (m:=58) (j:=140)
      (rows (h:=3057500) (g:=3) (b:=711) (n:=82) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j14 localValeRun3n2m0)
      (rows (h:=3057500) (g:=3) (b:=793) (n:=58) (k:=(-2)) (by decide) tested3n2 checkedValeRun3n2m0j15 localValeRun3n2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n2 : Strip 3057500 3 (-2) 1 (tested 3) :=
  of_pane spanValeRun3n2m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n2
