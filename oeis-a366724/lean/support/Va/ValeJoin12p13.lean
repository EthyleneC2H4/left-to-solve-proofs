import ValeWitness12
import ValeSeal12p13
import ValeRun12p13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p13m0 : Pane 7704200 12 13 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2046) (r₀:=(-95)) (m:=2237) (j:=4283)
      (stitch (l:=(-2141)) (n:=1786) (r₀:=(-355)) (m:=260) (j:=2046)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1786) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j0 localValeRun12p13m0)
      (stitch (l:=(-355)) (n:=130) (r₀:=(-225)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-355)) (n:=130) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j1 localValeRun12p13m0)
      (rows (h:=7704200) (g:=12) (b:=(-225)) (n:=130) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j2 localValeRun12p13m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-95)) (n:=260) (r₀:=165) (m:=1977) (j:=2237)
      (stitch (l:=(-95)) (n:=130) (r₀:=35) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-95)) (n:=130) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j3 localValeRun12p13m0)
      (rows (h:=7704200) (g:=12) (b:=35) (n:=130) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j4 localValeRun12p13m0) (by decide) (by decide))
      (stitch (l:=165) (n:=130) (r₀:=295) (m:=1847) (j:=1977)
      (rows (h:=7704200) (g:=12) (b:=165) (n:=130) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j5 localValeRun12p13m0)
      (rows (h:=7704200) (g:=12) (b:=295) (n:=1847) (k:=13) (by decide) tested12p13 checkedValeRun12p13m0j6 localValeRun12p13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p13 : Strip 7704200 12 13 1 (tested 12) :=
  of_pane spanValeRun12p13m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p13
