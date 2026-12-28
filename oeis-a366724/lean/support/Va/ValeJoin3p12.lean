import ValeWitness3
import ValeSeal3p12
import ValeRun3p12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p12m0 : Pane 3057500 3 12 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=776) (r₀:=(-74)) (m:=925) (j:=1701)
      (stitch (l:=(-850)) (n:=530) (r₀:=(-320)) (m:=246) (j:=776)
      (stitch (l:=(-850)) (n:=448) (r₀:=(-402)) (m:=82) (j:=530)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=448) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j0 localValeRun3p12m0)
      (rows (h:=3057500) (g:=3) (b:=(-402)) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j1 localValeRun3p12m0) (by decide) (by decide))
      (stitch (l:=(-320)) (n:=82) (r₀:=(-238)) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-320)) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j2 localValeRun3p12m0)
      (stitch (l:=(-238)) (n:=82) (r₀:=(-156)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-238)) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j3 localValeRun3p12m0)
      (rows (h:=3057500) (g:=3) (b:=(-156)) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j4 localValeRun3p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-74)) (n:=246) (r₀:=172) (m:=679) (j:=925)
      (stitch (l:=(-74)) (n:=82) (r₀:=8) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-74)) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j5 localValeRun3p12m0)
      (stitch (l:=8) (n:=82) (r₀:=90) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=8) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j6 localValeRun3p12m0)
      (rows (h:=3057500) (g:=3) (b:=90) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j7 localValeRun3p12m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=172) (n:=82) (r₀:=254) (m:=597) (j:=679)
      (rows (h:=3057500) (g:=3) (b:=172) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j8 localValeRun3p12m0)
      (stitch (l:=254) (n:=82) (r₀:=336) (m:=515) (j:=597)
      (rows (h:=3057500) (g:=3) (b:=254) (n:=82) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j9 localValeRun3p12m0)
      (rows (h:=3057500) (g:=3) (b:=336) (n:=515) (k:=12) (by decide) tested3p12 checkedValeRun3p12m0j10 localValeRun3p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p12 : Strip 3057500 3 12 1 (tested 3) :=
  of_pane spanValeRun3p12m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p12
