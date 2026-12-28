import PeakLocal
import PeakSeal2p7
import PeakRun2p7m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun2p7m0 : hitsPeakRun2p7m0.all (review 2)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun2p7m0 : Pane 7289300 2 7 (-4556) 9113 (tested 2) :=
  (stitch (l:=(-4556)) (n:=4234) (r₀:=(-322)) (m:=4879) (j:=9113)
      (stitch (l:=(-4556)) (n:=4096) (r₀:=(-460)) (m:=138) (j:=4234)
      (stitch (l:=(-4556)) (n:=4027) (r₀:=(-529)) (m:=69) (j:=4096)
      (stitch (l:=(-4556)) (n:=1600) (r₀:=(-2956)) (m:=2427) (j:=4027)
      (rows (h:=7289300) (g:=2) (b:=(-4556)) (n:=1600) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j0 localPeakRun2p7m0)
      (stitch (l:=(-2956)) (n:=1600) (r₀:=(-1356)) (m:=827) (j:=2427)
      (rows (h:=7289300) (g:=2) (b:=(-2956)) (n:=1600) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j1 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-1356)) (n:=827) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j2 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-529)) (n:=23) (r₀:=(-506)) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=(-529)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j3 localPeakRun2p7m0)
      (stitch (l:=(-506)) (n:=23) (r₀:=(-483)) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=(-506)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j4 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-483)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j5 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-460)) (n:=69) (r₀:=(-391)) (m:=69) (j:=138)
      (stitch (l:=(-460)) (n:=23) (r₀:=(-437)) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=(-460)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j6 localPeakRun2p7m0)
      (stitch (l:=(-437)) (n:=23) (r₀:=(-414)) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=(-437)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j7 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-414)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j8 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-391)) (n:=23) (r₀:=(-368)) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=(-391)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j9 localPeakRun2p7m0)
      (stitch (l:=(-368)) (n:=23) (r₀:=(-345)) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=(-368)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j10 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-345)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j11 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-322)) (n:=138) (r₀:=(-184)) (m:=4741) (j:=4879)
      (stitch (l:=(-322)) (n:=69) (r₀:=(-253)) (m:=69) (j:=138)
      (stitch (l:=(-322)) (n:=23) (r₀:=(-299)) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=(-322)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j12 localPeakRun2p7m0)
      (stitch (l:=(-299)) (n:=23) (r₀:=(-276)) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=(-299)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j13 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-276)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j14 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-253)) (n:=23) (r₀:=(-230)) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=(-253)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j15 localPeakRun2p7m0)
      (stitch (l:=(-230)) (n:=23) (r₀:=(-207)) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=(-230)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j16 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-207)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j17 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-184)) (n:=69) (r₀:=(-115)) (m:=4672) (j:=4741)
      (stitch (l:=(-184)) (n:=23) (r₀:=(-161)) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=(-184)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j18 localPeakRun2p7m0)
      (stitch (l:=(-161)) (n:=23) (r₀:=(-138)) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=(-161)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j19 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-138)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j20 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-115)) (n:=1623) (r₀:=1508) (m:=3049) (j:=4672)
      (stitch (l:=(-115)) (n:=23) (r₀:=(-92)) (m:=1600) (j:=1623)
      (rows (h:=7289300) (g:=2) (b:=(-115)) (n:=23) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j21 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=(-92)) (n:=1600) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j22 localPeakRun2p7m0) (by decide) (by decide))
      (stitch (l:=1508) (n:=1600) (r₀:=3108) (m:=1449) (j:=3049)
      (rows (h:=7289300) (g:=2) (b:=1508) (n:=1600) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j23 localPeakRun2p7m0)
      (rows (h:=7289300) (g:=2) (b:=3108) (n:=1449) (k:=7) (by decide) tested2p7 checkedPeakRun2p7m0j24 localPeakRun2p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset2p7 : Strip 7289300 2 7 1 (tested 2) :=
  of_pane spanPeakRun2p7m0

end A366724.Peak
#print axioms A366724.Peak.rowset2p7
