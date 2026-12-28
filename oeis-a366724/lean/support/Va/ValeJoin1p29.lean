import ValeWitness1
import ValeSeal1p29
import ValeRun1p29m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p29m0 : Pane 1469900 1 29 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=422) (r₀:=13) (m:=397) (j:=819)
      (stitch (l:=(-409)) (n:=365) (r₀:=(-44)) (m:=57) (j:=422)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=365) (k:=29) (by decide) tested1p29 checkedValeRun1p29m0j0 localValeRun1p29m0)
      (rows (h:=1469900) (g:=1) (b:=(-44)) (n:=57) (k:=29) (by decide) tested1p29 checkedValeRun1p29m0j1 localValeRun1p29m0) (by decide) (by decide))
      (stitch (l:=13) (n:=57) (r₀:=70) (m:=340) (j:=397)
      (rows (h:=1469900) (g:=1) (b:=13) (n:=57) (k:=29) (by decide) tested1p29 checkedValeRun1p29m0j2 localValeRun1p29m0)
      (rows (h:=1469900) (g:=1) (b:=70) (n:=340) (k:=29) (by decide) tested1p29 checkedValeRun1p29m0j3 localValeRun1p29m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p29 : Strip 1469900 1 29 1 (tested 1) :=
  of_pane spanValeRun1p29m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p29
