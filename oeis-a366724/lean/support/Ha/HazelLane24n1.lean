import HazelLane24n1J0
import HazelLane24n1J1
import HazelLane24n1J2
import HazelLane24n1J3
import HazelLane24n1J4
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset24n1 (X : Verdict) (v : ∀ y ∈ hit24n1, X y.1 y.2.1 y.2.2) : Strip 41430000 24 (-1) 1 X :=
  of_pane (stitch (l:=(-3453)) (n:=3341) (r₀:=(-112)) (m:=3566) (j:=6907)
      (stitch (l:=(-3453)) (n:=2109) (r₀:=(-1344)) (m:=1232) (j:=3341)
      (span24n1j0 X v)
      (span24n1j1 X v) (by decide) (by decide))
      (stitch (l:=(-112)) (n:=1232) (r₀:=1120) (m:=2334) (j:=3566)
      (span24n1j2 X v)
      (stitch (l:=1120) (n:=1232) (r₀:=2352) (m:=1102) (j:=2334)
      (span24n1j3 X v)
      (span24n1j4 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset24n1
