import PeakLocal
import PeakSeal4n6
import PeakRun4n6m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4n6m0 : hitsPeakRun4n6m0.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4n6m0 : Pane 11571000 4 (-6) (-7232) 14465 (tested 4) :=
  (stitch (l:=(-7232)) (n:=8000) (r₀:=768) (m:=6465) (j:=14465)
      (stitch (l:=(-7232)) (n:=3200) (r₀:=(-4032)) (m:=4800) (j:=8000)
      (stitch (l:=(-7232)) (n:=1600) (r₀:=(-5632)) (m:=1600) (j:=3200)
      (rows (h:=11571000) (g:=4) (b:=(-7232)) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j0 localPeakRun4n6m0)
      (rows (h:=11571000) (g:=4) (b:=(-5632)) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j1 localPeakRun4n6m0) (by decide) (by decide))
      (stitch (l:=(-4032)) (n:=1600) (r₀:=(-2432)) (m:=3200) (j:=4800)
      (rows (h:=11571000) (g:=4) (b:=(-4032)) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j2 localPeakRun4n6m0)
      (stitch (l:=(-2432)) (n:=1600) (r₀:=(-832)) (m:=1600) (j:=3200)
      (rows (h:=11571000) (g:=4) (b:=(-2432)) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j3 localPeakRun4n6m0)
      (rows (h:=11571000) (g:=4) (b:=(-832)) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j4 localPeakRun4n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=768) (n:=3200) (r₀:=3968) (m:=3265) (j:=6465)
      (stitch (l:=768) (n:=1600) (r₀:=2368) (m:=1600) (j:=3200)
      (rows (h:=11571000) (g:=4) (b:=768) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j5 localPeakRun4n6m0)
      (rows (h:=11571000) (g:=4) (b:=2368) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j6 localPeakRun4n6m0) (by decide) (by decide))
      (stitch (l:=3968) (n:=1600) (r₀:=5568) (m:=1665) (j:=3265)
      (rows (h:=11571000) (g:=4) (b:=3968) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j7 localPeakRun4n6m0)
      (stitch (l:=5568) (n:=1600) (r₀:=7168) (m:=65) (j:=1665)
      (rows (h:=11571000) (g:=4) (b:=5568) (n:=1600) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j8 localPeakRun4n6m0)
      (rows (h:=11571000) (g:=4) (b:=7168) (n:=65) (k:=(-6)) (by decide) tested4n6 checkedPeakRun4n6m0j9 localPeakRun4n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4n6 : Strip 11571000 4 (-6) 1 (tested 4) :=
  of_pane spanPeakRun4n6m0

end A366724.Peak
#print axioms A366724.Peak.rowset4n6
