import PeakLocal
import PeakSeal4p3
import PeakRun4p3m0
import PeakRun4p3m1
import PeakRun4p3m2
import PeakRun4p3m3
import PeakRun4p3m4
import PeakRun4p3m5
import PeakRun4p3m6
import PeakRun4p3m7
import PeakRun4p3m8
import PeakRun4p3m9
import PeakRun4p3m10
import PeakRun4p3m11
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m0 : hitsPeakRun4p3m0.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m0 : Pane 11571000 4 3 (-7232) 3999 (tested 4) :=
  (stitch (l:=(-7232)) (n:=3609) (r₀:=(-3623)) (m:=390) (j:=3999)
      (stitch (l:=(-7232)) (n:=3429) (r₀:=(-3803)) (m:=180) (j:=3609)
      (stitch (l:=(-7232)) (n:=3339) (r₀:=(-3893)) (m:=90) (j:=3429)
      (stitch (l:=(-7232)) (n:=1600) (r₀:=(-5632)) (m:=1739) (j:=3339)
      (rows (h:=11571000) (g:=4) (b:=(-7232)) (n:=1600) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j0 localPeakRun4p3m0)
      (stitch (l:=(-5632)) (n:=1600) (r₀:=(-4032)) (m:=139) (j:=1739)
      (rows (h:=11571000) (g:=4) (b:=(-5632)) (n:=1600) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j1 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-4032)) (n:=139) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j2 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3893)) (n:=30) (r₀:=(-3863)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3893)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j3 localPeakRun4p3m0)
      (stitch (l:=(-3863)) (n:=30) (r₀:=(-3833)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3863)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j4 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3833)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j5 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3803)) (n:=90) (r₀:=(-3713)) (m:=90) (j:=180)
      (stitch (l:=(-3803)) (n:=30) (r₀:=(-3773)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3803)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j6 localPeakRun4p3m0)
      (stitch (l:=(-3773)) (n:=30) (r₀:=(-3743)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3773)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j7 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3743)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j8 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3713)) (n:=30) (r₀:=(-3683)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3713)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j9 localPeakRun4p3m0)
      (stitch (l:=(-3683)) (n:=30) (r₀:=(-3653)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3683)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j10 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3653)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j11 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3623)) (n:=180) (r₀:=(-3443)) (m:=210) (j:=390)
      (stitch (l:=(-3623)) (n:=90) (r₀:=(-3533)) (m:=90) (j:=180)
      (stitch (l:=(-3623)) (n:=30) (r₀:=(-3593)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3623)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j12 localPeakRun4p3m0)
      (stitch (l:=(-3593)) (n:=30) (r₀:=(-3563)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3593)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j13 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3563)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j14 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3533)) (n:=30) (r₀:=(-3503)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3533)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j15 localPeakRun4p3m0)
      (stitch (l:=(-3503)) (n:=30) (r₀:=(-3473)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3503)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j16 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3473)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j17 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3443)) (n:=90) (r₀:=(-3353)) (m:=120) (j:=210)
      (stitch (l:=(-3443)) (n:=30) (r₀:=(-3413)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3443)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j18 localPeakRun4p3m0)
      (stitch (l:=(-3413)) (n:=30) (r₀:=(-3383)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3413)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j19 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3383)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j20 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3353)) (n:=60) (r₀:=(-3293)) (m:=60) (j:=120)
      (stitch (l:=(-3353)) (n:=30) (r₀:=(-3323)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3353)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j21 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3323)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j22 localPeakRun4p3m0) (by decide) (by decide))
      (stitch (l:=(-3293)) (n:=30) (r₀:=(-3263)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3293)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j23 localPeakRun4p3m0)
      (rows (h:=11571000) (g:=4) (b:=(-3263)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m0j24 localPeakRun4p3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m1 : hitsPeakRun4p3m1.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m1 : Pane 11571000 4 3 (-3233) 330 (tested 4) :=
  (stitch (l:=(-3233)) (n:=150) (r₀:=(-3083)) (m:=180) (j:=330)
      (stitch (l:=(-3233)) (n:=60) (r₀:=(-3173)) (m:=90) (j:=150)
      (stitch (l:=(-3233)) (n:=30) (r₀:=(-3203)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3233)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j0 localPeakRun4p3m1)
      (rows (h:=11571000) (g:=4) (b:=(-3203)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j1 localPeakRun4p3m1) (by decide) (by decide))
      (stitch (l:=(-3173)) (n:=30) (r₀:=(-3143)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3173)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j2 localPeakRun4p3m1)
      (stitch (l:=(-3143)) (n:=30) (r₀:=(-3113)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3143)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j3 localPeakRun4p3m1)
      (rows (h:=11571000) (g:=4) (b:=(-3113)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j4 localPeakRun4p3m1) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3083)) (n:=90) (r₀:=(-2993)) (m:=90) (j:=180)
      (stitch (l:=(-3083)) (n:=30) (r₀:=(-3053)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-3083)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j5 localPeakRun4p3m1)
      (stitch (l:=(-3053)) (n:=30) (r₀:=(-3023)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-3053)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j6 localPeakRun4p3m1)
      (rows (h:=11571000) (g:=4) (b:=(-3023)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j7 localPeakRun4p3m1) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2993)) (n:=30) (r₀:=(-2963)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2993)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j8 localPeakRun4p3m1)
      (stitch (l:=(-2963)) (n:=30) (r₀:=(-2933)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2963)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j9 localPeakRun4p3m1)
      (rows (h:=11571000) (g:=4) (b:=(-2933)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m1j10 localPeakRun4p3m1) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m2 : hitsPeakRun4p3m2.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m2 : Pane 11571000 4 3 (-2903) 330 (tested 4) :=
  (stitch (l:=(-2903)) (n:=150) (r₀:=(-2753)) (m:=180) (j:=330)
      (stitch (l:=(-2903)) (n:=60) (r₀:=(-2843)) (m:=90) (j:=150)
      (stitch (l:=(-2903)) (n:=30) (r₀:=(-2873)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2903)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j0 localPeakRun4p3m2)
      (rows (h:=11571000) (g:=4) (b:=(-2873)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j1 localPeakRun4p3m2) (by decide) (by decide))
      (stitch (l:=(-2843)) (n:=30) (r₀:=(-2813)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2843)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j2 localPeakRun4p3m2)
      (stitch (l:=(-2813)) (n:=30) (r₀:=(-2783)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2813)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j3 localPeakRun4p3m2)
      (rows (h:=11571000) (g:=4) (b:=(-2783)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j4 localPeakRun4p3m2) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2753)) (n:=90) (r₀:=(-2663)) (m:=90) (j:=180)
      (stitch (l:=(-2753)) (n:=30) (r₀:=(-2723)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2753)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j5 localPeakRun4p3m2)
      (stitch (l:=(-2723)) (n:=30) (r₀:=(-2693)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2723)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j6 localPeakRun4p3m2)
      (rows (h:=11571000) (g:=4) (b:=(-2693)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j7 localPeakRun4p3m2) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2663)) (n:=30) (r₀:=(-2633)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2663)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j8 localPeakRun4p3m2)
      (stitch (l:=(-2633)) (n:=30) (r₀:=(-2603)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2633)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j9 localPeakRun4p3m2)
      (rows (h:=11571000) (g:=4) (b:=(-2603)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m2j10 localPeakRun4p3m2) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m3 : hitsPeakRun4p3m3.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m3 : Pane 11571000 4 3 (-2573) 330 (tested 4) :=
  (stitch (l:=(-2573)) (n:=150) (r₀:=(-2423)) (m:=180) (j:=330)
      (stitch (l:=(-2573)) (n:=60) (r₀:=(-2513)) (m:=90) (j:=150)
      (stitch (l:=(-2573)) (n:=30) (r₀:=(-2543)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2573)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j0 localPeakRun4p3m3)
      (rows (h:=11571000) (g:=4) (b:=(-2543)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j1 localPeakRun4p3m3) (by decide) (by decide))
      (stitch (l:=(-2513)) (n:=30) (r₀:=(-2483)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2513)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j2 localPeakRun4p3m3)
      (stitch (l:=(-2483)) (n:=30) (r₀:=(-2453)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2483)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j3 localPeakRun4p3m3)
      (rows (h:=11571000) (g:=4) (b:=(-2453)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j4 localPeakRun4p3m3) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2423)) (n:=90) (r₀:=(-2333)) (m:=90) (j:=180)
      (stitch (l:=(-2423)) (n:=30) (r₀:=(-2393)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2423)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j5 localPeakRun4p3m3)
      (stitch (l:=(-2393)) (n:=30) (r₀:=(-2363)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2393)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j6 localPeakRun4p3m3)
      (rows (h:=11571000) (g:=4) (b:=(-2363)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j7 localPeakRun4p3m3) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2333)) (n:=30) (r₀:=(-2303)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2333)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j8 localPeakRun4p3m3)
      (stitch (l:=(-2303)) (n:=30) (r₀:=(-2273)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2303)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j9 localPeakRun4p3m3)
      (rows (h:=11571000) (g:=4) (b:=(-2273)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m3j10 localPeakRun4p3m3) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m4 : hitsPeakRun4p3m4.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m4 : Pane 11571000 4 3 (-2243) 330 (tested 4) :=
  (stitch (l:=(-2243)) (n:=150) (r₀:=(-2093)) (m:=180) (j:=330)
      (stitch (l:=(-2243)) (n:=60) (r₀:=(-2183)) (m:=90) (j:=150)
      (stitch (l:=(-2243)) (n:=30) (r₀:=(-2213)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2243)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j0 localPeakRun4p3m4)
      (rows (h:=11571000) (g:=4) (b:=(-2213)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j1 localPeakRun4p3m4) (by decide) (by decide))
      (stitch (l:=(-2183)) (n:=30) (r₀:=(-2153)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2183)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j2 localPeakRun4p3m4)
      (stitch (l:=(-2153)) (n:=30) (r₀:=(-2123)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2153)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j3 localPeakRun4p3m4)
      (rows (h:=11571000) (g:=4) (b:=(-2123)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j4 localPeakRun4p3m4) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2093)) (n:=90) (r₀:=(-2003)) (m:=90) (j:=180)
      (stitch (l:=(-2093)) (n:=30) (r₀:=(-2063)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2093)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j5 localPeakRun4p3m4)
      (stitch (l:=(-2063)) (n:=30) (r₀:=(-2033)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-2063)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j6 localPeakRun4p3m4)
      (rows (h:=11571000) (g:=4) (b:=(-2033)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j7 localPeakRun4p3m4) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2003)) (n:=30) (r₀:=(-1973)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-2003)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j8 localPeakRun4p3m4)
      (stitch (l:=(-1973)) (n:=30) (r₀:=(-1943)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1973)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j9 localPeakRun4p3m4)
      (rows (h:=11571000) (g:=4) (b:=(-1943)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m4j10 localPeakRun4p3m4) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m5 : hitsPeakRun4p3m5.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m5 : Pane 11571000 4 3 (-1913) 330 (tested 4) :=
  (stitch (l:=(-1913)) (n:=150) (r₀:=(-1763)) (m:=180) (j:=330)
      (stitch (l:=(-1913)) (n:=60) (r₀:=(-1853)) (m:=90) (j:=150)
      (stitch (l:=(-1913)) (n:=30) (r₀:=(-1883)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1913)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j0 localPeakRun4p3m5)
      (rows (h:=11571000) (g:=4) (b:=(-1883)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j1 localPeakRun4p3m5) (by decide) (by decide))
      (stitch (l:=(-1853)) (n:=30) (r₀:=(-1823)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1853)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j2 localPeakRun4p3m5)
      (stitch (l:=(-1823)) (n:=30) (r₀:=(-1793)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1823)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j3 localPeakRun4p3m5)
      (rows (h:=11571000) (g:=4) (b:=(-1793)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j4 localPeakRun4p3m5) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1763)) (n:=90) (r₀:=(-1673)) (m:=90) (j:=180)
      (stitch (l:=(-1763)) (n:=30) (r₀:=(-1733)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1763)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j5 localPeakRun4p3m5)
      (stitch (l:=(-1733)) (n:=30) (r₀:=(-1703)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1733)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j6 localPeakRun4p3m5)
      (rows (h:=11571000) (g:=4) (b:=(-1703)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j7 localPeakRun4p3m5) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1673)) (n:=30) (r₀:=(-1643)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1673)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j8 localPeakRun4p3m5)
      (stitch (l:=(-1643)) (n:=30) (r₀:=(-1613)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1643)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j9 localPeakRun4p3m5)
      (rows (h:=11571000) (g:=4) (b:=(-1613)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m5j10 localPeakRun4p3m5) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m6 : hitsPeakRun4p3m6.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m6 : Pane 11571000 4 3 (-1583) 330 (tested 4) :=
  (stitch (l:=(-1583)) (n:=150) (r₀:=(-1433)) (m:=180) (j:=330)
      (stitch (l:=(-1583)) (n:=60) (r₀:=(-1523)) (m:=90) (j:=150)
      (stitch (l:=(-1583)) (n:=30) (r₀:=(-1553)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1583)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j0 localPeakRun4p3m6)
      (rows (h:=11571000) (g:=4) (b:=(-1553)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j1 localPeakRun4p3m6) (by decide) (by decide))
      (stitch (l:=(-1523)) (n:=30) (r₀:=(-1493)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1523)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j2 localPeakRun4p3m6)
      (stitch (l:=(-1493)) (n:=30) (r₀:=(-1463)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1493)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j3 localPeakRun4p3m6)
      (rows (h:=11571000) (g:=4) (b:=(-1463)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j4 localPeakRun4p3m6) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1433)) (n:=90) (r₀:=(-1343)) (m:=90) (j:=180)
      (stitch (l:=(-1433)) (n:=30) (r₀:=(-1403)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1433)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j5 localPeakRun4p3m6)
      (stitch (l:=(-1403)) (n:=30) (r₀:=(-1373)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1403)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j6 localPeakRun4p3m6)
      (rows (h:=11571000) (g:=4) (b:=(-1373)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j7 localPeakRun4p3m6) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1343)) (n:=30) (r₀:=(-1313)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1343)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j8 localPeakRun4p3m6)
      (stitch (l:=(-1313)) (n:=30) (r₀:=(-1283)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1313)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j9 localPeakRun4p3m6)
      (rows (h:=11571000) (g:=4) (b:=(-1283)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m6j10 localPeakRun4p3m6) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m7 : hitsPeakRun4p3m7.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m7 : Pane 11571000 4 3 (-1253) 330 (tested 4) :=
  (stitch (l:=(-1253)) (n:=150) (r₀:=(-1103)) (m:=180) (j:=330)
      (stitch (l:=(-1253)) (n:=60) (r₀:=(-1193)) (m:=90) (j:=150)
      (stitch (l:=(-1253)) (n:=30) (r₀:=(-1223)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1253)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j0 localPeakRun4p3m7)
      (rows (h:=11571000) (g:=4) (b:=(-1223)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j1 localPeakRun4p3m7) (by decide) (by decide))
      (stitch (l:=(-1193)) (n:=30) (r₀:=(-1163)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1193)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j2 localPeakRun4p3m7)
      (stitch (l:=(-1163)) (n:=30) (r₀:=(-1133)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1163)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j3 localPeakRun4p3m7)
      (rows (h:=11571000) (g:=4) (b:=(-1133)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j4 localPeakRun4p3m7) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1103)) (n:=90) (r₀:=(-1013)) (m:=90) (j:=180)
      (stitch (l:=(-1103)) (n:=30) (r₀:=(-1073)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1103)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j5 localPeakRun4p3m7)
      (stitch (l:=(-1073)) (n:=30) (r₀:=(-1043)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-1073)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j6 localPeakRun4p3m7)
      (rows (h:=11571000) (g:=4) (b:=(-1043)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j7 localPeakRun4p3m7) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1013)) (n:=30) (r₀:=(-983)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-1013)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j8 localPeakRun4p3m7)
      (stitch (l:=(-983)) (n:=30) (r₀:=(-953)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-983)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j9 localPeakRun4p3m7)
      (rows (h:=11571000) (g:=4) (b:=(-953)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m7j10 localPeakRun4p3m7) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m8 : hitsPeakRun4p3m8.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m8 : Pane 11571000 4 3 (-923) 330 (tested 4) :=
  (stitch (l:=(-923)) (n:=150) (r₀:=(-773)) (m:=180) (j:=330)
      (stitch (l:=(-923)) (n:=60) (r₀:=(-863)) (m:=90) (j:=150)
      (stitch (l:=(-923)) (n:=30) (r₀:=(-893)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-923)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j0 localPeakRun4p3m8)
      (rows (h:=11571000) (g:=4) (b:=(-893)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j1 localPeakRun4p3m8) (by decide) (by decide))
      (stitch (l:=(-863)) (n:=30) (r₀:=(-833)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-863)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j2 localPeakRun4p3m8)
      (stitch (l:=(-833)) (n:=30) (r₀:=(-803)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-833)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j3 localPeakRun4p3m8)
      (rows (h:=11571000) (g:=4) (b:=(-803)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j4 localPeakRun4p3m8) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-773)) (n:=90) (r₀:=(-683)) (m:=90) (j:=180)
      (stitch (l:=(-773)) (n:=30) (r₀:=(-743)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-773)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j5 localPeakRun4p3m8)
      (stitch (l:=(-743)) (n:=30) (r₀:=(-713)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-743)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j6 localPeakRun4p3m8)
      (rows (h:=11571000) (g:=4) (b:=(-713)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j7 localPeakRun4p3m8) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-683)) (n:=30) (r₀:=(-653)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-683)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j8 localPeakRun4p3m8)
      (stitch (l:=(-653)) (n:=30) (r₀:=(-623)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-653)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j9 localPeakRun4p3m8)
      (rows (h:=11571000) (g:=4) (b:=(-623)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m8j10 localPeakRun4p3m8) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m9 : hitsPeakRun4p3m9.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m9 : Pane 11571000 4 3 (-593) 690 (tested 4) :=
  (stitch (l:=(-593)) (n:=330) (r₀:=(-263)) (m:=360) (j:=690)
      (stitch (l:=(-593)) (n:=150) (r₀:=(-443)) (m:=180) (j:=330)
      (stitch (l:=(-593)) (n:=60) (r₀:=(-533)) (m:=90) (j:=150)
      (stitch (l:=(-593)) (n:=30) (r₀:=(-563)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-593)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j0 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-563)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j1 localPeakRun4p3m9) (by decide) (by decide))
      (stitch (l:=(-533)) (n:=30) (r₀:=(-503)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-533)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j2 localPeakRun4p3m9)
      (stitch (l:=(-503)) (n:=30) (r₀:=(-473)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-503)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j3 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-473)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j4 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-443)) (n:=90) (r₀:=(-353)) (m:=90) (j:=180)
      (stitch (l:=(-443)) (n:=30) (r₀:=(-413)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-443)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j5 localPeakRun4p3m9)
      (stitch (l:=(-413)) (n:=30) (r₀:=(-383)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-413)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j6 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-383)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j7 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-353)) (n:=30) (r₀:=(-323)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-353)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j8 localPeakRun4p3m9)
      (stitch (l:=(-323)) (n:=30) (r₀:=(-293)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-323)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j9 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-293)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j10 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-263)) (n:=180) (r₀:=(-83)) (m:=180) (j:=360)
      (stitch (l:=(-263)) (n:=90) (r₀:=(-173)) (m:=90) (j:=180)
      (stitch (l:=(-263)) (n:=30) (r₀:=(-233)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-263)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j11 localPeakRun4p3m9)
      (stitch (l:=(-233)) (n:=30) (r₀:=(-203)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-233)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j12 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-203)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j13 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-173)) (n:=30) (r₀:=(-143)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-173)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j14 localPeakRun4p3m9)
      (stitch (l:=(-143)) (n:=30) (r₀:=(-113)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-143)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j15 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-113)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j16 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-83)) (n:=90) (r₀:=7) (m:=90) (j:=180)
      (stitch (l:=(-83)) (n:=30) (r₀:=(-53)) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=(-83)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j17 localPeakRun4p3m9)
      (stitch (l:=(-53)) (n:=30) (r₀:=(-23)) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=(-53)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j18 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=(-23)) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j19 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=7) (n:=30) (r₀:=37) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=7) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j20 localPeakRun4p3m9)
      (stitch (l:=37) (n:=30) (r₀:=67) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=37) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j21 localPeakRun4p3m9)
      (rows (h:=11571000) (g:=4) (b:=67) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m9j22 localPeakRun4p3m9) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m10 : hitsPeakRun4p3m10.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m10 : Pane 11571000 4 3 97 1590 (tested 4) :=
  (stitch (l:=97) (n:=780) (r₀:=877) (m:=810) (j:=1590)
      (stitch (l:=97) (n:=390) (r₀:=487) (m:=390) (j:=780)
      (stitch (l:=97) (n:=180) (r₀:=277) (m:=210) (j:=390)
      (stitch (l:=97) (n:=90) (r₀:=187) (m:=90) (j:=180)
      (stitch (l:=97) (n:=30) (r₀:=127) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=97) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j0 localPeakRun4p3m10)
      (stitch (l:=127) (n:=30) (r₀:=157) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=127) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j1 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=157) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j2 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=187) (n:=30) (r₀:=217) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=187) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j3 localPeakRun4p3m10)
      (stitch (l:=217) (n:=30) (r₀:=247) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=217) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j4 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=247) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j5 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=277) (n:=90) (r₀:=367) (m:=120) (j:=210)
      (stitch (l:=277) (n:=30) (r₀:=307) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=277) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j6 localPeakRun4p3m10)
      (stitch (l:=307) (n:=30) (r₀:=337) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=307) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j7 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=337) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j8 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=367) (n:=60) (r₀:=427) (m:=60) (j:=120)
      (stitch (l:=367) (n:=30) (r₀:=397) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=367) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j9 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=397) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j10 localPeakRun4p3m10) (by decide) (by decide))
      (stitch (l:=427) (n:=30) (r₀:=457) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=427) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j11 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=457) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j12 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=487) (n:=180) (r₀:=667) (m:=210) (j:=390)
      (stitch (l:=487) (n:=90) (r₀:=577) (m:=90) (j:=180)
      (stitch (l:=487) (n:=30) (r₀:=517) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=487) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j13 localPeakRun4p3m10)
      (stitch (l:=517) (n:=30) (r₀:=547) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=517) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j14 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=547) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j15 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=577) (n:=30) (r₀:=607) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=577) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j16 localPeakRun4p3m10)
      (stitch (l:=607) (n:=30) (r₀:=637) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=607) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j17 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=637) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j18 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=667) (n:=90) (r₀:=757) (m:=120) (j:=210)
      (stitch (l:=667) (n:=30) (r₀:=697) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=667) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j19 localPeakRun4p3m10)
      (stitch (l:=697) (n:=30) (r₀:=727) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=697) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j20 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=727) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j21 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=757) (n:=60) (r₀:=817) (m:=60) (j:=120)
      (stitch (l:=757) (n:=30) (r₀:=787) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=757) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j22 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=787) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j23 localPeakRun4p3m10) (by decide) (by decide))
      (stitch (l:=817) (n:=30) (r₀:=847) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=817) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j24 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=847) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j25 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=877) (n:=390) (r₀:=1267) (m:=420) (j:=810)
      (stitch (l:=877) (n:=180) (r₀:=1057) (m:=210) (j:=390)
      (stitch (l:=877) (n:=90) (r₀:=967) (m:=90) (j:=180)
      (stitch (l:=877) (n:=30) (r₀:=907) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=877) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j26 localPeakRun4p3m10)
      (stitch (l:=907) (n:=30) (r₀:=937) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=907) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j27 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=937) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j28 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=967) (n:=30) (r₀:=997) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=967) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j29 localPeakRun4p3m10)
      (stitch (l:=997) (n:=30) (r₀:=1027) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=997) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j30 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1027) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j31 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1057) (n:=90) (r₀:=1147) (m:=120) (j:=210)
      (stitch (l:=1057) (n:=30) (r₀:=1087) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=1057) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j32 localPeakRun4p3m10)
      (stitch (l:=1087) (n:=30) (r₀:=1117) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1087) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j33 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1117) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j34 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1147) (n:=60) (r₀:=1207) (m:=60) (j:=120)
      (stitch (l:=1147) (n:=30) (r₀:=1177) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1147) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j35 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1177) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j36 localPeakRun4p3m10) (by decide) (by decide))
      (stitch (l:=1207) (n:=30) (r₀:=1237) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1207) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j37 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1237) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j38 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1267) (n:=210) (r₀:=1477) (m:=210) (j:=420)
      (stitch (l:=1267) (n:=90) (r₀:=1357) (m:=120) (j:=210)
      (stitch (l:=1267) (n:=30) (r₀:=1297) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=1267) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j39 localPeakRun4p3m10)
      (stitch (l:=1297) (n:=30) (r₀:=1327) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1297) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j40 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1327) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j41 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1357) (n:=60) (r₀:=1417) (m:=60) (j:=120)
      (stitch (l:=1357) (n:=30) (r₀:=1387) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1357) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j42 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1387) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j43 localPeakRun4p3m10) (by decide) (by decide))
      (stitch (l:=1417) (n:=30) (r₀:=1447) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1417) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j44 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1447) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j45 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1477) (n:=90) (r₀:=1567) (m:=120) (j:=210)
      (stitch (l:=1477) (n:=30) (r₀:=1507) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=1477) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j46 localPeakRun4p3m10)
      (stitch (l:=1507) (n:=30) (r₀:=1537) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1507) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j47 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1537) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j48 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1567) (n:=60) (r₀:=1627) (m:=60) (j:=120)
      (stitch (l:=1567) (n:=30) (r₀:=1597) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1567) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j49 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1597) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j50 localPeakRun4p3m10) (by decide) (by decide))
      (stitch (l:=1627) (n:=30) (r₀:=1657) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1627) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j51 localPeakRun4p3m10)
      (rows (h:=11571000) (g:=4) (b:=1657) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m10j52 localPeakRun4p3m10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun4p3m11 : hitsPeakRun4p3m11.all (review 4)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun4p3m11 : Pane 11571000 4 3 1687 5546 (tested 4) :=
  (stitch (l:=1687) (n:=660) (r₀:=2347) (m:=4886) (j:=5546)
      (stitch (l:=1687) (n:=330) (r₀:=2017) (m:=330) (j:=660)
      (stitch (l:=1687) (n:=150) (r₀:=1837) (m:=180) (j:=330)
      (stitch (l:=1687) (n:=60) (r₀:=1747) (m:=90) (j:=150)
      (stitch (l:=1687) (n:=30) (r₀:=1717) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1687) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j0 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=1717) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j1 localPeakRun4p3m11) (by decide) (by decide))
      (stitch (l:=1747) (n:=30) (r₀:=1777) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=1747) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j2 localPeakRun4p3m11)
      (stitch (l:=1777) (n:=30) (r₀:=1807) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1777) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j3 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=1807) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j4 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1837) (n:=90) (r₀:=1927) (m:=90) (j:=180)
      (stitch (l:=1837) (n:=30) (r₀:=1867) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=1837) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j5 localPeakRun4p3m11)
      (stitch (l:=1867) (n:=30) (r₀:=1897) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1867) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j6 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=1897) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j7 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1927) (n:=30) (r₀:=1957) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=1927) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j8 localPeakRun4p3m11)
      (stitch (l:=1957) (n:=30) (r₀:=1987) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=1957) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j9 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=1987) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j10 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2017) (n:=150) (r₀:=2167) (m:=180) (j:=330)
      (stitch (l:=2017) (n:=60) (r₀:=2077) (m:=90) (j:=150)
      (stitch (l:=2017) (n:=30) (r₀:=2047) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2017) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j11 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2047) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j12 localPeakRun4p3m11) (by decide) (by decide))
      (stitch (l:=2077) (n:=30) (r₀:=2107) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2077) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j13 localPeakRun4p3m11)
      (stitch (l:=2107) (n:=30) (r₀:=2137) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2107) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j14 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2137) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j15 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2167) (n:=90) (r₀:=2257) (m:=90) (j:=180)
      (stitch (l:=2167) (n:=30) (r₀:=2197) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2167) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j16 localPeakRun4p3m11)
      (stitch (l:=2197) (n:=30) (r₀:=2227) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2197) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j17 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2227) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j18 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2257) (n:=30) (r₀:=2287) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2257) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j19 localPeakRun4p3m11)
      (stitch (l:=2287) (n:=30) (r₀:=2317) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2287) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j20 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2317) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j21 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2347) (n:=330) (r₀:=2677) (m:=4556) (j:=4886)
      (stitch (l:=2347) (n:=150) (r₀:=2497) (m:=180) (j:=330)
      (stitch (l:=2347) (n:=60) (r₀:=2407) (m:=90) (j:=150)
      (stitch (l:=2347) (n:=30) (r₀:=2377) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2347) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j22 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2377) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j23 localPeakRun4p3m11) (by decide) (by decide))
      (stitch (l:=2407) (n:=30) (r₀:=2437) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2407) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j24 localPeakRun4p3m11)
      (stitch (l:=2437) (n:=30) (r₀:=2467) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2437) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j25 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2467) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j26 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2497) (n:=90) (r₀:=2587) (m:=90) (j:=180)
      (stitch (l:=2497) (n:=30) (r₀:=2527) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2497) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j27 localPeakRun4p3m11)
      (stitch (l:=2527) (n:=30) (r₀:=2557) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2527) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j28 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2557) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j29 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2587) (n:=30) (r₀:=2617) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2587) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j30 localPeakRun4p3m11)
      (stitch (l:=2617) (n:=30) (r₀:=2647) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2617) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j31 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2647) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j32 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2677) (n:=150) (r₀:=2827) (m:=4406) (j:=4556)
      (stitch (l:=2677) (n:=60) (r₀:=2737) (m:=90) (j:=150)
      (stitch (l:=2677) (n:=30) (r₀:=2707) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2677) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j33 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2707) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j34 localPeakRun4p3m11) (by decide) (by decide))
      (stitch (l:=2737) (n:=30) (r₀:=2767) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2737) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j35 localPeakRun4p3m11)
      (stitch (l:=2767) (n:=30) (r₀:=2797) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2767) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j36 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2797) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j37 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2827) (n:=90) (r₀:=2917) (m:=4316) (j:=4406)
      (stitch (l:=2827) (n:=30) (r₀:=2857) (m:=60) (j:=90)
      (rows (h:=11571000) (g:=4) (b:=2827) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j38 localPeakRun4p3m11)
      (stitch (l:=2857) (n:=30) (r₀:=2887) (m:=30) (j:=60)
      (rows (h:=11571000) (g:=4) (b:=2857) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j39 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=2887) (n:=30) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j40 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2917) (n:=1600) (r₀:=4517) (m:=2716) (j:=4316)
      (rows (h:=11571000) (g:=4) (b:=2917) (n:=1600) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j41 localPeakRun4p3m11)
      (stitch (l:=4517) (n:=1600) (r₀:=6117) (m:=1116) (j:=2716)
      (rows (h:=11571000) (g:=4) (b:=4517) (n:=1600) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j42 localPeakRun4p3m11)
      (rows (h:=11571000) (g:=4) (b:=6117) (n:=1116) (k:=3) (by decide) tested4p3 checkedPeakRun4p3m11j43 localPeakRun4p3m11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p3 : Strip 11571000 4 3 1 (tested 4) :=
  of_pane (stitch (l:=(-7232)) (n:=5649) (r₀:=(-1583)) (m:=8816) (j:=14465)
      (stitch (l:=(-7232)) (n:=4659) (r₀:=(-2573)) (m:=990) (j:=5649)
      (stitch (l:=(-7232)) (n:=3999) (r₀:=(-3233)) (m:=660) (j:=4659)
      spanPeakRun4p3m0
      (stitch (l:=(-3233)) (n:=330) (r₀:=(-2903)) (m:=330) (j:=660)
      spanPeakRun4p3m1
      spanPeakRun4p3m2 (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2573)) (n:=330) (r₀:=(-2243)) (m:=660) (j:=990)
      spanPeakRun4p3m3
      (stitch (l:=(-2243)) (n:=330) (r₀:=(-1913)) (m:=330) (j:=660)
      spanPeakRun4p3m4
      spanPeakRun4p3m5 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1583)) (n:=990) (r₀:=(-593)) (m:=7826) (j:=8816)
      (stitch (l:=(-1583)) (n:=330) (r₀:=(-1253)) (m:=660) (j:=990)
      spanPeakRun4p3m6
      (stitch (l:=(-1253)) (n:=330) (r₀:=(-923)) (m:=330) (j:=660)
      spanPeakRun4p3m7
      spanPeakRun4p3m8 (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-593)) (n:=690) (r₀:=97) (m:=7136) (j:=7826)
      spanPeakRun4p3m9
      (stitch (l:=97) (n:=1590) (r₀:=1687) (m:=5546) (j:=7136)
      spanPeakRun4p3m10
      spanPeakRun4p3m11 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.rowset4p3
