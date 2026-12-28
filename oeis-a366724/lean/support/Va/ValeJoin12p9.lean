import ValeWitness12
import ValeSeal12p9
import ValeRun12p9m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun12p9m0 : Pane 7704200 12 9 (-2141) 4283 (tested 12) :=
  (stitch (l:=(-2141)) (n:=2025) (r₀:=(-116)) (m:=2258) (j:=4283)
      (stitch (l:=(-2141)) (n:=1505) (r₀:=(-636)) (m:=520) (j:=2025)
      (stitch (l:=(-2141)) (n:=1245) (r₀:=(-896)) (m:=260) (j:=1505)
      (rows (h:=7704200) (g:=12) (b:=(-2141)) (n:=1245) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j0 localValeRun12p9m0)
      (stitch (l:=(-896)) (n:=130) (r₀:=(-766)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-896)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j1 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=(-766)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j2 localValeRun12p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-636)) (n:=260) (r₀:=(-376)) (m:=260) (j:=520)
      (stitch (l:=(-636)) (n:=130) (r₀:=(-506)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-636)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j3 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=(-506)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j4 localValeRun12p9m0) (by decide) (by decide))
      (stitch (l:=(-376)) (n:=130) (r₀:=(-246)) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-376)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j5 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=(-246)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j6 localValeRun12p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-116)) (n:=520) (r₀:=404) (m:=1738) (j:=2258)
      (stitch (l:=(-116)) (n:=260) (r₀:=144) (m:=260) (j:=520)
      (stitch (l:=(-116)) (n:=130) (r₀:=14) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=(-116)) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j7 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=14) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j8 localValeRun12p9m0) (by decide) (by decide))
      (stitch (l:=144) (n:=130) (r₀:=274) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=144) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j9 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=274) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j10 localValeRun12p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=404) (n:=260) (r₀:=664) (m:=1478) (j:=1738)
      (stitch (l:=404) (n:=130) (r₀:=534) (m:=130) (j:=260)
      (rows (h:=7704200) (g:=12) (b:=404) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j11 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=534) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j12 localValeRun12p9m0) (by decide) (by decide))
      (stitch (l:=664) (n:=130) (r₀:=794) (m:=1348) (j:=1478)
      (rows (h:=7704200) (g:=12) (b:=664) (n:=130) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j13 localValeRun12p9m0)
      (rows (h:=7704200) (g:=12) (b:=794) (n:=1348) (k:=9) (by decide) tested12p9 checkedValeRun12p9m0j14 localValeRun12p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p9 : Strip 7704200 12 9 1 (tested 12) :=
  of_pane spanValeRun12p9m0

end A366724.Vale
#print axioms A366724.Vale.rowset12p9
