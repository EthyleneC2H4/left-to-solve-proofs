import ValeWitness1
import ValeSeal1n24
import ValeRun1n24m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n24m0 : Pane 1469900 1 (-24) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=463) (r₀:=54) (m:=356) (j:=819)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=463) (k:=(-24)) (by decide) tested1n24 checkedValeRun1n24m0j0 localValeRun1n24m0)
      (stitch (l:=54) (n:=57) (r₀:=111) (m:=299) (j:=356)
      (rows (h:=1469900) (g:=1) (b:=54) (n:=57) (k:=(-24)) (by decide) tested1n24 checkedValeRun1n24m0j1 localValeRun1n24m0)
      (rows (h:=1469900) (g:=1) (b:=111) (n:=299) (k:=(-24)) (by decide) tested1n24 checkedValeRun1n24m0j2 localValeRun1n24m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n24 : Strip 1469900 1 (-24) 1 (tested 1) :=
  of_pane spanValeRun1n24m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n24
