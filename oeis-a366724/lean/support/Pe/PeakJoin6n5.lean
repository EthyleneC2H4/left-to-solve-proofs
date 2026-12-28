import PeakLocal
import PeakSeal6n5
import PeakRun6n5m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun6n5m0 : hitsPeakRun6n5m0.all (review 6)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun6n5m0 : Pane 15162300 6 (-5) (-9477) 18955 (tested 6) :=
  (stitch (l:=(-9477)) (n:=9600) (r₀:=123) (m:=9355) (j:=18955)
      (stitch (l:=(-9477)) (n:=4800) (r₀:=(-4677)) (m:=4800) (j:=9600)
      (stitch (l:=(-9477)) (n:=1600) (r₀:=(-7877)) (m:=3200) (j:=4800)
      (rows (h:=15162300) (g:=6) (b:=(-9477)) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j0 localPeakRun6n5m0)
      (stitch (l:=(-7877)) (n:=1600) (r₀:=(-6277)) (m:=1600) (j:=3200)
      (rows (h:=15162300) (g:=6) (b:=(-7877)) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j1 localPeakRun6n5m0)
      (rows (h:=15162300) (g:=6) (b:=(-6277)) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j2 localPeakRun6n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-4677)) (n:=1600) (r₀:=(-3077)) (m:=3200) (j:=4800)
      (rows (h:=15162300) (g:=6) (b:=(-4677)) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j3 localPeakRun6n5m0)
      (stitch (l:=(-3077)) (n:=1600) (r₀:=(-1477)) (m:=1600) (j:=3200)
      (rows (h:=15162300) (g:=6) (b:=(-3077)) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j4 localPeakRun6n5m0)
      (rows (h:=15162300) (g:=6) (b:=(-1477)) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j5 localPeakRun6n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=123) (n:=4800) (r₀:=4923) (m:=4555) (j:=9355)
      (stitch (l:=123) (n:=1600) (r₀:=1723) (m:=3200) (j:=4800)
      (rows (h:=15162300) (g:=6) (b:=123) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j6 localPeakRun6n5m0)
      (stitch (l:=1723) (n:=1600) (r₀:=3323) (m:=1600) (j:=3200)
      (rows (h:=15162300) (g:=6) (b:=1723) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j7 localPeakRun6n5m0)
      (rows (h:=15162300) (g:=6) (b:=3323) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j8 localPeakRun6n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=4923) (n:=1600) (r₀:=6523) (m:=2955) (j:=4555)
      (rows (h:=15162300) (g:=6) (b:=4923) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j9 localPeakRun6n5m0)
      (stitch (l:=6523) (n:=1600) (r₀:=8123) (m:=1355) (j:=2955)
      (rows (h:=15162300) (g:=6) (b:=6523) (n:=1600) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j10 localPeakRun6n5m0)
      (rows (h:=15162300) (g:=6) (b:=8123) (n:=1355) (k:=(-5)) (by decide) tested6n5 checkedPeakRun6n5m0j11 localPeakRun6n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset6n5 : Strip 15162300 6 (-5) 1 (tested 6) :=
  of_pane spanPeakRun6n5m0

end A366724.Peak
#print axioms A366724.Peak.rowset6n5
