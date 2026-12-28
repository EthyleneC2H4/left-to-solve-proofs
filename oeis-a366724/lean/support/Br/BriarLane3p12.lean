import BriarLane3p12J0
import BriarLane3p12J1
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p12 (X : Verdict) (v : ∀ y ∈ hit3p12, X y.1 y.2.1 y.2.2) : Strip 17350000 3 12 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=3919) (r₀:=764) (m:=2392) (j:=6311)
      (span3p12j0 X v)
      (span3p12j1 X v) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3p12
