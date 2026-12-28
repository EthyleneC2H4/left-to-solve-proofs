import ValeWitness64
import ValeSeal64n6
import ValeRun64n6m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun64n6m0 : Pane 23517600 64 (-6) (-6533) 13067 (tested 64) :=
  (stitch (l:=(-6533)) (n:=7838) (r₀:=1305) (m:=5229) (j:=13067)
      (stitch (l:=(-6533)) (n:=6926) (r₀:=393) (m:=912) (j:=7838)
      (stitch (l:=(-6533)) (n:=3600) (r₀:=(-2933)) (m:=3326) (j:=6926)
      (rows (h:=23517600) (g:=64) (b:=(-6533)) (n:=3600) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j0 localValeRun64n6m0)
      (stitch (l:=(-2933)) (n:=3098) (r₀:=165) (m:=228) (j:=3326)
      (rows (h:=23517600) (g:=64) (b:=(-2933)) (n:=3098) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j1 localValeRun64n6m0)
      (rows (h:=23517600) (g:=64) (b:=165) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j2 localValeRun64n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=393) (n:=456) (r₀:=849) (m:=456) (j:=912)
      (stitch (l:=393) (n:=228) (r₀:=621) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=393) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j3 localValeRun64n6m0)
      (rows (h:=23517600) (g:=64) (b:=621) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j4 localValeRun64n6m0) (by decide) (by decide))
      (stitch (l:=849) (n:=228) (r₀:=1077) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=849) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j5 localValeRun64n6m0)
      (rows (h:=23517600) (g:=64) (b:=1077) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j6 localValeRun64n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1305) (n:=684) (r₀:=1989) (m:=4545) (j:=5229)
      (stitch (l:=1305) (n:=228) (r₀:=1533) (m:=456) (j:=684)
      (rows (h:=23517600) (g:=64) (b:=1305) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j7 localValeRun64n6m0)
      (stitch (l:=1533) (n:=228) (r₀:=1761) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=1533) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j8 localValeRun64n6m0)
      (rows (h:=23517600) (g:=64) (b:=1761) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j9 localValeRun64n6m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1989) (n:=456) (r₀:=2445) (m:=4089) (j:=4545)
      (stitch (l:=1989) (n:=228) (r₀:=2217) (m:=228) (j:=456)
      (rows (h:=23517600) (g:=64) (b:=1989) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j10 localValeRun64n6m0)
      (rows (h:=23517600) (g:=64) (b:=2217) (n:=228) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j11 localValeRun64n6m0) (by decide) (by decide))
      (stitch (l:=2445) (n:=3600) (r₀:=6045) (m:=489) (j:=4089)
      (rows (h:=23517600) (g:=64) (b:=2445) (n:=3600) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j12 localValeRun64n6m0)
      (rows (h:=23517600) (g:=64) (b:=6045) (n:=489) (k:=(-6)) (by decide) tested64n6 checkedValeRun64n6m0j13 localValeRun64n6m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset64n6 : Strip 23517600 64 (-6) 1 (tested 64) :=
  of_pane spanValeRun64n6m0

end A366724.Vale
#print axioms A366724.Vale.rowset64n6
