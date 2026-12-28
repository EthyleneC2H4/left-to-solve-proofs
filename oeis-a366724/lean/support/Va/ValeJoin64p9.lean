import ValeWitness64
import ValeSeal64p9
import ValeRun64p9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun64p9m0 : Pane 23517600 64 9 (-6533) 13067 (tested 64) :=
  (stitch (l:=(-6533)) (n:=6403) (r₀:=(-130)) (m:=6664) (j:=13067)
      (stitch (l:=(-6533)) (n:=3600) (r₀:=(-2933)) (m:=2803) (j:=6403)
      (rows (h:=23517600) (g:=64) (b:=(-6533)) (n:=3600) (k:=9) (by decide) tested64p9 checkedValeRun64p9m0j0 localValeRun64p9m0)
      (rows (h:=23517600) (g:=64) (b:=(-2933)) (n:=2803) (k:=9) (by decide) tested64p9 checkedValeRun64p9m0j1 localValeRun64p9m0) (by decide) (by decide))
      (stitch (l:=(-130)) (n:=3600) (r₀:=3470) (m:=3064) (j:=6664)
      (rows (h:=23517600) (g:=64) (b:=(-130)) (n:=3600) (k:=9) (by decide) tested64p9 checkedValeRun64p9m0j2 localValeRun64p9m0)
      (rows (h:=23517600) (g:=64) (b:=3470) (n:=3064) (k:=9) (by decide) tested64p9 checkedValeRun64p9m0j3 localValeRun64p9m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset64p9 : Strip 23517600 64 9 1 (tested 64) :=
  of_pane spanValeRun64p9m0

end A366724.Vale
#print axioms A366724.Vale.rowset64p9
