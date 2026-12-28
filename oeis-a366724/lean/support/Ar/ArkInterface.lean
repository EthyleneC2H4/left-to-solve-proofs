import FrontEntry
import ArkTranslate

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

/-- With at most two prime divisors in the date difference, only the two-to-one ray remains. -/
def UniqueRatio (a m d : ℕ) : Prop :=
  ∀ p q i j : ℕ, p.Prime → q.Prime → Secant.total a m d ∣ p^i*q^j → d=m

theorem only_two (z : Ark.Exhausted) {a m d : ℕ} (h : Hit a m d) :
    d ≠ 2*m ∧ UniqueRatio a m d := by
  have k := Ray.no_three h (Ark.obstruction z)
  exact ⟨k,fun p q i j hp hq w ↦ (Pair.two_primes h hp hq w).resolve_right k⟩

def Focused (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  d ≠ 2*m → UniqueRatio a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem focus (z : Ark.Exhausted) (C : ℕ → ℕ) : Tight C ↔ Focused C := by
  constructor
  · intro h a m d ha hm hd _ _ e r i
    exact h a m d ha hm hd e r i
  intro t a m d ha hm hd e r i Y L s b w
  have v := to_ray ha hm (by omega) w
  obtain ⟨l,f⟩ := only_two z v
  exact t a m d ha hm hd l f e r i s b w

theorem move (z : Ark.Exhausted) : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ Focused C ∧ Late) := by
  obtain ⟨C,u,e⟩ := every_order
  exact ⟨C,u,e.trans (and_congr_right fun _ ↦ and_congr (focus z C) Iff.rfl)⟩

end A366724.Dec26
#print axioms A366724.Dec26.move
