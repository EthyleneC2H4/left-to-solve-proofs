import PeakLocal
import PeakSeal3n5
import PeakRun3n5m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun3n5m0 : hitsPeakRun3n5m0.all (review 3)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun3n5m0 : Pane 9551700 3 (-5) (-5970) 11941 (tested 3) :=
  (stitch (l:=(-5970)) (n:=7258) (r₀:=1288) (m:=4683) (j:=11941)
      (stitch (l:=(-5970)) (n:=6988) (r₀:=1018) (m:=270) (j:=7258)
      (stitch (l:=(-5970)) (n:=6400) (r₀:=430) (m:=588) (j:=6988)
      (stitch (l:=(-5970)) (n:=3200) (r₀:=(-2770)) (m:=3200) (j:=6400)
      (stitch (l:=(-5970)) (n:=1600) (r₀:=(-4370)) (m:=1600) (j:=3200)
      (rows (h:=9551700) (g:=3) (b:=(-5970)) (n:=1600) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j0 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=(-4370)) (n:=1600) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j1 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=(-2770)) (n:=1600) (r₀:=(-1170)) (m:=1600) (j:=3200)
      (rows (h:=9551700) (g:=3) (b:=(-2770)) (n:=1600) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j2 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=(-1170)) (n:=1600) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j3 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=430) (n:=507) (r₀:=937) (m:=81) (j:=588)
      (stitch (l:=430) (n:=480) (r₀:=910) (m:=27) (j:=507)
      (rows (h:=9551700) (g:=3) (b:=430) (n:=480) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j4 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=910) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j5 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=937) (n:=27) (r₀:=964) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=937) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j6 localPeakRun3n5m0)
      (stitch (l:=964) (n:=27) (r₀:=991) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=964) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j7 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=991) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j8 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1018) (n:=135) (r₀:=1153) (m:=135) (j:=270)
      (stitch (l:=1018) (n:=54) (r₀:=1072) (m:=81) (j:=135)
      (stitch (l:=1018) (n:=27) (r₀:=1045) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1018) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j9 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1045) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j10 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=1072) (n:=27) (r₀:=1099) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=1072) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j11 localPeakRun3n5m0)
      (stitch (l:=1099) (n:=27) (r₀:=1126) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1099) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j12 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1126) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j13 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1153) (n:=54) (r₀:=1207) (m:=81) (j:=135)
      (stitch (l:=1153) (n:=27) (r₀:=1180) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1153) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j14 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1180) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j15 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=1207) (n:=27) (r₀:=1234) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=1207) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j16 localPeakRun3n5m0)
      (stitch (l:=1234) (n:=27) (r₀:=1261) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1234) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j17 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1261) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j18 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1288) (n:=243) (r₀:=1531) (m:=4440) (j:=4683)
      (stitch (l:=1288) (n:=108) (r₀:=1396) (m:=135) (j:=243)
      (stitch (l:=1288) (n:=54) (r₀:=1342) (m:=54) (j:=108)
      (stitch (l:=1288) (n:=27) (r₀:=1315) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1288) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j19 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1315) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j20 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=1342) (n:=27) (r₀:=1369) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1342) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j21 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1369) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j22 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1396) (n:=54) (r₀:=1450) (m:=81) (j:=135)
      (stitch (l:=1396) (n:=27) (r₀:=1423) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1396) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j23 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1423) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j24 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=1450) (n:=27) (r₀:=1477) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=1450) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j25 localPeakRun3n5m0)
      (stitch (l:=1477) (n:=27) (r₀:=1504) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1477) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j26 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1504) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j27 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1531) (n:=135) (r₀:=1666) (m:=4305) (j:=4440)
      (stitch (l:=1531) (n:=54) (r₀:=1585) (m:=81) (j:=135)
      (stitch (l:=1531) (n:=27) (r₀:=1558) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1531) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j28 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1558) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j29 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=1585) (n:=27) (r₀:=1612) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=1585) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j30 localPeakRun3n5m0)
      (stitch (l:=1612) (n:=27) (r₀:=1639) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1612) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j31 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1639) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j32 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1666) (n:=54) (r₀:=1720) (m:=4251) (j:=4305)
      (stitch (l:=1666) (n:=27) (r₀:=1693) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=1666) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j33 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=1693) (n:=27) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j34 localPeakRun3n5m0) (by decide) (by decide))
      (stitch (l:=1720) (n:=1600) (r₀:=3320) (m:=2651) (j:=4251)
      (rows (h:=9551700) (g:=3) (b:=1720) (n:=1600) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j35 localPeakRun3n5m0)
      (stitch (l:=3320) (n:=1600) (r₀:=4920) (m:=1051) (j:=2651)
      (rows (h:=9551700) (g:=3) (b:=3320) (n:=1600) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j36 localPeakRun3n5m0)
      (rows (h:=9551700) (g:=3) (b:=4920) (n:=1051) (k:=(-5)) (by decide) tested3n5 checkedPeakRun3n5m0j37 localPeakRun3n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n5 : Strip 9551700 3 (-5) 1 (tested 3) :=
  of_pane spanPeakRun3n5m0

end A366724.Peak
#print axioms A366724.Peak.rowset3n5
