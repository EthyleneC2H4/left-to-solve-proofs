import ValeWitness3
import ValeSeal3n19
import ValeRun3n19m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n19m0 : Pane 3057500 3 (-19) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=993) (r₀:=143) (m:=708) (j:=1701)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=993) (k:=(-19)) (by decide) tested3n19 checkedValeRun3n19m0j0 localValeRun3n19m0)
      (stitch (l:=143) (n:=82) (r₀:=225) (m:=626) (j:=708)
      (rows (h:=3057500) (g:=3) (b:=143) (n:=82) (k:=(-19)) (by decide) tested3n19 checkedValeRun3n19m0j1 localValeRun3n19m0)
      (rows (h:=3057500) (g:=3) (b:=225) (n:=626) (k:=(-19)) (by decide) tested3n19 checkedValeRun3n19m0j2 localValeRun3n19m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n19 : Strip 3057500 3 (-19) 1 (tested 3) :=
  of_pane spanValeRun3n19m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n19
