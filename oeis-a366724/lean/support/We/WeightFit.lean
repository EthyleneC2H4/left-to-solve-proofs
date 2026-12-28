import WeightCancel
namespace A366724.Powers
open Finset
variable {n D : ℕ} {z : Fin n → ℤ} {x : ℝ}

theorem approx_sum (z : Fin n → ℤ) (h : 0 ≤ x) :
    |(∑ j, (z j:ℝ)*slot j*root half (x*node j)) -
        (∑ j, (z j:ℝ)*slot j*head half n (x*node j))| ≤
      (∑ j, |(z j:ℝ)| * slot j)*x^n := by
  rw [← Finset.sum_sub_distrib, Finset.sum_mul]
  apply (abs_sum_le_sum_abs _ _).trans
  refine sum_le_sum fun j _ ↦ ?_
  rw [← mul_sub]
  exact approx_one j h

theorem combine (q : Matches D z) (hn : 0 < n) (h : 0 ≤ x) (u : x ≤ 1) :
    |D*kernel x - ∑ j, (z j:ℝ)*slot j*root half (x*node j)| ≤ (budget D z:ℝ)*x^n := by
  have r := approx_sum z h
  rw [cancel q,abs_sub_comm] at r
  have g := mul_le_mul_of_nonneg_left (mix_error hn h u) (Nat.cast_nonneg (α:=ℝ) D)
  have t := abs_sub_le (D*kernel x) (D*∑ d ∈ range n, (conv d:ℝ)*x^d)
    (∑ j, (z j:ℝ)*slot j*root half (x*node j))
  rw [← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) D)] at t
  rw [real_budget]
  linarith only [g,r,t]

end A366724.Powers
#print axioms A366724.Powers.combine
