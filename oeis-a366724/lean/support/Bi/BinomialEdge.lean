import OMAReductions.R_oeis_a366724_R2
namespace A366724.Powers
open Finset
variable {p : ℚ} {n : ℕ} {x : ℝ}

/-- The binomial coefficients with a rational upper argument. -/
def coeff (p : ℚ) : ℕ → ℚ
  | 0 => 1
  | n+1 => (p-n)*coeff p n/(n+1:ℚ)

def admissible (p : ℚ) := 0 < p ∧ p < 1

theorem separate (h : admissible p) (n : ℕ) : p ≠ (n:ℚ) := by
  rcases n with _|n
  · simpa using h.1.ne'
  push_cast
  linarith only [h.2,Nat.cast_nonneg (α:=ℚ) n]

theorem nonzero (h : admissible p) (n : ℕ) : coeff p n ≠ 0 := by
  induction n with
  | zero => simp [coeff]
  | succ n ih =>
    rw [coeff]
    exact div_ne_zero (mul_ne_zero (sub_ne_zero.mpr (separate h n)) ih) (by positivity)

theorem unit_coeff (h : admissible p) (n : ℕ) : |coeff p n| ≤ 1 := by
  induction n with
  | zero => simp [coeff]
  | succ n ih =>
    rw [coeff,abs_div,abs_mul,abs_of_pos (by positivity : (0:ℚ) < n+1),
      div_le_iff₀ (by positivity),one_mul]
    apply (mul_le_of_le_one_right (abs_nonneg _) ih).trans
    rw [abs_le]
    constructor <;> linarith only [h.1,h.2,Nat.cast_nonneg (α:=ℚ) n]

noncomputable def c (p : ℚ) (n : ℕ) : ℝ := coeff p n
noncomputable def poly (p : ℚ) (n : ℕ) (x : ℝ) := ∑ i ∈ range (n+1), c p i*x^i
noncomputable def load (p : ℚ) (n : ℕ) := ((n:ℝ)-p)*c p n
noncomputable def root (p : ℚ) (x : ℝ) := (1+x)^(p:ℝ)

theorem advance (p : ℚ) (n : ℕ) : ((n:ℝ)+1)*c p (n+1) = -load p n := by
  unfold load c
  rw [coeff]
  push_cast
  rw [mul_div_cancel₀ _ (by positivity)]
  ring

theorem poly_next (p : ℚ) (n : ℕ) (x : ℝ) :
    poly p (n+1) x = poly p n x + c p (n+1)*x^(n+1) := sum_range_succ _ _

theorem poly_zero (p : ℚ) (n : ℕ) : poly p n 0=1 := by
  induction n with
  | zero => simp [poly,c,coeff]
  | succ n ih => simp [poly_next,ih]

theorem derive_poly (p : ℚ) (n : ℕ) (x : ℝ) : ∃ y : ℝ, HasDerivAt (poly p n) y x ∧
    (1+x)*y - p*poly p n x=load p n*x^n := by
  induction n with
  | zero =>
    have k : poly p 0=fun _ ↦ 1 := by ext t;simp [poly,c,coeff]
    refine ⟨0,by rw [k];exact hasDerivAt_const _ _,?_⟩
    simp [k,load,c,coeff]
  | succ n ih =>
    obtain ⟨y,h,e⟩ := ih
    have v := h.add ((hasDerivAt_pow (n+1) x).const_mul (c p (n+1)))
    have j : poly p (n+1) = (fun t ↦ poly p n t + c p (n+1)*t^(n+1)) :=
      funext (poly_next p n)
    refine ⟨_,by rw [j];exact v,?_⟩
    rw [poly_next,show n+1-1=n by omega,Nat.cast_add,Nat.cast_one]
    rw [show load p (n+1)=((n:ℝ)+1-p)*c p (n+1) by unfold load;push_cast;rfl]
    linear_combination e + x^n*advance p n

end A366724.Powers
#print axioms A366724.Powers.derive_poly
