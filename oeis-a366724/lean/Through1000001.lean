import DeepPrefix
import DeepWhole
import SpanComplete

namespace A366724
namespace Deep
set_option maxHeartbeats 1800000 in
theorem up1000000 : Safe 50001 791269 := complete
end Deep
namespace Beam
set_option maxHeartbeats 1800000 in
theorem up1000000 : Ready 1 57143 := complete
end Beam

namespace Through1000001
open Local

theorem verified : safe (start 1000001) :=
  Deep.horizon Deep.up1000000 Beam.up1000000 (n:=1000000) (by decide) (by decide)
    (by decide) (by decide)

theorem formula {n : ℕ} (hn : 1 < n) (hi : n ≤ 1000001) :
    24*(OMA.S_oeis_a366724.firstIdx n:ℤ) =
      ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) :=
  Local.horizon hn hi verified

theorem endpoint : OMA.S_oeis_a366724.firstIdx 1000001 = 41666916666625002750000 := by
  have q := formula (by decide : 1 < 1000001) le_rfl
  norm_num at q
  omega

theorem follows {i : ℕ} (hi : i < 41666916666625002750000) : Local.pos (OMA.S_oeis_a366724.a (i+1)) i := by
  have e := start_agree (by decide : 2 ≤ 1000001)
  norm_num [Quartic.P] at e
  exact actual verified (by omega)

end Through1000001
end A366724
#check @A366724.Through1000001.formula
#check @A366724.Through1000001.endpoint
#print axioms A366724.Through1000001.verified
#print axioms A366724.Through1000001.formula
#print axioms A366724.Through1000001.endpoint
#print axioms A366724.Through1000001.follows
