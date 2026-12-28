import ValeWitness1
import ValeSeal1p4
import ValeRun1p4m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p4m0 : Pane 1469900 1 4 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=417) (r₀:=8) (m:=402) (j:=819)
      (stitch (l:=(-409)) (n:=246) (r₀:=(-163)) (m:=171) (j:=417)
      (stitch (l:=(-409)) (n:=189) (r₀:=(-220)) (m:=57) (j:=246)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=189) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j0 localValeRun1p4m0)
      (rows (h:=1469900) (g:=1) (b:=(-220)) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j1 localValeRun1p4m0) (by decide) (by decide))
      (stitch (l:=(-163)) (n:=57) (r₀:=(-106)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-163)) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j2 localValeRun1p4m0)
      (stitch (l:=(-106)) (n:=57) (r₀:=(-49)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-106)) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j3 localValeRun1p4m0)
      (rows (h:=1469900) (g:=1) (b:=(-49)) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j4 localValeRun1p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=8) (n:=171) (r₀:=179) (m:=231) (j:=402)
      (stitch (l:=8) (n:=57) (r₀:=65) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=8) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j5 localValeRun1p4m0)
      (stitch (l:=65) (n:=57) (r₀:=122) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=65) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j6 localValeRun1p4m0)
      (rows (h:=1469900) (g:=1) (b:=122) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j7 localValeRun1p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=179) (n:=57) (r₀:=236) (m:=174) (j:=231)
      (rows (h:=1469900) (g:=1) (b:=179) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j8 localValeRun1p4m0)
      (stitch (l:=236) (n:=57) (r₀:=293) (m:=117) (j:=174)
      (rows (h:=1469900) (g:=1) (b:=236) (n:=57) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j9 localValeRun1p4m0)
      (rows (h:=1469900) (g:=1) (b:=293) (n:=117) (k:=4) (by decide) tested1p4 checkedValeRun1p4m0j10 localValeRun1p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p4 : Strip 1469900 1 4 1 (tested 1) :=
  of_pane spanValeRun1p4m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p4
