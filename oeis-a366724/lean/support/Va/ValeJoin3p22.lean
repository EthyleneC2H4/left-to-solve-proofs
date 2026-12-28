import ValeWitness3
import ValeSeal3p22
import ValeRun3p22m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p22m0 : Pane 3057500 3 22 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=868) (r₀:=18) (m:=833) (j:=1701)
      (stitch (l:=(-850)) (n:=786) (r₀:=(-64)) (m:=82) (j:=868)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=786) (k:=22) (by decide) tested3p22 checkedValeRun3p22m0j0 localValeRun3p22m0)
      (rows (h:=3057500) (g:=3) (b:=(-64)) (n:=82) (k:=22) (by decide) tested3p22 checkedValeRun3p22m0j1 localValeRun3p22m0) (by decide) (by decide))
      (stitch (l:=18) (n:=82) (r₀:=100) (m:=751) (j:=833)
      (rows (h:=3057500) (g:=3) (b:=18) (n:=82) (k:=22) (by decide) tested3p22 checkedValeRun3p22m0j2 localValeRun3p22m0)
      (rows (h:=3057500) (g:=3) (b:=100) (n:=751) (k:=22) (by decide) tested3p22 checkedValeRun3p22m0j3 localValeRun3p22m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p22 : Strip 3057500 3 22 1 (tested 3) :=
  of_pane spanValeRun3p22m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p22
