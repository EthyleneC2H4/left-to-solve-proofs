import ValeWitness1
import ValeSeal1p16
import ValeRun1p16m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p16m0 : Pane 1469900 1 16 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=390) (r₀:=(-19)) (m:=429) (j:=819)
      (stitch (l:=(-409)) (n:=276) (r₀:=(-133)) (m:=114) (j:=390)
      (stitch (l:=(-409)) (n:=219) (r₀:=(-190)) (m:=57) (j:=276)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=219) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j0 localValeRun1p16m0)
      (rows (h:=1469900) (g:=1) (b:=(-190)) (n:=57) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j1 localValeRun1p16m0) (by decide) (by decide))
      (stitch (l:=(-133)) (n:=57) (r₀:=(-76)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-133)) (n:=57) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j2 localValeRun1p16m0)
      (rows (h:=1469900) (g:=1) (b:=(-76)) (n:=57) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j3 localValeRun1p16m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-19)) (n:=114) (r₀:=95) (m:=315) (j:=429)
      (stitch (l:=(-19)) (n:=57) (r₀:=38) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-19)) (n:=57) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j4 localValeRun1p16m0)
      (rows (h:=1469900) (g:=1) (b:=38) (n:=57) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j5 localValeRun1p16m0) (by decide) (by decide))
      (stitch (l:=95) (n:=57) (r₀:=152) (m:=258) (j:=315)
      (rows (h:=1469900) (g:=1) (b:=95) (n:=57) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j6 localValeRun1p16m0)
      (rows (h:=1469900) (g:=1) (b:=152) (n:=258) (k:=16) (by decide) tested1p16 checkedValeRun1p16m0j7 localValeRun1p16m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p16 : Strip 1469900 1 16 1 (tested 1) :=
  of_pane spanValeRun1p16m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p16
