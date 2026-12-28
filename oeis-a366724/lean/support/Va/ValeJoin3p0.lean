import ValeWitness3
import ValeSeal3p0
import ValeRun3p0m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p0m0 : Pane 3057500 3 0 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1011) (r₀:=161) (m:=690) (j:=1701)
      (stitch (l:=(-850)) (n:=682) (r₀:=(-168)) (m:=329) (j:=1011)
      (stitch (l:=(-850)) (n:=518) (r₀:=(-332)) (m:=164) (j:=682)
      (stitch (l:=(-850)) (n:=436) (r₀:=(-414)) (m:=82) (j:=518)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=436) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j0 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=(-414)) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j1 localValeRun3p0m0) (by decide) (by decide))
      (stitch (l:=(-332)) (n:=82) (r₀:=(-250)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-332)) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j2 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=(-250)) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j3 localValeRun3p0m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-168)) (n:=164) (r₀:=(-4)) (m:=165) (j:=329)
      (stitch (l:=(-168)) (n:=82) (r₀:=(-86)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-168)) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j4 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=(-86)) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j5 localValeRun3p0m0) (by decide) (by decide))
      (stitch (l:=(-4)) (n:=83) (r₀:=79) (m:=82) (j:=165)
      (rows (h:=3057500) (g:=3) (b:=(-4)) (n:=83) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j6 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=79) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j7 localValeRun3p0m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=161) (n:=328) (r₀:=489) (m:=362) (j:=690)
      (stitch (l:=161) (n:=164) (r₀:=325) (m:=164) (j:=328)
      (stitch (l:=161) (n:=82) (r₀:=243) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=161) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j8 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=243) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j9 localValeRun3p0m0) (by decide) (by decide))
      (stitch (l:=325) (n:=82) (r₀:=407) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=325) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j10 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=407) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j11 localValeRun3p0m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=489) (n:=164) (r₀:=653) (m:=198) (j:=362)
      (stitch (l:=489) (n:=82) (r₀:=571) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=489) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j12 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=571) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j13 localValeRun3p0m0) (by decide) (by decide))
      (stitch (l:=653) (n:=82) (r₀:=735) (m:=116) (j:=198)
      (rows (h:=3057500) (g:=3) (b:=653) (n:=82) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j14 localValeRun3p0m0)
      (rows (h:=3057500) (g:=3) (b:=735) (n:=116) (k:=0) (by decide) tested3p0 checkedValeRun3p0m0j15 localValeRun3p0m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p0 : Strip 3057500 3 0 1 (tested 3) :=
  of_pane spanValeRun3p0m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p0
