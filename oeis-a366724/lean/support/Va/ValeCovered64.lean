import ValeJoin64p1
import ValeJoin64p0
import ValeJoin64p2
import ValeJoin64n1
import ValeJoin64p3
import ValeJoin64n2
import ValeJoin64p4
import ValeJoin64n3
import ValeJoin64p5
import ValeJoin64n4
import ValeJoin64p6
import ValeJoin64n5
import ValeJoin64p7
import ValeJoin64n6
import ValeJoin64p8
import ValeJoin64n7
import ValeJoin64p9
import ValeJoin64n8
import ValeJoin64n9
namespace A366724.Vale

set_option maxHeartbeats 1500000 in
theorem reviewed64 : Covered 64 23517600 (tested 64) :=
  covered (m:=9) (by decide) (by decide) (paste (l:=(-9)) (n:=9) (r₀:=0) (m:=10) (j:=19)
      (paste (l:=(-9)) (n:=4) (r₀:=(-5)) (m:=5) (j:=9)
      (paste (l:=(-9)) (n:=2) (r₀:=(-7)) (m:=2) (j:=4)
      (paste (l:=(-9)) (n:=1) (r₀:=(-8)) (m:=1) (j:=2)
      rowset64n9
      rowset64n8 (by decide) (by decide))
      (paste (l:=(-7)) (n:=1) (r₀:=(-6)) (m:=1) (j:=2)
      rowset64n7
      rowset64n6 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-5)) (n:=2) (r₀:=(-3)) (m:=3) (j:=5)
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset64n5
      rowset64n4 (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset64n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset64n2
      rowset64n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=5) (r₀:=5) (m:=5) (j:=10)
      (paste (l:=0) (n:=2) (r₀:=2) (m:=3) (j:=5)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      rowset64p0
      rowset64p1 (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=2) (j:=3)
      rowset64p2
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset64p3
      rowset64p4 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=5) (n:=2) (r₀:=7) (m:=3) (j:=5)
      (paste (l:=5) (n:=1) (r₀:=6) (m:=1) (j:=2)
      rowset64p5
      rowset64p6 (by decide) (by decide))
      (paste (l:=7) (n:=1) (r₀:=8) (m:=2) (j:=3)
      rowset64p7
      (paste (l:=8) (n:=1) (r₀:=9) (m:=1) (j:=2)
      rowset64p8
      rowset64p9 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Vale
#print axioms A366724.Vale.reviewed64
