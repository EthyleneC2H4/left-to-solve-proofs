import ValeWitness64
import ValeSeal64n9
import ValeRun64n9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun64n9m0 : Pane 23517600 64 (-9) (-6533) 13067 (tested 64) :=
  (stitch (l:=(-6533)) (n:=7200) (r₀:=667) (m:=5867) (j:=13067)
      (stitch (l:=(-6533)) (n:=3600) (r₀:=(-2933)) (m:=3600) (j:=7200)
      (rows (h:=23517600) (g:=64) (b:=(-6533)) (n:=3600) (k:=(-9)) (by decide) tested64n9 checkedValeRun64n9m0j0 localValeRun64n9m0)
      (rows (h:=23517600) (g:=64) (b:=(-2933)) (n:=3600) (k:=(-9)) (by decide) tested64n9 checkedValeRun64n9m0j1 localValeRun64n9m0) (by decide) (by decide))
      (stitch (l:=667) (n:=3600) (r₀:=4267) (m:=2267) (j:=5867)
      (rows (h:=23517600) (g:=64) (b:=667) (n:=3600) (k:=(-9)) (by decide) tested64n9 checkedValeRun64n9m0j2 localValeRun64n9m0)
      (rows (h:=23517600) (g:=64) (b:=4267) (n:=2267) (k:=(-9)) (by decide) tested64n9 checkedValeRun64n9m0j3 localValeRun64n9m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset64n9 : Strip 23517600 64 (-9) 1 (tested 64) :=
  of_pane spanValeRun64n9m0

end A366724.Vale
#print axioms A366724.Vale.rowset64n9
