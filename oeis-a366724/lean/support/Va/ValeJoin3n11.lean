import ValeWitness3
import ValeSeal3n11
import ValeRun3n11m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n11m0 : Pane 3057500 3 (-11) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1005) (r₀:=155) (m:=696) (j:=1701)
      (stitch (l:=(-850)) (n:=841) (r₀:=(-9)) (m:=164) (j:=1005)
      (stitch (l:=(-850)) (n:=759) (r₀:=(-91)) (m:=82) (j:=841)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=759) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j0 localValeRun3n11m0)
      (rows (h:=3057500) (g:=3) (b:=(-91)) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j1 localValeRun3n11m0) (by decide) (by decide))
      (stitch (l:=(-9)) (n:=82) (r₀:=73) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-9)) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j2 localValeRun3n11m0)
      (rows (h:=3057500) (g:=3) (b:=73) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j3 localValeRun3n11m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=155) (n:=164) (r₀:=319) (m:=532) (j:=696)
      (stitch (l:=155) (n:=82) (r₀:=237) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=155) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j4 localValeRun3n11m0)
      (rows (h:=3057500) (g:=3) (b:=237) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j5 localValeRun3n11m0) (by decide) (by decide))
      (stitch (l:=319) (n:=82) (r₀:=401) (m:=450) (j:=532)
      (rows (h:=3057500) (g:=3) (b:=319) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j6 localValeRun3n11m0)
      (stitch (l:=401) (n:=82) (r₀:=483) (m:=368) (j:=450)
      (rows (h:=3057500) (g:=3) (b:=401) (n:=82) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j7 localValeRun3n11m0)
      (rows (h:=3057500) (g:=3) (b:=483) (n:=368) (k:=(-11)) (by decide) tested3n11 checkedValeRun3n11m0j8 localValeRun3n11m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n11 : Strip 3057500 3 (-11) 1 (tested 3) :=
  of_pane spanValeRun3n11m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n11
