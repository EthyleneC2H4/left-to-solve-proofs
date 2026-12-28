import ValeWitness1
import ValeSeal1p13
import ValeRun1p13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p13m0 : Pane 1469900 1 13 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=356) (r₀:=(-53)) (m:=463) (j:=819)
      (stitch (l:=(-409)) (n:=242) (r₀:=(-167)) (m:=114) (j:=356)
      (stitch (l:=(-409)) (n:=185) (r₀:=(-224)) (m:=57) (j:=242)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=185) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j0 localValeRun1p13m0)
      (rows (h:=1469900) (g:=1) (b:=(-224)) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j1 localValeRun1p13m0) (by decide) (by decide))
      (stitch (l:=(-167)) (n:=57) (r₀:=(-110)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-167)) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j2 localValeRun1p13m0)
      (rows (h:=1469900) (g:=1) (b:=(-110)) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j3 localValeRun1p13m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-53)) (n:=114) (r₀:=61) (m:=349) (j:=463)
      (stitch (l:=(-53)) (n:=57) (r₀:=4) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-53)) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j4 localValeRun1p13m0)
      (rows (h:=1469900) (g:=1) (b:=4) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j5 localValeRun1p13m0) (by decide) (by decide))
      (stitch (l:=61) (n:=57) (r₀:=118) (m:=292) (j:=349)
      (rows (h:=1469900) (g:=1) (b:=61) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j6 localValeRun1p13m0)
      (stitch (l:=118) (n:=57) (r₀:=175) (m:=235) (j:=292)
      (rows (h:=1469900) (g:=1) (b:=118) (n:=57) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j7 localValeRun1p13m0)
      (rows (h:=1469900) (g:=1) (b:=175) (n:=235) (k:=13) (by decide) tested1p13 checkedValeRun1p13m0j8 localValeRun1p13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p13 : Strip 1469900 1 13 1 (tested 1) :=
  of_pane spanValeRun1p13m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p13
