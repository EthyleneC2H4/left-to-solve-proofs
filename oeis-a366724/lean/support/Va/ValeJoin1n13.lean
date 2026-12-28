import ValeWitness1
import ValeSeal1n13
import ValeRun1n13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n13m0 : Pane 1469900 1 (-13) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=469) (r₀:=60) (m:=350) (j:=819)
      (stitch (l:=(-409)) (n:=355) (r₀:=(-54)) (m:=114) (j:=469)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=355) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j0 localValeRun1n13m0)
      (stitch (l:=(-54)) (n:=57) (r₀:=3) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-54)) (n:=57) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j1 localValeRun1n13m0)
      (rows (h:=1469900) (g:=1) (b:=3) (n:=57) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j2 localValeRun1n13m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=60) (n:=114) (r₀:=174) (m:=236) (j:=350)
      (stitch (l:=60) (n:=57) (r₀:=117) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=60) (n:=57) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j3 localValeRun1n13m0)
      (rows (h:=1469900) (g:=1) (b:=117) (n:=57) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j4 localValeRun1n13m0) (by decide) (by decide))
      (stitch (l:=174) (n:=57) (r₀:=231) (m:=179) (j:=236)
      (rows (h:=1469900) (g:=1) (b:=174) (n:=57) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j5 localValeRun1n13m0)
      (rows (h:=1469900) (g:=1) (b:=231) (n:=179) (k:=(-13)) (by decide) tested1n13 checkedValeRun1n13m0j6 localValeRun1n13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n13 : Strip 1469900 1 (-13) 1 (tested 1) :=
  of_pane spanValeRun1n13m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n13
