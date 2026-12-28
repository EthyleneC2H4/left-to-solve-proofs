import ValeWitness1
import ValeSeal1n2
import ValeRun1n2m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n2m0 : Pane 1469900 1 (-2) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=476) (r₀:=67) (m:=343) (j:=819)
      (stitch (l:=(-409)) (n:=305) (r₀:=(-104)) (m:=171) (j:=476)
      (stitch (l:=(-409)) (n:=248) (r₀:=(-161)) (m:=57) (j:=305)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=248) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j0 localValeRun1n2m0)
      (rows (h:=1469900) (g:=1) (b:=(-161)) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j1 localValeRun1n2m0) (by decide) (by decide))
      (stitch (l:=(-104)) (n:=57) (r₀:=(-47)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-104)) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j2 localValeRun1n2m0)
      (stitch (l:=(-47)) (n:=57) (r₀:=10) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-47)) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j3 localValeRun1n2m0)
      (rows (h:=1469900) (g:=1) (b:=10) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j4 localValeRun1n2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=67) (n:=171) (r₀:=238) (m:=172) (j:=343)
      (stitch (l:=67) (n:=57) (r₀:=124) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=67) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j5 localValeRun1n2m0)
      (stitch (l:=124) (n:=57) (r₀:=181) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=124) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j6 localValeRun1n2m0)
      (rows (h:=1469900) (g:=1) (b:=181) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j7 localValeRun1n2m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=238) (n:=57) (r₀:=295) (m:=115) (j:=172)
      (rows (h:=1469900) (g:=1) (b:=238) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j8 localValeRun1n2m0)
      (stitch (l:=295) (n:=57) (r₀:=352) (m:=58) (j:=115)
      (rows (h:=1469900) (g:=1) (b:=295) (n:=57) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j9 localValeRun1n2m0)
      (rows (h:=1469900) (g:=1) (b:=352) (n:=58) (k:=(-2)) (by decide) tested1n2 checkedValeRun1n2m0j10 localValeRun1n2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n2 : Strip 1469900 1 (-2) 1 (tested 1) :=
  of_pane spanValeRun1n2m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n2
