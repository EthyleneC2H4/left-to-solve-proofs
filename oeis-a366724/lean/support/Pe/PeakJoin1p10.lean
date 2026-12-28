import PeakLocal
import PeakSeal1p10
import PeakRun1p10m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun1p10m0 : hitsPeakRun1p10m0.all (review 1)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun1p10m0 : Pane 4592000 1 10 (-2871) 5743 (tested 1) :=
  (stitch (l:=(-2871)) (n:=3200) (r₀:=329) (m:=2543) (j:=5743)
      (stitch (l:=(-2871)) (n:=1600) (r₀:=(-1271)) (m:=1600) (j:=3200)
      (rows (h:=4592000) (g:=1) (b:=(-2871)) (n:=1600) (k:=10) (by decide) tested1p10 checkedPeakRun1p10m0j0 localPeakRun1p10m0)
      (rows (h:=4592000) (g:=1) (b:=(-1271)) (n:=1600) (k:=10) (by decide) tested1p10 checkedPeakRun1p10m0j1 localPeakRun1p10m0) (by decide) (by decide))
      (stitch (l:=329) (n:=1600) (r₀:=1929) (m:=943) (j:=2543)
      (rows (h:=4592000) (g:=1) (b:=329) (n:=1600) (k:=10) (by decide) tested1p10 checkedPeakRun1p10m0j2 localPeakRun1p10m0)
      (rows (h:=4592000) (g:=1) (b:=1929) (n:=943) (k:=10) (by decide) tested1p10 checkedPeakRun1p10m0j3 localPeakRun1p10m0) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1p10 : Strip 4592000 1 10 1 (tested 1) :=
  of_pane spanPeakRun1p10m0

end A366724.Peak
#print axioms A366724.Peak.rowset1p10
