import ValeWitness4
import ValeSeal4p7
import ValeRun4p7m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p7m0 : Pane 3703800 4 7 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=987) (r₀:=(-42)) (m:=1072) (j:=2059)
      (stitch (l:=(-1029)) (n:=627) (r₀:=(-402)) (m:=360) (j:=987)
      (stitch (l:=(-1029)) (n:=447) (r₀:=(-582)) (m:=180) (j:=627)
      (stitch (l:=(-1029)) (n:=357) (r₀:=(-672)) (m:=90) (j:=447)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=357) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j0 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=(-672)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j1 localValeRun4p7m0) (by decide) (by decide))
      (stitch (l:=(-582)) (n:=90) (r₀:=(-492)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-582)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j2 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=(-492)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j3 localValeRun4p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-402)) (n:=180) (r₀:=(-222)) (m:=180) (j:=360)
      (stitch (l:=(-402)) (n:=90) (r₀:=(-312)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-402)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j4 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=(-312)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j5 localValeRun4p7m0) (by decide) (by decide))
      (stitch (l:=(-222)) (n:=90) (r₀:=(-132)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-222)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j6 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=(-132)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j7 localValeRun4p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-42)) (n:=360) (r₀:=318) (m:=712) (j:=1072)
      (stitch (l:=(-42)) (n:=180) (r₀:=138) (m:=180) (j:=360)
      (stitch (l:=(-42)) (n:=90) (r₀:=48) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-42)) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j8 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=48) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j9 localValeRun4p7m0) (by decide) (by decide))
      (stitch (l:=138) (n:=90) (r₀:=228) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=138) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j10 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=228) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j11 localValeRun4p7m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=318) (n:=180) (r₀:=498) (m:=532) (j:=712)
      (stitch (l:=318) (n:=90) (r₀:=408) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=318) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j12 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=408) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j13 localValeRun4p7m0) (by decide) (by decide))
      (stitch (l:=498) (n:=90) (r₀:=588) (m:=442) (j:=532)
      (rows (h:=3703800) (g:=4) (b:=498) (n:=90) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j14 localValeRun4p7m0)
      (rows (h:=3703800) (g:=4) (b:=588) (n:=442) (k:=7) (by decide) tested4p7 checkedValeRun4p7m0j15 localValeRun4p7m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p7 : Strip 3703800 4 7 1 (tested 4) :=
  of_pane spanValeRun4p7m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p7
