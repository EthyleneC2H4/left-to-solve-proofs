import ValeWitness1
import ValeSeal1p15
import ValeRun1p15m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p15m0 : Pane 1469900 1 15 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=379) (r₀:=(-30)) (m:=440) (j:=819)
      (stitch (l:=(-409)) (n:=265) (r₀:=(-144)) (m:=114) (j:=379)
      (stitch (l:=(-409)) (n:=208) (r₀:=(-201)) (m:=57) (j:=265)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=208) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j0 localValeRun1p15m0)
      (rows (h:=1469900) (g:=1) (b:=(-201)) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j1 localValeRun1p15m0) (by decide) (by decide))
      (stitch (l:=(-144)) (n:=57) (r₀:=(-87)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-144)) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j2 localValeRun1p15m0)
      (rows (h:=1469900) (g:=1) (b:=(-87)) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j3 localValeRun1p15m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-30)) (n:=114) (r₀:=84) (m:=326) (j:=440)
      (stitch (l:=(-30)) (n:=57) (r₀:=27) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-30)) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j4 localValeRun1p15m0)
      (rows (h:=1469900) (g:=1) (b:=27) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j5 localValeRun1p15m0) (by decide) (by decide))
      (stitch (l:=84) (n:=57) (r₀:=141) (m:=269) (j:=326)
      (rows (h:=1469900) (g:=1) (b:=84) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j6 localValeRun1p15m0)
      (stitch (l:=141) (n:=57) (r₀:=198) (m:=212) (j:=269)
      (rows (h:=1469900) (g:=1) (b:=141) (n:=57) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j7 localValeRun1p15m0)
      (rows (h:=1469900) (g:=1) (b:=198) (n:=212) (k:=15) (by decide) tested1p15 checkedValeRun1p15m0j8 localValeRun1p15m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p15 : Strip 1469900 1 15 1 (tested 1) :=
  of_pane spanValeRun1p15m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p15
