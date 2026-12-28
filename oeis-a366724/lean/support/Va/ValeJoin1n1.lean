import ValeWitness1
import ValeSeal1n1
import ValeRun1n1m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n1m0 : Pane 1469900 1 (-1) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=466) (r₀:=57) (m:=353) (j:=819)
      (stitch (l:=(-409)) (n:=295) (r₀:=(-114)) (m:=171) (j:=466)
      (stitch (l:=(-409)) (n:=238) (r₀:=(-171)) (m:=57) (j:=295)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=238) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j0 localValeRun1n1m0)
      (rows (h:=1469900) (g:=1) (b:=(-171)) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j1 localValeRun1n1m0) (by decide) (by decide))
      (stitch (l:=(-114)) (n:=57) (r₀:=(-57)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-114)) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j2 localValeRun1n1m0)
      (stitch (l:=(-57)) (n:=57) (r₀:=0) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-57)) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j3 localValeRun1n1m0)
      (rows (h:=1469900) (g:=1) (b:=0) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j4 localValeRun1n1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=57) (n:=171) (r₀:=228) (m:=182) (j:=353)
      (stitch (l:=57) (n:=57) (r₀:=114) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=57) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j5 localValeRun1n1m0)
      (stitch (l:=114) (n:=57) (r₀:=171) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=114) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j6 localValeRun1n1m0)
      (rows (h:=1469900) (g:=1) (b:=171) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j7 localValeRun1n1m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=228) (n:=57) (r₀:=285) (m:=125) (j:=182)
      (rows (h:=1469900) (g:=1) (b:=228) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j8 localValeRun1n1m0)
      (stitch (l:=285) (n:=57) (r₀:=342) (m:=68) (j:=125)
      (rows (h:=1469900) (g:=1) (b:=285) (n:=57) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j9 localValeRun1n1m0)
      (rows (h:=1469900) (g:=1) (b:=342) (n:=68) (k:=(-1)) (by decide) tested1n1 checkedValeRun1n1m0j10 localValeRun1n1m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n1 : Strip 1469900 1 (-1) 1 (tested 1) :=
  of_pane spanValeRun1n1m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n1
