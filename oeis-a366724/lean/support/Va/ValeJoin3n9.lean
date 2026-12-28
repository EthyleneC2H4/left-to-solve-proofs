import ValeWitness3
import ValeSeal3n9
import ValeRun3n9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n9m0 : Pane 3057500 3 (-9) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1028) (r₀:=178) (m:=673) (j:=1701)
      (stitch (l:=(-850)) (n:=782) (r₀:=(-68)) (m:=246) (j:=1028)
      (stitch (l:=(-850)) (n:=700) (r₀:=(-150)) (m:=82) (j:=782)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=700) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j0 localValeRun3n9m0)
      (rows (h:=3057500) (g:=3) (b:=(-150)) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j1 localValeRun3n9m0) (by decide) (by decide))
      (stitch (l:=(-68)) (n:=82) (r₀:=14) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-68)) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j2 localValeRun3n9m0)
      (stitch (l:=14) (n:=82) (r₀:=96) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=14) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j3 localValeRun3n9m0)
      (rows (h:=3057500) (g:=3) (b:=96) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j4 localValeRun3n9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=178) (n:=164) (r₀:=342) (m:=509) (j:=673)
      (stitch (l:=178) (n:=82) (r₀:=260) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=178) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j5 localValeRun3n9m0)
      (rows (h:=3057500) (g:=3) (b:=260) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j6 localValeRun3n9m0) (by decide) (by decide))
      (stitch (l:=342) (n:=82) (r₀:=424) (m:=427) (j:=509)
      (rows (h:=3057500) (g:=3) (b:=342) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j7 localValeRun3n9m0)
      (stitch (l:=424) (n:=82) (r₀:=506) (m:=345) (j:=427)
      (rows (h:=3057500) (g:=3) (b:=424) (n:=82) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j8 localValeRun3n9m0)
      (rows (h:=3057500) (g:=3) (b:=506) (n:=345) (k:=(-9)) (by decide) tested3n9 checkedValeRun3n9m0j9 localValeRun3n9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n9 : Strip 3057500 3 (-9) 1 (tested 3) :=
  of_pane spanValeRun3n9m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n9
