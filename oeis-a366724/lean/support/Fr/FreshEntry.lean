import CycleEntry
import FreshDates
import FreshTriple

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic Secant

def Supports (a m d : ℕ) : Prop :=
  common m d*pack m d*Z a m d ∣ 48*total a m d ∧
  (Squarefree (total a m d) →
     Fresh.Four a m d ∧ Fresh.Pattern a (a+(m+d)) (a+(m+d)+m) (total a m d)) ∧
  ∀ p q r w : ℕ, p.Prime → q.Prime → r.Prime →
    p ≠ q → p ≠ r → q ≠ r → 0 < w → total a m d ∣ p*q*r*w →
    10*(m+d) < 1272*w ∧ 394 ≤ w

theorem supplement {a m d : ℕ} (e : Hit a m d) : Supports a m d := by
  refine ⟨Fresh.product e,Fresh.strong e,?_⟩
  intro p q r w hp hq hr pq pr qr h s
  exact ⟨Fresh.linear e hp hq hr pq pr qr h s,Fresh.weight e hp hq hr pq pr qr h s⟩

def AfterSupport (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  d ≠ 2*m → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem add_support (C : ℕ → ℕ) : AfterPowers C ↔ AfterSupport C := by
  constructor
  · intro h a m d ha hm hd n u z g _ e r i
    exact h a m d ha hm hd n u z g e r i
  intro t a m d ha hm hd n u z g e r i Y L s b w
  have f := to_ray ha hm (by omega) w
  exact t a m d ha hm hd n u z g (supplement f) e r i s b w

theorem after_support : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ AfterSupport C ∧ Late) := by
  obtain ⟨C,g,e⟩ := after_powers
  exact ⟨C,g,e.trans (and_congr_right fun _ ↦ and_congr (add_support C) Iff.rfl)⟩

end A366724.Dec26
#check @A366724.Dec26.after_support
#print axioms A366724.Dec26.after_support
