import SunError
namespace A366724.Sun
noncomputable section
variable {x y : Signal} {n s m : ℕ} {K a r : ℝ}

theorem exactness (whole : Whole y) (one : 1 ≤ plain y n)
    (limit : Near K a y (signal x s m) (10*n)) (kp : 0 < K) (ap : 0 ≤ a)
    (margin : 6*16^n*(144^n*a) < K*3^n) (close : 2*(144^n*a) < K)
    (pos : positive (wave x)) (d : ∀ i, x (2*i+1)=r*x i) (rp : 1 ≤ r)
    (small : x (s+m)-x s ≤ K) : 3125^n ≤ 2*K := by
  let f := signal x s m
  have e : K*|plain y n-plain f n| ≤ 144^n*a :=
    (limit.regular).trans (mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 16) (by norm_num) n) ap)
  have low : 1 ≤ 2*plain f n := by
    apply le_of_mul_le_mul_left _ kp
    linarith only [e,close,mul_le_mul_of_nonneg_left one kp.le,
      mul_le_mul_of_nonneg_left (le_abs_self (plain y n-plain f n)) kp.le]
  have l : 3^n ≤ 6*16^n*pick f n := compare pos d rp s m n low
  have u : 3125^n*pick f n ≤ K := (upper pos s m n).trans small
  have t : K*|pick y n-pick f n| ≤ 144^n*a := limit.high
  have w : K*(pick f n-pick y n) ≤ 144^n*a := by
    rw [← abs_sub_comm] at t
    exact (mul_le_mul_of_nonneg_left (le_abs_self _) kp.le).trans t
  have b : 0 < pick y n := by
    by_contra! s
    have a₁ := mul_le_mul_of_nonneg_left s kp.le
    have a₂ := mul_le_mul_of_nonneg_left w (show 0 ≤ 6*(16:ℝ)^n by positivity)
    have a₃ := mul_le_mul_of_nonneg_left a₁ (show 0 ≤ 6*(16:ℝ)^n by positivity)
    linarith only [margin,a₂,a₃,mul_le_mul_of_nonneg_left l kp.le]
  obtain ⟨z,c⟩ := whole.estimate n 0
  change pick y n=(z:ℝ) at c
  have i : 1 ≤ pick y n := by
    rw [c] at b ⊢
    have k : 0 < z := by exact_mod_cast b
    exact_mod_cast (show (1:ℤ) ≤ z from k)
  have p : 1 ≤ 2*pick f n := by
    apply le_of_mul_le_mul_left _ kp
    linarith only [close,t,mul_le_mul_of_nonneg_left i kp.le,
      mul_le_mul_of_nonneg_left (le_abs_self (pick y n-pick f n)) kp.le]
  linarith only [u,mul_le_mul_of_nonneg_left p (by positivity : 0 ≤ (3125:ℝ)^n)]

end
end A366724.Sun
#print axioms A366724.Sun.exactness

