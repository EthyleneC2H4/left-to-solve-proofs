import ValeWitness1
import ValeSeal1p0
import ValeRun1p0m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p0m0 : Pane 1469900 1 0 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=457) (r₀:=48) (m:=362) (j:=819)
      (stitch (l:=(-409)) (n:=285) (r₀:=(-124)) (m:=172) (j:=457)
      (stitch (l:=(-409)) (n:=228) (r₀:=(-181)) (m:=57) (j:=285)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=228) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j0 localValeRun1p0m0)
      (rows (h:=1469900) (g:=1) (b:=(-181)) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j1 localValeRun1p0m0) (by decide) (by decide))
      (stitch (l:=(-124)) (n:=57) (r₀:=(-67)) (m:=115) (j:=172)
      (rows (h:=1469900) (g:=1) (b:=(-124)) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j2 localValeRun1p0m0)
      (stitch (l:=(-67)) (n:=57) (r₀:=(-10)) (m:=58) (j:=115)
      (rows (h:=1469900) (g:=1) (b:=(-67)) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j3 localValeRun1p0m0)
      (rows (h:=1469900) (g:=1) (b:=(-10)) (n:=58) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j4 localValeRun1p0m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=48) (n:=171) (r₀:=219) (m:=191) (j:=362)
      (stitch (l:=48) (n:=57) (r₀:=105) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=48) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j5 localValeRun1p0m0)
      (stitch (l:=105) (n:=57) (r₀:=162) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=105) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j6 localValeRun1p0m0)
      (rows (h:=1469900) (g:=1) (b:=162) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j7 localValeRun1p0m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=219) (n:=57) (r₀:=276) (m:=134) (j:=191)
      (rows (h:=1469900) (g:=1) (b:=219) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j8 localValeRun1p0m0)
      (stitch (l:=276) (n:=57) (r₀:=333) (m:=77) (j:=134)
      (rows (h:=1469900) (g:=1) (b:=276) (n:=57) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j9 localValeRun1p0m0)
      (rows (h:=1469900) (g:=1) (b:=333) (n:=77) (k:=0) (by decide) tested1p0 checkedValeRun1p0m0j10 localValeRun1p0m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p0 : Strip 1469900 1 0 1 (tested 1) :=
  of_pane spanValeRun1p0m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p0
