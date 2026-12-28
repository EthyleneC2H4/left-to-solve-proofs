import StoneEntry
import FixedFinal

namespace A366724.Ordered
open Contact Dec26 Quartic

def rest (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  1000000 < m+d+m → Atlas.factors a m d → Sun.improved a m d →
  d ≠ 2*m → d ≠ 4*m → Stone.Conditions a m d →
  (m ∣ m+d → (m+d=2*m ∨ m+d=4*m) ∧ 10^(10^308:ℕ) < m) → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem combine (C : ℕ → ℕ) : Stone.rest C ↔ rest C := by
  constructor
  · intro h a m d ha hm hd r u v z w l _
    exact h a m d ha hm hd r u v z w l
  intro h a m d ha hm hd r u v z w t p f b e x i o Y L k l y
  have q := to_ray ha hm (by omega) y
  exact h a m d ha hm hd r u v z w t (Fixed.integral q) p f b e x i o k l y

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ rest C ∧ Sun.paths) := by
  obtain ⟨C,p,e⟩ := Stone.mother
  exact ⟨C,p,e.trans (and_congr_right fun _ ↦ and_congr (combine C) Iff.rfl)⟩

end A366724.Ordered
#check @A366724.Ordered.mother
#print axioms A366724.Ordered.mother
