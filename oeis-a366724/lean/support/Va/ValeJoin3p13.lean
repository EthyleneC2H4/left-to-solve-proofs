import ValeWitness3
import ValeSeal3p13
import ValeRun3p13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p13m0 : Pane 3057500 3 13 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=810) (r₀:=(-40)) (m:=891) (j:=1701)
      (stitch (l:=(-850)) (n:=564) (r₀:=(-286)) (m:=246) (j:=810)
      (stitch (l:=(-850)) (n:=482) (r₀:=(-368)) (m:=82) (j:=564)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=482) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j0 localValeRun3p13m0)
      (rows (h:=3057500) (g:=3) (b:=(-368)) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j1 localValeRun3p13m0) (by decide) (by decide))
      (stitch (l:=(-286)) (n:=82) (r₀:=(-204)) (m:=164) (j:=246)
      (rows (h:=3057500) (g:=3) (b:=(-286)) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j2 localValeRun3p13m0)
      (stitch (l:=(-204)) (n:=82) (r₀:=(-122)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-204)) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j3 localValeRun3p13m0)
      (rows (h:=3057500) (g:=3) (b:=(-122)) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j4 localValeRun3p13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-40)) (n:=164) (r₀:=124) (m:=727) (j:=891)
      (stitch (l:=(-40)) (n:=82) (r₀:=42) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-40)) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j5 localValeRun3p13m0)
      (rows (h:=3057500) (g:=3) (b:=42) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j6 localValeRun3p13m0) (by decide) (by decide))
      (stitch (l:=124) (n:=82) (r₀:=206) (m:=645) (j:=727)
      (rows (h:=3057500) (g:=3) (b:=124) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j7 localValeRun3p13m0)
      (stitch (l:=206) (n:=82) (r₀:=288) (m:=563) (j:=645)
      (rows (h:=3057500) (g:=3) (b:=206) (n:=82) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j8 localValeRun3p13m0)
      (rows (h:=3057500) (g:=3) (b:=288) (n:=563) (k:=13) (by decide) tested3p13 checkedValeRun3p13m0j9 localValeRun3p13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p13 : Strip 3057500 3 13 1 (tested 3) :=
  of_pane spanValeRun3p13m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p13
