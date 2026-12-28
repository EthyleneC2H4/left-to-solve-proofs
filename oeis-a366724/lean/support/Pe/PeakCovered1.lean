import PeakJoin1p1
import PeakJoin1p0
import PeakJoin1p2
import PeakJoin1n1
import PeakJoin1p3
import PeakJoin1n2
import PeakJoin1p4
import PeakJoin1n3
import PeakJoin1p5
import PeakJoin1n4
import PeakJoin1p6
import PeakJoin1n5
import PeakJoin1p7
import PeakJoin1n6
import PeakJoin1p8
import PeakJoin1n7
import PeakJoin1p9
import PeakJoin1n8
import PeakJoin1p10
import PeakJoin1n9
import PeakJoin1n10
namespace A366724.Peak

set_option maxHeartbeats 1500000 in
theorem reviewed1 : Covered 1 4592000 (tested 1) :=
  covered (m:=10) (by decide) (by decide) (paste (l:=(-10)) (n:=10) (r₀:=0) (m:=11) (j:=21)
      (paste (l:=(-10)) (n:=5) (r₀:=(-5)) (m:=5) (j:=10)
      (paste (l:=(-10)) (n:=2) (r₀:=(-8)) (m:=3) (j:=5)
      (paste (l:=(-10)) (n:=1) (r₀:=(-9)) (m:=1) (j:=2)
      rowset1n10
      rowset1n9 (by decide) (by decide))
      (paste (l:=(-8)) (n:=1) (r₀:=(-7)) (m:=2) (j:=3)
      rowset1n8
      (paste (l:=(-7)) (n:=1) (r₀:=(-6)) (m:=1) (j:=2)
      rowset1n7
      rowset1n6 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-5)) (n:=2) (r₀:=(-3)) (m:=3) (j:=5)
      (paste (l:=(-5)) (n:=1) (r₀:=(-4)) (m:=1) (j:=2)
      rowset1n5
      rowset1n4 (by decide) (by decide))
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      rowset1n3
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset1n2
      rowset1n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=5) (r₀:=5) (m:=6) (j:=11)
      (paste (l:=0) (n:=2) (r₀:=2) (m:=3) (j:=5)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      rowset1p0
      rowset1p1 (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=2) (j:=3)
      rowset1p2
      (paste (l:=3) (n:=1) (r₀:=4) (m:=1) (j:=2)
      rowset1p3
      rowset1p4 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=5) (n:=3) (r₀:=8) (m:=3) (j:=6)
      (paste (l:=5) (n:=1) (r₀:=6) (m:=2) (j:=3)
      rowset1p5
      (paste (l:=6) (n:=1) (r₀:=7) (m:=1) (j:=2)
      rowset1p6
      rowset1p7 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=8) (n:=1) (r₀:=9) (m:=2) (j:=3)
      rowset1p8
      (paste (l:=9) (n:=1) (r₀:=10) (m:=1) (j:=2)
      rowset1p9
      rowset1p10 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.reviewed1
