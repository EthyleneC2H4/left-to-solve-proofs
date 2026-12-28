import RowanExclusions
import RowanLane1n7
import RowanLane1n6
import RowanLane1n5
import RowanLane1n4
import RowanLane1n3
import RowanLane1n2
import RowanLane1n1
import RowanLane1p0
import RowanLane1p1
import RowanLane1p2
import RowanLane1p3
import RowanLane1p4
import RowanLane1p5
import RowanLane1p6
import RowanLane1p7
import RowanLane3n5
import RowanLane3n4
import RowanLane3n3
import RowanLane3n2
import RowanLane3n1
import RowanLane3p0
import RowanLane3p1
import RowanLane3p2
import RowanLane3p3
import RowanLane3p4
import RowanLane3p5
namespace A366724.Rowan

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked1 : Covered 1 4980000 (classified 1) :=
  covered (m:=7) (by decide) (by decide)
  (paste (l:=(-7)) (n:=7) (r₀:=0) (m:=8) (j:=15)
      (paste (l:=(-7)) (n:=3) (r₀:=(-4)) (m:=4) (j:=7)
      (paste (l:=(-7)) (n:=1) (r₀:=(-6)) (m:=2) (j:=3)
      (rowset1n7 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=1) (j:=2)
      (rowset1n6 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n5 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-4)) (n:=2) (r₀:=(-2)) (m:=2) (j:=4)
      (paste (l:=(-4)) (n:=1) (r₀:=(-3)) (m:=1) (j:=2)
      (rowset1n4 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n3 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset1n2 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n1 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=4) (r₀:=4) (m:=4) (j:=8)
      (paste (l:=0) (n:=2) (r₀:=2) (m:=2) (j:=4)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      (rowset1p0 (classified 1) (read_hits witness1p0))
      (rowset1p1 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=1) (j:=2)
      (rowset1p2 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p3 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=4) (n:=2) (r₀:=6) (m:=2) (j:=4)
      (paste (l:=4) (n:=1) (r₀:=5) (m:=1) (j:=2)
      (rowset1p4 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p5 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=6) (n:=1) (r₀:=7) (m:=1) (j:=2)
      (rowset1p6 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p7 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked3 : Covered 3 10360000 (classified 3) :=
  covered (m:=5) (by decide) (by decide)
  (paste (l:=(-5)) (n:=5) (r₀:=0) (m:=6) (j:=11)
      (paste (l:=(-5)) (n:=2) (r₀:=(-3)) (m:=3) (j:=5)
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      (rowset3n5 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n4 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      (rowset3n3 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset3n2 (classified 3) (read_hits witness3n2))
      (rowset3n1 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=3) (r₀:=3) (m:=3) (j:=6)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      (rowset3p0 (classified 3) (read_hits witness3p0))
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      (rowset3p1 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p2 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=1) (r₀:=4) (m:=2) (j:=3)
      (rowset3p3 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=4) (n:=1) (r₀:=5) (m:=1) (j:=2)
      (rowset3p4 (classified 3) (read_hits witness3p4))
      (rowset3p5 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan
#print axioms A366724.Rowan.checked1
#print axioms A366724.Rowan.checked3
