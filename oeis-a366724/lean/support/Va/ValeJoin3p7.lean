import ValeWitness3
import ValeSeal3p7
import ValeRun3p7m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun3p7m0 : Pane 3057500 3 7 (-850) 1701 (tested 3) :=
  (stitch (l:=(-850)) (n:=771) (r₀:=(-79)) (m:=930) (j:=1701)
      (stitch (l:=(-850)) (n:=443) (r₀:=(-407)) (m:=328) (j:=771)
      (stitch (l:=(-850)) (n:=279) (r₀:=(-571)) (m:=164) (j:=443)
      (rows (h:=3057500) (g:=3) (b:=(-850)) (n:=279) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j0 localValeRun3p7m0)
      (stitch (l:=(-571)) (n:=82) (r₀:=(-489)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-571)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j1 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=(-489)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j2 localValeRun3p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-407)) (n:=164) (r₀:=(-243)) (m:=164) (j:=328)
      (stitch (l:=(-407)) (n:=82) (r₀:=(-325)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-407)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j3 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=(-325)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j4 localValeRun3p7m0) (by decide) (by decide))
      (stitch (l:=(-243)) (n:=82) (r₀:=(-161)) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-243)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j5 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=(-161)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j6 localValeRun3p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-79)) (n:=328) (r₀:=249) (m:=602) (j:=930)
      (stitch (l:=(-79)) (n:=164) (r₀:=85) (m:=164) (j:=328)
      (stitch (l:=(-79)) (n:=82) (r₀:=3) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=(-79)) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j7 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=3) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j8 localValeRun3p7m0) (by decide) (by decide))
      (stitch (l:=85) (n:=82) (r₀:=167) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=85) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j9 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=167) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j10 localValeRun3p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=249) (n:=164) (r₀:=413) (m:=438) (j:=602)
      (stitch (l:=249) (n:=82) (r₀:=331) (m:=82) (j:=164)
      (rows (h:=3057500) (g:=3) (b:=249) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j11 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=331) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j12 localValeRun3p7m0) (by decide) (by decide))
      (stitch (l:=413) (n:=82) (r₀:=495) (m:=356) (j:=438)
      (rows (h:=3057500) (g:=3) (b:=413) (n:=82) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j13 localValeRun3p7m0)
      (rows (h:=3057500) (g:=3) (b:=495) (n:=356) (k:=7) (by decide) tested3p7 checkedValeRun3p7m0j14 localValeRun3p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset3p7 : Strip 3057500 3 7 1 (tested 3) :=
  of_pane spanValeRun3p7m0

end A366724.Vale
#print axioms A366724.Vale.rowset3p7
