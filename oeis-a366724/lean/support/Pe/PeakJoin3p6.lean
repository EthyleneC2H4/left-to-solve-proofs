import PeakLocal
import PeakSeal3p6
import PeakRun3p6m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun3p6m0 : hitsPeakRun3p6m0.all (review 3)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun3p6m0 : Pane 9551700 3 6 (-5970) 11941 (tested 3) :=
  (stitch (l:=(-5970)) (n:=5576) (r₀:=(-394)) (m:=6365) (j:=11941)
      (stitch (l:=(-5970)) (n:=5306) (r₀:=(-664)) (m:=270) (j:=5576)
      (stitch (l:=(-5970)) (n:=5171) (r₀:=(-799)) (m:=135) (j:=5306)
      (stitch (l:=(-5970)) (n:=3200) (r₀:=(-2770)) (m:=1971) (j:=5171)
      (stitch (l:=(-5970)) (n:=1600) (r₀:=(-4370)) (m:=1600) (j:=3200)
      (rows (h:=9551700) (g:=3) (b:=(-5970)) (n:=1600) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j0 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-4370)) (n:=1600) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j1 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-2770)) (n:=1600) (r₀:=(-1170)) (m:=371) (j:=1971)
      (rows (h:=9551700) (g:=3) (b:=(-2770)) (n:=1600) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j2 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-1170)) (n:=371) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j3 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-799)) (n:=54) (r₀:=(-745)) (m:=81) (j:=135)
      (stitch (l:=(-799)) (n:=27) (r₀:=(-772)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-799)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j4 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-772)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j5 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-745)) (n:=27) (r₀:=(-718)) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=(-745)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j6 localPeakRun3p6m0)
      (stitch (l:=(-718)) (n:=27) (r₀:=(-691)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-718)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j7 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-691)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j8 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-664)) (n:=135) (r₀:=(-529)) (m:=135) (j:=270)
      (stitch (l:=(-664)) (n:=54) (r₀:=(-610)) (m:=81) (j:=135)
      (stitch (l:=(-664)) (n:=27) (r₀:=(-637)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-664)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j9 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-637)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j10 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-610)) (n:=27) (r₀:=(-583)) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=(-610)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j11 localPeakRun3p6m0)
      (stitch (l:=(-583)) (n:=27) (r₀:=(-556)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-583)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j12 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-556)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j13 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-529)) (n:=54) (r₀:=(-475)) (m:=81) (j:=135)
      (stitch (l:=(-529)) (n:=27) (r₀:=(-502)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-529)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j14 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-502)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j15 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-475)) (n:=27) (r₀:=(-448)) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=(-475)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j16 localPeakRun3p6m0)
      (stitch (l:=(-448)) (n:=27) (r₀:=(-421)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-448)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j17 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-421)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j18 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-394)) (n:=243) (r₀:=(-151)) (m:=6122) (j:=6365)
      (stitch (l:=(-394)) (n:=108) (r₀:=(-286)) (m:=135) (j:=243)
      (stitch (l:=(-394)) (n:=54) (r₀:=(-340)) (m:=54) (j:=108)
      (stitch (l:=(-394)) (n:=27) (r₀:=(-367)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-394)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j19 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-367)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j20 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-340)) (n:=27) (r₀:=(-313)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-340)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j21 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-313)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j22 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-286)) (n:=54) (r₀:=(-232)) (m:=81) (j:=135)
      (stitch (l:=(-286)) (n:=27) (r₀:=(-259)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-286)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j23 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-259)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j24 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-232)) (n:=27) (r₀:=(-205)) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=(-232)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j25 localPeakRun3p6m0)
      (stitch (l:=(-205)) (n:=27) (r₀:=(-178)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-205)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j26 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-178)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j27 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-151)) (n:=135) (r₀:=(-16)) (m:=5987) (j:=6122)
      (stitch (l:=(-151)) (n:=54) (r₀:=(-97)) (m:=81) (j:=135)
      (stitch (l:=(-151)) (n:=27) (r₀:=(-124)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-151)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j28 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-124)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j29 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=(-97)) (n:=27) (r₀:=(-70)) (m:=54) (j:=81)
      (rows (h:=9551700) (g:=3) (b:=(-97)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j30 localPeakRun3p6m0)
      (stitch (l:=(-70)) (n:=27) (r₀:=(-43)) (m:=27) (j:=54)
      (rows (h:=9551700) (g:=3) (b:=(-70)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j31 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=(-43)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j32 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-16)) (n:=1627) (r₀:=1611) (m:=4360) (j:=5987)
      (stitch (l:=(-16)) (n:=27) (r₀:=11) (m:=1600) (j:=1627)
      (rows (h:=9551700) (g:=3) (b:=(-16)) (n:=27) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j33 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=11) (n:=1600) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j34 localPeakRun3p6m0) (by decide) (by decide))
      (stitch (l:=1611) (n:=1600) (r₀:=3211) (m:=2760) (j:=4360)
      (rows (h:=9551700) (g:=3) (b:=1611) (n:=1600) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j35 localPeakRun3p6m0)
      (stitch (l:=3211) (n:=1600) (r₀:=4811) (m:=1160) (j:=2760)
      (rows (h:=9551700) (g:=3) (b:=3211) (n:=1600) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j36 localPeakRun3p6m0)
      (rows (h:=9551700) (g:=3) (b:=4811) (n:=1160) (k:=6) (by decide) tested3p6 checkedPeakRun3p6m0j37 localPeakRun3p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p6 : Strip 9551700 3 6 1 (tested 3) :=
  of_pane spanPeakRun3p6m0

end A366724.Peak
#print axioms A366724.Peak.rowset3p6
