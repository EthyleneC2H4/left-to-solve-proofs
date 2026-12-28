import FifthCompare
namespace A366724.Fifth
variable {x R a b c d l s r : ℝ} {i j : ℤ}

theorem gap (xp : 0 < x) (cap : 10^10*x ≤ 1)
    (f : -(49349*R^2*x^8) ≤ 100000*(i:ℝ) ∧ 100000*(i:ℝ) ≤ -(49345*R^2*x^8))
    (u : 126816*R^2*x^10-213179000*x^2 ≤ 100000*(j:ℝ) ∧
      100000*(j:ℝ) ≤ 126836*R^2*x^10-213121000*x^2) :
    0 < j ∧ 1 ≤ 2*R^2*x^10 := by
  have p : 0 ≤ R^2*x^10 := by positivity
  have k : -1 < (j:ℝ) := by
    linarith only [p,u.1,pow_le_pow_left₀ (by positivity) cap 2]
  have rj : -1 < j := by exact_mod_cast k
  have nz : j ≠ 0 := by
    intro z
    rw [z,Int.cast_zero,mul_zero] at u
    have lo : 213121000 ≤ 126836*R^2*x^8 := by
      apply le_of_mul_le_mul_right _ (sq_pos_of_pos xp)
      linarith only [u.2]
    have hi : 126816*R^2*x^8 ≤ 213179000 := by
      apply le_of_mul_le_mul_right _ (sq_pos_of_pos xp)
      linarith only [u.1]
    have a : -830 < (i:ℝ) := by linarith only [hi,f.1]
    have b : (i:ℝ) < -829 := by linarith only [lo,f.2]
    have e : -830 < i := by exact_mod_cast a
    have g : i < -829 := by exact_mod_cast b
    omega
  have h : (1:ℝ) ≤ j := by exact_mod_cast (show 1 ≤ j by omega)
  exact ⟨by omega,by linarith only [h,u.2,sq_nonneg x,p]⟩

theorem strict (xp : 0 < x) (cap : 10^10*x ≤ 1) (rp : 0 < R) (step : 1 ≤ R*x^3)
    (p : Fits (err (29/(8*R^2)) x) a (weighted (29/(8*R^2)) 0))
    (q : Fits (err (29/(8*R^2)) x) b (weighted (29/(8*R^2)) x))
    (g : Fits (err (29/(8*R^2)) x) c (weighted (29/(8*R^2)) (2*x)))
    (k : Fits (err (29/(8*R^2)) x) d (weighted (29/(8*R^2)) (3*x)))
    (h : Fourth.Window x l s r)
    (e : (i:ℝ)=R^2*Fourth.quad l s r)
    (t : (j:ℝ)=4*R^2*energy a b c d) : 0 < j ∧ 1 ≤ 2*R^2*x^10 := by
  have np := sq_nonneg R
  have lim : 29/(8*R^2) ≤ 4*x^6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [pow_le_pow_left₀ zero_le_one step 2]
  have a1 := scaled xp cap h
  have a2 := evaluate xp cap (by positivity) lim p q g k
  apply gap (i:=i) xp cap
  · rw [e]
    constructor <;> linarith only [mul_le_mul_of_nonneg_left a1.1 np,mul_le_mul_of_nonneg_left a1.2 np]
  rw [t]
  have eq : 29/(8*R^2)*R^2*x^2=29/8*x^2 := by field_simp
  constructor <;> linarith only [mul_le_mul_of_nonneg_left a2.1 np,mul_le_mul_of_nonneg_left a2.2 np,eq]

end A366724.Fifth
#print axioms A366724.Fifth.strict
