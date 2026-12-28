import GateCriterion
namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

def PowerRestrictions (a m d : ℕ) : Prop :=
  (d=m → ∃ i, Bay.Admitted (2*a+1-(m:ℤ)) m i) ∧
  ∀ p q i j : ℕ, p.Prime → q.Prime → Secant.total a m d ∣ p^i*q^j →
    d=m ∧ 50000 < p ∧ 50000 < q ∧ 50000 < m ∧ 9*m ≤ 2*a ∧ 57*m^4 < Secant.total a m d

def Screened (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  d ≠ 2*m → PowerRestrictions a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem power_rules (h : Bay.Reviewed) {a m d : ℕ} (e : Hit a m d) : PowerRestrictions a m d := by
  refine ⟨?_,fun _ _ _ _ hp hq w ↦ Bay.new_pair h e hp hq w⟩
  rintro rfl
  exact Bay.available h e

theorem refine_ratio (h : Bay.Reviewed) (C : ℕ → ℕ) : Focused C ↔ Screened C := by
  constructor
  · intro t a m d ha hm hd n v e r i
    exact t a m d ha hm hd n (fun _ _ _ _ hp hq w ↦ (v.2 _ _ _ _ hp hq w).1) e r i
  intro t a m d ha hm hd n _ e r i Y L s b w
  have v := to_ray ha hm (by omega) w
  exact t a m d ha hm hd n (power_rules h v) e r i s b w

end A366724.Dec26
#print axioms A366724.Dec26.refine_ratio
