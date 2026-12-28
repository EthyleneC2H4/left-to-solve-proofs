import HazelLane8p2J0
import HazelLane8p2J1
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset8p2 (X : Verdict) (v : ∀ y ∈ hit8p2, X y.1 y.2.1 y.2.2) : Strip 19920000 8 2 1 X :=
  of_pane (stitch (l:=(-1661)) (n:=1717) (r₀:=56) (m:=1606) (j:=3323)
      (span8p2j0 X v)
      (span8p2j1 X v) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset8p2
