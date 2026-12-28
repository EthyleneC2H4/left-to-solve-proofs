import WeightMixed
namespace A366724.Powers
open Finset
variable {n D : ℕ} {z : Fin n → ℤ} {x y E : ℝ}

theorem leading (q : Matches D z) (hn : 0 < n) (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 1 ≤ y) :
    |D*mid y x - ∑ j, (z j:ℝ)*lane y x j| ≤ 2*(budget D z:ℝ)*(y*x^n) := by
  have yp : 0 ≤ y := by linarith
  have rp : 0 ≤ rt := by linarith only [basics.1]
  have eq : D*mid y x - (∑ j, (z j:ℝ)*lane y x j) =
      rt*y*(D*kernel x - ∑ j, (z j:ℝ)*slot j*root half (x*node j)) := by
    rw [mul_sub,Finset.mul_sum]
    unfold mid lane
    exact congrArg₂ (· - ·) (by ring) (sum_congr rfl fun j _ ↦ by ring)
  rw [eq,abs_mul,abs_of_nonneg (mul_nonneg rp yp)]
  have k := mul_le_mul (mul_le_mul_of_nonneg_right basics.2.1 yp)
    (combine q hn hx ux) (abs_nonneg _) (by positivity)
  linarith only [k]

theorem samples (a : Fin n → ℤ) (hx : 0 ≤ x) (hy : 1 ≤ y) (ep : 0 ≤ E)
    (r : ∀ j, Track y x E (2*(slot j:ℝ)^2) (a j)) :
    |(∑ j, (z j:ℝ)*a j) - (∑ j, (z j:ℝ)*lane y x j)| ≤ (budget D z:ℝ)* (E/y) := by
  have yp : 0 ≤ y := by linarith
  rw [← Finset.sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  apply le_trans _ (mul_le_mul_of_nonneg_right (budget_sum D z) (div_nonneg ep yp))
  rw [Finset.sum_mul]
  apply sum_le_sum
  intro j _
  rw [← mul_sub,abs_mul]
  exact mul_le_mul_of_nonneg_left (single j hx hy (r j)) (abs_nonneg _)

end A366724.Powers
#print axioms A366724.Powers.leading
#print axioms A366724.Powers.samples

