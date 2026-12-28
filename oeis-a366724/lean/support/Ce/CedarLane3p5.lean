import CedarLane3p5J0
import CedarLane3p5J1
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p5 (X : Verdict) (v : ∀ y ∈ hit3p5, X y.1 y.2.1 y.2.2) : Strip 32511000 3 5 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=1364) (r₀:=9) (m:=1347) (j:=2711)
      (span3p5j0 X v)
      (span3p5j1 X v) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p5
