import BriarLane3n4J0
import BriarLane3n4J1
import BriarLane3n4J2
import BriarLane3n4J3
import BriarLane3n4J4
import BriarLane3n4J5
import BriarLane3n4J6
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n4 (X : Verdict) (v : ∀ y ∈ hit3n4, X y.1 y.2.1 y.2.2) : Strip 17350000 3 (-4) 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=3833) (r₀:=678) (m:=2478) (j:=6311)
      (stitch (l:=(-3155)) (n:=2545) (r₀:=(-610)) (m:=1288) (j:=3833)
      (span3n4j0 X v)
      (stitch (l:=(-610)) (n:=644) (r₀:=34) (m:=644) (j:=1288)
      (span3n4j1 X v)
      (span3n4j2 X v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=678) (n:=1288) (r₀:=1966) (m:=1190) (j:=2478)
      (stitch (l:=678) (n:=644) (r₀:=1322) (m:=644) (j:=1288)
      (span3n4j3 X v)
      (span3n4j4 X v) (by decide) (by decide))
      (stitch (l:=1966) (n:=644) (r₀:=2610) (m:=546) (j:=1190)
      (span3n4j5 X v)
      (span3n4j6 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3n4
