import OrchidWeight

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

open Filter
open scoped Topology
variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem order_cost (s : Start f g l r x y u v)
    (p : Poly) (h : analyticOrderAt (line p x y) 0 ≠ ⊤) :
    analyticOrderAt (line p x y) 0 ≤ (cost p:ℕ∞) := by
  induction p using UniqueFactorizationMonoid.induction_on_prime with
  | h₁ =>
    exfalso
    exact h (analyticOrderAt_eq_top.mpr (by simp [line]))
  | h₂ t e =>
    have v : line t x y 0 ≠ 0 := (e.map (aevalAeval (x 0) (y 0))).ne_zero
    rw [analyticOrderAt_eq_zero.mpr (Or.inr v)]
    exact zero_le
  | h₃ a q n k ih =>
    rw [line_mul,analyticOrderAt_mul (regular _ s.mx s.my) (regular _ s.mx s.my)] at h ⊢
    have g : analyticOrderAt (line q x y) 0 ≠ ⊤ := fun w ↦ h (by rw [w,top_add])
    have j : analyticOrderAt (line a x y) 0 ≠ ⊤ := fun w ↦ h (by rw [w,add_top])
    apply (add_le_add (root_cost s k g) (ih j)).trans
    rw [← ENat.natCast_add,ENat.natCast_le_natCast]
    exact super k.ne_zero n

theorem bound {d e : ℕ} (a : 0 < d) (b : 0 < e) (w : dx p ≤ d) (z : dy p ≤ e) :
    cost p ≤ 17*d*e := by
  unfold cost
  have h := Nat.mul_le_mul w z
  have k := Nat.le_mul_of_pos_right d b
  have l := Nat.le_mul_of_pos_left e a
  linarith only [w,z,h,k,l]

theorem multiplicity (s : Start f g l r x y u v)
    {d e : ℕ} (a : 0 < d) (b : 0 < e) (w : dx p ≤ d) (z : dy p ≤ e)
    (jets : ∀ i ≤ 17*d*e, iteratedDeriv i (line p x y) 0=0) :
    ∀ᶠ t in 𝓝 0, line p x y t=0 := by
  apply analyticOrderAt_eq_top.mp
  by_contra h
  have g := (order_cost s p h).trans (ENat.natCast_le_natCast.mpr (bound a b w z))
  have t : ((17*d*e+1:ℕ):ℕ∞) ≤ analyticOrderAt (line p x y) 0 :=
    (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero (regular p s.mx s.my)).mpr
      fun i r ↦ jets i (Nat.le_of_lt_succ r)
  exact (Nat.lt_succ_self _).not_ge (ENat.natCast_le_natCast.mp (t.trans g))

end
end A366724.Orchid
#print axioms A366724.Orchid.order_cost
#print axioms A366724.Orchid.multiplicity
