import ValeWitness3
import ValeSeal3n10
import ValeRun3n10m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n10m0 : Pane 3057500 3 (-10) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=1058) (r₀:=208) (m:=643) (j:=1701)
      (stitch (l:=(-850)) (n:=812) (r₀:=(-38)) (m:=246) (j:=1058)
      (stitch (l:=(-850)) (n:=730) (r₀:=(-120)) (m:=82) (j:=812)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=730) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j0 localValeRun3n10m0)
      (rows (h:=3057500) (g:=3) (b:=(-120)) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j1 localValeRun3n10m0) (by decide) (by decide))
      (stitch (l:=(-38)) (n:=82) (r₀:=44) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-38)) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j2 localValeRun3n10m0)
      (stitch (l:=44) (n:=82) (r₀:=126) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=44) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j3 localValeRun3n10m0)
      (rows (h:=3057500) (g:=3) (b:=126) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j4 localValeRun3n10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=208) (n:=164) (r₀:=372) (m:=479) (j:=643)
      (stitch (l:=208) (n:=82) (r₀:=290) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=208) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j5 localValeRun3n10m0)
      (rows (h:=3057500) (g:=3) (b:=290) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j6 localValeRun3n10m0) (by decide) (by decide))
      (stitch (l:=372) (n:=82) (r₀:=454) (m:=397) (j:=479)
      (rows (h:=3057500) (g:=3) (b:=372) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j7 localValeRun3n10m0)
      (stitch (l:=454) (n:=82) (r₀:=536) (m:=315) (j:=397)
      (rows (h:=3057500) (g:=3) (b:=454) (n:=82) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j8 localValeRun3n10m0)
      (rows (h:=3057500) (g:=3) (b:=536) (n:=315) (k:=(-10)) (by decide) tested3n10 checkedValeRun3n10m0j9 localValeRun3n10m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n10 : Strip 3057500 3 (-10) 1 (tested 3) :=
  of_pane spanValeRun3n10m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n10
