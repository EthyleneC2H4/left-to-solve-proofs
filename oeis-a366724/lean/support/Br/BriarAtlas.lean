import BriarExclusions
import BriarLane1n21
import BriarLane1n20
import BriarLane1n19
import BriarLane1n18
import BriarLane1n17
import BriarLane1n16
import BriarLane1n15
import BriarLane1n14
import BriarLane1n13
import BriarLane1n12
import BriarLane1n11
import BriarLane1n10
import BriarLane1n9
import BriarLane1n8
import BriarLane1n7
import BriarLane1n6
import BriarLane1n5
import BriarLane1n4
import BriarLane1n3
import BriarLane1n2
import BriarLane1n1
import BriarLane1p0
import BriarLane1p1
import BriarLane1p2
import BriarLane1p3
import BriarLane1p4
import BriarLane1p5
import BriarLane1p6
import BriarLane1p7
import BriarLane1p8
import BriarLane1p9
import BriarLane1p10
import BriarLane1p11
import BriarLane1p12
import BriarLane1p13
import BriarLane1p14
import BriarLane1p15
import BriarLane1p16
import BriarLane1p17
import BriarLane1p18
import BriarLane1p19
import BriarLane1p20
import BriarLane1p21
import BriarLane3n14
import BriarLane3n13
import BriarLane3n12
import BriarLane3n11
import BriarLane3n10
import BriarLane3n9
import BriarLane3n8
import BriarLane3n7
import BriarLane3n6
import BriarLane3n5
import BriarLane3n4
import BriarLane3n3
import BriarLane3n2
import BriarLane3n1
import BriarLane3p0
import BriarLane3p1
import BriarLane3p2
import BriarLane3p3
import BriarLane3p4
import BriarLane3p5
import BriarLane3p6
import BriarLane3p7
import BriarLane3p8
import BriarLane3p9
import BriarLane3p10
import BriarLane3p11
import BriarLane3p12
import BriarLane3p13
import BriarLane3p14
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked1 : Covered 1 8340000 (classified 1) :=
  covered (m:=21) (by decide) (by decide)
  (paste (l:=(-21)) (n:=21) (r₀:=0) (m:=22) (j:=43)
      (paste (l:=(-21)) (n:=10) (r₀:=(-11)) (m:=11) (j:=21)
      (paste (l:=(-21)) (n:=5) (r₀:=(-16)) (m:=5) (j:=10)
      (paste (l:=(-21)) (n:=2) (r₀:=(-19)) (m:=3) (j:=5)
      (paste (l:=(-21)) (n:=1) (r₀:=(-20)) (m:=1) (j:=2)
      (rowset1n21 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n20 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-19)) (n:=1) (r₀:=(-18)) (m:=2) (j:=3)
      (rowset1n19 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-18)) (n:=1) (r₀:=(-17)) (m:=1) (j:=2)
      (rowset1n18 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n17 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-16)) (n:=2) (r₀:=(-14)) (m:=3) (j:=5)
      (paste (l:=(-16)) (n:=1) (r₀:=(-15)) (m:=1) (j:=2)
      (rowset1n16 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n15 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-14)) (n:=1) (r₀:=(-13)) (m:=2) (j:=3)
      (rowset1n14 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-13)) (n:=1) (r₀:=(-12)) (m:=1) (j:=2)
      (rowset1n13 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n12 (classified 1) (read_hits witness1n12)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-11)) (n:=5) (r₀:=(-6)) (m:=6) (j:=11)
      (paste (l:=(-11)) (n:=2) (r₀:=(-9)) (m:=3) (j:=5)
      (paste (l:=(-11)) (n:=1) (r₀:=(-10)) (m:=1) (j:=2)
      (rowset1n11 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n10 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-9)) (n:=1) (r₀:=(-8)) (m:=2) (j:=3)
      (rowset1n9 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-8)) (n:=1) (r₀:=(-7)) (m:=1) (j:=2)
      (rowset1n8 (classified 1) (read_hits witness1n8))
      (rowset1n7 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-6)) (n:=3) (r₀:=(-3)) (m:=3) (j:=6)
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=2) (j:=3)
      (rowset1n6 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      (rowset1n5 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n4 (classified 1) (read_hits witness1n4)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      (rowset1n3 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset1n2 (classified 1) (read_hits witness1n2))
      (rowset1n1 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=11) (r₀:=11) (m:=11) (j:=22)
      (paste (l:=0) (n:=5) (r₀:=5) (m:=6) (j:=11)
      (paste (l:=0) (n:=2) (r₀:=2) (m:=3) (j:=5)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      (rowset1p0 (classified 1) (read_hits witness1p0))
      (rowset1p1 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=2) (j:=3)
      (rowset1p2 (classified 1) (read_hits witness1p2))
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      (rowset1p3 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p4 (classified 1) (read_hits witness1p4)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=5) (n:=3) (r₀:=8) (m:=3) (j:=6)
      (paste (l:=5) (n:=1) (r₀:=6) (m:=2) (j:=3)
      (rowset1p5 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=6) (n:=1) (r₀:=7) (m:=1) (j:=2)
      (rowset1p6 (classified 1) (read_hits witness1p6))
      (rowset1p7 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=8) (n:=1) (r₀:=9) (m:=2) (j:=3)
      (rowset1p8 (classified 1) (read_hits witness1p8))
      (paste (l:=9) (n:=1) (r₀:=10) (m:=1) (j:=2)
      (rowset1p9 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p10 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=11) (n:=5) (r₀:=16) (m:=6) (j:=11)
      (paste (l:=11) (n:=2) (r₀:=13) (m:=3) (j:=5)
      (paste (l:=11) (n:=1) (r₀:=12) (m:=1) (j:=2)
      (rowset1p11 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p12 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=13) (n:=1) (r₀:=14) (m:=2) (j:=3)
      (rowset1p13 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=14) (n:=1) (r₀:=15) (m:=1) (j:=2)
      (rowset1p14 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p15 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=16) (n:=3) (r₀:=19) (m:=3) (j:=6)
      (paste (l:=16) (n:=1) (r₀:=17) (m:=2) (j:=3)
      (rowset1p16 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=17) (n:=1) (r₀:=18) (m:=1) (j:=2)
      (rowset1p17 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p18 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=19) (n:=1) (r₀:=20) (m:=2) (j:=3)
      (rowset1p19 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=20) (n:=1) (r₀:=21) (m:=1) (j:=2)
      (rowset1p20 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p21 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked3 : Covered 3 17350000 (classified 3) :=
  covered (m:=14) (by decide) (by decide)
  (paste (l:=(-14)) (n:=14) (r₀:=0) (m:=15) (j:=29)
      (paste (l:=(-14)) (n:=7) (r₀:=(-7)) (m:=7) (j:=14)
      (paste (l:=(-14)) (n:=3) (r₀:=(-11)) (m:=4) (j:=7)
      (paste (l:=(-14)) (n:=1) (r₀:=(-13)) (m:=2) (j:=3)
      (rowset3n14 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-13)) (n:=1) (r₀:=(-12)) (m:=1) (j:=2)
      (rowset3n13 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n12 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-11)) (n:=2) (r₀:=(-9)) (m:=2) (j:=4)
      (paste (l:=(-11)) (n:=1) (r₀:=(-10)) (m:=1) (j:=2)
      (rowset3n11 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n10 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-9)) (n:=1) (r₀:=(-8)) (m:=1) (j:=2)
      (rowset3n9 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n8 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-7)) (n:=3) (r₀:=(-4)) (m:=4) (j:=7)
      (paste (l:=(-7)) (n:=1) (r₀:=(-6)) (m:=2) (j:=3)
      (rowset3n7 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=1) (j:=2)
      (rowset3n6 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n5 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-4)) (n:=2) (r₀:=(-2)) (m:=2) (j:=4)
      (paste (l:=(-4)) (n:=1) (r₀:=(-3)) (m:=1) (j:=2)
      (rowset3n4 (classified 3) (read_hits witness3n4))
      (rowset3n3 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset3n2 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n1 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=7) (r₀:=7) (m:=8) (j:=15)
      (paste (l:=0) (n:=3) (r₀:=3) (m:=4) (j:=7)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      (rowset3p0 (classified 3) (read_hits witness3p0))
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      (rowset3p1 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p2 (classified 3) (read_hits witness3p2)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=2) (r₀:=5) (m:=2) (j:=4)
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      (rowset3p3 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p4 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=5) (n:=1) (r₀:=6) (m:=1) (j:=2)
      (rowset3p5 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p6 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=7) (n:=4) (r₀:=11) (m:=4) (j:=8)
      (paste (l:=7) (n:=2) (r₀:=9) (m:=2) (j:=4)
      (paste (l:=7) (n:=1) (r₀:=8) (m:=1) (j:=2)
      (rowset3p7 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p8 (classified 3) (read_hits witness3p8)) (by decide) (by decide))
      (paste (l:=9) (n:=1) (r₀:=10) (m:=1) (j:=2)
      (rowset3p9 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p10 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=11) (n:=2) (r₀:=13) (m:=2) (j:=4)
      (paste (l:=11) (n:=1) (r₀:=12) (m:=1) (j:=2)
      (rowset3p11 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p12 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=13) (n:=1) (r₀:=14) (m:=1) (j:=2)
      (rowset3p13 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p14 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.checked1
#print axioms A366724.Briar.checked3
