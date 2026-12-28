import ArkResult
import ArkInterface

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Secant

theorem date_two {a b c k p q i j : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ)) (hp : p.Prime) (hq : q.Prime)
    (w : k ∣ p^i*q^j) : b-a=2*(c-b) := by
  have f : Moving.P a+Moving.P c=2*Moving.P b := by
    change Q a+Q c=2*Q b
    linarith only [l,r]
  exact (Pair.two_in_dates ha ab bc l r hp hq w).resolve_right (Ark.all_indices ab bc f)

theorem after_three : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ Focused C ∧ Late) :=
  move Ark.check_all

end A366724.Dec26
#check @A366724.Dec26.date_two
#check @A366724.Dec26.after_three
#print axioms A366724.Dec26.date_two
#print axioms A366724.Dec26.after_three
