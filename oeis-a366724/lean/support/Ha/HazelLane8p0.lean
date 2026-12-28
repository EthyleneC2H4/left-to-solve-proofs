import HazelLane8p0J0
import HazelLane8p0J1
import HazelLane8p0J2
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset8p0 (X : Verdict) (v : ∀ y ∈ hit8p0, X y.1 y.2.1 y.2.2) : Strip 19920000 8 0 1 X :=
  of_pane (stitch (l:=(-1661)) (n:=1461) (r₀:=(-200)) (m:=1862) (j:=3323)
      (span8p0j0 X v)
      (stitch (l:=(-200)) (n:=1232) (r₀:=1032) (m:=630) (j:=1862)
      (span8p0j1 X v)
      (span8p0j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset8p0
