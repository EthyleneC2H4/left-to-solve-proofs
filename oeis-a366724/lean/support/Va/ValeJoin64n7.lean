import ValeWitness64
import ValeSeal64n7
import ValeRun64n7m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun64n7m0 : Pane 23517600 64 (-7) (-6533) 13067 (tested 64) :=
  (stitch (l:=(-6533)) (n:=7656) (r₀:=1123) (m:=5411) (j:=13067)
      (stitch (l:=(-6533)) (n:=7200) (r₀:=667) (m:=456) (j:=7656)
      (stitch (l:=(-6533)) (n:=3600) (r₀:=(-2933)) (m:=3600) (j:=7200)
      (rows (h:=23517600) (g:=64) (b:=(-6533)) (n:=3600) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j0 localValeRun64n7m0)
      (rows (h:=23517600) (g:=64) (b:=(-2933)) (n:=3600) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j1 localValeRun64n7m0) (by decide) (by decide))
      (stitch (l:=667) (n:=228) (r₀:=895) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=667) (n:=228) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j2 localValeRun64n7m0)
      (rows (h:=23517600) (g:=64) (b:=895) (n:=228) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j3 localValeRun64n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1123) (n:=456) (r₀:=1579) (m:=4955) (j:=5411)
      (stitch (l:=1123) (n:=228) (r₀:=1351) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=1123) (n:=228) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j4 localValeRun64n7m0)
      (rows (h:=23517600) (g:=64) (b:=1351) (n:=228) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j5 localValeRun64n7m0) (by decide) (by decide))
      (stitch (l:=1579) (n:=3600) (r₀:=5179) (m:=1355) (j:=4955)
      (rows (h:=23517600) (g:=64) (b:=1579) (n:=3600) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j6 localValeRun64n7m0)
      (rows (h:=23517600) (g:=64) (b:=5179) (n:=1355) (k:=(-7)) (by decide) tested64n7 checkedValeRun64n7m0j7 localValeRun64n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset64n7 : Strip 23517600 64 (-7) 1 (tested 64) :=
  of_pane spanValeRun64n7m0

end A366724.Vale
#print axioms A366724.Vale.rowset64n7
