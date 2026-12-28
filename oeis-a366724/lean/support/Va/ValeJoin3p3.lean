import ValeWitness3
import ValeSeal3p3
import ValeRun3p3m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p3m0 : Pane 3057500 3 3 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=922) (r₀:=72) (m:=779) (j:=1701)
      (stitch (l:=(-850)) (n:=594) (r₀:=(-256)) (m:=328) (j:=922)
      (stitch (l:=(-850)) (n:=430) (r₀:=(-420)) (m:=164) (j:=594)
      (stitch (l:=(-850)) (n:=348) (r₀:=(-502)) (m:=82) (j:=430)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=348) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j0 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=(-502)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j1 localValeRun3p3m0) (by decide) (by decide))
      (stitch (l:=(-420)) (n:=82) (r₀:=(-338)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-420)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j2 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=(-338)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j3 localValeRun3p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-256)) (n:=164) (r₀:=(-92)) (m:=164) (j:=328)
      (stitch (l:=(-256)) (n:=82) (r₀:=(-174)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-256)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j4 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=(-174)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j5 localValeRun3p3m0) (by decide) (by decide))
      (stitch (l:=(-92)) (n:=82) (r₀:=(-10)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-92)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j6 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=(-10)) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j7 localValeRun3p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=72) (n:=328) (r₀:=400) (m:=451) (j:=779)
      (stitch (l:=72) (n:=164) (r₀:=236) (m:=164) (j:=328)
      (stitch (l:=72) (n:=82) (r₀:=154) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=72) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j8 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=154) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j9 localValeRun3p3m0) (by decide) (by decide))
      (stitch (l:=236) (n:=82) (r₀:=318) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=236) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j10 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=318) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j11 localValeRun3p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=400) (n:=164) (r₀:=564) (m:=287) (j:=451)
      (stitch (l:=400) (n:=82) (r₀:=482) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=400) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j12 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=482) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j13 localValeRun3p3m0) (by decide) (by decide))
      (stitch (l:=564) (n:=82) (r₀:=646) (m:=205) (j:=287)
      (rows (h:=3057500) (g:=3) (b:=564) (n:=82) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j14 localValeRun3p3m0)
      (rows (h:=3057500) (g:=3) (b:=646) (n:=205) (k:=3) (by decide) tested3p3 checkedValeRun3p3m0j15 localValeRun3p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p3 : Strip 3057500 3 3 1 (tested 3) :=
  of_pane spanValeRun3p3m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p3
