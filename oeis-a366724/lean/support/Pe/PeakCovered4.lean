import PeakJoin4p1
import PeakJoin4p0
import PeakJoin4p2
import PeakJoin4n1
import PeakJoin4p3
import PeakJoin4n2
import PeakJoin4p4
import PeakJoin4n3
import PeakJoin4p5
import PeakJoin4n4
import PeakJoin4p6
import PeakJoin4n5
import PeakJoin4n6
namespace A366724.Peak

set_option maxHeartbeats 1500000 in
theorem reviewed4 : Covered 4 11571000 (tested 4) :=
  covered (m:=6) (by decide) (by decide) (paste (l:=(-6)) (n:=6) (r₀:=0) (m:=7) (j:=13)
      (paste (l:=(-6)) (n:=3) (r₀:=(-3)) (m:=3) (j:=6)
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=2) (j:=3)
      rowset4n6
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset4n5
      rowset4n4 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset4n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset4n2
      rowset4n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=3) (r₀:=3) (m:=4) (j:=7)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      rowset4p0
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      rowset4p1
      rowset4p2 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=2) (r₀:=5) (m:=2) (j:=4)
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset4p3
      rowset4p4 (by decide) (by decide))
      (paste (l:=5) (n:=1) (r₀:=6) (m:=1) (j:=2)
      rowset4p5
      rowset4p6 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.reviewed4
