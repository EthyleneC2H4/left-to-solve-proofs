import PeakJoin3p1
import PeakJoin3p0
import PeakJoin3p2
import PeakJoin3n1
import PeakJoin3p3
import PeakJoin3n2
import PeakJoin3p4
import PeakJoin3n3
import PeakJoin3p5
import PeakJoin3n4
import PeakJoin3p6
import PeakJoin3n5
import PeakJoin3n6
namespace A366724.Peak

set_option maxHeartbeats 1500000 in
theorem reviewed3 : Covered 3 9551700 (tested 3) :=
  covered (m:=6) (by decide) (by decide) (paste (l:=(-6)) (n:=6) (r₀:=0) (m:=7) (j:=13)
      (paste (l:=(-6)) (n:=3) (r₀:=(-3)) (m:=3) (j:=6)
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=2) (j:=3)
      rowset3n6
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset3n5
      rowset3n4 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset3n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset3n2
      rowset3n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=3) (r₀:=3) (m:=4) (j:=7)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      rowset3p0
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      rowset3p1
      rowset3p2 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=3) (n:=2) (r₀:=5) (m:=2) (j:=4)
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset3p3
      rowset3p4 (by decide) (by decide))
      (paste (l:=5) (n:=1) (r₀:=6) (m:=1) (j:=2)
      rowset3p5
      rowset3p6 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.reviewed3
