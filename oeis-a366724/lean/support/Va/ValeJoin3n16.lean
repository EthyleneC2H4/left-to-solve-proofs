import ValeWitness3
import ValeSeal3n16
import ValeRun3n16m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n16m0 : Pane 3057500 3 (-16) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=987) (r₀:=137) (m:=714) (j:=1701)
      (stitch (l:=(-850)) (n:=905) (r₀:=55) (m:=82) (j:=987)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=905) (k:=(-16)) (by decide) tested3n16 checkedValeRun3n16m0j0 localValeRun3n16m0)
      (rows (h:=3057500) (g:=3) (b:=55) (n:=82) (k:=(-16)) (by decide) tested3n16 checkedValeRun3n16m0j1 localValeRun3n16m0) (by decide) (by decide))
      (stitch (l:=137) (n:=82) (r₀:=219) (m:=632) (j:=714)
      (rows (h:=3057500) (g:=3) (b:=137) (n:=82) (k:=(-16)) (by decide) tested3n16 checkedValeRun3n16m0j2 localValeRun3n16m0)
      (stitch (l:=219) (n:=82) (r₀:=301) (m:=550) (j:=632)
      (rows (h:=3057500) (g:=3) (b:=219) (n:=82) (k:=(-16)) (by decide) tested3n16 checkedValeRun3n16m0j3 localValeRun3n16m0)
      (rows (h:=3057500) (g:=3) (b:=301) (n:=550) (k:=(-16)) (by decide) tested3n16 checkedValeRun3n16m0j4 localValeRun3n16m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n16 : Strip 3057500 3 (-16) 1 (tested 3) :=
  of_pane spanValeRun3n16m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n16
