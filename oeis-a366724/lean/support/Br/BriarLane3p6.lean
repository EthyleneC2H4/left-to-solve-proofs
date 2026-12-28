import BriarLane3p6J0
import BriarLane3p6J1
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p6 (X : Verdict) (v : ∀ y ∈ hit3p6, X y.1 y.2.1 y.2.2) : Strip 17350000 3 6 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=3526) (r₀:=371) (m:=2785) (j:=6311)
      (span3p6j0 X v)
      (span3p6j1 X v) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3p6
