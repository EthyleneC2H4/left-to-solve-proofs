import EndsLink
import EndsFull

namespace A366724.Through50001
open Local LastFour

theorem checked : Safe 1 5001 := fullCheck

theorem verified : safe (start 50001) :=
  LastFour.horizon checked (by decide) (by decide)

theorem formula {n : ℕ} (hn : 1 < n) (hi : n ≤ 50001) :
    24*(OMA.S_oeis_a366724.firstIdx n:ℤ) =
      ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) :=
  original checked (by decide) (by decide) hn hi

theorem endpoint : OMA.S_oeis_a366724.firstIdx 50001 = 260447916562637500 := by
  have q := formula (by decide : 1 < 50001) le_rfl
  norm_num at q
  omega

theorem follows {i : ℕ} (hi : i < 260447916562637500) : Local.pos (OMA.S_oeis_a366724.a (i+1)) i := by
  have e := start_agree (by decide : 2 ≤ 50001)
  norm_num [Quartic.P] at e
  exact actual verified (by omega)

end A366724.Through50001
#check @A366724.Through50001.formula
#check @A366724.Through50001.endpoint
#print axioms A366724.Through50001.verified
#print axioms A366724.Through50001.formula
#print axioms A366724.Through50001.endpoint
#print axioms A366724.Through50001.follows
