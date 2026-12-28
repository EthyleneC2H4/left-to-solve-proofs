import BriarLane3p4J0
import BriarLane3p4J1
import BriarLane3p4J2
import BriarLane3p4J3
import BriarLane3p4J4
import BriarLane3p4J5
import BriarLane3p4J6
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p4 (X : Verdict) (v : ∀ y ∈ hit3p4, X y.1 y.2.1 y.2.2) : Strip 17350000 3 4 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=3071) (r₀:=(-84)) (m:=3240) (j:=6311)
      (stitch (l:=(-3155)) (n:=1783) (r₀:=(-1372)) (m:=1288) (j:=3071)
      (span3p4j0 X v)
      (stitch (l:=(-1372)) (n:=644) (r₀:=(-728)) (m:=644) (j:=1288)
      (span3p4j1 X v)
      (span3p4j2 X v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-84)) (n:=1288) (r₀:=1204) (m:=1952) (j:=3240)
      (stitch (l:=(-84)) (n:=644) (r₀:=560) (m:=644) (j:=1288)
      (span3p4j3 X v)
      (span3p4j4 X v) (by decide) (by decide))
      (stitch (l:=1204) (n:=644) (r₀:=1848) (m:=1308) (j:=1952)
      (span3p4j5 X v)
      (span3p4j6 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3p4
