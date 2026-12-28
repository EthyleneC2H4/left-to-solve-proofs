import WispStream

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem exchange {t : Polynomial ℚ} (x y : ℂ → ℂ) :
    line (swap (C t)) x y=fun z ↦ aeval (y z) t := by
  ext1 z
  rw [line,aevalAeval_swap,aevalAeval_C]

theorem horizontal (x : ℂ → ℂ) (h : Short y) (n : p ≠ 0) (z : dx p=0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*dy p:ℕ):ℕ∞) := by
  have q := eq_C_of_natDegree_eq_zero (p:=swap p) z
  have e : p=swap (C ((swap p).coeff 0)) := by rw [← q,swap_swap_apply]
  have n₀ : (swap p).coeff 0 ≠ 0 := by
    intro w
    apply n
    rw [e,w,map_zero,map_zero]
  have l : ((swap p).coeff 0).natDegree ≤ dy p := by
    have m := coeff_size (swap p) 0
    rwa [dx,swap_swap_apply] at m
  have m := (bill (y 0) ((swap p).coeff 0)).trans l
  rw [e,exchange]
  apply (mono h n₀).trans
  rw [← e]
  exact ENat.natCast_le_natCast.mpr (Nat.mul_le_mul_left _ m)

theorem vertical (y : ℂ → ℂ) (h : Short x) (n : p ≠ 0) (z : dy p=0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*dx p:ℕ):ℕ∞) := by
  have e := eq_C_of_natDegree_eq_zero (p:=p) z
  have n₀ : p.coeff 0 ≠ 0 := by
    intro w
    apply n
    rw [e,w,map_zero]
  have m := (bill (x 0) (p.coeff 0)).trans (coeff_size p 0)
  conv_lhs => rw [e,line_C]
  exact (mono h n₀).trans (ENat.natCast_le_natCast.mpr (Nat.mul_le_mul_left _ m))

theorem remove_right (s : Sizes f g) (xp : 0 < dx p) (yp : 0 < dy p)
    (h : Irreducible p) (w : ¬p ∣ cross p f g) :
    ∃ t : Polynomial ℚ, t ≠ 0 ∧ t.natDegree ≤ 4*dx p*dy p+2*dx p+2*dy p ∧
      ∃ a b : Poly, swap (C t)=p*a+cross p f g*b := by
  have i : Irreducible (swap p) := (MulEquiv.irreducible_iff swap).mpr h
  have o : ¬swap p ∣ swap (cross p f g) := by
    intro z
    have v := map_dvd swap z
    rw [swap_swap_apply,swap_swap_apply] at v
    exact w v
  obtain ⟨t,n,d,a,b,e⟩ := remove_y i xp o
  refine ⟨t,n,d.trans ?_,swap a,swap b,?_⟩
  · have l := Nat.mul_le_mul_left (dx p) (dy_cross s yp)
    have k := Nat.mul_le_mul_right (dy p) (dx_cross s xp)
    simp only [dx,dy,swap_swap_apply] at l k ⊢
    linarith only [l,k]
  rw [e,map_add,map_mul,map_mul,swap_swap_apply,swap_swap_apply]

theorem other (s : Stream f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : swap (C t)=p*a+cross p f g*b) (n : t ≠ 0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*rootsAt t (y 0)+1:ℕ):ℕ∞) := by
  by_cases z : line p x y 0=0
  · have m : analyticOrderAt (deriv (line p x y)) 0 ≤
        analyticOrderAt (fun z ↦ aeval (y z) t) 0 := by
      rw [← exchange (t:=t) x y,e,line_add,line_mul,line_mul]
      apply le_trans _ le_analyticOrderAt_add
      rw [analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg),
        analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg)]
      have h := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
      simp only [z,sub_zero] at h
      exact le_min ((le_self_add.trans_eq h).trans le_self_add)
        ((Wisp.flow_order s p).trans le_self_add)
    have w := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
    simp only [z,sub_zero] at w
    rw [← w,Nat.cast_succ]
    exact add_le_add_left (m.trans (mono s.yy n)) 1
  rw [analyticOrderAt_eq_zero.mpr (Or.inr z)]
  exact zero_le

end
end A366724.Wisp
#print axioms A366724.Wisp.horizontal
#print axioms A366724.Wisp.vertical
#print axioms A366724.Wisp.remove_right
#print axioms A366724.Wisp.other
