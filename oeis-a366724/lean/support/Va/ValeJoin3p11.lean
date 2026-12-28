import ValeWitness3
import ValeSeal3p11
import ValeRun3p11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p11m0 : Pane 3057500 3 11 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=824) (r₀:=(-26)) (m:=877) (j:=1701)
      (stitch (l:=(-850)) (n:=578) (r₀:=(-272)) (m:=246) (j:=824)
      (stitch (l:=(-850)) (n:=414) (r₀:=(-436)) (m:=164) (j:=578)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=414) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j0 localValeRun3p11m0)
      (stitch (l:=(-436)) (n:=82) (r₀:=(-354)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-436)) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j1 localValeRun3p11m0)
      (rows (h:=3057500) (g:=3) (b:=(-354)) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j2 localValeRun3p11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-272)) (n:=82) (r₀:=(-190)) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-272)) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j3 localValeRun3p11m0)
      (stitch (l:=(-190)) (n:=82) (r₀:=(-108)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-190)) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j4 localValeRun3p11m0)
      (rows (h:=3057500) (g:=3) (b:=(-108)) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j5 localValeRun3p11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-26)) (n:=246) (r₀:=220) (m:=631) (j:=877)
      (stitch (l:=(-26)) (n:=82) (r₀:=56) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-26)) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j6 localValeRun3p11m0)
      (stitch (l:=56) (n:=82) (r₀:=138) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=56) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j7 localValeRun3p11m0)
      (rows (h:=3057500) (g:=3) (b:=138) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j8 localValeRun3p11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=220) (n:=82) (r₀:=302) (m:=549) (j:=631)
      (rows (h:=3057500) (g:=3) (b:=220) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j9 localValeRun3p11m0)
      (stitch (l:=302) (n:=82) (r₀:=384) (m:=467) (j:=549)
      (rows (h:=3057500) (g:=3) (b:=302) (n:=82) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j10 localValeRun3p11m0)
      (rows (h:=3057500) (g:=3) (b:=384) (n:=467) (k:=11) (by decide) tested3p11 checkedValeRun3p11m0j11 localValeRun3p11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p11 : Strip 3057500 3 11 1 (tested 3) :=
  of_pane spanValeRun3p11m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p11
