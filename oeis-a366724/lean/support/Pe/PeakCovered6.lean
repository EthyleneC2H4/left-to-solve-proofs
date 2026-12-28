import PeakJoin6p1
import PeakJoin6p0
import PeakJoin6p2
import PeakJoin6n1
import PeakJoin6p3
import PeakJoin6n2
import PeakJoin6p4
import PeakJoin6n3
import PeakJoin6p5
import PeakJoin6n4
import PeakJoin6n5
namespace A366724.Peak

set_option maxHeartbeats 1500000 in
theorem reviewed6 : Covered 6 15162300 (tested 6) :=
  covered (m:=5) (by decide) (by decide) (paste (l:=(-5)) (n:=5) (r₀:=0) (m:=6) (j:=11)
      (paste (l:=(-5)) (n:=2) (r₀:=(-3)) (m:=3) (j:=5)
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset6n5
      rowset6n4 (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset6n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset6n2
      rowset6n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=3) (r₀:=3) (m:=3) (j:=6)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      rowset6p0
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      rowset6p1
      rowset6p2 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=1) (r₀:=4) (m:=2) (j:=3)
      rowset6p3
      (paste (l:=4) (n:=1) (r₀:=5) (m:=1) (j:=2)
      rowset6p4
      rowset6p5 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.reviewed6
