import ValeWitness3
import ValeSeal3p16
import ValeRun3p16m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p16m0 : Pane 3057500 3 16 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=829) (r₀:=(-21)) (m:=872) (j:=1701)
      (stitch (l:=(-850)) (n:=665) (r₀:=(-185)) (m:=164) (j:=829)
      (stitch (l:=(-850)) (n:=583) (r₀:=(-267)) (m:=82) (j:=665)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=583) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j0 localValeRun3p16m0)
      (rows (h:=3057500) (g:=3) (b:=(-267)) (n:=82) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j1 localValeRun3p16m0) (by decide) (by decide))
      (stitch (l:=(-185)) (n:=82) (r₀:=(-103)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-185)) (n:=82) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j2 localValeRun3p16m0)
      (rows (h:=3057500) (g:=3) (b:=(-103)) (n:=82) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j3 localValeRun3p16m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-21)) (n:=164) (r₀:=143) (m:=708) (j:=872)
      (stitch (l:=(-21)) (n:=82) (r₀:=61) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-21)) (n:=82) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j4 localValeRun3p16m0)
      (rows (h:=3057500) (g:=3) (b:=61) (n:=82) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j5 localValeRun3p16m0) (by decide) (by decide))
      (stitch (l:=143) (n:=82) (r₀:=225) (m:=626) (j:=708)
      (rows (h:=3057500) (g:=3) (b:=143) (n:=82) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j6 localValeRun3p16m0)
      (rows (h:=3057500) (g:=3) (b:=225) (n:=626) (k:=16) (by decide) tested3p16 checkedValeRun3p16m0j7 localValeRun3p16m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p16 : Strip 3057500 3 16 1 (tested 3) :=
  of_pane spanValeRun3p16m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p16
