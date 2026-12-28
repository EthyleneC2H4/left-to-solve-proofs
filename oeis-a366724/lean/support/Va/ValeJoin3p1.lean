import ValeWitness3
import ValeSeal3p1
import ValeRun3p1m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p1m0 : Pane 3057500 3 1 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=981) (r₀:=131) (m:=720) (j:=1701)
      (stitch (l:=(-850)) (n:=653) (r₀:=(-197)) (m:=328) (j:=981)
      (stitch (l:=(-850)) (n:=489) (r₀:=(-361)) (m:=164) (j:=653)
      (stitch (l:=(-850)) (n:=407) (r₀:=(-443)) (m:=82) (j:=489)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=407) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j0 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=(-443)) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j1 localValeRun3p1m0) (by decide) (by decide))
      (stitch (l:=(-361)) (n:=82) (r₀:=(-279)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-361)) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j2 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=(-279)) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j3 localValeRun3p1m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-197)) (n:=164) (r₀:=(-33)) (m:=164) (j:=328)
      (stitch (l:=(-197)) (n:=82) (r₀:=(-115)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-197)) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j4 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=(-115)) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j5 localValeRun3p1m0) (by decide) (by decide))
      (stitch (l:=(-33)) (n:=82) (r₀:=49) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-33)) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j6 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=49) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j7 localValeRun3p1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=131) (n:=328) (r₀:=459) (m:=392) (j:=720)
      (stitch (l:=131) (n:=164) (r₀:=295) (m:=164) (j:=328)
      (stitch (l:=131) (n:=82) (r₀:=213) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=131) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j8 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=213) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j9 localValeRun3p1m0) (by decide) (by decide))
      (stitch (l:=295) (n:=82) (r₀:=377) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=295) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j10 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=377) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j11 localValeRun3p1m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=459) (n:=164) (r₀:=623) (m:=228) (j:=392)
      (stitch (l:=459) (n:=82) (r₀:=541) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=459) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j12 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=541) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j13 localValeRun3p1m0) (by decide) (by decide))
      (stitch (l:=623) (n:=82) (r₀:=705) (m:=146) (j:=228)
      (rows (h:=3057500) (g:=3) (b:=623) (n:=82) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j14 localValeRun3p1m0)
      (rows (h:=3057500) (g:=3) (b:=705) (n:=146) (k:=1) (by decide) tested3p1 checkedValeRun3p1m0j15 localValeRun3p1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p1 : Strip 3057500 3 1 1 (tested 3) :=
  of_pane spanValeRun3p1m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p1
