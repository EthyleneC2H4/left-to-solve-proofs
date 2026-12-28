import ValeWitness12
import ValeSeal12n10
import ValeRun12n10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n10m0 : Pane 7704200 12 (-10) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2584) (r₀:=443) (m:=1699) (j:=4283)
      (stitch (l:=(-2141)) (n:=2324) (r₀:=183) (m:=260) (j:=2584)
      (stitch (l:=(-2141)) (n:=2194) (r₀:=53) (m:=130) (j:=2324)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=2194) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j0 localValeRun12n10m0)
      (rows (h:=7704200) (g:=12) (b:=53) (n:=130) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j1 localValeRun12n10m0) (by decide) (by decide))
      (stitch (l:=183) (n:=130) (r₀:=313) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=183) (n:=130) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j2 localValeRun12n10m0)
      (rows (h:=7704200) (g:=12) (b:=313) (n:=130) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j3 localValeRun12n10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=443) (n:=260) (r₀:=703) (m:=1439) (j:=1699)
      (stitch (l:=443) (n:=130) (r₀:=573) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=443) (n:=130) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j4 localValeRun12n10m0)
      (rows (h:=7704200) (g:=12) (b:=573) (n:=130) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j5 localValeRun12n10m0) (by decide) (by decide))
      (stitch (l:=703) (n:=130) (r₀:=833) (m:=1309) (j:=1439)
      (rows (h:=7704200) (g:=12) (b:=703) (n:=130) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j6 localValeRun12n10m0)
      (rows (h:=7704200) (g:=12) (b:=833) (n:=1309) (k:=(-10)) (by decide) tested12n10 checkedValeRun12n10m0j7 localValeRun12n10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n10 : Strip 7704200 12 (-10) 1 (tested 12) :=
  of_pane spanValeRun12n10m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n10
