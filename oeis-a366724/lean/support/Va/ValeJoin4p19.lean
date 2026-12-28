import ValeWitness4
import ValeSeal4p19
import ValeRun4p19m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p19m0 : Pane 3703800 4 19 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=987) (r₀:=(-42)) (m:=1072) (j:=2059)
      (stitch (l:=(-1029)) (n:=897) (r₀:=(-132)) (m:=90) (j:=987)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=897) (k:=19) (by decide) tested4p19 checkedValeRun4p19m0j0 localValeRun4p19m0)
      (rows (h:=3703800) (g:=4) (b:=(-132)) (n:=90) (k:=19) (by decide) tested4p19 checkedValeRun4p19m0j1 localValeRun4p19m0) (by decide) (by decide))
      (stitch (l:=(-42)) (n:=90) (r₀:=48) (m:=982) (j:=1072)
      (rows (h:=3703800) (g:=4) (b:=(-42)) (n:=90) (k:=19) (by decide) tested4p19 checkedValeRun4p19m0j2 localValeRun4p19m0)
      (stitch (l:=48) (n:=90) (r₀:=138) (m:=892) (j:=982)
      (rows (h:=3703800) (g:=4) (b:=48) (n:=90) (k:=19) (by decide) tested4p19 checkedValeRun4p19m0j3 localValeRun4p19m0)
      (rows (h:=3703800) (g:=4) (b:=138) (n:=892) (k:=19) (by decide) tested4p19 checkedValeRun4p19m0j4 localValeRun4p19m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p19 : Strip 3703800 4 19 1 (tested 4) :=
  of_pane spanValeRun4p19m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p19
