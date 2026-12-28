import ValeWitness3
import ValeSeal3n14
import ValeRun3n14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n14m0 : Pane 3057500 3 (-14) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1011) (r₀:=161) (m:=690) (j:=1701)
      (stitch (l:=(-850)) (n:=847) (r₀:=(-3)) (m:=164) (j:=1011)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=847) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j0 localValeRun3n14m0)
      (stitch (l:=(-3)) (n:=82) (r₀:=79) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-3)) (n:=82) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j1 localValeRun3n14m0)
      (rows (h:=3057500) (g:=3) (b:=79) (n:=82) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j2 localValeRun3n14m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=161) (n:=164) (r₀:=325) (m:=526) (j:=690)
      (stitch (l:=161) (n:=82) (r₀:=243) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=161) (n:=82) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j3 localValeRun3n14m0)
      (rows (h:=3057500) (g:=3) (b:=243) (n:=82) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j4 localValeRun3n14m0) (by decide) (by decide))
      (stitch (l:=325) (n:=82) (r₀:=407) (m:=444) (j:=526)
      (rows (h:=3057500) (g:=3) (b:=325) (n:=82) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j5 localValeRun3n14m0)
      (rows (h:=3057500) (g:=3) (b:=407) (n:=444) (k:=(-14)) (by decide) tested3n14 checkedValeRun3n14m0j6 localValeRun3n14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n14 : Strip 3057500 3 (-14) 1 (tested 3) :=
  of_pane spanValeRun3n14m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n14
