import ValeWitness3
import ValeSeal3p19
import ValeRun3p19m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p19m0 : Pane 3057500 3 19 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=848) (r₀:=(-2)) (m:=853) (j:=1701)
      (stitch (l:=(-850)) (n:=684) (r₀:=(-166)) (m:=164) (j:=848)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=684) (k:=19) (by decide) tested3p19 checkedValeRun3p19m0j0 localValeRun3p19m0)
      (stitch (l:=(-166)) (n:=82) (r₀:=(-84)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-166)) (n:=82) (k:=19) (by decide) tested3p19 checkedValeRun3p19m0j1 localValeRun3p19m0)
      (rows (h:=3057500) (g:=3) (b:=(-84)) (n:=82) (k:=19) (by decide) tested3p19 checkedValeRun3p19m0j2 localValeRun3p19m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2)) (n:=82) (r₀:=80) (m:=771) (j:=853)
      (rows (h:=3057500) (g:=3) (b:=(-2)) (n:=82) (k:=19) (by decide) tested3p19 checkedValeRun3p19m0j3 localValeRun3p19m0)
      (stitch (l:=80) (n:=82) (r₀:=162) (m:=689) (j:=771)
      (rows (h:=3057500) (g:=3) (b:=80) (n:=82) (k:=19) (by decide) tested3p19 checkedValeRun3p19m0j4 localValeRun3p19m0)
      (rows (h:=3057500) (g:=3) (b:=162) (n:=689) (k:=19) (by decide) tested3p19 checkedValeRun3p19m0j5 localValeRun3p19m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p19 : Strip 3057500 3 19 1 (tested 3) :=
  of_pane spanValeRun3p19m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p19
