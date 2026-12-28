import ValeWitness3
import ValeSeal3p24
import ValeRun3p24m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p24m0 : Pane 3057500 3 24 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=853) (r₀:=3) (m:=848) (j:=1701)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=853) (k:=24) (by decide) tested3p24 checkedValeRun3p24m0j0 localValeRun3p24m0)
      (rows (h:=3057500) (g:=3) (b:=3) (n:=848) (k:=24) (by decide) tested3p24 checkedValeRun3p24m0j1 localValeRun3p24m0) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p24 : Strip 3057500 3 24 1 (tested 3) :=
  of_pane spanValeRun3p24m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p24
