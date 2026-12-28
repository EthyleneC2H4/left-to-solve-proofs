import ValeWitness3
import ValeSeal3p9
import ValeRun3p9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p9m0 : Pane 3057500 3 9 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=838) (r₀:=(-12)) (m:=863) (j:=1701)
      (stitch (l:=(-850)) (n:=510) (r₀:=(-340)) (m:=328) (j:=838)
      (stitch (l:=(-850)) (n:=346) (r₀:=(-504)) (m:=164) (j:=510)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=346) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j0 localValeRun3p9m0)
      (stitch (l:=(-504)) (n:=82) (r₀:=(-422)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-504)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j1 localValeRun3p9m0)
      (rows (h:=3057500) (g:=3) (b:=(-422)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j2 localValeRun3p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-340)) (n:=164) (r₀:=(-176)) (m:=164) (j:=328)
      (stitch (l:=(-340)) (n:=82) (r₀:=(-258)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-340)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j3 localValeRun3p9m0)
      (rows (h:=3057500) (g:=3) (b:=(-258)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j4 localValeRun3p9m0) (by decide) (by decide))
      (stitch (l:=(-176)) (n:=82) (r₀:=(-94)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-176)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j5 localValeRun3p9m0)
      (rows (h:=3057500) (g:=3) (b:=(-94)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j6 localValeRun3p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-12)) (n:=246) (r₀:=234) (m:=617) (j:=863)
      (stitch (l:=(-12)) (n:=82) (r₀:=70) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-12)) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j7 localValeRun3p9m0)
      (stitch (l:=70) (n:=82) (r₀:=152) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=70) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j8 localValeRun3p9m0)
      (rows (h:=3057500) (g:=3) (b:=152) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j9 localValeRun3p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=234) (n:=164) (r₀:=398) (m:=453) (j:=617)
      (stitch (l:=234) (n:=82) (r₀:=316) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=234) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j10 localValeRun3p9m0)
      (rows (h:=3057500) (g:=3) (b:=316) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j11 localValeRun3p9m0) (by decide) (by decide))
      (stitch (l:=398) (n:=82) (r₀:=480) (m:=371) (j:=453)
      (rows (h:=3057500) (g:=3) (b:=398) (n:=82) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j12 localValeRun3p9m0)
      (rows (h:=3057500) (g:=3) (b:=480) (n:=371) (k:=9) (by decide) tested3p9 checkedValeRun3p9m0j13 localValeRun3p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p9 : Strip 3057500 3 9 1 (tested 3) :=
  of_pane spanValeRun3p9m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p9
