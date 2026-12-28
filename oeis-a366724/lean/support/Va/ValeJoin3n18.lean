import ValeWitness3
import ValeSeal3n18
import ValeRun3n18m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n18m0 : Pane 3057500 3 (-18) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1046) (r₀:=196) (m:=655) (j:=1701)
      (stitch (l:=(-850)) (n:=964) (r₀:=114) (m:=82) (j:=1046)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=964) (k:=(-18)) (by decide) tested3n18 checkedValeRun3n18m0j0 localValeRun3n18m0)
      (rows (h:=3057500) (g:=3) (b:=114) (n:=82) (k:=(-18)) (by decide) tested3n18 checkedValeRun3n18m0j1 localValeRun3n18m0) (by decide) (by decide))
      (stitch (l:=196) (n:=82) (r₀:=278) (m:=573) (j:=655)
      (rows (h:=3057500) (g:=3) (b:=196) (n:=82) (k:=(-18)) (by decide) tested3n18 checkedValeRun3n18m0j2 localValeRun3n18m0)
      (rows (h:=3057500) (g:=3) (b:=278) (n:=573) (k:=(-18)) (by decide) tested3n18 checkedValeRun3n18m0j3 localValeRun3n18m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n18 : Strip 3057500 3 (-18) 1 (tested 3) :=
  of_pane spanValeRun3n18m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n18
