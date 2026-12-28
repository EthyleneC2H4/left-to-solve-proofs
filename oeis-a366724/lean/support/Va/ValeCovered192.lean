import ValeJoin192p1
import ValeJoin192p0
import ValeJoin192p2
import ValeJoin192n1
import ValeJoin192p3
import ValeJoin192n2
import ValeJoin192p4
import ValeJoin192n3
import ValeJoin192p5
import ValeJoin192n4
import ValeJoin192p6
import ValeJoin192n5
import ValeJoin192n6
namespace A366724.Vale

set_option maxHeartbeats 1500000 in
theorem reviewed192 : Covered 192 48918500 (tested 192) :=
  covered (m:=6) (by decide) (by decide) (paste (l:=(-6)) (n:=6) (r₀:=0) (m:=7) (j:=13)
      (paste (l:=(-6)) (n:=3) (r₀:=(-3)) (m:=3) (j:=6)
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=2) (j:=3)
      rowset192n6
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset192n5
      rowset192n4 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset192n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset192n2
      rowset192n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=3) (r₀:=3) (m:=4) (j:=7)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      rowset192p0
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      rowset192p1
      rowset192p2 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=2) (r₀:=5) (m:=2) (j:=4)
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset192p3
      rowset192p4 (by decide) (by decide))
      (paste (l:=5) (n:=1) (r₀:=6) (m:=1) (j:=2)
      rowset192p5
      rowset192p6 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Vale
#print axioms A366724.Vale.reviewed192
