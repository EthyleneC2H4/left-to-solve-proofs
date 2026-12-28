import PeakLocal
import PeakSeal2n8
import PeakRun2n8m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun2n8m0 : hitsPeakRun2n8m0.all (review 2)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun2n8m0 : Pane 7289300 2 (-8) (-4556) 9113 (tested 2) :=
  (stitch (l:=(-4556)) (n:=4800) (r₀:=244) (m:=4313) (j:=9113)
      (stitch (l:=(-4556)) (n:=1600) (r₀:=(-2956)) (m:=3200) (j:=4800)
      (rows (h:=7289300) (g:=2) (b:=(-4556)) (n:=1600) (k:=(-8)) (by decide) tested2n8 checkedPeakRun2n8m0j0 localPeakRun2n8m0)
      (stitch (l:=(-2956)) (n:=1600) (r₀:=(-1356)) (m:=1600) (j:=3200)
      (rows (h:=7289300) (g:=2) (b:=(-2956)) (n:=1600) (k:=(-8)) (by decide) tested2n8 checkedPeakRun2n8m0j1 localPeakRun2n8m0)
      (rows (h:=7289300) (g:=2) (b:=(-1356)) (n:=1600) (k:=(-8)) (by decide) tested2n8 checkedPeakRun2n8m0j2 localPeakRun2n8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=244) (n:=1600) (r₀:=1844) (m:=2713) (j:=4313)
      (rows (h:=7289300) (g:=2) (b:=244) (n:=1600) (k:=(-8)) (by decide) tested2n8 checkedPeakRun2n8m0j3 localPeakRun2n8m0)
      (stitch (l:=1844) (n:=1600) (r₀:=3444) (m:=1113) (j:=2713)
      (rows (h:=7289300) (g:=2) (b:=1844) (n:=1600) (k:=(-8)) (by decide) tested2n8 checkedPeakRun2n8m0j4 localPeakRun2n8m0)
      (rows (h:=7289300) (g:=2) (b:=3444) (n:=1113) (k:=(-8)) (by decide) tested2n8 checkedPeakRun2n8m0j5 localPeakRun2n8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset2n8 : Strip 7289300 2 (-8) 1 (tested 2) :=
  of_pane spanPeakRun2n8m0

end A366724.Peak
#print axioms A366724.Peak.rowset2n8
