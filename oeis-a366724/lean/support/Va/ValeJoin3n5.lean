import ValeWitness3
import ValeSeal3n5
import ValeRun3n5m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n5m0 : Pane 3057500 3 (-5) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1075) (r₀:=225) (m:=626) (j:=1701)
      (stitch (l:=(-850)) (n:=747) (r₀:=(-103)) (m:=328) (j:=1075)
      (stitch (l:=(-850)) (n:=583) (r₀:=(-267)) (m:=164) (j:=747)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=583) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j0 localValeRun3n5m0)
      (stitch (l:=(-267)) (n:=82) (r₀:=(-185)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-267)) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j1 localValeRun3n5m0)
      (rows (h:=3057500) (g:=3) (b:=(-185)) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j2 localValeRun3n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-103)) (n:=164) (r₀:=61) (m:=164) (j:=328)
      (stitch (l:=(-103)) (n:=82) (r₀:=(-21)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-103)) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j3 localValeRun3n5m0)
      (rows (h:=3057500) (g:=3) (b:=(-21)) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j4 localValeRun3n5m0) (by decide) (by decide))
      (stitch (l:=61) (n:=82) (r₀:=143) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=61) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j5 localValeRun3n5m0)
      (rows (h:=3057500) (g:=3) (b:=143) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j6 localValeRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=225) (n:=246) (r₀:=471) (m:=380) (j:=626)
      (stitch (l:=225) (n:=82) (r₀:=307) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=225) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j7 localValeRun3n5m0)
      (stitch (l:=307) (n:=82) (r₀:=389) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=307) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j8 localValeRun3n5m0)
      (rows (h:=3057500) (g:=3) (b:=389) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j9 localValeRun3n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=471) (n:=164) (r₀:=635) (m:=216) (j:=380)
      (stitch (l:=471) (n:=82) (r₀:=553) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=471) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j10 localValeRun3n5m0)
      (rows (h:=3057500) (g:=3) (b:=553) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j11 localValeRun3n5m0) (by decide) (by decide))
      (stitch (l:=635) (n:=82) (r₀:=717) (m:=134) (j:=216)
      (rows (h:=3057500) (g:=3) (b:=635) (n:=82) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j12 localValeRun3n5m0)
      (rows (h:=3057500) (g:=3) (b:=717) (n:=134) (k:=(-5)) (by decide) tested3n5 checkedValeRun3n5m0j13 localValeRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n5 : Strip 3057500 3 (-5) 1 (tested 3) :=
  of_pane spanValeRun3n5m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n5
