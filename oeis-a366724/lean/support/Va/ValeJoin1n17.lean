import ValeWitness1
import ValeSeal1n17
import ValeRun1n17m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n17m0 : Pane 1469900 1 (-17) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=508) (r₀:=99) (m:=311) (j:=819)
      (stitch (l:=(-409)) (n:=394) (r₀:=(-15)) (m:=114) (j:=508)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=394) (k:=(-17)) (by decide) tested1n17 checkedValeRun1n17m0j0 localValeRun1n17m0)
      (stitch (l:=(-15)) (n:=57) (r₀:=42) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-15)) (n:=57) (k:=(-17)) (by decide) tested1n17 checkedValeRun1n17m0j1 localValeRun1n17m0)
      (rows (h:=1469900) (g:=1) (b:=42) (n:=57) (k:=(-17)) (by decide) tested1n17 checkedValeRun1n17m0j2 localValeRun1n17m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=99) (n:=57) (r₀:=156) (m:=254) (j:=311)
      (rows (h:=1469900) (g:=1) (b:=99) (n:=57) (k:=(-17)) (by decide) tested1n17 checkedValeRun1n17m0j3 localValeRun1n17m0)
      (stitch (l:=156) (n:=57) (r₀:=213) (m:=197) (j:=254)
      (rows (h:=1469900) (g:=1) (b:=156) (n:=57) (k:=(-17)) (by decide) tested1n17 checkedValeRun1n17m0j4 localValeRun1n17m0)
      (rows (h:=1469900) (g:=1) (b:=213) (n:=197) (k:=(-17)) (by decide) tested1n17 checkedValeRun1n17m0j5 localValeRun1n17m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n17 : Strip 1469900 1 (-17) 1 (tested 1) :=
  of_pane spanValeRun1n17m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n17
