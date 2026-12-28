import ValeWitness3
import ValeSeal3p14
import ValeRun3p14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p14m0 : Pane 3057500 3 14 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=843) (r₀:=(-7)) (m:=858) (j:=1701)
      (stitch (l:=(-850)) (n:=597) (r₀:=(-253)) (m:=246) (j:=843)
      (stitch (l:=(-850)) (n:=515) (r₀:=(-335)) (m:=82) (j:=597)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=515) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j0 localValeRun3p14m0)
      (rows (h:=3057500) (g:=3) (b:=(-335)) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j1 localValeRun3p14m0) (by decide) (by decide))
      (stitch (l:=(-253)) (n:=82) (r₀:=(-171)) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-253)) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j2 localValeRun3p14m0)
      (stitch (l:=(-171)) (n:=82) (r₀:=(-89)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-171)) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j3 localValeRun3p14m0)
      (rows (h:=3057500) (g:=3) (b:=(-89)) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j4 localValeRun3p14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-7)) (n:=164) (r₀:=157) (m:=694) (j:=858)
      (stitch (l:=(-7)) (n:=82) (r₀:=75) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-7)) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j5 localValeRun3p14m0)
      (rows (h:=3057500) (g:=3) (b:=75) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j6 localValeRun3p14m0) (by decide) (by decide))
      (stitch (l:=157) (n:=82) (r₀:=239) (m:=612) (j:=694)
      (rows (h:=3057500) (g:=3) (b:=157) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j7 localValeRun3p14m0)
      (stitch (l:=239) (n:=82) (r₀:=321) (m:=530) (j:=612)
      (rows (h:=3057500) (g:=3) (b:=239) (n:=82) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j8 localValeRun3p14m0)
      (rows (h:=3057500) (g:=3) (b:=321) (n:=530) (k:=14) (by decide) tested3p14 checkedValeRun3p14m0j9 localValeRun3p14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p14 : Strip 3057500 3 14 1 (tested 3) :=
  of_pane spanValeRun3p14m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p14
