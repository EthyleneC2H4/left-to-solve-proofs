import HazelLane16p0J0
import HazelLane16p0J1
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset16p0 (X : Verdict) (v : ∀ y ∈ hit16p0, X y.1 y.2.1 y.2.2) : Strip 31620000 16 0 1 X :=
  of_pane (stitch (l:=(-2636)) (n:=2835) (r₀:=199) (m:=2438) (j:=5273)
      (span16p0j0 X v)
      (span16p0j1 X v) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset16p0
