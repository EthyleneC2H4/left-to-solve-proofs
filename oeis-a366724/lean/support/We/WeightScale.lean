import WeightTotal
namespace A366724.Powers
variable {x y E R U k : ℝ} {n : ℕ}

theorem dominate (hn : 1 ≤ n) (hy : 1 ≤ y) (hx : 0 ≤ x) (er : y^2*x=R)
    (up : 1 ≤ U) (h : 1 ≤ U*(y*x^n) ∨ 1 ≤ U*x) :
    y^(2*n-1) ≤ (U*R)^n := by
  have yp : 0 < y := by linarith
  have a : 1 ≤ U^n*(y*x^n) := by
    rcases h with e|e
    · exact e.trans (mul_le_mul_of_nonneg_right (le_self_pow₀ up (by omega)) (by positivity))
    have r := pow_le_pow_left₀ zero_le_one e n
    rw [one_pow,mul_pow] at r
    exact r.trans (mul_le_mul_of_nonneg_left (le_mul_of_one_le_left (by positivity) hy)
      (pow_nonneg (zero_le_one.trans up) _))
  have t := mul_le_mul_of_nonneg_left a (pow_nonneg yp.le (2*n-1))
  rw [mul_one] at t
  rw [← er,mul_pow,mul_pow,← pow_mul,
    show y^(2*n)=y^(2*n-1)*y by rw [← pow_succ];congr 1;omega]
  exact t.trans_eq (by ring)

theorem high_bound (hn : 1 ≤ n) (hy : 1 ≤ y) (hx : 0 ≤ x) (er : y^2*x=R)
    (up : 1 ≤ U) (b : k^2 ≤ n*y) (h : 1 ≤ U*(y*x^n) ∨ 1 ≤ U*x) :
    (k^(2*n-1))^2 ≤ ((n:ℝ)^2*U*R)^n := by
  have np : (1:ℝ) ≤ n := by exact_mod_cast hn
  have y0 : 0 ≤ y := zero_le_one.trans hy
  have t := pow_le_pow_left₀ (sq_nonneg k) b (2*n-1)
  have r := dominate hn hy hx er up h
  rw [mul_pow,← pow_mul,mul_comm 2 (2*n-1),pow_mul] at t
  have f := pow_le_pow_right₀ np (show 2*n-1 ≤ 2*n by omega)
  apply t.trans
  refine (mul_le_mul f r (by positivity) (by positivity)).trans ?_
  rw [mul_assoc ((n:ℝ)^2),mul_pow ((n:ℝ)^2),← pow_mul]

theorem small_bound (hn : 1 ≤ n) (kp : 0 < k) (up : 1 ≤ U)
    {v : ℝ} (fee : E+1 ≤ 400*v^2*k) (b : k^2 ≤ n*y)
    (s : v^4 ≤ 256*k) (h : y ≤ U*(E+1)) :
    k ≤ 2^26*((n:ℝ)*U)^2 := by
  have np : (0:ℝ) < n := by exact_mod_cast hn
  have uu : 0 ≤ U := zero_le_one.trans up
  have a := b.trans ((mul_le_mul_of_nonneg_left
    (h.trans (mul_le_mul_of_nonneg_left fee uu)) np.le))
  have t : k ≤ 400*((n:ℝ)*U)*v^2 := by
    apply le_of_mul_le_mul_right _ kp
    linarith only [a]
  have w := pow_le_pow_left₀ kp.le t 2
  have e := mul_le_mul_of_nonneg_left s (sq_nonneg ((n:ℝ)*U))
  apply le_of_mul_le_mul_right _ kp
  linarith only [w,e,mul_nonneg (sq_nonneg ((n:ℝ)*U)) kp.le]

end A366724.Powers
#print axioms A366724.Powers.high_bound
#print axioms A366724.Powers.small_bound
