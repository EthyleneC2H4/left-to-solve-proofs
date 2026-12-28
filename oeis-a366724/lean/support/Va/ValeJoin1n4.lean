import ValeWitness1
import ValeSeal1n4
import ValeRun1n4m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n4m0 : Pane 1469900 1 (-4) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=495) (r₀:=86) (m:=324) (j:=819)
      (stitch (l:=(-409)) (n:=324) (r₀:=(-85)) (m:=171) (j:=495)
      (stitch (l:=(-409)) (n:=267) (r₀:=(-142)) (m:=57) (j:=324)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=267) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j0 localValeRun1n4m0)
      (rows (h:=1469900) (g:=1) (b:=(-142)) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j1 localValeRun1n4m0) (by decide) (by decide))
      (stitch (l:=(-85)) (n:=57) (r₀:=(-28)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-85)) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j2 localValeRun1n4m0)
      (stitch (l:=(-28)) (n:=57) (r₀:=29) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-28)) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j3 localValeRun1n4m0)
      (rows (h:=1469900) (g:=1) (b:=29) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j4 localValeRun1n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=86) (n:=171) (r₀:=257) (m:=153) (j:=324)
      (stitch (l:=86) (n:=57) (r₀:=143) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=86) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j5 localValeRun1n4m0)
      (stitch (l:=143) (n:=57) (r₀:=200) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=143) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j6 localValeRun1n4m0)
      (rows (h:=1469900) (g:=1) (b:=200) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j7 localValeRun1n4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=257) (n:=57) (r₀:=314) (m:=96) (j:=153)
      (rows (h:=1469900) (g:=1) (b:=257) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j8 localValeRun1n4m0)
      (stitch (l:=314) (n:=57) (r₀:=371) (m:=39) (j:=96)
      (rows (h:=1469900) (g:=1) (b:=314) (n:=57) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j9 localValeRun1n4m0)
      (rows (h:=1469900) (g:=1) (b:=371) (n:=39) (k:=(-4)) (by decide) tested1n4 checkedValeRun1n4m0j10 localValeRun1n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n4 : Strip 1469900 1 (-4) 1 (tested 1) :=
  of_pane spanValeRun1n4m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n4
