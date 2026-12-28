import PeakLocal
import PeakSeal1p9
import PeakRun1p9m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun1p9m0 : hitsPeakRun1p9m0.all (review 1)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun1p9m0 : Pane 4592000 1 9 (-2871) 5743 (tested 1) :=
  (stitch (l:=(-2871)) (n:=2667) (r₀:=(-204)) (m:=3076) (j:=5743)
      (stitch (l:=(-2871)) (n:=2613) (r₀:=(-258)) (m:=54) (j:=2667)
      (stitch (l:=(-2871)) (n:=1600) (r₀:=(-1271)) (m:=1013) (j:=2613)
      (rows (h:=4592000) (g:=1) (b:=(-2871)) (n:=1600) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j0 localPeakRun1p9m0)
      (stitch (l:=(-1271)) (n:=995) (r₀:=(-276)) (m:=18) (j:=1013)
      (rows (h:=4592000) (g:=1) (b:=(-1271)) (n:=995) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j1 localPeakRun1p9m0)
      (rows (h:=4592000) (g:=1) (b:=(-276)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j2 localPeakRun1p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-258)) (n:=18) (r₀:=(-240)) (m:=36) (j:=54)
      (rows (h:=4592000) (g:=1) (b:=(-258)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j3 localPeakRun1p9m0)
      (stitch (l:=(-240)) (n:=18) (r₀:=(-222)) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=(-240)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j4 localPeakRun1p9m0)
      (rows (h:=4592000) (g:=1) (b:=(-222)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j5 localPeakRun1p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-204)) (n:=54) (r₀:=(-150)) (m:=3022) (j:=3076)
      (stitch (l:=(-204)) (n:=18) (r₀:=(-186)) (m:=36) (j:=54)
      (rows (h:=4592000) (g:=1) (b:=(-204)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j6 localPeakRun1p9m0)
      (stitch (l:=(-186)) (n:=18) (r₀:=(-168)) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=(-186)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j7 localPeakRun1p9m0)
      (rows (h:=4592000) (g:=1) (b:=(-168)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j8 localPeakRun1p9m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-150)) (n:=36) (r₀:=(-114)) (m:=2986) (j:=3022)
      (stitch (l:=(-150)) (n:=18) (r₀:=(-132)) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=(-150)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j9 localPeakRun1p9m0)
      (rows (h:=4592000) (g:=1) (b:=(-132)) (n:=18) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j10 localPeakRun1p9m0) (by decide) (by decide))
      (stitch (l:=(-114)) (n:=1600) (r₀:=1486) (m:=1386) (j:=2986)
      (rows (h:=4592000) (g:=1) (b:=(-114)) (n:=1600) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j11 localPeakRun1p9m0)
      (rows (h:=4592000) (g:=1) (b:=1486) (n:=1386) (k:=9) (by decide) tested1p9 checkedPeakRun1p9m0j12 localPeakRun1p9m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p9 : Strip 4592000 1 9 1 (tested 1) :=
  of_pane spanPeakRun1p9m0

end A366724.Peak
#print axioms A366724.Peak.rowset1p9
