import ValeWitness192
import ValeSeal192n5
import ValeRun192n5m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun192n5m0 : Pane 48918500 192 (-5) (-13589) 27179 (tested 192) :=
  (stitch (l:=(-13589)) (n:=15691) (r₀:=2102) (m:=11488) (j:=27179)
      (stitch (l:=(-13589)) (n:=10800) (r₀:=(-2789)) (m:=4891) (j:=15691)
      (stitch (l:=(-13589)) (n:=3600) (r₀:=(-9989)) (m:=7200) (j:=10800)
      (rows (h:=48918500) (g:=192) (b:=(-13589)) (n:=3600) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j0 localValeRun192n5m0)
      (stitch (l:=(-9989)) (n:=3600) (r₀:=(-6389)) (m:=3600) (j:=7200)
      (rows (h:=48918500) (g:=192) (b:=(-9989)) (n:=3600) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j1 localValeRun192n5m0)
      (rows (h:=48918500) (g:=192) (b:=(-6389)) (n:=3600) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j2 localValeRun192n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2789)) (n:=3600) (r₀:=811) (m:=1291) (j:=4891)
      (rows (h:=48918500) (g:=192) (b:=(-2789)) (n:=3600) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j3 localValeRun192n5m0)
      (stitch (l:=811) (n:=962) (r₀:=1773) (m:=329) (j:=1291)
      (rows (h:=48918500) (g:=192) (b:=811) (n:=962) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j4 localValeRun192n5m0)
      (rows (h:=48918500) (g:=192) (b:=1773) (n:=329) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j5 localValeRun192n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2102) (n:=987) (r₀:=3089) (m:=10501) (j:=11488)
      (stitch (l:=2102) (n:=329) (r₀:=2431) (m:=658) (j:=987)
      (rows (h:=48918500) (g:=192) (b:=2102) (n:=329) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j6 localValeRun192n5m0)
      (stitch (l:=2431) (n:=329) (r₀:=2760) (m:=329) (j:=658)
      (rows (h:=48918500) (g:=192) (b:=2431) (n:=329) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j7 localValeRun192n5m0)
      (rows (h:=48918500) (g:=192) (b:=2760) (n:=329) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j8 localValeRun192n5m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=3089) (n:=3929) (r₀:=7018) (m:=6572) (j:=10501)
      (stitch (l:=3089) (n:=329) (r₀:=3418) (m:=3600) (j:=3929)
      (rows (h:=48918500) (g:=192) (b:=3089) (n:=329) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j9 localValeRun192n5m0)
      (rows (h:=48918500) (g:=192) (b:=3418) (n:=3600) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j10 localValeRun192n5m0) (by decide) (by decide))
      (stitch (l:=7018) (n:=3600) (r₀:=10618) (m:=2972) (j:=6572)
      (rows (h:=48918500) (g:=192) (b:=7018) (n:=3600) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j11 localValeRun192n5m0)
      (rows (h:=48918500) (g:=192) (b:=10618) (n:=2972) (k:=(-5)) (by decide) tested192n5 checkedValeRun192n5m0j12 localValeRun192n5m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset192n5 : Strip 48918500 192 (-5) 1 (tested 192) :=
  of_pane spanValeRun192n5m0

end A366724.Vale
#print axioms A366724.Vale.rowset192n5
