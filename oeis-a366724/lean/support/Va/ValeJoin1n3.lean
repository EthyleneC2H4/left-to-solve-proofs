import ValeWitness1
import ValeSeal1n3
import ValeRun1n3m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n3m0 : Pane 1469900 1 (-3) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=485) (r₀:=76) (m:=334) (j:=819)
      (stitch (l:=(-409)) (n:=314) (r₀:=(-95)) (m:=171) (j:=485)
      (stitch (l:=(-409)) (n:=257) (r₀:=(-152)) (m:=57) (j:=314)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=257) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j0 localValeRun1n3m0)
      (rows (h:=1469900) (g:=1) (b:=(-152)) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j1 localValeRun1n3m0) (by decide) (by decide))
      (stitch (l:=(-95)) (n:=57) (r₀:=(-38)) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=(-95)) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j2 localValeRun1n3m0)
      (stitch (l:=(-38)) (n:=57) (r₀:=19) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-38)) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j3 localValeRun1n3m0)
      (rows (h:=1469900) (g:=1) (b:=19) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j4 localValeRun1n3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=76) (n:=171) (r₀:=247) (m:=163) (j:=334)
      (stitch (l:=76) (n:=57) (r₀:=133) (m:=114) (j:=171)
      (rows (h:=1469900) (g:=1) (b:=76) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j5 localValeRun1n3m0)
      (stitch (l:=133) (n:=57) (r₀:=190) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=133) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j6 localValeRun1n3m0)
      (rows (h:=1469900) (g:=1) (b:=190) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j7 localValeRun1n3m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=247) (n:=57) (r₀:=304) (m:=106) (j:=163)
      (rows (h:=1469900) (g:=1) (b:=247) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j8 localValeRun1n3m0)
      (stitch (l:=304) (n:=57) (r₀:=361) (m:=49) (j:=106)
      (rows (h:=1469900) (g:=1) (b:=304) (n:=57) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j9 localValeRun1n3m0)
      (rows (h:=1469900) (g:=1) (b:=361) (n:=49) (k:=(-3)) (by decide) tested1n3 checkedValeRun1n3m0j10 localValeRun1n3m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n3 : Strip 1469900 1 (-3) 1 (tested 1) :=
  of_pane spanValeRun1n3m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n3
