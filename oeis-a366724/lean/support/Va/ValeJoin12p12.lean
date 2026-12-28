import ValeWitness12
import ValeSeal12p12
import ValeRun12p12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p12m0 : Pane 7704200 12 12 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2041) (r₀:=(-100)) (m:=2242) (j:=4283)
      (stitch (l:=(-2141)) (n:=1781) (r₀:=(-360)) (m:=260) (j:=2041)
      (stitch (l:=(-2141)) (n:=1651) (r₀:=(-490)) (m:=130) (j:=1781)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1651) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j0 localValeRun12p12m0)
      (rows (h:=7704200) (g:=12) (b:=(-490)) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j1 localValeRun12p12m0) (by decide) (by decide))
      (stitch (l:=(-360)) (n:=130) (r₀:=(-230)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-360)) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j2 localValeRun12p12m0)
      (rows (h:=7704200) (g:=12) (b:=(-230)) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j3 localValeRun12p12m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-100)) (n:=260) (r₀:=160) (m:=1982) (j:=2242)
      (stitch (l:=(-100)) (n:=130) (r₀:=30) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-100)) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j4 localValeRun12p12m0)
      (rows (h:=7704200) (g:=12) (b:=30) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j5 localValeRun12p12m0) (by decide) (by decide))
      (stitch (l:=160) (n:=130) (r₀:=290) (m:=1852) (j:=1982)
      (rows (h:=7704200) (g:=12) (b:=160) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j6 localValeRun12p12m0)
      (stitch (l:=290) (n:=130) (r₀:=420) (m:=1722) (j:=1852)
      (rows (h:=7704200) (g:=12) (b:=290) (n:=130) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j7 localValeRun12p12m0)
      (rows (h:=7704200) (g:=12) (b:=420) (n:=1722) (k:=12) (by decide) tested12p12 checkedValeRun12p12m0j8 localValeRun12p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p12 : Strip 7704200 12 12 1 (tested 12) :=
  of_pane spanValeRun12p12m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p12
