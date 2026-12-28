import ValeJoin768p1
import ValeJoin768p0
import ValeJoin768p2
import ValeJoin768n1
import ValeJoin768p3
import ValeJoin768n2
import ValeJoin768p4
import ValeJoin768n3
import ValeJoin768n4
namespace A366724.Vale

set_option maxHeartbeats 1500000 in
theorem reviewed768 : Covered 768 123266800 (tested 768) :=
  covered (m:=4) (by decide) (by decide) (paste (l:=(-4)) (n:=4) (r₀:=0) (m:=5) (j:=9)
      (paste (l:=(-4)) (n:=2) (r₀:=(-2)) (m:=2) (j:=4)
      (paste (l:=(-4)) (n:=1) (r₀:=(-3)) (m:=1) (j:=2)
      rowset768n4
      rowset768n3 (by decide) (by decide))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset768n2
      rowset768n1 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=2) (r₀:=2) (m:=3) (j:=5)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      rowset768p0
      rowset768p1 (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=2) (j:=3)
      rowset768p2
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset768p3
      rowset768p4 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Vale
#print axioms A366724.Vale.reviewed768
