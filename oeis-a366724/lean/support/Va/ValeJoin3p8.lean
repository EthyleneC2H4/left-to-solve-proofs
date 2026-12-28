import ValeWitness3
import ValeSeal3p8
import ValeRun3p8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p8m0 : Pane 3057500 3 8 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=805) (r₀:=(-45)) (m:=896) (j:=1701)
      (stitch (l:=(-850)) (n:=477) (r₀:=(-373)) (m:=328) (j:=805)
      (stitch (l:=(-850)) (n:=313) (r₀:=(-537)) (m:=164) (j:=477)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=313) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j0 localValeRun3p8m0)
      (stitch (l:=(-537)) (n:=82) (r₀:=(-455)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-537)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j1 localValeRun3p8m0)
      (rows (h:=3057500) (g:=3) (b:=(-455)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j2 localValeRun3p8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-373)) (n:=164) (r₀:=(-209)) (m:=164) (j:=328)
      (stitch (l:=(-373)) (n:=82) (r₀:=(-291)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-373)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j3 localValeRun3p8m0)
      (rows (h:=3057500) (g:=3) (b:=(-291)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j4 localValeRun3p8m0) (by decide) (by decide))
      (stitch (l:=(-209)) (n:=82) (r₀:=(-127)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-209)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j5 localValeRun3p8m0)
      (rows (h:=3057500) (g:=3) (b:=(-127)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j6 localValeRun3p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-45)) (n:=246) (r₀:=201) (m:=650) (j:=896)
      (stitch (l:=(-45)) (n:=82) (r₀:=37) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-45)) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j7 localValeRun3p8m0)
      (stitch (l:=37) (n:=82) (r₀:=119) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=37) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j8 localValeRun3p8m0)
      (rows (h:=3057500) (g:=3) (b:=119) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j9 localValeRun3p8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=201) (n:=164) (r₀:=365) (m:=486) (j:=650)
      (stitch (l:=201) (n:=82) (r₀:=283) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=201) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j10 localValeRun3p8m0)
      (rows (h:=3057500) (g:=3) (b:=283) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j11 localValeRun3p8m0) (by decide) (by decide))
      (stitch (l:=365) (n:=82) (r₀:=447) (m:=404) (j:=486)
      (rows (h:=3057500) (g:=3) (b:=365) (n:=82) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j12 localValeRun3p8m0)
      (rows (h:=3057500) (g:=3) (b:=447) (n:=404) (k:=8) (by decide) tested3p8 checkedValeRun3p8m0j13 localValeRun3p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p8 : Strip 3057500 3 8 1 (tested 3) :=
  of_pane spanValeRun3p8m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p8
