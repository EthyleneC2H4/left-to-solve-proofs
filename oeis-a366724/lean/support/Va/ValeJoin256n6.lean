import ValeWitness256
import ValeSeal256n6
import ValeRun256n6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun256n6m0 : Pane 59260500 256 (-6) (-16462) 32925 (tested 256) :=
  (stitch (l:=(-16462)) (n:=18000) (r₀:=1538) (m:=14925) (j:=32925)
      (stitch (l:=(-16462)) (n:=7200) (r₀:=(-9262)) (m:=10800) (j:=18000)
      (stitch (l:=(-16462)) (n:=3600) (r₀:=(-12862)) (m:=3600) (j:=7200)
      (rows (h:=59260500) (g:=256) (b:=(-16462)) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j0 localValeRun256n6m0)
      (rows (h:=59260500) (g:=256) (b:=(-12862)) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j1 localValeRun256n6m0) (by decide) (by decide))
      (stitch (l:=(-9262)) (n:=3600) (r₀:=(-5662)) (m:=7200) (j:=10800)
      (rows (h:=59260500) (g:=256) (b:=(-9262)) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j2 localValeRun256n6m0)
      (stitch (l:=(-5662)) (n:=3600) (r₀:=(-2062)) (m:=3600) (j:=7200)
      (rows (h:=59260500) (g:=256) (b:=(-5662)) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j3 localValeRun256n6m0)
      (rows (h:=59260500) (g:=256) (b:=(-2062)) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j4 localValeRun256n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1538) (n:=7200) (r₀:=8738) (m:=7725) (j:=14925)
      (stitch (l:=1538) (n:=3600) (r₀:=5138) (m:=3600) (j:=7200)
      (rows (h:=59260500) (g:=256) (b:=1538) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j5 localValeRun256n6m0)
      (rows (h:=59260500) (g:=256) (b:=5138) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j6 localValeRun256n6m0) (by decide) (by decide))
      (stitch (l:=8738) (n:=3600) (r₀:=12338) (m:=4125) (j:=7725)
      (rows (h:=59260500) (g:=256) (b:=8738) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j7 localValeRun256n6m0)
      (stitch (l:=12338) (n:=3600) (r₀:=15938) (m:=525) (j:=4125)
      (rows (h:=59260500) (g:=256) (b:=12338) (n:=3600) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j8 localValeRun256n6m0)
      (rows (h:=59260500) (g:=256) (b:=15938) (n:=525) (k:=(-6)) (by decide) tested256n6 checkedValeRun256n6m0j9 localValeRun256n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset256n6 : Strip 59260500 256 (-6) 1 (tested 256) :=
  of_pane spanValeRun256n6m0

end A366724.Vale
#print axioms A366724.Vale.rowset256n6
