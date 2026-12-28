import ResidueRoot
import Mathlib.Algebra.Polynomial.BigOperators

/-! Polynomial coordinates on the remaining linear factor. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {n : ℕ} {p : V} {R z : U}

theorem eval_bound (h : (liftAt 2 p).natDegree ≤ n) (r : R.natDegree ≤ 2) :
    (eval R p).natDegree ≤ n := by
  rw [eval_eq_sum_range]
  apply natDegree_sum_le_of_forall_le
  intro i _
  by_cases e : n < 2*i
  · rw [lift_under h e,zero_mul,natDegree_zero]
    exact Nat.zero_le _
  have y : (p.coeff i).natDegree ≤ n-2*i := by
    rw [natDegree_le_iff_coeff_eq_zero]
    intro j v
    exact lift_bound h (by omega)
  have s : (R^i).natDegree ≤ i*2 := natDegree_pow_le.trans (Nat.mul_le_mul_left _ r)
  exact natDegree_mul_le.trans ((Nat.add_le_add y s).trans (by omega))

theorem point_degree (h : z^2-L.eval R*z+K.eval R=0) (r : R.natDegree ≤ 2) :
    z.natDegree ≤ 3 := by
  have u := eval_bound large_L.le r
  have v := eval_bound large_K.le r
  have b := natDegree_mul_le (p:=L.eval R) (q:=z)
  have j : z^2=L.eval R*z-K.eval R := by linear_combination h
  have w := natDegree_sub_le (L.eval R*z) (K.eval R)
  rw [← j,natDegree_pow] at w
  omega

theorem coprime_coordinate {u : ℚ} (e : u ≠ 0) (v : p.coeff 0=0) {b : U}
    (w : eval R p-C u+b*z=0) : IsCoprime R z := by
  apply root_coprime e _ w
  obtain ⟨q,y⟩ := X_dvd_iff.mpr v
  rw [y,eval_mul,eval_X]
  exact dvd_mul_right _ _

theorem linear_coordinate (h : z^2-L.eval R*z+K.eval R=0) (r : R.natDegree=2)
    (u : IsCoprime R z) : ∃ l : U, l.natDegree ≤ 1 ∧ L.eval R-z=R*l := by
  have d : R ∣ K.eval R := by
    have k : X ∣ K := X_dvd_iff.mpr (by simp [K])
    obtain ⟨p,b⟩ := k
    rw [b,eval_mul,eval_X]
    exact dvd_mul_right _ _
  have q : z*(L.eval R-z)=K.eval R := by linear_combination -h
  rw [← q] at d
  obtain ⟨l,v⟩ := u.dvd_of_dvd_mul_left d
  refine ⟨l,?_,v⟩
  by_cases a : l=0
  · simp [a]
  have b : R ≠ 0 := fun k ↦ by rw [k,natDegree_zero] at r;omega
  have t := (natDegree_sub_le (L.eval R) z).trans
    (max_le (eval_bound large_L.le r.le) (point_degree h r.le))
  rw [v,natDegree_mul b a,r] at t
  omega

end
end A366724.Horizon
#print axioms A366724.Horizon.linear_coordinate
