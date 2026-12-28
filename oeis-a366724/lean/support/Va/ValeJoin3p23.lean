import ValeWitness3
import ValeSeal3p23
import ValeRun3p23m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p23m0 : Pane 3057500 3 23 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=820) (r₀:=(-30)) (m:=881) (j:=1701)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=820) (k:=23) (by decide) tested3p23 checkedValeRun3p23m0j0 localValeRun3p23m0)
      (stitch (l:=(-30)) (n:=82) (r₀:=52) (m:=799) (j:=881)
      (rows (h:=3057500) (g:=3) (b:=(-30)) (n:=82) (k:=23) (by decide) tested3p23 checkedValeRun3p23m0j1 localValeRun3p23m0)
      (rows (h:=3057500) (g:=3) (b:=52) (n:=799) (k:=23) (by decide) tested3p23 checkedValeRun3p23m0j2 localValeRun3p23m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p23 : Strip 3057500 3 23 1 (tested 3) :=
  of_pane spanValeRun3p23m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p23
