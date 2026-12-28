import ValeWitness3
import ValeSeal3p4
import ValeRun3p4m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p4m0 : Pane 3057500 3 4 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=893) (r₀:=43) (m:=808) (j:=1701)
      (stitch (l:=(-850)) (n:=565) (r₀:=(-285)) (m:=328) (j:=893)
      (stitch (l:=(-850)) (n:=401) (r₀:=(-449)) (m:=164) (j:=565)
      (stitch (l:=(-850)) (n:=319) (r₀:=(-531)) (m:=82) (j:=401)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=319) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j0 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=(-531)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j1 localValeRun3p4m0) (by decide) (by decide))
      (stitch (l:=(-449)) (n:=82) (r₀:=(-367)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-449)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j2 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=(-367)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j3 localValeRun3p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-285)) (n:=164) (r₀:=(-121)) (m:=164) (j:=328)
      (stitch (l:=(-285)) (n:=82) (r₀:=(-203)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-285)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j4 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=(-203)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j5 localValeRun3p4m0) (by decide) (by decide))
      (stitch (l:=(-121)) (n:=82) (r₀:=(-39)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-121)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j6 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=(-39)) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j7 localValeRun3p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=43) (n:=328) (r₀:=371) (m:=480) (j:=808)
      (stitch (l:=43) (n:=164) (r₀:=207) (m:=164) (j:=328)
      (stitch (l:=43) (n:=82) (r₀:=125) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=43) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j8 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=125) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j9 localValeRun3p4m0) (by decide) (by decide))
      (stitch (l:=207) (n:=82) (r₀:=289) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=207) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j10 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=289) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j11 localValeRun3p4m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=371) (n:=164) (r₀:=535) (m:=316) (j:=480)
      (stitch (l:=371) (n:=82) (r₀:=453) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=371) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j12 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=453) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j13 localValeRun3p4m0) (by decide) (by decide))
      (stitch (l:=535) (n:=82) (r₀:=617) (m:=234) (j:=316)
      (rows (h:=3057500) (g:=3) (b:=535) (n:=82) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j14 localValeRun3p4m0)
      (rows (h:=3057500) (g:=3) (b:=617) (n:=234) (k:=4) (by decide) tested3p4 checkedValeRun3p4m0j15 localValeRun3p4m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p4 : Strip 3057500 3 4 1 (tested 3) :=
  of_pane spanValeRun3p4m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p4
