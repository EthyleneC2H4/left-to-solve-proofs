import ValeWitness1
import ValeSeal1p26
import ValeRun1p26m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p26m0 : Pane 1469900 1 26 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=388) (r₀:=(-21)) (m:=431) (j:=819)
      (stitch (l:=(-409)) (n:=331) (r₀:=(-78)) (m:=57) (j:=388)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=331) (k:=26) (by decide) tested1p26 checkedValeRun1p26m0j0 localValeRun1p26m0)
      (rows (h:=1469900) (g:=1) (b:=(-78)) (n:=57) (k:=26) (by decide) tested1p26 checkedValeRun1p26m0j1 localValeRun1p26m0) (by decide) (by decide))
      (stitch (l:=(-21)) (n:=57) (r₀:=36) (m:=374) (j:=431)
      (rows (h:=1469900) (g:=1) (b:=(-21)) (n:=57) (k:=26) (by decide) tested1p26 checkedValeRun1p26m0j2 localValeRun1p26m0)
      (stitch (l:=36) (n:=57) (r₀:=93) (m:=317) (j:=374)
      (rows (h:=1469900) (g:=1) (b:=36) (n:=57) (k:=26) (by decide) tested1p26 checkedValeRun1p26m0j3 localValeRun1p26m0)
      (rows (h:=1469900) (g:=1) (b:=93) (n:=317) (k:=26) (by decide) tested1p26 checkedValeRun1p26m0j4 localValeRun1p26m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p26 : Strip 1469900 1 26 1 (tested 1) :=
  of_pane spanValeRun1p26m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p26
