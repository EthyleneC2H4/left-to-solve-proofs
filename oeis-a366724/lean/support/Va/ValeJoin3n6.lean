import ValeWitness3
import ValeSeal3n6
import ValeRun3n6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n6m0 : Pane 3057500 3 (-6) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1022) (r₀:=172) (m:=679) (j:=1701)
      (stitch (l:=(-850)) (n:=776) (r₀:=(-74)) (m:=246) (j:=1022)
      (stitch (l:=(-850)) (n:=612) (r₀:=(-238)) (m:=164) (j:=776)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=612) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j0 localValeRun3n6m0)
      (stitch (l:=(-238)) (n:=82) (r₀:=(-156)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-238)) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j1 localValeRun3n6m0)
      (rows (h:=3057500) (g:=3) (b:=(-156)) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j2 localValeRun3n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-74)) (n:=82) (r₀:=8) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-74)) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j3 localValeRun3n6m0)
      (stitch (l:=8) (n:=82) (r₀:=90) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=8) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j4 localValeRun3n6m0)
      (rows (h:=3057500) (g:=3) (b:=90) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j5 localValeRun3n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=172) (n:=246) (r₀:=418) (m:=433) (j:=679)
      (stitch (l:=172) (n:=82) (r₀:=254) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=172) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j6 localValeRun3n6m0)
      (stitch (l:=254) (n:=82) (r₀:=336) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=254) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j7 localValeRun3n6m0)
      (rows (h:=3057500) (g:=3) (b:=336) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j8 localValeRun3n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=418) (n:=164) (r₀:=582) (m:=269) (j:=433)
      (stitch (l:=418) (n:=82) (r₀:=500) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=418) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j9 localValeRun3n6m0)
      (rows (h:=3057500) (g:=3) (b:=500) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j10 localValeRun3n6m0) (by decide) (by decide))
      (stitch (l:=582) (n:=82) (r₀:=664) (m:=187) (j:=269)
      (rows (h:=3057500) (g:=3) (b:=582) (n:=82) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j11 localValeRun3n6m0)
      (rows (h:=3057500) (g:=3) (b:=664) (n:=187) (k:=(-6)) (by decide) tested3n6 checkedValeRun3n6m0j12 localValeRun3n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n6 : Strip 3057500 3 (-6) 1 (tested 3) :=
  of_pane spanValeRun3n6m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n6
