import PeakLocal
import PeakSeal1n7
import PeakRun1n7m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun1n7m0 : hitsPeakRun1n7m0.all (review 1)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun1n7m0 : Pane 4592000 1 (-7) (-2871) 5743 (tested 1) :=
  (stitch (l:=(-2871)) (n:=3485) (r₀:=614) (m:=2258) (j:=5743)
      (stitch (l:=(-2871)) (n:=3341) (r₀:=470) (m:=144) (j:=3485)
      (stitch (l:=(-2871)) (n:=3269) (r₀:=398) (m:=72) (j:=3341)
      (stitch (l:=(-2871)) (n:=3200) (r₀:=329) (m:=69) (j:=3269)
      (stitch (l:=(-2871)) (n:=1600) (r₀:=(-1271)) (m:=1600) (j:=3200)
      (rows (h:=4592000) (g:=1) (b:=(-2871)) (n:=1600) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j0 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=(-1271)) (n:=1600) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j1 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=329) (n:=51) (r₀:=380) (m:=18) (j:=69)
      (rows (h:=4592000) (g:=1) (b:=329) (n:=51) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j2 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=380) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j3 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=398) (n:=36) (r₀:=434) (m:=36) (j:=72)
      (stitch (l:=398) (n:=18) (r₀:=416) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=398) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j4 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=416) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j5 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=434) (n:=18) (r₀:=452) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=434) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j6 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=452) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j7 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=470) (n:=72) (r₀:=542) (m:=72) (j:=144)
      (stitch (l:=470) (n:=36) (r₀:=506) (m:=36) (j:=72)
      (stitch (l:=470) (n:=18) (r₀:=488) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=470) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j8 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=488) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j9 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=506) (n:=18) (r₀:=524) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=506) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j10 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=524) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j11 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=542) (n:=36) (r₀:=578) (m:=36) (j:=72)
      (stitch (l:=542) (n:=18) (r₀:=560) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=542) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j12 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=560) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j13 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=578) (n:=18) (r₀:=596) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=578) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j14 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=596) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j15 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=614) (n:=144) (r₀:=758) (m:=2114) (j:=2258)
      (stitch (l:=614) (n:=72) (r₀:=686) (m:=72) (j:=144)
      (stitch (l:=614) (n:=36) (r₀:=650) (m:=36) (j:=72)
      (stitch (l:=614) (n:=18) (r₀:=632) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=614) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j16 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=632) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j17 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=650) (n:=18) (r₀:=668) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=650) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j18 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=668) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j19 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=686) (n:=36) (r₀:=722) (m:=36) (j:=72)
      (stitch (l:=686) (n:=18) (r₀:=704) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=686) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j20 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=704) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j21 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=722) (n:=18) (r₀:=740) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=722) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j22 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=740) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j23 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=758) (n:=72) (r₀:=830) (m:=2042) (j:=2114)
      (stitch (l:=758) (n:=36) (r₀:=794) (m:=36) (j:=72)
      (stitch (l:=758) (n:=18) (r₀:=776) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=758) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j24 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=776) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j25 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=794) (n:=18) (r₀:=812) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=794) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j26 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=812) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j27 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=830) (n:=36) (r₀:=866) (m:=2006) (j:=2042)
      (stitch (l:=830) (n:=18) (r₀:=848) (m:=18) (j:=36)
      (rows (h:=4592000) (g:=1) (b:=830) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j28 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=848) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j29 localPeakRun1n7m0) (by decide) (by decide))
      (stitch (l:=866) (n:=18) (r₀:=884) (m:=1988) (j:=2006)
      (rows (h:=4592000) (g:=1) (b:=866) (n:=18) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j30 localPeakRun1n7m0)
      (stitch (l:=884) (n:=1600) (r₀:=2484) (m:=388) (j:=1988)
      (rows (h:=4592000) (g:=1) (b:=884) (n:=1600) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j31 localPeakRun1n7m0)
      (rows (h:=4592000) (g:=1) (b:=2484) (n:=388) (k:=(-7)) (by decide) tested1n7 checkedPeakRun1n7m0j32 localPeakRun1n7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n7 : Strip 4592000 1 (-7) 1 (tested 1) :=
  of_pane spanPeakRun1n7m0

end A366724.Peak
#print axioms A366724.Peak.rowset1n7
