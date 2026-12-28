import ValeWitness1
import ValeSeal1p10
import ValeRun1p10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p10m0 : Pane 1469900 1 10 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=379) (r₀:=(-30)) (m:=440) (j:=819)
      (stitch (l:=(-409)) (n:=208) (r₀:=(-201)) (m:=171) (j:=379)
      (stitch (l:=(-409)) (n:=151) (r₀:=(-258)) (m:=57) (j:=208)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=151) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j0 localValeRun1p10m0)
      (rows (h:=1469900) (g:=1) (b:=(-258)) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j1 localValeRun1p10m0) (by decide) (by decide))
      (stitch (l:=(-201)) (n:=57) (r₀:=(-144)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-201)) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j2 localValeRun1p10m0)
      (stitch (l:=(-144)) (n:=57) (r₀:=(-87)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-144)) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j3 localValeRun1p10m0)
      (rows (h:=1469900) (g:=1) (b:=(-87)) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j4 localValeRun1p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-30)) (n:=171) (r₀:=141) (m:=269) (j:=440)
      (stitch (l:=(-30)) (n:=57) (r₀:=27) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-30)) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j5 localValeRun1p10m0)
      (stitch (l:=27) (n:=57) (r₀:=84) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=27) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j6 localValeRun1p10m0)
      (rows (h:=1469900) (g:=1) (b:=84) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j7 localValeRun1p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=141) (n:=57) (r₀:=198) (m:=212) (j:=269)
      (rows (h:=1469900) (g:=1) (b:=141) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j8 localValeRun1p10m0)
      (stitch (l:=198) (n:=57) (r₀:=255) (m:=155) (j:=212)
      (rows (h:=1469900) (g:=1) (b:=198) (n:=57) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j9 localValeRun1p10m0)
      (rows (h:=1469900) (g:=1) (b:=255) (n:=155) (k:=10) (by decide) tested1p10 checkedValeRun1p10m0j10 localValeRun1p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p10 : Strip 1469900 1 10 1 (tested 1) :=
  of_pane spanValeRun1p10m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p10
