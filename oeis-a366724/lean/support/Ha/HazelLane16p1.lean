import HazelLane16p1J0
import HazelLane16p1J1
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset16p1 (X : Verdict) (v : ∀ y ∈ hit16p1, X y.1 y.2.1 y.2.2) : Strip 31620000 16 1 1 X :=
  of_pane (stitch (l:=(-2636)) (n:=3091) (r₀:=455) (m:=2182) (j:=5273)
      (span16p1j0 X v)
      (span16p1j1 X v) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset16p1
