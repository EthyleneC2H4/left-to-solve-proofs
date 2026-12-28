import WeightFit
import WeightIrr
namespace A366724.Powers
variable {n : ℕ} {x y a b z : ℝ}

theorem half_sq (hx : 0 ≤ x) : root half x^2=1+x := by
  unfold root half
  push_cast
  rw [← Real.rpow_mul_natCast (by positivity)]
  norm_num

theorem quarter_sq (hx : 0 ≤ x) : root quarter x^2=root half x := by
  unfold root quarter half
  push_cast
  rw [← Real.rpow_mul_natCast (by positivity)]
  norm_num

theorem half_range (hx : 0 ≤ x) : 1 ≤ root half x ∧ root half x ≤ 1+x := by
  have a := half_sq hx
  have b := positive half hx
  constructor <;> nlinarith [sq_nonneg x]

noncomputable def low (y x : ℝ) := y*root half x
noncomputable def high (y x : ℝ) := 2*y*root half (x/4)
noncomputable def mid (y x : ℝ) := rt*y*kernel x
noncomputable def lane (y x : ℝ) (i : Fin n) := rt*y*slot i*root half (x*node i)

theorem shape_low (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 0 ≤ y) :
    low y x^2=y^2*(1+x) ∧ y ≤ low y x ∧ low y x ≤ 2*y ∧ low y x ≤ y+y*x := by
  obtain ⟨l,u⟩ := half_range hx
  unfold low
  rw [mul_pow,half_sq hx]
  have t := mul_le_mul_of_nonneg_left u hy
  refine ⟨rfl,le_mul_of_one_le_right hy l,?_,?_⟩ <;>
    linarith only [t,mul_le_mul_of_nonneg_left ux hy]

theorem shape_high (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 0 ≤ y) :
    high y x^2=y^2*(4+x) ∧ 2*y ≤ high y x ∧ high y x ≤ 3*y ∧ high y x ≤ 2*y+y*x := by
  have pos : 0 ≤ x/4 := by positivity
  obtain ⟨l,u⟩ := half_range pos
  unfold high
  rw [mul_pow,half_sq pos]
  have t := mul_le_mul_of_nonneg_left u hy
  refine ⟨by ring,le_mul_of_one_le_right (by positivity) l,?_,?_⟩ <;>
    linarith only [t,mul_le_mul_of_nonneg_left ux hy,mul_nonneg hy hx]

theorem shape_mid (hx : 0 ≤ x) (hy : 0 ≤ y) :
    mid y x^2=low y x*high y x ∧ rt*y ≤ mid y x ∧ mid y x ≤ rt*y+2*y*x := by
  have p : 0 ≤ x/4 := by positivity
  have k : mid y x^2=low y x*high y x := by
    unfold mid low high kernel
    rw [mul_pow,mul_pow,mul_pow,quarter_sq hx,quarter_sq p,basics.2.2]
    ring
  have t := basics.1
  have ty : 0 ≤ rt := by linarith
  have u : 0 ≤ mid y x := by
    unfold mid kernel
    have a := positive quarter hx
    have b := positive quarter p
    positivity
  have up : root half (x/4) ≤ 1+x := by linarith only [(half_range p).2,hx]
  have w := half_range hx
  have z := (half_range p).1
  have e := mul_le_mul w.1 z (by norm_num) (positive half hx).le
  have f := mul_le_mul w.2 up (positive half p).le (by positivity)
  refine ⟨k,?_,?_⟩
  · by_contra! bad
    have q := pow_lt_pow_left₀ bad u (by decide : 2≠0)
    rw [k,mul_pow,basics.2.2] at q
    unfold low high at q
    linarith only [q,mul_le_mul_of_nonneg_left e (sq_nonneg y)]
  have mp : mid y x ≤ rt*y*(1+x) := by
    by_contra! bad
    have q := pow_lt_pow_left₀ bad (by positivity) (by decide : 2≠0)
    rw [mul_pow,mul_pow,basics.2.2,k] at q
    unfold low high at q
    linarith only [q,mul_le_mul_of_nonneg_left f (sq_nonneg y)]
  linarith only [mp,mul_le_mul_of_nonneg_right basics.2.1 (mul_nonneg hy hx)]

end A366724.Powers
#print axioms A366724.Powers.shape_mid

