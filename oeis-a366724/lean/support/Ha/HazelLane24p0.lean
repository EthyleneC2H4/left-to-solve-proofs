import HazelLane24p0J0
import HazelLane24p0J1
import HazelLane24p0J2
import HazelLane24p0J3
import HazelLane24p0J4
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset24p0 (X : Verdict) (v : ∀ y ∈ hit24p0, X y.1 y.2.1 y.2.2) : Strip 41430000 24 0 1 X :=
  of_pane (stitch (l:=(-3453)) (n:=2948) (r₀:=(-505)) (m:=3959) (j:=6907)
      (stitch (l:=(-3453)) (n:=1716) (r₀:=(-1737)) (m:=1232) (j:=2948)
      (span24p0j0 X v)
      (span24p0j1 X v) (by decide) (by decide))
      (stitch (l:=(-505)) (n:=1232) (r₀:=727) (m:=2727) (j:=3959)
      (span24p0j2 X v)
      (stitch (l:=727) (n:=1232) (r₀:=1959) (m:=1495) (j:=2727)
      (span24p0j3 X v)
      (span24p0j4 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset24p0
