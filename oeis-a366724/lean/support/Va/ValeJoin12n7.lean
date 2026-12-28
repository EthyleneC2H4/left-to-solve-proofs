import ValeWitness12
import ValeSeal12n7
import ValeRun12n7m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12n7m0 : Pane 7704200 12 (-7) (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2622) (r₀:=481) (m:=1661) (j:=4283)
      (stitch (l:=(-2141)) (n:=2102) (r₀:=(-39)) (m:=520) (j:=2622)
      (stitch (l:=(-2141)) (n:=1842) (r₀:=(-299)) (m:=260) (j:=2102)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1842) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j0 localValeRun12n7m0)
      (stitch (l:=(-299)) (n:=130) (r₀:=(-169)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-299)) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j1 localValeRun12n7m0)
      (rows (h:=7704200) (g:=12) (b:=(-169)) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j2 localValeRun12n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-39)) (n:=260) (r₀:=221) (m:=260) (j:=520)
      (stitch (l:=(-39)) (n:=130) (r₀:=91) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-39)) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j3 localValeRun12n7m0)
      (rows (h:=7704200) (g:=12) (b:=91) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j4 localValeRun12n7m0) (by decide) (by decide))
      (stitch (l:=221) (n:=130) (r₀:=351) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=221) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j5 localValeRun12n7m0)
      (rows (h:=7704200) (g:=12) (b:=351) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j6 localValeRun12n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=481) (n:=390) (r₀:=871) (m:=1271) (j:=1661)
      (stitch (l:=481) (n:=130) (r₀:=611) (m:=260) (j:=390)
      (rows (h:=7704200) (g:=12) (b:=481) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j7 localValeRun12n7m0)
      (stitch (l:=611) (n:=130) (r₀:=741) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=611) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j8 localValeRun12n7m0)
      (rows (h:=7704200) (g:=12) (b:=741) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j9 localValeRun12n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=871) (n:=260) (r₀:=1131) (m:=1011) (j:=1271)
      (stitch (l:=871) (n:=130) (r₀:=1001) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=871) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j10 localValeRun12n7m0)
      (rows (h:=7704200) (g:=12) (b:=1001) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j11 localValeRun12n7m0) (by decide) (by decide))
      (stitch (l:=1131) (n:=130) (r₀:=1261) (m:=881) (j:=1011)
      (rows (h:=7704200) (g:=12) (b:=1131) (n:=130) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j12 localValeRun12n7m0)
      (rows (h:=7704200) (g:=12) (b:=1261) (n:=881) (k:=(-7)) (by decide) tested12n7 checkedValeRun12n7m0j13 localValeRun12n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n7 : Strip 7704200 12 (-7) 1 (tested 12) :=
  of_pane spanValeRun12n7m0

end A366724.Vale
#print axioms A366724.Vale.rowset12n7
