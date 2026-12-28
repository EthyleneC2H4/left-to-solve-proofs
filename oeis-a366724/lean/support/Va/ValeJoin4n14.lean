import ValeWitness4
import ValeSeal4n14
import ValeRun4n14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n14m0 : Pane 3703800 4 (-14) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1246) (r₀:=217) (m:=813) (j:=2059)
      (stitch (l:=(-1029)) (n:=1066) (r₀:=37) (m:=180) (j:=1246)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1066) (k:=(-14)) (by decide) tested4n14 checkedValeRun4n14m0j0 localValeRun4n14m0)
      (stitch (l:=37) (n:=90) (r₀:=127) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=37) (n:=90) (k:=(-14)) (by decide) tested4n14 checkedValeRun4n14m0j1 localValeRun4n14m0)
      (rows (h:=3703800) (g:=4) (b:=127) (n:=90) (k:=(-14)) (by decide) tested4n14 checkedValeRun4n14m0j2 localValeRun4n14m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=217) (n:=90) (r₀:=307) (m:=723) (j:=813)
      (rows (h:=3703800) (g:=4) (b:=217) (n:=90) (k:=(-14)) (by decide) tested4n14 checkedValeRun4n14m0j3 localValeRun4n14m0)
      (stitch (l:=307) (n:=90) (r₀:=397) (m:=633) (j:=723)
      (rows (h:=3703800) (g:=4) (b:=307) (n:=90) (k:=(-14)) (by decide) tested4n14 checkedValeRun4n14m0j4 localValeRun4n14m0)
      (rows (h:=3703800) (g:=4) (b:=397) (n:=633) (k:=(-14)) (by decide) tested4n14 checkedValeRun4n14m0j5 localValeRun4n14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n14 : Strip 3703800 4 (-14) 1 (tested 4) :=
  of_pane spanValeRun4n14m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n14
