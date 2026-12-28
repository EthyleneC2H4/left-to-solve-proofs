import HazelLane48p0J0
import HazelLane48p0J1
import HazelLane48p0J2
import HazelLane48p0J3
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset48p0 (X : Verdict) (v : ∀ y ∈ hit48p0, X y.1 y.2.1 y.2.2) : Strip 65770000 48 0 1 X :=
  of_pane (stitch (l:=(-5481)) (n:=5701) (r₀:=220) (m:=5262) (j:=10963)
      (stitch (l:=(-5481)) (n:=3232) (r₀:=(-2249)) (m:=2469) (j:=5701)
      (span48p0j0 X v)
      (span48p0j1 X v) (by decide) (by decide))
      (stitch (l:=220) (n:=2464) (r₀:=2684) (m:=2798) (j:=5262)
      (span48p0j2 X v)
      (span48p0j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset48p0
