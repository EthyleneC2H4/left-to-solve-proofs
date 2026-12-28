import ValeWitness4
import ValeSeal4n10
import ValeRun4n10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n10m0 : Pane 3703800 4 (-10) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1269) (r₀:=240) (m:=790) (j:=2059)
      (stitch (l:=(-1029)) (n:=999) (r₀:=(-30)) (m:=270) (j:=1269)
      (stitch (l:=(-1029)) (n:=909) (r₀:=(-120)) (m:=90) (j:=999)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=909) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j0 localValeRun4n10m0)
      (rows (h:=3703800) (g:=4) (b:=(-120)) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j1 localValeRun4n10m0) (by decide) (by decide))
      (stitch (l:=(-30)) (n:=90) (r₀:=60) (m:=180) (j:=270)
      (rows (h:=3703800) (g:=4) (b:=(-30)) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j2 localValeRun4n10m0)
      (stitch (l:=60) (n:=90) (r₀:=150) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=60) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j3 localValeRun4n10m0)
      (rows (h:=3703800) (g:=4) (b:=150) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j4 localValeRun4n10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=240) (n:=180) (r₀:=420) (m:=610) (j:=790)
      (stitch (l:=240) (n:=90) (r₀:=330) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=240) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j5 localValeRun4n10m0)
      (rows (h:=3703800) (g:=4) (b:=330) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j6 localValeRun4n10m0) (by decide) (by decide))
      (stitch (l:=420) (n:=90) (r₀:=510) (m:=520) (j:=610)
      (rows (h:=3703800) (g:=4) (b:=420) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j7 localValeRun4n10m0)
      (stitch (l:=510) (n:=90) (r₀:=600) (m:=430) (j:=520)
      (rows (h:=3703800) (g:=4) (b:=510) (n:=90) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j8 localValeRun4n10m0)
      (rows (h:=3703800) (g:=4) (b:=600) (n:=430) (k:=(-10)) (by decide) tested4n10 checkedValeRun4n10m0j9 localValeRun4n10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n10 : Strip 3703800 4 (-10) 1 (tested 4) :=
  of_pane spanValeRun4n10m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n10
