import ValeWitness1
import ValeSeal1n5
import ValeRun1n5m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n5m0 : Pane 1469900 1 (-5) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=505) (r₀:=96) (m:=314) (j:=819)
      (stitch (l:=(-409)) (n:=334) (r₀:=(-75)) (m:=171) (j:=505)
      (stitch (l:=(-409)) (n:=277) (r₀:=(-132)) (m:=57) (j:=334)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=277) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j0 localValeRun1n5m0)
      (rows (h:=1469900) (g:=1) (b:=(-132)) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j1 localValeRun1n5m0) (by decide) (by decide))
      (stitch (l:=(-75)) (n:=57) (r₀:=(-18)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-75)) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j2 localValeRun1n5m0)
      (stitch (l:=(-18)) (n:=57) (r₀:=39) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-18)) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j3 localValeRun1n5m0)
      (rows (h:=1469900) (g:=1) (b:=39) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j4 localValeRun1n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=96) (n:=114) (r₀:=210) (m:=200) (j:=314)
      (stitch (l:=96) (n:=57) (r₀:=153) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=96) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j5 localValeRun1n5m0)
      (rows (h:=1469900) (g:=1) (b:=153) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j6 localValeRun1n5m0) (by decide) (by decide))
      (stitch (l:=210) (n:=57) (r₀:=267) (m:=143) (j:=200)
      (rows (h:=1469900) (g:=1) (b:=210) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j7 localValeRun1n5m0)
      (stitch (l:=267) (n:=57) (r₀:=324) (m:=86) (j:=143)
      (rows (h:=1469900) (g:=1) (b:=267) (n:=57) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j8 localValeRun1n5m0)
      (rows (h:=1469900) (g:=1) (b:=324) (n:=86) (k:=(-5)) (by decide) tested1n5 checkedValeRun1n5m0j9 localValeRun1n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n5 : Strip 1469900 1 (-5) 1 (tested 1) :=
  of_pane spanValeRun1n5m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n5
