import ValeWitness1
import ValeSeal1p7
import ValeRun1p7m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p7m0 : Pane 1469900 1 7 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=388) (r₀:=(-21)) (m:=431) (j:=819)
      (stitch (l:=(-409)) (n:=217) (r₀:=(-192)) (m:=171) (j:=388)
      (stitch (l:=(-409)) (n:=160) (r₀:=(-249)) (m:=57) (j:=217)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=160) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j0 localValeRun1p7m0)
      (rows (h:=1469900) (g:=1) (b:=(-249)) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j1 localValeRun1p7m0) (by decide) (by decide))
      (stitch (l:=(-192)) (n:=57) (r₀:=(-135)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-192)) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j2 localValeRun1p7m0)
      (stitch (l:=(-135)) (n:=57) (r₀:=(-78)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-135)) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j3 localValeRun1p7m0)
      (rows (h:=1469900) (g:=1) (b:=(-78)) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j4 localValeRun1p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-21)) (n:=171) (r₀:=150) (m:=260) (j:=431)
      (stitch (l:=(-21)) (n:=57) (r₀:=36) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-21)) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j5 localValeRun1p7m0)
      (stitch (l:=36) (n:=57) (r₀:=93) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=36) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j6 localValeRun1p7m0)
      (rows (h:=1469900) (g:=1) (b:=93) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j7 localValeRun1p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=150) (n:=57) (r₀:=207) (m:=203) (j:=260)
      (rows (h:=1469900) (g:=1) (b:=150) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j8 localValeRun1p7m0)
      (stitch (l:=207) (n:=57) (r₀:=264) (m:=146) (j:=203)
      (rows (h:=1469900) (g:=1) (b:=207) (n:=57) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j9 localValeRun1p7m0)
      (rows (h:=1469900) (g:=1) (b:=264) (n:=146) (k:=7) (by decide) tested1p7 checkedValeRun1p7m0j10 localValeRun1p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p7 : Strip 1469900 1 7 1 (tested 1) :=
  of_pane spanValeRun1p7m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p7
