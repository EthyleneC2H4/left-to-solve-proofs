import BriarLane3n2J0
import BriarLane3n2J1
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n2 (X : Verdict) (v : ∀ y ∈ hit3n2, X y.1 y.2.1 y.2.2) : Strip 17350000 3 (-2) 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=4286) (r₀:=1131) (m:=2025) (j:=6311)
      (span3n2j0 X v)
      (span3n2j1 X v) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3n2
