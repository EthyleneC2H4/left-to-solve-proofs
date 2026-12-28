import ValeWitness192
import ValeSeal192n6
import ValeRun192n6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun192n6m0 : Pane 48918500 192 (-6) (-13589) 27179 (tested 192) :=
  (stitch (l:=(-13589)) (n:=14400) (r₀:=811) (m:=12779) (j:=27179)
      (stitch (l:=(-13589)) (n:=7200) (r₀:=(-6389)) (m:=7200) (j:=14400)
      (stitch (l:=(-13589)) (n:=3600) (r₀:=(-9989)) (m:=3600) (j:=7200)
      (rows (h:=48918500) (g:=192) (b:=(-13589)) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j0 localValeRun192n6m0)
      (rows (h:=48918500) (g:=192) (b:=(-9989)) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j1 localValeRun192n6m0) (by decide) (by decide))
      (stitch (l:=(-6389)) (n:=3600) (r₀:=(-2789)) (m:=3600) (j:=7200)
      (rows (h:=48918500) (g:=192) (b:=(-6389)) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j2 localValeRun192n6m0)
      (rows (h:=48918500) (g:=192) (b:=(-2789)) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j3 localValeRun192n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=811) (n:=7200) (r₀:=8011) (m:=5579) (j:=12779)
      (stitch (l:=811) (n:=3600) (r₀:=4411) (m:=3600) (j:=7200)
      (rows (h:=48918500) (g:=192) (b:=811) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j4 localValeRun192n6m0)
      (rows (h:=48918500) (g:=192) (b:=4411) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j5 localValeRun192n6m0) (by decide) (by decide))
      (stitch (l:=8011) (n:=3600) (r₀:=11611) (m:=1979) (j:=5579)
      (rows (h:=48918500) (g:=192) (b:=8011) (n:=3600) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j6 localValeRun192n6m0)
      (rows (h:=48918500) (g:=192) (b:=11611) (n:=1979) (k:=(-6)) (by decide) tested192n6 checkedValeRun192n6m0j7 localValeRun192n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset192n6 : Strip 48918500 192 (-6) 1 (tested 192) :=
  of_pane spanValeRun192n6m0

end A366724.Vale
#print axioms A366724.Vale.rowset192n6
