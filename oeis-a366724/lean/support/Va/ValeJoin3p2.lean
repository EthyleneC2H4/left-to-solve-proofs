import ValeWitness3
import ValeSeal3p2
import ValeRun3p2m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p2m0 : Pane 3057500 3 2 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=952) (r₀:=102) (m:=749) (j:=1701)
      (stitch (l:=(-850)) (n:=624) (r₀:=(-226)) (m:=328) (j:=952)
      (stitch (l:=(-850)) (n:=460) (r₀:=(-390)) (m:=164) (j:=624)
      (stitch (l:=(-850)) (n:=378) (r₀:=(-472)) (m:=82) (j:=460)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=378) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j0 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=(-472)) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j1 localValeRun3p2m0) (by decide) (by decide))
      (stitch (l:=(-390)) (n:=82) (r₀:=(-308)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-390)) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j2 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=(-308)) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j3 localValeRun3p2m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-226)) (n:=164) (r₀:=(-62)) (m:=164) (j:=328)
      (stitch (l:=(-226)) (n:=82) (r₀:=(-144)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-226)) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j4 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=(-144)) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j5 localValeRun3p2m0) (by decide) (by decide))
      (stitch (l:=(-62)) (n:=82) (r₀:=20) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-62)) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j6 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=20) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j7 localValeRun3p2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=102) (n:=328) (r₀:=430) (m:=421) (j:=749)
      (stitch (l:=102) (n:=164) (r₀:=266) (m:=164) (j:=328)
      (stitch (l:=102) (n:=82) (r₀:=184) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=102) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j8 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=184) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j9 localValeRun3p2m0) (by decide) (by decide))
      (stitch (l:=266) (n:=82) (r₀:=348) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=266) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j10 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=348) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j11 localValeRun3p2m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=430) (n:=164) (r₀:=594) (m:=257) (j:=421)
      (stitch (l:=430) (n:=82) (r₀:=512) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=430) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j12 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=512) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j13 localValeRun3p2m0) (by decide) (by decide))
      (stitch (l:=594) (n:=82) (r₀:=676) (m:=175) (j:=257)
      (rows (h:=3057500) (g:=3) (b:=594) (n:=82) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j14 localValeRun3p2m0)
      (rows (h:=3057500) (g:=3) (b:=676) (n:=175) (k:=2) (by decide) tested3p2 checkedValeRun3p2m0j15 localValeRun3p2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p2 : Strip 3057500 3 2 1 (tested 3) :=
  of_pane spanValeRun3p2m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p2
