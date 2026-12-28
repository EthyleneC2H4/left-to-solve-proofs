import PeakLocal
import PeakSeal12n4
import PeakRun12n4m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun12n4m0 : hitsPeakRun12n4m0.all (review 12)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun12n4m0 : Pane 24068700 12 (-4) (-15043) 30087 (tested 12) :=
  (stitch (l:=(-15043)) (n:=14400) (r₀:=(-643)) (m:=15687) (j:=30087)
      (stitch (l:=(-15043)) (n:=6400) (r₀:=(-8643)) (m:=8000) (j:=14400)
      (stitch (l:=(-15043)) (n:=3200) (r₀:=(-11843)) (m:=3200) (j:=6400)
      (stitch (l:=(-15043)) (n:=1600) (r₀:=(-13443)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-15043)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j0 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=(-13443)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j1 localPeakRun12n4m0) (by decide) (by decide))
      (stitch (l:=(-11843)) (n:=1600) (r₀:=(-10243)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-11843)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j2 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=(-10243)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j3 localPeakRun12n4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-8643)) (n:=3200) (r₀:=(-5443)) (m:=4800) (j:=8000)
      (stitch (l:=(-8643)) (n:=1600) (r₀:=(-7043)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-8643)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j4 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=(-7043)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j5 localPeakRun12n4m0) (by decide) (by decide))
      (stitch (l:=(-5443)) (n:=1600) (r₀:=(-3843)) (m:=3200) (j:=4800)
      (rows (h:=24068700) (g:=12) (b:=(-5443)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j6 localPeakRun12n4m0)
      (stitch (l:=(-3843)) (n:=1600) (r₀:=(-2243)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-3843)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j7 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=(-2243)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j8 localPeakRun12n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-643)) (n:=8000) (r₀:=7357) (m:=7687) (j:=15687)
      (stitch (l:=(-643)) (n:=3200) (r₀:=2557) (m:=4800) (j:=8000)
      (stitch (l:=(-643)) (n:=1600) (r₀:=957) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-643)) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j9 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=957) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j10 localPeakRun12n4m0) (by decide) (by decide))
      (stitch (l:=2557) (n:=1600) (r₀:=4157) (m:=3200) (j:=4800)
      (rows (h:=24068700) (g:=12) (b:=2557) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j11 localPeakRun12n4m0)
      (stitch (l:=4157) (n:=1600) (r₀:=5757) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=4157) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j12 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=5757) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j13 localPeakRun12n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=7357) (n:=3200) (r₀:=10557) (m:=4487) (j:=7687)
      (stitch (l:=7357) (n:=1600) (r₀:=8957) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=7357) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j14 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=8957) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j15 localPeakRun12n4m0) (by decide) (by decide))
      (stitch (l:=10557) (n:=1600) (r₀:=12157) (m:=2887) (j:=4487)
      (rows (h:=24068700) (g:=12) (b:=10557) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j16 localPeakRun12n4m0)
      (stitch (l:=12157) (n:=1600) (r₀:=13757) (m:=1287) (j:=2887)
      (rows (h:=24068700) (g:=12) (b:=12157) (n:=1600) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j17 localPeakRun12n4m0)
      (rows (h:=24068700) (g:=12) (b:=13757) (n:=1287) (k:=(-4)) (by decide) tested12n4 checkedPeakRun12n4m0j18 localPeakRun12n4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12n4 : Strip 24068700 12 (-4) 1 (tested 12) :=
  of_pane spanPeakRun12n4m0

end A366724.Peak
#print axioms A366724.Peak.rowset12n4
