import HazelLane24p1J0
import HazelLane24p1J1
import HazelLane24p1J2
import HazelLane24p1J3
import HazelLane24p1J4
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset24p1 (X : Verdict) (v : ∀ y ∈ hit24p1, X y.1 y.2.1 y.2.2) : Strip 41430000 24 1 1 X :=
  of_pane (stitch (l:=(-3453)) (n:=3332) (r₀:=(-121)) (m:=3575) (j:=6907)
      (stitch (l:=(-3453)) (n:=2100) (r₀:=(-1353)) (m:=1232) (j:=3332)
      (span24p1j0 X v)
      (span24p1j1 X v) (by decide) (by decide))
      (stitch (l:=(-121)) (n:=1232) (r₀:=1111) (m:=2343) (j:=3575)
      (span24p1j2 X v)
      (stitch (l:=1111) (n:=1232) (r₀:=2343) (m:=1111) (j:=2343)
      (span24p1j3 X v)
      (span24p1j4 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset24p1
