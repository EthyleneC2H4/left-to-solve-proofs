import MeasureProject
import BayPublic

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

theorem rank_two (R : W.Point) :
    ∃! k : ℤ × ℤ, R=k.1 • A+k.2 • B := unique examined R

theorem plane_bound {x m : ℤ} (h : plane x m=0) (s : 6 ≤ m) (u : m ≤ 10^5086) :
    ∃ i j : ℤ, |i| < 1024 ∧ |j| < 1024 ∧ coord (word i j)=ratio x m := by
  have w : 254000*(10:ℤ)^5086 ≤ limit 9 := by decide +kernel
  exact word_for examined h s ((mul_le_mul_of_nonneg_left u (by decide : (0:ℤ) ≤ 254000)).trans w)

end
end A366724.Bay.MW
#check @A366724.Bay.MW.rank_two
#check @A366724.Bay.MW.plane_bound
#print axioms A366724.Bay.MW.rank_two
#print axioms A366724.Bay.MW.plane_bound
