import PeakLocal
import PeakSeal6p5
import PeakRun6p5m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun6p5m0 : hitsPeakRun6p5m0.all (review 6)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun6p5m0 : Pane 15162300 6 5 (-9477) 18955 (tested 6) :=
  (stitch (l:=(-9477)) (n:=8863) (r₀:=(-614)) (m:=10092) (j:=18955)
      (stitch (l:=(-9477)) (n:=8625) (r₀:=(-852)) (m:=238) (j:=8863)
      (stitch (l:=(-9477)) (n:=4800) (r₀:=(-4677)) (m:=3825) (j:=8625)
      (stitch (l:=(-9477)) (n:=1600) (r₀:=(-7877)) (m:=3200) (j:=4800)
      (rows (h:=15162300) (g:=6) (b:=(-9477)) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j0 localPeakRun6p5m0)
      (stitch (l:=(-7877)) (n:=1600) (r₀:=(-6277)) (m:=1600) (j:=3200)
      (rows (h:=15162300) (g:=6) (b:=(-7877)) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j1 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-6277)) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j2 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-4677)) (n:=1600) (r₀:=(-3077)) (m:=2225) (j:=3825)
      (rows (h:=15162300) (g:=6) (b:=(-4677)) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j3 localPeakRun6p5m0)
      (stitch (l:=(-3077)) (n:=1600) (r₀:=(-1477)) (m:=625) (j:=2225)
      (rows (h:=15162300) (g:=6) (b:=(-3077)) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j4 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-1477)) (n:=625) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j5 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-852)) (n:=102) (r₀:=(-750)) (m:=136) (j:=238)
      (stitch (l:=(-852)) (n:=34) (r₀:=(-818)) (m:=68) (j:=102)
      (rows (h:=15162300) (g:=6) (b:=(-852)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j6 localPeakRun6p5m0)
      (stitch (l:=(-818)) (n:=34) (r₀:=(-784)) (m:=34) (j:=68)
      (rows (h:=15162300) (g:=6) (b:=(-818)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j7 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-784)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j8 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-750)) (n:=68) (r₀:=(-682)) (m:=68) (j:=136)
      (stitch (l:=(-750)) (n:=34) (r₀:=(-716)) (m:=34) (j:=68)
      (rows (h:=15162300) (g:=6) (b:=(-750)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j9 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-716)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j10 localPeakRun6p5m0) (by decide) (by decide))
      (stitch (l:=(-682)) (n:=34) (r₀:=(-648)) (m:=34) (j:=68)
      (rows (h:=15162300) (g:=6) (b:=(-682)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j11 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-648)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j12 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-614)) (n:=204) (r₀:=(-410)) (m:=9888) (j:=10092)
      (stitch (l:=(-614)) (n:=102) (r₀:=(-512)) (m:=102) (j:=204)
      (stitch (l:=(-614)) (n:=34) (r₀:=(-580)) (m:=68) (j:=102)
      (rows (h:=15162300) (g:=6) (b:=(-614)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j13 localPeakRun6p5m0)
      (stitch (l:=(-580)) (n:=34) (r₀:=(-546)) (m:=34) (j:=68)
      (rows (h:=15162300) (g:=6) (b:=(-580)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j14 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-546)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j15 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-512)) (n:=34) (r₀:=(-478)) (m:=68) (j:=102)
      (rows (h:=15162300) (g:=6) (b:=(-512)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j16 localPeakRun6p5m0)
      (stitch (l:=(-478)) (n:=34) (r₀:=(-444)) (m:=34) (j:=68)
      (rows (h:=15162300) (g:=6) (b:=(-478)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j17 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=(-444)) (n:=34) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j18 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-410)) (n:=4800) (r₀:=4390) (m:=5088) (j:=9888)
      (stitch (l:=(-410)) (n:=1600) (r₀:=1190) (m:=3200) (j:=4800)
      (rows (h:=15162300) (g:=6) (b:=(-410)) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j19 localPeakRun6p5m0)
      (stitch (l:=1190) (n:=1600) (r₀:=2790) (m:=1600) (j:=3200)
      (rows (h:=15162300) (g:=6) (b:=1190) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j20 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=2790) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j21 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=4390) (n:=3200) (r₀:=7590) (m:=1888) (j:=5088)
      (stitch (l:=4390) (n:=1600) (r₀:=5990) (m:=1600) (j:=3200)
      (rows (h:=15162300) (g:=6) (b:=4390) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j22 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=5990) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j23 localPeakRun6p5m0) (by decide) (by decide))
      (stitch (l:=7590) (n:=1600) (r₀:=9190) (m:=288) (j:=1888)
      (rows (h:=15162300) (g:=6) (b:=7590) (n:=1600) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j24 localPeakRun6p5m0)
      (rows (h:=15162300) (g:=6) (b:=9190) (n:=288) (k:=5) (by decide) tested6p5 checkedPeakRun6p5m0j25 localPeakRun6p5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset6p5 : Strip 15162300 6 5 1 (tested 6) :=
  of_pane spanPeakRun6p5m0

end A366724.Peak
#print axioms A366724.Peak.rowset6p5
