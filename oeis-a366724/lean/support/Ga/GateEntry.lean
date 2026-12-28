import GateStage
import MeasureDone
namespace A366724.Bay
open Contact Secant

theorem two_large {a b c k p q i j : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) (w : k ∣ p^i*q^j) :
    b-a=2*(c-b) ∧ 50000 < p ∧ 50000 < q ∧ 50000 < c-b ∧ 9*(c-b) ≤ 2*a ∧
    57*(c-b)^4 < k ∧ (k%5=2 ∨ k%5=3) ∧ ∀ y : ℕ, k ≠ y^2 :=
  outcomes examined ha ab bc l r hp hq w

end A366724.Bay

namespace A366724.Dec26
theorem screened : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ Screened C ∧ Late) := by
  obtain ⟨C,u,e⟩ := after_three
  exact ⟨C,u,e.trans (and_congr_right fun _ ↦ and_congr (refine_ratio Bay.examined C) Iff.rfl)⟩

end A366724.Dec26
#check @A366724.Bay.integral
#check @A366724.Bay.two_large
#check @A366724.Dec26.screened
#print axioms A366724.Bay.integral
#print axioms A366724.Bay.three_link
#print axioms A366724.Bay.two_large
#print axioms A366724.Dec26.screened
