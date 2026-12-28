import ValeWitness3
import ValeSeal3p20
import ValeRun3p20m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p20m0 : Pane 3057500 3 20 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=800) (r₀:=(-50)) (m:=901) (j:=1701)
      (stitch (l:=(-850)) (n:=718) (r₀:=(-132)) (m:=82) (j:=800)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=718) (k:=20) (by decide) tested3p20 checkedValeRun3p20m0j0 localValeRun3p20m0)
      (rows (h:=3057500) (g:=3) (b:=(-132)) (n:=82) (k:=20) (by decide) tested3p20 checkedValeRun3p20m0j1 localValeRun3p20m0) (by decide) (by decide))
      (stitch (l:=(-50)) (n:=82) (r₀:=32) (m:=819) (j:=901)
      (rows (h:=3057500) (g:=3) (b:=(-50)) (n:=82) (k:=20) (by decide) tested3p20 checkedValeRun3p20m0j2 localValeRun3p20m0)
      (stitch (l:=32) (n:=82) (r₀:=114) (m:=737) (j:=819)
      (rows (h:=3057500) (g:=3) (b:=32) (n:=82) (k:=20) (by decide) tested3p20 checkedValeRun3p20m0j3 localValeRun3p20m0)
      (rows (h:=3057500) (g:=3) (b:=114) (n:=737) (k:=20) (by decide) tested3p20 checkedValeRun3p20m0j4 localValeRun3p20m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p20 : Strip 3057500 3 20 1 (tested 3) :=
  of_pane spanValeRun3p20m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p20
