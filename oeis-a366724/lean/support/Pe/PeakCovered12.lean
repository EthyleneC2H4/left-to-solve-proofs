import PeakJoin12p1
import PeakJoin12p0
import PeakJoin12p2
import PeakJoin12n1
import PeakJoin12p3
import PeakJoin12n2
import PeakJoin12p4
import PeakJoin12n3
import PeakJoin12n4
namespace A366724.Peak

set_option maxHeartbeats 1500000 in
theorem reviewed12 : Covered 12 24068700 (tested 12) :=
  covered (m:=4) (by decide) (by decide) (paste (l:=(-4)) (n:=4) (r₀:=0) (m:=5) (j:=9)
      (paste (l:=(-4)) (n:=2) (r₀:=(-2)) (m:=2) (j:=4)
      (paste (l:=(-4)) (n:=1) (r₀:=(-3)) (m:=1) (j:=2)
      rowset12n4
      rowset12n3 (by decide) (by decide))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset12n2
      rowset12n1 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=2) (r₀:=2) (m:=3) (j:=5)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      rowset12p0
      rowset12p1 (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=2) (j:=3)
      rowset12p2
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset12p3
      rowset12p4 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.reviewed12
