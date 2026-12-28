import PeakLocal
import PeakSeal2n6
import PeakRun2n6m0
namespace A366724.Peak

set_option maxRecDepth 14000 in
set_option maxHeartbeats 35000000 in
theorem localPeakRun2n6m0 : hitsPeakRun2n6m0.all (review 2)=true := by decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanPeakRun2n6m0 : Pane 7289300 2 (-6) (-4556) 9113 (tested 2) :=
  (stitch (l:=(-4556)) (n:=5532) (r₀:=976) (m:=3581) (j:=9113)
      (stitch (l:=(-4556)) (n:=5417) (r₀:=861) (m:=115) (j:=5532)
      (stitch (l:=(-4556)) (n:=3200) (r₀:=(-1356)) (m:=2217) (j:=5417)
      (stitch (l:=(-4556)) (n:=1600) (r₀:=(-2956)) (m:=1600) (j:=3200)
      (rows (h:=7289300) (g:=2) (b:=(-4556)) (n:=1600) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j0 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=(-2956)) (n:=1600) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j1 localPeakRun2n6m0) (by decide) (by decide))
      (stitch (l:=(-1356)) (n:=1600) (r₀:=244) (m:=617) (j:=2217)
      (rows (h:=7289300) (g:=2) (b:=(-1356)) (n:=1600) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j2 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=244) (n:=617) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j3 localPeakRun2n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=861) (n:=46) (r₀:=907) (m:=69) (j:=115)
      (stitch (l:=861) (n:=23) (r₀:=884) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=861) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j4 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=884) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j5 localPeakRun2n6m0) (by decide) (by decide))
      (stitch (l:=907) (n:=23) (r₀:=930) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=907) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j6 localPeakRun2n6m0)
      (stitch (l:=930) (n:=23) (r₀:=953) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=930) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j7 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=953) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j8 localPeakRun2n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=976) (n:=115) (r₀:=1091) (m:=3466) (j:=3581)
      (stitch (l:=976) (n:=46) (r₀:=1022) (m:=69) (j:=115)
      (stitch (l:=976) (n:=23) (r₀:=999) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=976) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j9 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=999) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j10 localPeakRun2n6m0) (by decide) (by decide))
      (stitch (l:=1022) (n:=23) (r₀:=1045) (m:=46) (j:=69)
      (rows (h:=7289300) (g:=2) (b:=1022) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j11 localPeakRun2n6m0)
      (stitch (l:=1045) (n:=23) (r₀:=1068) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=1045) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j12 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=1068) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j13 localPeakRun2n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1091) (n:=46) (r₀:=1137) (m:=3420) (j:=3466)
      (stitch (l:=1091) (n:=23) (r₀:=1114) (m:=23) (j:=46)
      (rows (h:=7289300) (g:=2) (b:=1091) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j14 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=1114) (n:=23) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j15 localPeakRun2n6m0) (by decide) (by decide))
      (stitch (l:=1137) (n:=1600) (r₀:=2737) (m:=1820) (j:=3420)
      (rows (h:=7289300) (g:=2) (b:=1137) (n:=1600) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j16 localPeakRun2n6m0)
      (stitch (l:=2737) (n:=1600) (r₀:=4337) (m:=220) (j:=1820)
      (rows (h:=7289300) (g:=2) (b:=2737) (n:=1600) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j17 localPeakRun2n6m0)
      (rows (h:=7289300) (g:=2) (b:=4337) (n:=220) (k:=(-6)) (by decide) tested2n6 checkedPeakRun2n6m0j18 localPeakRun2n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset2n6 : Strip 7289300 2 (-6) 1 (tested 2) :=
  of_pane spanPeakRun2n6m0

end A366724.Peak
#print axioms A366724.Peak.rowset2n6
