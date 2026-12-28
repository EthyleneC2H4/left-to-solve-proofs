import ValeWitness1
import ValeSeal1p2
import ValeRun1p2m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p2m0 : Pane 1469900 1 2 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=436) (r₀:=27) (m:=383) (j:=819)
      (stitch (l:=(-409)) (n:=265) (r₀:=(-144)) (m:=171) (j:=436)
      (stitch (l:=(-409)) (n:=208) (r₀:=(-201)) (m:=57) (j:=265)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=208) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j0 localValeRun1p2m0)
      (rows (h:=1469900) (g:=1) (b:=(-201)) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j1 localValeRun1p2m0) (by decide) (by decide))
      (stitch (l:=(-144)) (n:=57) (r₀:=(-87)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-144)) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j2 localValeRun1p2m0)
      (stitch (l:=(-87)) (n:=57) (r₀:=(-30)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-87)) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j3 localValeRun1p2m0)
      (rows (h:=1469900) (g:=1) (b:=(-30)) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j4 localValeRun1p2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=27) (n:=171) (r₀:=198) (m:=212) (j:=383)
      (stitch (l:=27) (n:=57) (r₀:=84) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=27) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j5 localValeRun1p2m0)
      (stitch (l:=84) (n:=57) (r₀:=141) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=84) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j6 localValeRun1p2m0)
      (rows (h:=1469900) (g:=1) (b:=141) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j7 localValeRun1p2m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=198) (n:=57) (r₀:=255) (m:=155) (j:=212)
      (rows (h:=1469900) (g:=1) (b:=198) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j8 localValeRun1p2m0)
      (stitch (l:=255) (n:=57) (r₀:=312) (m:=98) (j:=155)
      (rows (h:=1469900) (g:=1) (b:=255) (n:=57) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j9 localValeRun1p2m0)
      (rows (h:=1469900) (g:=1) (b:=312) (n:=98) (k:=2) (by decide) tested1p2 checkedValeRun1p2m0j10 localValeRun1p2m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p2 : Strip 1469900 1 2 1 (tested 1) :=
  of_pane spanValeRun1p2m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p2
