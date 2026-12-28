import ValeJoin256p1
import ValeJoin256p0
import ValeJoin256p2
import ValeJoin256n1
import ValeJoin256p3
import ValeJoin256n2
import ValeJoin256p4
import ValeJoin256n3
import ValeJoin256p5
import ValeJoin256n4
import ValeJoin256p6
import ValeJoin256n5
import ValeJoin256n6
namespace A366724.Vale

set_option maxHeartbeats 1500000 in
theorem reviewed256 : Covered 256 59260500 (tested 256) :=
  covered (m:=6) (by decide) (by decide) (paste (l:=(-6)) (n:=6) (r₀:=0) (m:=7) (j:=13)
      (paste (l:=(-6)) (n:=3) (r₀:=(-3)) (m:=3) (j:=6)
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=2) (j:=3)
      rowset256n6
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset256n5
      rowset256n4 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset256n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset256n2
      rowset256n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=3) (r₀:=3) (m:=4) (j:=7)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      rowset256p0
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      rowset256p1
      rowset256p2 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=2) (r₀:=5) (m:=2) (j:=4)
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset256p3
      rowset256p4 (by decide) (by decide))
      (paste (l:=5) (n:=1) (r₀:=6) (m:=1) (j:=2)
      rowset256p5
      rowset256p6 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Vale
#print axioms A366724.Vale.reviewed256
