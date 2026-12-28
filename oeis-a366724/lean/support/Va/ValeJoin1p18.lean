import ValeWitness1
import ValeSeal1p18
import ValeRun1p18m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p18m0 : Pane 1469900 1 18 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=412) (r₀:=3) (m:=407) (j:=819)
      (stitch (l:=(-409)) (n:=298) (r₀:=(-111)) (m:=114) (j:=412)
      (stitch (l:=(-409)) (n:=241) (r₀:=(-168)) (m:=57) (j:=298)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=241) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j0 localValeRun1p18m0)
      (rows (h:=1469900) (g:=1) (b:=(-168)) (n:=57) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j1 localValeRun1p18m0) (by decide) (by decide))
      (stitch (l:=(-111)) (n:=57) (r₀:=(-54)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-111)) (n:=57) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j2 localValeRun1p18m0)
      (rows (h:=1469900) (g:=1) (b:=(-54)) (n:=57) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j3 localValeRun1p18m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=3) (n:=114) (r₀:=117) (m:=293) (j:=407)
      (stitch (l:=3) (n:=57) (r₀:=60) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=3) (n:=57) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j4 localValeRun1p18m0)
      (rows (h:=1469900) (g:=1) (b:=60) (n:=57) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j5 localValeRun1p18m0) (by decide) (by decide))
      (stitch (l:=117) (n:=57) (r₀:=174) (m:=236) (j:=293)
      (rows (h:=1469900) (g:=1) (b:=117) (n:=57) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j6 localValeRun1p18m0)
      (rows (h:=1469900) (g:=1) (b:=174) (n:=236) (k:=18) (by decide) tested1p18 checkedValeRun1p18m0j7 localValeRun1p18m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p18 : Strip 1469900 1 18 1 (tested 1) :=
  of_pane spanValeRun1p18m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p18
