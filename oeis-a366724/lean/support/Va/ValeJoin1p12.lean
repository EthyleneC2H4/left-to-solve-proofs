import ValeWitness1
import ValeSeal1p12
import ValeRun1p12m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p12m0 : Pane 1469900 1 12 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=402) (r₀:=(-7)) (m:=417) (j:=819)
      (stitch (l:=(-409)) (n:=231) (r₀:=(-178)) (m:=171) (j:=402)
      (stitch (l:=(-409)) (n:=174) (r₀:=(-235)) (m:=57) (j:=231)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=174) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j0 localValeRun1p12m0)
      (rows (h:=1469900) (g:=1) (b:=(-235)) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j1 localValeRun1p12m0) (by decide) (by decide))
      (stitch (l:=(-178)) (n:=57) (r₀:=(-121)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-178)) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j2 localValeRun1p12m0)
      (stitch (l:=(-121)) (n:=57) (r₀:=(-64)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-121)) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j3 localValeRun1p12m0)
      (rows (h:=1469900) (g:=1) (b:=(-64)) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j4 localValeRun1p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-7)) (n:=114) (r₀:=107) (m:=303) (j:=417)
      (stitch (l:=(-7)) (n:=57) (r₀:=50) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-7)) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j5 localValeRun1p12m0)
      (rows (h:=1469900) (g:=1) (b:=50) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j6 localValeRun1p12m0) (by decide) (by decide))
      (stitch (l:=107) (n:=57) (r₀:=164) (m:=246) (j:=303)
      (rows (h:=1469900) (g:=1) (b:=107) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j7 localValeRun1p12m0)
      (stitch (l:=164) (n:=57) (r₀:=221) (m:=189) (j:=246)
      (rows (h:=1469900) (g:=1) (b:=164) (n:=57) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j8 localValeRun1p12m0)
      (rows (h:=1469900) (g:=1) (b:=221) (n:=189) (k:=12) (by decide) tested1p12 checkedValeRun1p12m0j9 localValeRun1p12m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p12 : Strip 1469900 1 12 1 (tested 1) :=
  of_pane spanValeRun1p12m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p12
