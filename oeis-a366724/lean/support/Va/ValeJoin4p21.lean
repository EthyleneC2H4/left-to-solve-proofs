import ValeWitness4
import ValeSeal4p21
import ValeRun4p21m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p21m0 : Pane 3703800 4 21 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=987) (r₀:=(-42)) (m:=1072) (j:=2059)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=987) (k:=21) (by decide) tested4p21 checkedValeRun4p21m0j0 localValeRun4p21m0)
      (stitch (l:=(-42)) (n:=90) (r₀:=48) (m:=982) (j:=1072)
      (rows (h:=3703800) (g:=4) (b:=(-42)) (n:=90) (k:=21) (by decide) tested4p21 checkedValeRun4p21m0j1 localValeRun4p21m0)
      (rows (h:=3703800) (g:=4) (b:=48) (n:=982) (k:=21) (by decide) tested4p21 checkedValeRun4p21m0j2 localValeRun4p21m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p21 : Strip 3703800 4 21 1 (tested 4) :=
  of_pane spanValeRun4p21m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p21
