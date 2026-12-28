import ValeWitness3
import ValeSeal3p18
import ValeRun3p18m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p18m0 : Pane 3057500 3 18 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=815) (r₀:=(-35)) (m:=886) (j:=1701)
      (stitch (l:=(-850)) (n:=651) (r₀:=(-199)) (m:=164) (j:=815)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=651) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j0 localValeRun3p18m0)
      (stitch (l:=(-199)) (n:=82) (r₀:=(-117)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-199)) (n:=82) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j1 localValeRun3p18m0)
      (rows (h:=3057500) (g:=3) (b:=(-117)) (n:=82) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j2 localValeRun3p18m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-35)) (n:=164) (r₀:=129) (m:=722) (j:=886)
      (stitch (l:=(-35)) (n:=82) (r₀:=47) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-35)) (n:=82) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j3 localValeRun3p18m0)
      (rows (h:=3057500) (g:=3) (b:=47) (n:=82) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j4 localValeRun3p18m0) (by decide) (by decide))
      (stitch (l:=129) (n:=82) (r₀:=211) (m:=640) (j:=722)
      (rows (h:=3057500) (g:=3) (b:=129) (n:=82) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j5 localValeRun3p18m0)
      (rows (h:=3057500) (g:=3) (b:=211) (n:=640) (k:=18) (by decide) tested3p18 checkedValeRun3p18m0j6 localValeRun3p18m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p18 : Strip 3057500 3 18 1 (tested 3) :=
  of_pane spanValeRun3p18m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p18
