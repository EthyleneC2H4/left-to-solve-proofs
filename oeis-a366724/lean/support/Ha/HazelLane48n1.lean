import HazelLane48n1J0
import HazelLane48n1J1
import HazelLane48n1J2
import HazelLane48n1J3
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset48n1 (X : Verdict) (v : ∀ y ∈ hit48n1, X y.1 y.2.1 y.2.2) : Strip 65770000 48 (-1) 1 X :=
  of_pane (stitch (l:=(-5481)) (n:=6944) (r₀:=1463) (m:=4019) (j:=10963)
      (stitch (l:=(-5481)) (n:=4480) (r₀:=(-1001)) (m:=2464) (j:=6944)
      (span48n1j0 X v)
      (span48n1j1 X v) (by decide) (by decide))
      (stitch (l:=1463) (n:=2464) (r₀:=3927) (m:=1555) (j:=4019)
      (span48n1j2 X v)
      (span48n1j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset48n1
