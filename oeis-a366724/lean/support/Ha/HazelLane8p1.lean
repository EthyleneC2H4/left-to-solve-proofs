import HazelLane8p1J0
import HazelLane8p1J1
import HazelLane8p1J2
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset8p1 (X : Verdict) (v : ∀ y ∈ hit8p1, X y.1 y.2.1 y.2.2) : Strip 19920000 8 1 1 X :=
  of_pane (stitch (l:=(-1661)) (n:=1589) (r₀:=(-72)) (m:=1734) (j:=3323)
      (span8p1j0 X v)
      (stitch (l:=(-72)) (n:=1232) (r₀:=1160) (m:=502) (j:=1734)
      (span8p1j1 X v)
      (span8p1j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset8p1
