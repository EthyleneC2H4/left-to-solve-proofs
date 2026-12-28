import PeakJoin2p1
import PeakJoin2p0
import PeakJoin2p2
import PeakJoin2n1
import PeakJoin2p3
import PeakJoin2n2
import PeakJoin2p4
import PeakJoin2n3
import PeakJoin2p5
import PeakJoin2n4
import PeakJoin2p6
import PeakJoin2n5
import PeakJoin2p7
import PeakJoin2n6
import PeakJoin2p8
import PeakJoin2n7
import PeakJoin2n8
namespace A366724.Peak

set_option maxHeartbeats 1500000 in
theorem reviewed2 : Covered 2 7289300 (tested 2) :=
  covered (m:=8) (by decide) (by decide) (paste (l:=(-8)) (n:=8) (r₀:=0) (m:=9) (j:=17)
      (paste (l:=(-8)) (n:=4) (r₀:=(-4)) (m:=4) (j:=8)
      (paste (l:=(-8)) (n:=2) (r₀:=(-6)) (m:=2) (j:=4)
      (paste (l:=(-8)) (n:=1) (r₀:=(-7)) (m:=1) (j:=2)
      rowset2n8
      rowset2n7 (by decide) (by decide))
      (paste (l:=(-6)) (n:=1) (r₀:=(-5)) (m:=1) (j:=2)
      rowset2n6
      rowset2n5 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=(-4)) (n:=2) (r₀:=(-2)) (m:=2) (j:=4)
      (paste (l:=(-4)) (n:=1) (r₀:=(-3)) (m:=1) (j:=2)
      rowset2n4
      rowset2n3 (by decide) (by decide))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      rowset2n2
      rowset2n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=4) (r₀:=4) (m:=5) (j:=9)
      (paste (l:=0) (n:=2) (r₀:=2) (m:=2) (j:=4)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      rowset2p0
      rowset2p1 (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=1) (j:=2)
      rowset2p2
      rowset2p3 (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=4) (n:=2) (r₀:=6) (m:=3) (j:=5)
      (paste (l:=4) (n:=1) (r₀:=5) (m:=1) (j:=2)
      rowset2p4
      rowset2p5 (by decide) (by decide))
      (paste (l:=6) (n:=1) (r₀:=7) (m:=2) (j:=3)
      rowset2p6
      (paste (l:=7) (n:=1) (r₀:=8) (m:=1) (j:=2)
      rowset2p7
      rowset2p8 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Peak
#print axioms A366724.Peak.reviewed2
