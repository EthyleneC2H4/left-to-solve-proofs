import ValeWitness4
import ValeSeal4p13
import ValeRun4p13m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun4p13m0 : Pane 3703800 4 13 (-1029) 2059 (tested 4) :=
  (stitch (l:=(-1029)) (n:=987) (r₀:=(-42)) (m:=1072) (j:=2059)
      (stitch (l:=(-1029)) (n:=717) (r₀:=(-312)) (m:=270) (j:=987)
      (stitch (l:=(-1029)) (n:=627) (r₀:=(-402)) (m:=90) (j:=717)
      (rows (h:=3703800) (g:=4) (b:=(-1029)) (n:=627) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j0 localValeRun4p13m0)
      (rows (h:=3703800) (g:=4) (b:=(-402)) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j1 localValeRun4p13m0) (by decide) (by decide))
      (stitch (l:=(-312)) (n:=90) (r₀:=(-222)) (m:=180) (j:=270)
      (rows (h:=3703800) (g:=4) (b:=(-312)) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j2 localValeRun4p13m0)
      (stitch (l:=(-222)) (n:=90) (r₀:=(-132)) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-222)) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j3 localValeRun4p13m0)
      (rows (h:=3703800) (g:=4) (b:=(-132)) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j4 localValeRun4p13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-42)) (n:=180) (r₀:=138) (m:=892) (j:=1072)
      (stitch (l:=(-42)) (n:=90) (r₀:=48) (m:=90) (j:=180)
      (rows (h:=3703800) (g:=4) (b:=(-42)) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j5 localValeRun4p13m0)
      (rows (h:=3703800) (g:=4) (b:=48) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j6 localValeRun4p13m0) (by decide) (by decide))
      (stitch (l:=138) (n:=90) (r₀:=228) (m:=802) (j:=892)
      (rows (h:=3703800) (g:=4) (b:=138) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j7 localValeRun4p13m0)
      (stitch (l:=228) (n:=90) (r₀:=318) (m:=712) (j:=802)
      (rows (h:=3703800) (g:=4) (b:=228) (n:=90) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j8 localValeRun4p13m0)
      (rows (h:=3703800) (g:=4) (b:=318) (n:=712) (k:=13) (by decide) tested4p13 checkedValeRun4p13m0j9 localValeRun4p13m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset4p13 : Strip 3703800 4 13 1 (tested 4) :=
  of_pane spanValeRun4p13m0

end A366724.Vale
#print axioms A366724.Vale.rowset4p13
