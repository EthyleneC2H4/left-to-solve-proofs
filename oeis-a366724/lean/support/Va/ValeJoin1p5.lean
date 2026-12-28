import ValeWitness1
import ValeSeal1p5
import ValeRun1p5m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1p5m0 : Pane 1469900 1 5 (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=407) (r₀:=(-2)) (m:=412) (j:=819)
      (stitch (l:=(-409)) (n:=236) (r₀:=(-173)) (m:=171) (j:=407)
      (stitch (l:=(-409)) (n:=179) (r₀:=(-230)) (m:=57) (j:=236)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=179) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j0 localValeRun1p5m0)
      (rows (h:=1469900) (g:=1) (b:=(-230)) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j1 localValeRun1p5m0) (by decide) (by decide))
      (stitch (l:=(-173)) (n:=57) (r₀:=(-116)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-173)) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j2 localValeRun1p5m0)
      (stitch (l:=(-116)) (n:=57) (r₀:=(-59)) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-116)) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j3 localValeRun1p5m0)
      (rows (h:=1469900) (g:=1) (b:=(-59)) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j4 localValeRun1p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2)) (n:=171) (r₀:=169) (m:=241) (j:=412)
      (stitch (l:=(-2)) (n:=57) (r₀:=55) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-2)) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j5 localValeRun1p5m0)
      (stitch (l:=55) (n:=57) (r₀:=112) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=55) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j6 localValeRun1p5m0)
      (rows (h:=1469900) (g:=1) (b:=112) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j7 localValeRun1p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=169) (n:=57) (r₀:=226) (m:=184) (j:=241)
      (rows (h:=1469900) (g:=1) (b:=169) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j8 localValeRun1p5m0)
      (stitch (l:=226) (n:=57) (r₀:=283) (m:=127) (j:=184)
      (rows (h:=1469900) (g:=1) (b:=226) (n:=57) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j9 localValeRun1p5m0)
      (rows (h:=1469900) (g:=1) (b:=283) (n:=127) (k:=5) (by decide) tested1p5 checkedValeRun1p5m0j10 localValeRun1p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p5 : Strip 1469900 1 5 1 (tested 1) :=
  of_pane spanValeRun1p5m0

end A366724.Vale
#print axioms A366724.Vale.rowset1p5
