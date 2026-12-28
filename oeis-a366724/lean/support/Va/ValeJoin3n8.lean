import ValeWitness3
import ValeSeal3n8
import ValeRun3n8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3n8m0 : Pane 3057500 3 (-8) (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=999) (r₀:=149) (m:=702) (j:=1701)
      (stitch (l:=(-850)) (n:=753) (r₀:=(-97)) (m:=246) (j:=999)
      (stitch (l:=(-850)) (n:=671) (r₀:=(-179)) (m:=82) (j:=753)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=671) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j0 localValeRun3n8m0)
      (rows (h:=3057500) (g:=3) (b:=(-179)) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j1 localValeRun3n8m0) (by decide) (by decide))
      (stitch (l:=(-97)) (n:=82) (r₀:=(-15)) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-97)) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j2 localValeRun3n8m0)
      (stitch (l:=(-15)) (n:=82) (r₀:=67) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-15)) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j3 localValeRun3n8m0)
      (rows (h:=3057500) (g:=3) (b:=67) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j4 localValeRun3n8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=149) (n:=246) (r₀:=395) (m:=456) (j:=702)
      (stitch (l:=149) (n:=82) (r₀:=231) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=149) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j5 localValeRun3n8m0)
      (stitch (l:=231) (n:=82) (r₀:=313) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=231) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j6 localValeRun3n8m0)
      (rows (h:=3057500) (g:=3) (b:=313) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j7 localValeRun3n8m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=395) (n:=82) (r₀:=477) (m:=374) (j:=456)
      (rows (h:=3057500) (g:=3) (b:=395) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j8 localValeRun3n8m0)
      (stitch (l:=477) (n:=82) (r₀:=559) (m:=292) (j:=374)
      (rows (h:=3057500) (g:=3) (b:=477) (n:=82) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j9 localValeRun3n8m0)
      (rows (h:=3057500) (g:=3) (b:=559) (n:=292) (k:=(-8)) (by decide) tested3n8 checkedValeRun3n8m0j10 localValeRun3n8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3n8 : Strip 3057500 3 (-8) 1 (tested 3) :=
  of_pane spanValeRun3n8m0

end A366724.Vale
#print axioms A366724.Vale.rowset3n8
