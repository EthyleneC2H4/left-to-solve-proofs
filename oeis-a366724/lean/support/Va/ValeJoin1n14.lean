import ValeWitness1
import ValeSeal1n14
import ValeRun1n14m0
namespace A366724.Vale

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem spanValeRun1n14m0 : Pane 1469900 1 (-14) (-409) 819 (tested 1) :=
  (stitch (l:=(-409)) (n:=479) (r₀:=70) (m:=340) (j:=819)
      (stitch (l:=(-409)) (n:=365) (r₀:=(-44)) (m:=114) (j:=479)
      (rows (h:=1469900) (g:=1) (b:=(-409)) (n:=365) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j0 localValeRun1n14m0)
      (stitch (l:=(-44)) (n:=57) (r₀:=13) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=(-44)) (n:=57) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j1 localValeRun1n14m0)
      (rows (h:=1469900) (g:=1) (b:=13) (n:=57) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j2 localValeRun1n14m0) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=70) (n:=114) (r₀:=184) (m:=226) (j:=340)
      (stitch (l:=70) (n:=57) (r₀:=127) (m:=57) (j:=114)
      (rows (h:=1469900) (g:=1) (b:=70) (n:=57) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j3 localValeRun1n14m0)
      (rows (h:=1469900) (g:=1) (b:=127) (n:=57) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j4 localValeRun1n14m0) (by decide) (by decide))
      (stitch (l:=184) (n:=57) (r₀:=241) (m:=169) (j:=226)
      (rows (h:=1469900) (g:=1) (b:=184) (n:=57) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j5 localValeRun1n14m0)
      (rows (h:=1469900) (g:=1) (b:=241) (n:=169) (k:=(-14)) (by decide) tested1n14 checkedValeRun1n14m0j6 localValeRun1n14m0) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem rowset1n14 : Strip 1469900 1 (-14) 1 (tested 1) :=
  of_pane spanValeRun1n14m0

end A366724.Vale
#print axioms A366724.Vale.rowset1n14
