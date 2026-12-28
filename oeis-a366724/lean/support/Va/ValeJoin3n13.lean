import ValeWitness3
import ValeSeal3n13
import ValeRun3n13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n13m0 : Pane 3057500 3 (-13) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=982) (r₀:=132) (m:=719) (j:=1701)
      (stitch (l:=(-850)) (n:=818) (r₀:=(-32)) (m:=164) (j:=982)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=818) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j0 localValeRun3n13m0)
      (stitch (l:=(-32)) (n:=82) (r₀:=50) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-32)) (n:=82) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j1 localValeRun3n13m0)
      (rows (h:=3057500) (g:=3) (b:=50) (n:=82) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j2 localValeRun3n13m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=132) (n:=164) (r₀:=296) (m:=555) (j:=719)
      (stitch (l:=132) (n:=82) (r₀:=214) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=132) (n:=82) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j3 localValeRun3n13m0)
      (rows (h:=3057500) (g:=3) (b:=214) (n:=82) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j4 localValeRun3n13m0) (by decide) (by decide))
      (stitch (l:=296) (n:=82) (r₀:=378) (m:=473) (j:=555)
      (rows (h:=3057500) (g:=3) (b:=296) (n:=82) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j5 localValeRun3n13m0)
      (rows (h:=3057500) (g:=3) (b:=378) (n:=473) (k:=(-13)) (by decide) tested3n13 checkedValeRun3n13m0j6 localValeRun3n13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n13 : Strip 3057500 3 (-13) 1 (tested 3) :=
  of_pane spanValeRun3n13m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n13
