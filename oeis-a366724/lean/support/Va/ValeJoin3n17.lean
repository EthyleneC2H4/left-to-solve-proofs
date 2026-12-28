import ValeWitness3
import ValeSeal3n17
import ValeRun3n17m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n17m0 : Pane 3057500 3 (-17) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1017) (r₀:=167) (m:=684) (j:=1701)
      (stitch (l:=(-850)) (n:=935) (r₀:=85) (m:=82) (j:=1017)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=935) (k:=(-17)) (by decide) tested3n17 checkedValeRun3n17m0j0 localValeRun3n17m0)
      (rows (h:=3057500) (g:=3) (b:=85) (n:=82) (k:=(-17)) (by decide) tested3n17 checkedValeRun3n17m0j1 localValeRun3n17m0) (by decide) (by decide))
      (stitch (l:=167) (n:=82) (r₀:=249) (m:=602) (j:=684)
      (rows (h:=3057500) (g:=3) (b:=167) (n:=82) (k:=(-17)) (by decide) tested3n17 checkedValeRun3n17m0j2 localValeRun3n17m0)
      (rows (h:=3057500) (g:=3) (b:=249) (n:=602) (k:=(-17)) (by decide) tested3n17 checkedValeRun3n17m0j3 localValeRun3n17m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n17 : Strip 3057500 3 (-17) 1 (tested 3) :=
  of_pane spanValeRun3n17m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n17
