import ValeWitness1
import ValeSeal1n16
import ValeRun1n16m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n16m0 : Pane 1469900 1 (-16) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=498) (r₀:=89) (m:=321) (j:=819)
      (stitch (l:=(-409)) (n:=384) (r₀:=(-25)) (m:=114) (j:=498)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=384) (k:=(-16)) (by decide) tested1n16 checkedValeRun1n16m0j0 localValeRun1n16m0)
      (stitch (l:=(-25)) (n:=57) (r₀:=32) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-25)) (n:=57) (k:=(-16)) (by decide) tested1n16 checkedValeRun1n16m0j1 localValeRun1n16m0)
      (rows (h:=1469900) (g:=1) (b:=32) (n:=57) (k:=(-16)) (by decide) tested1n16 checkedValeRun1n16m0j2 localValeRun1n16m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=89) (n:=57) (r₀:=146) (m:=264) (j:=321)
      (rows (h:=1469900) (g:=1) (b:=89) (n:=57) (k:=(-16)) (by decide) tested1n16 checkedValeRun1n16m0j3 localValeRun1n16m0)
      (stitch (l:=146) (n:=57) (r₀:=203) (m:=207) (j:=264)
      (rows (h:=1469900) (g:=1) (b:=146) (n:=57) (k:=(-16)) (by decide) tested1n16 checkedValeRun1n16m0j4 localValeRun1n16m0)
      (rows (h:=1469900) (g:=1) (b:=203) (n:=207) (k:=(-16)) (by decide) tested1n16 checkedValeRun1n16m0j5 localValeRun1n16m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n16 : Strip 1469900 1 (-16) 1 (tested 1) :=
  of_pane spanValeRun1n16m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n16
