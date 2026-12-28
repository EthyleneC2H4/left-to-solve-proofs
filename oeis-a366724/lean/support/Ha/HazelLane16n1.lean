import HazelLane16n1J0
import HazelLane16n1J1
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset16n1 (X : Verdict) (v : ∀ y ∈ hit16n1, X y.1 y.2.1 y.2.2) : Strip 31620000 16 (-1) 1 X :=
  of_pane (stitch (l:=(-2636)) (n:=2995) (r₀:=359) (m:=2278) (j:=5273)
      (span16n1j0 X v)
      (span16n1j1 X v) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset16n1
