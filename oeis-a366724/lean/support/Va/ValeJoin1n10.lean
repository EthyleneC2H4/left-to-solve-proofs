import ValeWitness1
import ValeSeal1n10
import ValeRun1n10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n10m0 : Pane 1469900 1 (-10) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=497) (r₀:=88) (m:=322) (j:=819)
      (stitch (l:=(-409)) (n:=383) (r₀:=(-26)) (m:=114) (j:=497)
      (stitch (l:=(-409)) (n:=326) (r₀:=(-83)) (m:=57) (j:=383)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=326) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j0 localValeRun1n10m0)
      (rows (h:=1469900) (g:=1) (b:=(-83)) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j1 localValeRun1n10m0) (by decide) (by decide))
      (stitch (l:=(-26)) (n:=57) (r₀:=31) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-26)) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j2 localValeRun1n10m0)
      (rows (h:=1469900) (g:=1) (b:=31) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j3 localValeRun1n10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=88) (n:=114) (r₀:=202) (m:=208) (j:=322)
      (stitch (l:=88) (n:=57) (r₀:=145) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=88) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j4 localValeRun1n10m0)
      (rows (h:=1469900) (g:=1) (b:=145) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j5 localValeRun1n10m0) (by decide) (by decide))
      (stitch (l:=202) (n:=57) (r₀:=259) (m:=151) (j:=208)
      (rows (h:=1469900) (g:=1) (b:=202) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j6 localValeRun1n10m0)
      (stitch (l:=259) (n:=57) (r₀:=316) (m:=94) (j:=151)
      (rows (h:=1469900) (g:=1) (b:=259) (n:=57) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j7 localValeRun1n10m0)
      (rows (h:=1469900) (g:=1) (b:=316) (n:=94) (k:=(-10)) (by decide) tested1n10 checkedValeRun1n10m0j8 localValeRun1n10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n10 : Strip 1469900 1 (-10) 1 (tested 1) :=
  of_pane spanValeRun1n10m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n10
