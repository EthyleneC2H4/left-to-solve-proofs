import ValeWitness1
import ValeSeal1p11
import ValeRun1p11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p11m0 : Pane 1469900 1 11 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=390) (r₀:=(-19)) (m:=429) (j:=819)
      (stitch (l:=(-409)) (n:=219) (r₀:=(-190)) (m:=171) (j:=390)
      (stitch (l:=(-409)) (n:=162) (r₀:=(-247)) (m:=57) (j:=219)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=162) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j0 localValeRun1p11m0)
      (rows (h:=1469900) (g:=1) (b:=(-247)) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j1 localValeRun1p11m0) (by decide) (by decide))
      (stitch (l:=(-190)) (n:=57) (r₀:=(-133)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-190)) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j2 localValeRun1p11m0)
      (stitch (l:=(-133)) (n:=57) (r₀:=(-76)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-133)) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j3 localValeRun1p11m0)
      (rows (h:=1469900) (g:=1) (b:=(-76)) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j4 localValeRun1p11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-19)) (n:=114) (r₀:=95) (m:=315) (j:=429)
      (stitch (l:=(-19)) (n:=57) (r₀:=38) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-19)) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j5 localValeRun1p11m0)
      (rows (h:=1469900) (g:=1) (b:=38) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j6 localValeRun1p11m0) (by decide) (by decide))
      (stitch (l:=95) (n:=57) (r₀:=152) (m:=258) (j:=315)
      (rows (h:=1469900) (g:=1) (b:=95) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j7 localValeRun1p11m0)
      (stitch (l:=152) (n:=57) (r₀:=209) (m:=201) (j:=258)
      (rows (h:=1469900) (g:=1) (b:=152) (n:=57) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j8 localValeRun1p11m0)
      (rows (h:=1469900) (g:=1) (b:=209) (n:=201) (k:=11) (by decide) tested1p11 checkedValeRun1p11m0j9 localValeRun1p11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p11 : Strip 1469900 1 11 1 (tested 1) :=
  of_pane spanValeRun1p11m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p11
