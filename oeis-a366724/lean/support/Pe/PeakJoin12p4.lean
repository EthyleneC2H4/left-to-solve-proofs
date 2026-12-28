import PeakLocal
import PeakSeal12p4
import PeakRun12p4m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun12p4m0 : hitsPeakRun12p4m0.all (review 12)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun12p4m0 : Pane 24068700 12 4 (-15043) 30087 (tested 12) :=
  (stitch (l:=(-15043)) (n:=14049) (r₀:=(-994)) (m:=16038) (j:=30087)
      (stitch (l:=(-15043)) (n:=11200) (r₀:=(-3843)) (m:=2849) (j:=14049)
      (stitch (l:=(-15043)) (n:=4800) (r₀:=(-10243)) (m:=6400) (j:=11200)
      (stitch (l:=(-15043)) (n:=1600) (r₀:=(-13443)) (m:=3200) (j:=4800)
      (rows (h:=24068700) (g:=12) (b:=(-15043)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j0 localPeakRun12p4m0)
      (stitch (l:=(-13443)) (n:=1600) (r₀:=(-11843)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-13443)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j1 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-11843)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j2 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-10243)) (n:=3200) (r₀:=(-7043)) (m:=3200) (j:=6400)
      (stitch (l:=(-10243)) (n:=1600) (r₀:=(-8643)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-10243)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j3 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-8643)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j4 localPeakRun12p4m0) (by decide) (by decide))
      (stitch (l:=(-7043)) (n:=1600) (r₀:=(-5443)) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-7043)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j5 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-5443)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j6 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3843)) (n:=2677) (r₀:=(-1166)) (m:=172) (j:=2849)
      (stitch (l:=(-3843)) (n:=2591) (r₀:=(-1252)) (m:=86) (j:=2677)
      (stitch (l:=(-3843)) (n:=1600) (r₀:=(-2243)) (m:=991) (j:=2591)
      (rows (h:=24068700) (g:=12) (b:=(-3843)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j7 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-2243)) (n:=991) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j8 localPeakRun12p4m0) (by decide) (by decide))
      (stitch (l:=(-1252)) (n:=43) (r₀:=(-1209)) (m:=43) (j:=86)
      (rows (h:=24068700) (g:=12) (b:=(-1252)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j9 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-1209)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j10 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1166)) (n:=86) (r₀:=(-1080)) (m:=86) (j:=172)
      (stitch (l:=(-1166)) (n:=43) (r₀:=(-1123)) (m:=43) (j:=86)
      (rows (h:=24068700) (g:=12) (b:=(-1166)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j11 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-1123)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j12 localPeakRun12p4m0) (by decide) (by decide))
      (stitch (l:=(-1080)) (n:=43) (r₀:=(-1037)) (m:=43) (j:=86)
      (rows (h:=24068700) (g:=12) (b:=(-1080)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j13 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-1037)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j14 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-994)) (n:=3415) (r₀:=2421) (m:=12623) (j:=16038)
      (stitch (l:=(-994)) (n:=129) (r₀:=(-865)) (m:=3286) (j:=3415)
      (stitch (l:=(-994)) (n:=43) (r₀:=(-951)) (m:=86) (j:=129)
      (rows (h:=24068700) (g:=12) (b:=(-994)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j15 localPeakRun12p4m0)
      (stitch (l:=(-951)) (n:=43) (r₀:=(-908)) (m:=43) (j:=86)
      (rows (h:=24068700) (g:=12) (b:=(-951)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j16 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-908)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j17 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-865)) (n:=86) (r₀:=(-779)) (m:=3200) (j:=3286)
      (stitch (l:=(-865)) (n:=43) (r₀:=(-822)) (m:=43) (j:=86)
      (rows (h:=24068700) (g:=12) (b:=(-865)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j18 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=(-822)) (n:=43) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j19 localPeakRun12p4m0) (by decide) (by decide))
      (stitch (l:=(-779)) (n:=1600) (r₀:=821) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=(-779)) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j20 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=821) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j21 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2421) (n:=6400) (r₀:=8821) (m:=6223) (j:=12623)
      (stitch (l:=2421) (n:=3200) (r₀:=5621) (m:=3200) (j:=6400)
      (stitch (l:=2421) (n:=1600) (r₀:=4021) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=2421) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j22 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=4021) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j23 localPeakRun12p4m0) (by decide) (by decide))
      (stitch (l:=5621) (n:=1600) (r₀:=7221) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=5621) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j24 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=7221) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j25 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=8821) (n:=3200) (r₀:=12021) (m:=3023) (j:=6223)
      (stitch (l:=8821) (n:=1600) (r₀:=10421) (m:=1600) (j:=3200)
      (rows (h:=24068700) (g:=12) (b:=8821) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j26 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=10421) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j27 localPeakRun12p4m0) (by decide) (by decide))
      (stitch (l:=12021) (n:=1600) (r₀:=13621) (m:=1423) (j:=3023)
      (rows (h:=24068700) (g:=12) (b:=12021) (n:=1600) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j28 localPeakRun12p4m0)
      (rows (h:=24068700) (g:=12) (b:=13621) (n:=1423) (k:=4) (by decide) tested12p4 checkedPeakRun12p4m0j29 localPeakRun12p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset12p4 : Strip 24068700 12 4 1 (tested 12) :=
  of_pane spanPeakRun12p4m0

end A366724.Peak
#print axioms A366724.Peak.rowset12p4
