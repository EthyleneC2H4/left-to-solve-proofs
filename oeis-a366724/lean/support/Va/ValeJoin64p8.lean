import ValeWitness64
import ValeSeal64p8
import ValeRun64p8m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun64p8m0 : Pane 23517600 64 8 (-6533) 13067 (tested 64) :=
  (stitch (l:=(-6533)) (n:=6366) (r₀:=(-167)) (m:=6701) (j:=13067)
      (stitch (l:=(-6533)) (n:=5682) (r₀:=(-851)) (m:=684) (j:=6366)
      (stitch (l:=(-6533)) (n:=3600) (r₀:=(-2933)) (m:=2082) (j:=5682)
      (rows (h:=23517600) (g:=64) (b:=(-6533)) (n:=3600) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j0 localValeRun64p8m0)
      (rows (h:=23517600) (g:=64) (b:=(-2933)) (n:=2082) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j1 localValeRun64p8m0) (by decide) (by decide))
      (stitch (l:=(-851)) (n:=228) (r₀:=(-623)) (m:=456) (j:=684)
      (rows (h:=23517600) (g:=64) (b:=(-851)) (n:=228) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j2 localValeRun64p8m0)
      (stitch (l:=(-623)) (n:=228) (r₀:=(-395)) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=(-623)) (n:=228) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j3 localValeRun64p8m0)
      (rows (h:=23517600) (g:=64) (b:=(-395)) (n:=228) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j4 localValeRun64p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-167)) (n:=456) (r₀:=289) (m:=6245) (j:=6701)
      (stitch (l:=(-167)) (n:=228) (r₀:=61) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=(-167)) (n:=228) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j5 localValeRun64p8m0)
      (rows (h:=23517600) (g:=64) (b:=61) (n:=228) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j6 localValeRun64p8m0) (by decide) (by decide))
      (stitch (l:=289) (n:=228) (r₀:=517) (m:=6017) (j:=6245)
      (rows (h:=23517600) (g:=64) (b:=289) (n:=228) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j7 localValeRun64p8m0)
      (stitch (l:=517) (n:=3600) (r₀:=4117) (m:=2417) (j:=6017)
      (rows (h:=23517600) (g:=64) (b:=517) (n:=3600) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j8 localValeRun64p8m0)
      (rows (h:=23517600) (g:=64) (b:=4117) (n:=2417) (k:=8) (by decide) tested64p8 checkedValeRun64p8m0j9 localValeRun64p8m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset64p8 : Strip 23517600 64 8 1 (tested 64) :=
  of_pane spanValeRun64p8m0

end A366724.Vale
#print axioms A366724.Vale.rowset64p8
