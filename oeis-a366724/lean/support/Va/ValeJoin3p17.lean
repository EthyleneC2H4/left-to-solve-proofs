import ValeWitness3
import ValeSeal3p17
import ValeRun3p17m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p17m0 : Pane 3057500 3 17 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=781) (r₀:=(-69)) (m:=920) (j:=1701)
      (stitch (l:=(-850)) (n:=617) (r₀:=(-233)) (m:=164) (j:=781)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=617) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j0 localValeRun3p17m0)
      (stitch (l:=(-233)) (n:=82) (r₀:=(-151)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-233)) (n:=82) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j1 localValeRun3p17m0)
      (rows (h:=3057500) (g:=3) (b:=(-151)) (n:=82) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j2 localValeRun3p17m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-69)) (n:=164) (r₀:=95) (m:=756) (j:=920)
      (stitch (l:=(-69)) (n:=82) (r₀:=13) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-69)) (n:=82) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j3 localValeRun3p17m0)
      (rows (h:=3057500) (g:=3) (b:=13) (n:=82) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j4 localValeRun3p17m0) (by decide) (by decide))
      (stitch (l:=95) (n:=82) (r₀:=177) (m:=674) (j:=756)
      (rows (h:=3057500) (g:=3) (b:=95) (n:=82) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j5 localValeRun3p17m0)
      (rows (h:=3057500) (g:=3) (b:=177) (n:=674) (k:=17) (by decide) tested3p17 checkedValeRun3p17m0j6 localValeRun3p17m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p17 : Strip 3057500 3 17 1 (tested 3) :=
  of_pane spanValeRun3p17m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p17
