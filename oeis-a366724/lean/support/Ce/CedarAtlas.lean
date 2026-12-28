import CedarExclusions
import CedarLane1n35
import CedarLane1n34
import CedarLane1n33
import CedarLane1n32
import CedarLane1n31
import CedarLane1n30
import CedarLane1n29
import CedarLane1n28
import CedarLane1n27
import CedarLane1n26
import CedarLane1n25
import CedarLane1n24
import CedarLane1n23
import CedarLane1n22
import CedarLane1n21
import CedarLane1n20
import CedarLane1n19
import CedarLane1n18
import CedarLane1n17
import CedarLane1n16
import CedarLane1n15
import CedarLane1n14
import CedarLane1n13
import CedarLane1n12
import CedarLane1n11
import CedarLane1n10
import CedarLane1n9
import CedarLane1n8
import CedarLane1n7
import CedarLane1n6
import CedarLane1n5
import CedarLane1n4
import CedarLane1n3
import CedarLane1n2
import CedarLane1n1
import CedarLane1p0
import CedarLane1p1
import CedarLane1p2
import CedarLane1p3
import CedarLane1p4
import CedarLane1p5
import CedarLane1p6
import CedarLane1p7
import CedarLane1p8
import CedarLane1p9
import CedarLane1p10
import CedarLane1p11
import CedarLane1p12
import CedarLane1p13
import CedarLane1p14
import CedarLane1p15
import CedarLane1p16
import CedarLane1p17
import CedarLane1p18
import CedarLane1p19
import CedarLane1p20
import CedarLane1p21
import CedarLane1p22
import CedarLane1p23
import CedarLane1p24
import CedarLane1p25
import CedarLane1p26
import CedarLane1p27
import CedarLane1p28
import CedarLane1p29
import CedarLane1p30
import CedarLane1p31
import CedarLane1p32
import CedarLane1p33
import CedarLane1p34
import CedarLane1p35
import CedarLane3n24
import CedarLane3n23
import CedarLane3n22
import CedarLane3n21
import CedarLane3n20
import CedarLane3n19
import CedarLane3n18
import CedarLane3n17
import CedarLane3n16
import CedarLane3n15
import CedarLane3n14
import CedarLane3n13
import CedarLane3n12
import CedarLane3n11
import CedarLane3n10
import CedarLane3n9
import CedarLane3n8
import CedarLane3n7
import CedarLane3n6
import CedarLane3n5
import CedarLane3n4
import CedarLane3n3
import CedarLane3n2
import CedarLane3n1
import CedarLane3p0
import CedarLane3p1
import CedarLane3p2
import CedarLane3p3
import CedarLane3p4
import CedarLane3p5
import CedarLane3p6
import CedarLane3p7
import CedarLane3p8
import CedarLane3p9
import CedarLane3p10
import CedarLane3p11
import CedarLane3p12
import CedarLane3p13
import CedarLane3p14
import CedarLane3p15
import CedarLane3p16
import CedarLane3p17
import CedarLane3p18
import CedarLane3p19
import CedarLane3p20
import CedarLane3p21
import CedarLane3p22
import CedarLane3p23
import CedarLane3p24
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked1 : Covered 1 15630000 (classified 1) :=
  covered (m:=35) (by decide) (by decide)
  (paste (l:=(-35)) (n:=35) (r₀:=0) (m:=36) (j:=71)
      (paste (l:=(-35)) (n:=17) (r₀:=(-18)) (m:=18) (j:=35)
      (paste (l:=(-35)) (n:=8) (r₀:=(-27)) (m:=9) (j:=17)
      (paste (l:=(-35)) (n:=4) (r₀:=(-31)) (m:=4) (j:=8)
      (paste (l:=(-35)) (n:=2) (r₀:=(-33)) (m:=2) (j:=4)
      (paste (l:=(-35)) (n:=1) (r₀:=(-34)) (m:=1) (j:=2)
      (rowset1n35 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n34 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-33)) (n:=1) (r₀:=(-32)) (m:=1) (j:=2)
      (rowset1n33 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n32 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-31)) (n:=2) (r₀:=(-29)) (m:=2) (j:=4)
      (paste (l:=(-31)) (n:=1) (r₀:=(-30)) (m:=1) (j:=2)
      (rowset1n31 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n30 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-29)) (n:=1) (r₀:=(-28)) (m:=1) (j:=2)
      (rowset1n29 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n28 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-27)) (n:=4) (r₀:=(-23)) (m:=5) (j:=9)
      (paste (l:=(-27)) (n:=2) (r₀:=(-25)) (m:=2) (j:=4)
      (paste (l:=(-27)) (n:=1) (r₀:=(-26)) (m:=1) (j:=2)
      (rowset1n27 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n26 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-25)) (n:=1) (r₀:=(-24)) (m:=1) (j:=2)
      (rowset1n25 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n24 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-23)) (n:=2) (r₀:=(-21)) (m:=3) (j:=5)
      (paste (l:=(-23)) (n:=1) (r₀:=(-22)) (m:=1) (j:=2)
      (rowset1n23 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n22 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-21)) (n:=1) (r₀:=(-20)) (m:=2) (j:=3)
      (rowset1n21 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-20)) (n:=1) (r₀:=(-19)) (m:=1) (j:=2)
      (rowset1n20 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n19 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-18)) (n:=9) (r₀:=(-9)) (m:=9) (j:=18)
      (paste (l:=(-18)) (n:=4) (r₀:=(-14)) (m:=5) (j:=9)
      (paste (l:=(-18)) (n:=2) (r₀:=(-16)) (m:=2) (j:=4)
      (paste (l:=(-18)) (n:=1) (r₀:=(-17)) (m:=1) (j:=2)
      (rowset1n18 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n17 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-16)) (n:=1) (r₀:=(-15)) (m:=1) (j:=2)
      (rowset1n16 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n15 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-14)) (n:=2) (r₀:=(-12)) (m:=3) (j:=5)
      (paste (l:=(-14)) (n:=1) (r₀:=(-13)) (m:=1) (j:=2)
      (rowset1n14 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n13 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-12)) (n:=1) (r₀:=(-11)) (m:=2) (j:=3)
      (rowset1n12 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-11)) (n:=1) (r₀:=(-10)) (m:=1) (j:=2)
      (rowset1n11 (classified 1) (read_hits witness1n11))
      (rowset1n10 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-9)) (n:=4) (r₀:=(-5)) (m:=5) (j:=9)
      (paste (l:=(-9)) (n:=2) (r₀:=(-7)) (m:=2) (j:=4)
      (paste (l:=(-9)) (n:=1) (r₀:=(-8)) (m:=1) (j:=2)
      (rowset1n9 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n8 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=(-7)) (n:=1) (r₀:=(-6)) (m:=1) (j:=2)
      (rowset1n7 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n6 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-5)) (n:=2) (r₀:=(-3)) (m:=3) (j:=5)
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      (rowset1n5 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n4 (classified 1) (read_hits witness1n4)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      (rowset1n3 (classified 1) (read_hits witness1n3))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset1n2 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1n1 (classified 1) (read_hits witness1n1)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=18) (r₀:=18) (m:=18) (j:=36)
      (paste (l:=0) (n:=9) (r₀:=9) (m:=9) (j:=18)
      (paste (l:=0) (n:=4) (r₀:=4) (m:=5) (j:=9)
      (paste (l:=0) (n:=2) (r₀:=2) (m:=2) (j:=4)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      (rowset1p0 (classified 1) (read_hits witness1p0))
      (rowset1p1 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=1) (j:=2)
      (rowset1p2 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p3 (classified 1) (read_hits witness1p3)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=4) (n:=2) (r₀:=6) (m:=3) (j:=5)
      (paste (l:=4) (n:=1) (r₀:=5) (m:=1) (j:=2)
      (rowset1p4 (classified 1) (read_hits witness1p4))
      (rowset1p5 (classified 1) (read_hits witness1p5)) (by decide) (by decide))
      (paste (l:=6) (n:=1) (r₀:=7) (m:=2) (j:=3)
      (rowset1p6 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=7) (n:=1) (r₀:=8) (m:=1) (j:=2)
      (rowset1p7 (classified 1) (read_hits witness1p7))
      (rowset1p8 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=9) (n:=4) (r₀:=13) (m:=5) (j:=9)
      (paste (l:=9) (n:=2) (r₀:=11) (m:=2) (j:=4)
      (paste (l:=9) (n:=1) (r₀:=10) (m:=1) (j:=2)
      (rowset1p9 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p10 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=11) (n:=1) (r₀:=12) (m:=1) (j:=2)
      (rowset1p11 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p12 (classified 1) (read_hits witness1p12)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=13) (n:=2) (r₀:=15) (m:=3) (j:=5)
      (paste (l:=13) (n:=1) (r₀:=14) (m:=1) (j:=2)
      (rowset1p13 (classified 1) (read_hits witness1p13))
      (rowset1p14 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=15) (n:=1) (r₀:=16) (m:=2) (j:=3)
      (rowset1p15 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=16) (n:=1) (r₀:=17) (m:=1) (j:=2)
      (rowset1p16 (classified 1) (read_hits witness1p16))
      (rowset1p17 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=18) (n:=9) (r₀:=27) (m:=9) (j:=18)
      (paste (l:=18) (n:=4) (r₀:=22) (m:=5) (j:=9)
      (paste (l:=18) (n:=2) (r₀:=20) (m:=2) (j:=4)
      (paste (l:=18) (n:=1) (r₀:=19) (m:=1) (j:=2)
      (rowset1p18 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p19 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=20) (n:=1) (r₀:=21) (m:=1) (j:=2)
      (rowset1p20 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p21 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=22) (n:=2) (r₀:=24) (m:=3) (j:=5)
      (paste (l:=22) (n:=1) (r₀:=23) (m:=1) (j:=2)
      (rowset1p22 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p23 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=24) (n:=1) (r₀:=25) (m:=2) (j:=3)
      (rowset1p24 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=25) (n:=1) (r₀:=26) (m:=1) (j:=2)
      (rowset1p25 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p26 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=27) (n:=4) (r₀:=31) (m:=5) (j:=9)
      (paste (l:=27) (n:=2) (r₀:=29) (m:=2) (j:=4)
      (paste (l:=27) (n:=1) (r₀:=28) (m:=1) (j:=2)
      (rowset1p27 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p28 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=29) (n:=1) (r₀:=30) (m:=1) (j:=2)
      (rowset1p29 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p30 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=31) (n:=2) (r₀:=33) (m:=3) (j:=5)
      (paste (l:=31) (n:=1) (r₀:=32) (m:=1) (j:=2)
      (rowset1p31 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p32 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=33) (n:=1) (r₀:=34) (m:=2) (j:=3)
      (rowset1p33 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=34) (n:=1) (r₀:=35) (m:=1) (j:=2)
      (rowset1p34 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset1p35 (classified 1) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked3 : Covered 3 32511000 (classified 3) :=
  covered (m:=24) (by decide) (by decide)
  (paste (l:=(-24)) (n:=24) (r₀:=0) (m:=25) (j:=49)
      (paste (l:=(-24)) (n:=12) (r₀:=(-12)) (m:=12) (j:=24)
      (paste (l:=(-24)) (n:=6) (r₀:=(-18)) (m:=6) (j:=12)
      (paste (l:=(-24)) (n:=3) (r₀:=(-21)) (m:=3) (j:=6)
      (paste (l:=(-24)) (n:=1) (r₀:=(-23)) (m:=2) (j:=3)
      (rowset3n24 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-23)) (n:=1) (r₀:=(-22)) (m:=1) (j:=2)
      (rowset3n23 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n22 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-21)) (n:=1) (r₀:=(-20)) (m:=2) (j:=3)
      (rowset3n21 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-20)) (n:=1) (r₀:=(-19)) (m:=1) (j:=2)
      (rowset3n20 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n19 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-18)) (n:=3) (r₀:=(-15)) (m:=3) (j:=6)
      (paste (l:=(-18)) (n:=1) (r₀:=(-17)) (m:=2) (j:=3)
      (rowset3n18 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-17)) (n:=1) (r₀:=(-16)) (m:=1) (j:=2)
      (rowset3n17 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n16 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-15)) (n:=1) (r₀:=(-14)) (m:=2) (j:=3)
      (rowset3n15 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-14)) (n:=1) (r₀:=(-13)) (m:=1) (j:=2)
      (rowset3n14 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n13 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-12)) (n:=6) (r₀:=(-6)) (m:=6) (j:=12)
      (paste (l:=(-12)) (n:=3) (r₀:=(-9)) (m:=3) (j:=6)
      (paste (l:=(-12)) (n:=1) (r₀:=(-11)) (m:=2) (j:=3)
      (rowset3n12 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-11)) (n:=1) (r₀:=(-10)) (m:=1) (j:=2)
      (rowset3n11 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n10 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-9)) (n:=1) (r₀:=(-8)) (m:=2) (j:=3)
      (rowset3n9 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-8)) (n:=1) (r₀:=(-7)) (m:=1) (j:=2)
      (rowset3n8 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n7 (classified 3) (read_hits witness3n7)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-6)) (n:=3) (r₀:=(-3)) (m:=3) (j:=6)
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=2) (j:=3)
      (rowset3n6 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      (rowset3n5 (classified 3) (read_hits witness3n5))
      (rowset3n4 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      (rowset3n3 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset3n2 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3n1 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=12) (r₀:=12) (m:=13) (j:=25)
      (paste (l:=0) (n:=6) (r₀:=6) (m:=6) (j:=12)
      (paste (l:=0) (n:=3) (r₀:=3) (m:=3) (j:=6)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      (rowset3p0 (classified 3) (read_hits witness3p0))
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      (rowset3p1 (classified 3) (read_hits witness3p1))
      (rowset3p2 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=1) (r₀:=4) (m:=2) (j:=3)
      (rowset3p3 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=4) (n:=1) (r₀:=5) (m:=1) (j:=2)
      (rowset3p4 (classified 3) (read_hits witness3p4))
      (rowset3p5 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=6) (n:=3) (r₀:=9) (m:=3) (j:=6)
      (paste (l:=6) (n:=1) (r₀:=7) (m:=2) (j:=3)
      (rowset3p6 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=7) (n:=1) (r₀:=8) (m:=1) (j:=2)
      (rowset3p7 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p8 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=9) (n:=1) (r₀:=10) (m:=2) (j:=3)
      (rowset3p9 (classified 3) (read_hits witness3p9))
      (paste (l:=10) (n:=1) (r₀:=11) (m:=1) (j:=2)
      (rowset3p10 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p11 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=12) (n:=6) (r₀:=18) (m:=7) (j:=13)
      (paste (l:=12) (n:=3) (r₀:=15) (m:=3) (j:=6)
      (paste (l:=12) (n:=1) (r₀:=13) (m:=2) (j:=3)
      (rowset3p12 (classified 3) (read_hits witness3p12))
      (paste (l:=13) (n:=1) (r₀:=14) (m:=1) (j:=2)
      (rowset3p13 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p14 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=15) (n:=1) (r₀:=16) (m:=2) (j:=3)
      (rowset3p15 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=16) (n:=1) (r₀:=17) (m:=1) (j:=2)
      (rowset3p16 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p17 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=18) (n:=3) (r₀:=21) (m:=4) (j:=7)
      (paste (l:=18) (n:=1) (r₀:=19) (m:=2) (j:=3)
      (rowset3p18 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=19) (n:=1) (r₀:=20) (m:=1) (j:=2)
      (rowset3p19 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p20 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=21) (n:=2) (r₀:=23) (m:=2) (j:=4)
      (paste (l:=21) (n:=1) (r₀:=22) (m:=1) (j:=2)
      (rowset3p21 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p22 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=23) (n:=1) (r₀:=24) (m:=1) (j:=2)
      (rowset3p23 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset3p24 (classified 3) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.checked1
#print axioms A366724.Cedar.checked3
