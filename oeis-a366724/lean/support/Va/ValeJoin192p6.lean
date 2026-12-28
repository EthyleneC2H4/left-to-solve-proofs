import ValeWitness192
import ValeSeal192p6
import ValeRun192p6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun192p6m0 : Pane 48918500 192 6 (-13589) 27179 (tested 192) :=
  (stitch (l:=(-13589)) (n:=13312) (r₀:=(-277)) (m:=13867) (j:=27179)
      (stitch (l:=(-13589)) (n:=10800) (r₀:=(-2789)) (m:=2512) (j:=13312)
      (stitch (l:=(-13589)) (n:=3600) (r₀:=(-9989)) (m:=7200) (j:=10800)
      (rows (h:=48918500) (g:=192) (b:=(-13589)) (n:=3600) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j0 localValeRun192p6m0)
      (stitch (l:=(-9989)) (n:=3600) (r₀:=(-6389)) (m:=3600) (j:=7200)
      (rows (h:=48918500) (g:=192) (b:=(-9989)) (n:=3600) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j1 localValeRun192p6m0)
      (rows (h:=48918500) (g:=192) (b:=(-6389)) (n:=3600) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j2 localValeRun192p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2789)) (n:=1854) (r₀:=(-935)) (m:=658) (j:=2512)
      (rows (h:=48918500) (g:=192) (b:=(-2789)) (n:=1854) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j3 localValeRun192p6m0)
      (stitch (l:=(-935)) (n:=329) (r₀:=(-606)) (m:=329) (j:=658)
      (rows (h:=48918500) (g:=192) (b:=(-935)) (n:=329) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j4 localValeRun192p6m0)
      (rows (h:=48918500) (g:=192) (b:=(-606)) (n:=329) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j5 localValeRun192p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-277)) (n:=4258) (r₀:=3981) (m:=9609) (j:=13867)
      (stitch (l:=(-277)) (n:=329) (r₀:=52) (m:=3929) (j:=4258)
      (rows (h:=48918500) (g:=192) (b:=(-277)) (n:=329) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j6 localValeRun192p6m0)
      (stitch (l:=52) (n:=329) (r₀:=381) (m:=3600) (j:=3929)
      (rows (h:=48918500) (g:=192) (b:=52) (n:=329) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j7 localValeRun192p6m0)
      (rows (h:=48918500) (g:=192) (b:=381) (n:=3600) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j8 localValeRun192p6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=3981) (n:=3600) (r₀:=7581) (m:=6009) (j:=9609)
      (rows (h:=48918500) (g:=192) (b:=3981) (n:=3600) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j9 localValeRun192p6m0)
      (stitch (l:=7581) (n:=3600) (r₀:=11181) (m:=2409) (j:=6009)
      (rows (h:=48918500) (g:=192) (b:=7581) (n:=3600) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j10 localValeRun192p6m0)
      (rows (h:=48918500) (g:=192) (b:=11181) (n:=2409) (k:=6) (by decide) tested192p6 checkedValeRun192p6m0j11 localValeRun192p6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset192p6 : Strip 48918500 192 6 1 (tested 192) :=
  of_pane spanValeRun192p6m0

end A366724.Vale
#print axioms A366724.Vale.rowset192p6
