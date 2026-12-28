import ValeWitness3
import ValeSeal3p21
import ValeRun3p21m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p21m0 : Pane 3057500 3 21 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=834) (r₀:=(-16)) (m:=867) (j:=1701)
      (stitch (l:=(-850)) (n:=752) (r₀:=(-98)) (m:=82) (j:=834)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=752) (k:=21) (by decide) tested3p21 checkedValeRun3p21m0j0 localValeRun3p21m0)
      (rows (h:=3057500) (g:=3) (b:=(-98)) (n:=82) (k:=21) (by decide) tested3p21 checkedValeRun3p21m0j1 localValeRun3p21m0) (by decide) (by decide))
      (stitch (l:=(-16)) (n:=82) (r₀:=66) (m:=785) (j:=867)
      (rows (h:=3057500) (g:=3) (b:=(-16)) (n:=82) (k:=21) (by decide) tested3p21 checkedValeRun3p21m0j2 localValeRun3p21m0)
      (rows (h:=3057500) (g:=3) (b:=66) (n:=785) (k:=21) (by decide) tested3p21 checkedValeRun3p21m0j3 localValeRun3p21m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p21 : Strip 3057500 3 21 1 (tested 3) :=
  of_pane spanValeRun3p21m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p21
