import ValeWitness4
import ValeSeal4n11
import ValeRun4n11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n11m0 : Pane 3703800 4 (-11) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1219) (r₀:=190) (m:=840) (j:=2059)
      (stitch (l:=(-1029)) (n:=1039) (r₀:=10) (m:=180) (j:=1219)
      (stitch (l:=(-1029)) (n:=949) (r₀:=(-80)) (m:=90) (j:=1039)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=949) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j0 localValeRun4n11m0)
      (rows (h:=3703800) (g:=4) (b:=(-80)) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j1 localValeRun4n11m0) (by decide) (by decide))
      (stitch (l:=10) (n:=90) (r₀:=100) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=10) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j2 localValeRun4n11m0)
      (rows (h:=3703800) (g:=4) (b:=100) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j3 localValeRun4n11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=190) (n:=180) (r₀:=370) (m:=660) (j:=840)
      (stitch (l:=190) (n:=90) (r₀:=280) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=190) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j4 localValeRun4n11m0)
      (rows (h:=3703800) (g:=4) (b:=280) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j5 localValeRun4n11m0) (by decide) (by decide))
      (stitch (l:=370) (n:=90) (r₀:=460) (m:=570) (j:=660)
      (rows (h:=3703800) (g:=4) (b:=370) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j6 localValeRun4n11m0)
      (stitch (l:=460) (n:=90) (r₀:=550) (m:=480) (j:=570)
      (rows (h:=3703800) (g:=4) (b:=460) (n:=90) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j7 localValeRun4n11m0)
      (rows (h:=3703800) (g:=4) (b:=550) (n:=480) (k:=(-11)) (by decide) tested4n11 checkedValeRun4n11m0j8 localValeRun4n11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n11 : Strip 3703800 4 (-11) 1 (tested 4) :=
  of_pane spanValeRun4n11m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n11
