import ValeWitness4
import ValeSeal4n13
import ValeRun4n13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4n13m0 : Pane 3703800 4 (-13) (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=1207) (r₀:=178) (m:=852) (j:=2059)
      (stitch (l:=(-1029)) (n:=1027) (r₀:=(-2)) (m:=180) (j:=1207)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=1027) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j0 localValeRun4n13m0)
      (stitch (l:=(-2)) (n:=90) (r₀:=88) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-2)) (n:=90) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j1 localValeRun4n13m0)
      (rows (h:=3703800) (g:=4) (b:=88) (n:=90) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j2 localValeRun4n13m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=178) (n:=180) (r₀:=358) (m:=672) (j:=852)
      (stitch (l:=178) (n:=90) (r₀:=268) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=178) (n:=90) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j3 localValeRun4n13m0)
      (rows (h:=3703800) (g:=4) (b:=268) (n:=90) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j4 localValeRun4n13m0) (by decide) (by decide))
      (stitch (l:=358) (n:=90) (r₀:=448) (m:=582) (j:=672)
      (rows (h:=3703800) (g:=4) (b:=358) (n:=90) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j5 localValeRun4n13m0)
      (rows (h:=3703800) (g:=4) (b:=448) (n:=582) (k:=(-13)) (by decide) tested4n13 checkedValeRun4n13m0j6 localValeRun4n13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n13 : Strip 3703800 4 (-13) 1 (tested 4) :=
  of_pane spanValeRun4n13m0

end A366724.Vale
#print axioms A366724.Vale.rowset4n13
