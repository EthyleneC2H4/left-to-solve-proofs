import BinomialError
namespace A366724.Powers
open Finset
variable {x : ℝ}

def half : ℚ := 1/2
def quarter : ℚ := 1/4
theorem half_ok : admissible half := by unfold admissible half;norm_num
theorem quarter_ok : admissible quarter := by unfold admissible quarter;norm_num

noncomputable def head (p : ℚ) (n : ℕ) (z : ℝ) := ∑ i ∈ range n, c p i*z^i
noncomputable def kernel (x : ℝ) := root quarter x*root quarter (x/4)
def conv (n : ℕ) : ℚ :=
  ∑ i ∈ range (n+1), coeff quarter i * coeff quarter (n-i) * quarter^(n-i)
noncomputable def triangle (n : ℕ) (x : ℝ) :=
  ∑ i ∈ range n, c quarter i*x^i*head quarter (n-i) (x/4)

theorem head_step (p : ℚ) (n : ℕ) (z : ℝ) :
    head p (n+1) z = head p n z + c p n*z^n := sum_range_succ _ _

theorem blend (n : ℕ) (x : ℝ) : triangle n x = ∑ j ∈ range n, (conv j:ℝ)*x^j := by
  induction n with
  | zero => simp [triangle]
  | succ n ih =>
    rw [sum_range_succ,← ih,conv]
    push_cast
    rw [Finset.sum_mul]
    unfold triangle
    rw [show (∑ i ∈ range n, c quarter i*x^i*head quarter (n-i) (x/4)) =
      ∑ i ∈ range (n+1), c quarter i*x^i*head quarter (n-i) (x/4) by
        rw [sum_range_succ,Nat.sub_self];simp [head]]
    rw [← sum_add_distrib]
    refine sum_congr rfl ?_
    intro i h
    have t : i ≤ n := Nat.le_of_lt_succ (mem_range.mp h)
    rw [show n+1-i=n-i+1 by omega,head_step]
    have g : x^n=x^i*x^(n-i) := by rw [← pow_add,Nat.add_sub_of_le t]
    unfold c
    rw [g,div_pow,show (quarter:ℝ) = 1/4 by unfold quarter;norm_num,div_pow,one_pow]
    ring

end A366724.Powers
#print axioms A366724.Powers.blend

