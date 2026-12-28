import ValeWitness3
import ValeSeal3n1
import ValeRun3n1m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n1m0 : Pane 3057500 3 (-1) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1040) (r₀:=190) (m:=661) (j:=1701)
      (stitch (l:=(-850)) (n:=712) (r₀:=(-138)) (m:=328) (j:=1040)
      (stitch (l:=(-850)) (n:=548) (r₀:=(-302)) (m:=164) (j:=712)
      (stitch (l:=(-850)) (n:=466) (r₀:=(-384)) (m:=82) (j:=548)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=466) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j0 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=(-384)) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j1 localValeRun3n1m0) (by decide) (by decide))
      (stitch (l:=(-302)) (n:=82) (r₀:=(-220)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-302)) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j2 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=(-220)) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j3 localValeRun3n1m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-138)) (n:=164) (r₀:=26) (m:=164) (j:=328)
      (stitch (l:=(-138)) (n:=82) (r₀:=(-56)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-138)) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j4 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=(-56)) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j5 localValeRun3n1m0) (by decide) (by decide))
      (stitch (l:=26) (n:=82) (r₀:=108) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=26) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j6 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=108) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j7 localValeRun3n1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=190) (n:=328) (r₀:=518) (m:=333) (j:=661)
      (stitch (l:=190) (n:=164) (r₀:=354) (m:=164) (j:=328)
      (stitch (l:=190) (n:=82) (r₀:=272) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=190) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j8 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=272) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j9 localValeRun3n1m0) (by decide) (by decide))
      (stitch (l:=354) (n:=82) (r₀:=436) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=354) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j10 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=436) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j11 localValeRun3n1m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=518) (n:=164) (r₀:=682) (m:=169) (j:=333)
      (stitch (l:=518) (n:=82) (r₀:=600) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=518) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j12 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=600) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j13 localValeRun3n1m0) (by decide) (by decide))
      (stitch (l:=682) (n:=82) (r₀:=764) (m:=87) (j:=169)
      (rows (h:=3057500) (g:=3) (b:=682) (n:=82) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j14 localValeRun3n1m0)
      (rows (h:=3057500) (g:=3) (b:=764) (n:=87) (k:=(-1)) (by decide) tested3n1 checkedValeRun3n1m0j15 localValeRun3n1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n1 : Strip 3057500 3 (-1) 1 (tested 3) :=
  of_pane spanValeRun3n1m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n1
