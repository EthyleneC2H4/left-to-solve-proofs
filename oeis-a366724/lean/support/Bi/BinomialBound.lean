import BinomialMix
namespace A366724.Powers
open Finset
variable {p : ℚ} {n : ℕ} {x : ℝ}

theorem root_limit (h : admissible p) (hx : 0 ≤ x) :
    |root p x-1| ≤ x := by
  simpa [c,poly,coeff] using remainder h 0 hx

theorem triangle_step (h : 0 ≤ x) (i : ℕ) (hi : i < n) :
    |c quarter i*x^i*root quarter (x/4) -
     c quarter i*x^i*head quarter (n-i) (x/4)| ≤ x^n := by
  have q := estimate quarter_ok (n-i) (by omega) (show 0 ≤ x/4 by positivity)
  have s := q.trans (pow_le_pow_left₀ (by positivity) (show x/4 ≤ x by linarith) (n-i))
  rw [← mul_sub,abs_mul,abs_mul,abs_of_nonneg (pow_nonneg h i)]
  have e : |c quarter i| * x^i ≤ x^i :=
    mul_le_of_le_one_left (pow_nonneg h i) (unit_c quarter_ok i)
  exact (mul_le_mul e s (abs_nonneg _) (pow_nonneg h i)).trans
    (by rw [← pow_add,Nat.add_sub_of_le hi.le])

theorem gap_triangle (h : 0 ≤ x) (n : ℕ) :
    |head quarter n x*root quarter (x/4)-triangle n x| ≤ n*x^n := by
  rw [head,Finset.sum_mul,triangle,← Finset.sum_sub_distrib]
  have e := Finset.sum_le_sum (s:=range n)
    (fun i hi ↦ triangle_step h i (mem_range.mp hi))
  refine (abs_sum_le_sum_abs _ _).trans (e.trans ?_)
  simp

theorem mix_error (hn : 0 < n) (h : 0 ≤ x) (u : x ≤ 1) :
    |kernel x-∑ j ∈ range n, (conv j:ℝ)*x^j| ≤ ((n:ℝ)+2)*x^n := by
  rw [← blend,kernel]
  have l : |root quarter (x/4)| ≤ 2 := by
    have r := abs_le.mp (root_limit quarter_ok (show 0 ≤ x/4 by positivity))
    rw [abs_le]
    constructor <;> linarith only [r.1,r.2,h,u]
  have g : |root quarter x*root quarter (x/4)-head quarter n x*root quarter (x/4)| ≤ x^n*2 := by
    rw [← sub_mul,abs_mul]
    exact mul_le_mul (estimate quarter_ok n hn h) l (abs_nonneg _) (pow_nonneg h n)
  have e := abs_sub_le (root quarter x*root quarter (x/4))
    (head quarter n x*root quarter (x/4)) (triangle n x)
  linarith only [e,g,gap_triangle h n]

end A366724.Powers
#print axioms A366724.Powers.mix_error
