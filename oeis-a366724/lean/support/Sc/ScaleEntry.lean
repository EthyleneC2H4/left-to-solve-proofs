import ScaleHit
namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

def LargeRatio (a m d : ℕ) : Prop :=
  d=m → 10^2009769 < m ∧ 9*m ≤ 2*a ∧ 57*10^8039076 < Secant.total a m d

def DeepRatio (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  d ≠ 2*m → PowerRestrictions a m d → LargeRatio a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem exact_ratio (C : ℕ → ℕ) : Screened C ↔ DeepRatio C := by
  constructor
  · intro h a m d ha hm hd n u _ e r i
    exact h a m d ha hm hd n u e r i
  intro t a m d ha hm hd n u e r i Y L s b w
  have v := to_ray ha hm (by omega) w
  exact t a m d ha hm hd n u (by rintro rfl;exact Bay.if_two v) e r i s b w

theorem after_rank : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ DeepRatio C ∧ Late) := by
  obtain ⟨C,g,e⟩ := screened
  exact ⟨C,g,e.trans (and_congr_right fun _ ↦ and_congr (exact_ratio C) Iff.rfl)⟩

end A366724.Dec26
#check @A366724.Dec26.after_rank
#print axioms A366724.Dec26.after_rank

