import BinomialBound
import WeightMatrix
namespace A366724.Powers
open Finset
variable {n D : ℕ} {z : Fin n → ℤ} {x : ℝ}

def budget (D : ℕ) (z : Fin n → ℤ) :=
  (n+2)*D + ∑ j, (z j).natAbs*slot j

theorem real_budget (D : ℕ) (z : Fin n → ℤ) :
    (budget D z:ℝ) = (n+2:ℝ)*D+∑ j, |(z j:ℝ)| * slot j := by
  unfold budget
  push_cast
  have g (a : ℤ) : (a.natAbs:ℝ) = |(a:ℝ)| := by
    rw [← Int.cast_natCast,Int.natCast_natAbs,Int.cast_abs]
  simp only [g]

theorem budget_main (D : ℕ) (z : Fin n → ℤ) : D ≤ budget D z := by
  unfold budget
  exact (Nat.le_mul_of_pos_left D (by omega : 0 < n+2)).trans (Nat.le_add_right _ _)

theorem budget_sum (D : ℕ) (z : Fin n → ℤ) : (∑ j, |(z j:ℝ)|) ≤ (budget D z:ℝ) := by
  rw [real_budget]
  apply le_add_of_nonneg_of_le (by positivity)
  refine Finset.sum_le_sum fun j _ ↦ le_mul_of_one_le_right (abs_nonneg _) ?_
  exact_mod_cast slot_pos j

theorem real_match (q : Matches D z) (d : ℕ) (h : d < n) :
    (∑ j, (z j:ℝ)*slot j*c half d*(node j:ℝ)^d) = (D:ℝ)*(conv d:ℝ) := by
  have e := congrArg (fun r : ℚ ↦ (r:ℝ)) (q d h)
  push_cast at e
  exact e

theorem cancel (q : Matches D z) (x : ℝ) :
    (∑ j, (z j:ℝ)*slot j*head half n (x*node j)) = D*∑ d ∈ range n, (conv d:ℝ)*x^d := by
  unfold head
  simp only [Finset.mul_sum]
  rw [sum_comm]
  refine sum_congr rfl ?_
  intro d hd
  rw [← mul_assoc,← real_match q d (mem_range.mp hd),Finset.sum_mul]
  refine sum_congr rfl ?_
  intro j _
  rw [mul_pow]
  ring

theorem node_bounds (j : Fin n) : 0 ≤ (node j:ℝ) ∧ (node j:ℝ) ≤ 1 := by
  have f : 1 ≤ (slot j:ℝ) := by exact_mod_cast slot_pos j
  unfold node
  push_cast
  constructor
  · positivity
  rw [div_le_iff₀ (by positivity)]
  nlinarith only [f,sq_nonneg ((slot j:ℝ)-1)]

theorem approx_one (j : Fin n) (hx : 0 ≤ x) :
    |(z j:ℝ)*slot j*(root half (x*node j)-head half n (x*node j))| ≤
        |(z j:ℝ)| * slot j*x^n := by
  have s := node_bounds j
  have a := estimate half_ok n (Nat.zero_lt_of_lt j.isLt) (mul_nonneg hx s.1)
  have u := pow_le_pow_left₀ (mul_nonneg hx s.1) (mul_le_of_le_one_right hx s.2) n
  rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) (slot j))]
  exact mul_le_mul_of_nonneg_left (a.trans u) (by positivity)

end A366724.Powers
#print axioms A366724.Powers.cancel
#print axioms A366724.Powers.approx_one
