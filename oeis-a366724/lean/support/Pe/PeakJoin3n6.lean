import PeakLocal
import PeakSeal3n6
import PeakRun3n6m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun3n6m0 : hitsPeakRun3n6m0.all (review 3)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun3n6m0 : Pane 9551700 3 (-6) (-5970) 11941 (tested 3) :=
  (stitch (l:=(-5970)) (n:=6400) (r₀:=430) (m:=5541) (j:=11941)
      (stitch (l:=(-5970)) (n:=3200) (r₀:=(-2770)) (m:=3200) (j:=6400)
      (stitch (l:=(-5970)) (n:=1600) (r₀:=(-4370)) (m:=1600) (j:=3200)
      (rows (h:=9551700) (g:=3) (b:=(-5970)) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j0 localPeakRun3n6m0)
      (rows (h:=9551700) (g:=3) (b:=(-4370)) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j1 localPeakRun3n6m0) (by decide) (by decide))
      (stitch (l:=(-2770)) (n:=1600) (r₀:=(-1170)) (m:=1600) (j:=3200)
      (rows (h:=9551700) (g:=3) (b:=(-2770)) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j2 localPeakRun3n6m0)
      (rows (h:=9551700) (g:=3) (b:=(-1170)) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j3 localPeakRun3n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=430) (n:=3200) (r₀:=3630) (m:=2341) (j:=5541)
      (stitch (l:=430) (n:=1600) (r₀:=2030) (m:=1600) (j:=3200)
      (rows (h:=9551700) (g:=3) (b:=430) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j4 localPeakRun3n6m0)
      (rows (h:=9551700) (g:=3) (b:=2030) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j5 localPeakRun3n6m0) (by decide) (by decide))
      (stitch (l:=3630) (n:=1600) (r₀:=5230) (m:=741) (j:=2341)
      (rows (h:=9551700) (g:=3) (b:=3630) (n:=1600) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j6 localPeakRun3n6m0)
      (rows (h:=9551700) (g:=3) (b:=5230) (n:=741) (k:=(-6)) (by decide) tested3n6 checkedPeakRun3n6m0j7 localPeakRun3n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n6 : Strip 9551700 3 (-6) 1 (tested 3) :=
  of_pane spanPeakRun3n6m0

end A366724.Peak
#print axioms A366724.Peak.rowset3n6
