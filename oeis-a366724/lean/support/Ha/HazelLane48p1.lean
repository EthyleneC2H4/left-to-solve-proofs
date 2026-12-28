import HazelLane48p1J0
import HazelLane48p1J1
import HazelLane48p1J2
import HazelLane48p1J3
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset48p1 (X : Verdict) (v : ∀ y ∈ hit48p1, X y.1 y.2.1 y.2.2) : Strip 65770000 48 1 1 X :=
  of_pane (stitch (l:=(-5481)) (n:=6464) (r₀:=983) (m:=4499) (j:=10963)
      (stitch (l:=(-5481)) (n:=4000) (r₀:=(-1481)) (m:=2464) (j:=6464)
      (span48p1j0 X v)
      (span48p1j1 X v) (by decide) (by decide))
      (stitch (l:=983) (n:=2464) (r₀:=3447) (m:=2035) (j:=4499)
      (span48p1j2 X v)
      (span48p1j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset48p1
