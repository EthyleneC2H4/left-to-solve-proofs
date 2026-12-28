import ValeWitness3
import ValeSeal3p10
import ValeRun3p10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p10m0 : Pane 3057500 3 10 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=790) (r₀:=(-60)) (m:=911) (j:=1701)
      (stitch (l:=(-850)) (n:=544) (r₀:=(-306)) (m:=246) (j:=790)
      (stitch (l:=(-850)) (n:=380) (r₀:=(-470)) (m:=164) (j:=544)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=380) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j0 localValeRun3p10m0)
      (stitch (l:=(-470)) (n:=82) (r₀:=(-388)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-470)) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j1 localValeRun3p10m0)
      (rows (h:=3057500) (g:=3) (b:=(-388)) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j2 localValeRun3p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-306)) (n:=82) (r₀:=(-224)) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-306)) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j3 localValeRun3p10m0)
      (stitch (l:=(-224)) (n:=82) (r₀:=(-142)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-224)) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j4 localValeRun3p10m0)
      (rows (h:=3057500) (g:=3) (b:=(-142)) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j5 localValeRun3p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-60)) (n:=246) (r₀:=186) (m:=665) (j:=911)
      (stitch (l:=(-60)) (n:=82) (r₀:=22) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-60)) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j6 localValeRun3p10m0)
      (stitch (l:=22) (n:=82) (r₀:=104) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=22) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j7 localValeRun3p10m0)
      (rows (h:=3057500) (g:=3) (b:=104) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j8 localValeRun3p10m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=186) (n:=164) (r₀:=350) (m:=501) (j:=665)
      (stitch (l:=186) (n:=82) (r₀:=268) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=186) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j9 localValeRun3p10m0)
      (rows (h:=3057500) (g:=3) (b:=268) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j10 localValeRun3p10m0) (by decide) (by decide))
      (stitch (l:=350) (n:=82) (r₀:=432) (m:=419) (j:=501)
      (rows (h:=3057500) (g:=3) (b:=350) (n:=82) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j11 localValeRun3p10m0)
      (rows (h:=3057500) (g:=3) (b:=432) (n:=419) (k:=10) (by decide) tested3p10 checkedValeRun3p10m0j12 localValeRun3p10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p10 : Strip 3057500 3 10 1 (tested 3) :=
  of_pane spanValeRun3p10m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p10
