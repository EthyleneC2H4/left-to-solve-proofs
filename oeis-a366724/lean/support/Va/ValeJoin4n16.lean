import ValeWitness4
import ValeSeal4n16
import ValeRun4n16m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n16m0 : Pane 3703800 4 (-16) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1234) (r₀:=205) (m:=825) (j:=2059)
      (stitch (l:=(-1029)) (n:=1144) (r₀:=115) (m:=90) (j:=1234)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1144) (k:=(-16)) (by decide) tested4n16 checkedValeRun4n16m0j0 localValeRun4n16m0)
      (rows (h:=3703800) (g:=4) (b:=115) (n:=90) (k:=(-16)) (by decide) tested4n16 checkedValeRun4n16m0j1 localValeRun4n16m0) (by decide) (by decide))
      (stitch (l:=205) (n:=90) (r₀:=295) (m:=735) (j:=825)
      (rows (h:=3703800) (g:=4) (b:=205) (n:=90) (k:=(-16)) (by decide) tested4n16 checkedValeRun4n16m0j2 localValeRun4n16m0)
      (rows (h:=3703800) (g:=4) (b:=295) (n:=735) (k:=(-16)) (by decide) tested4n16 checkedValeRun4n16m0j3 localValeRun4n16m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n16 : Strip 3703800 4 (-16) 1 (tested 4) :=
  of_pane spanValeRun4n16m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n16
