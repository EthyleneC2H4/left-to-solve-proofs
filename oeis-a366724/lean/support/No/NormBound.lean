import NormForm
namespace A366724.Radical
variable {b k d x t h : ℝ}

theorem small_h (l : 2048 ≤ k) (d0 : 0 ≤ d) (cap : 256*d^3 ≤ k^8)
    (he : h=(d+58*k^2)/(3*k^3)) : 180*k*h^3 ≤ 1 := by
  have kp : 0 < k := by linarith only [l]
  have y := mul_nonneg (sq_nonneg (2*d-58*k^2)) (show 0 ≤ 8*d+5*(58*k^2) by positivity)
  have z := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2048) l 2)
    (show 0 ≤ k^6 by positivity)
  rw [he,div_pow,← mul_div_assoc,div_le_iff₀ (by positivity)]
  have c : 180*(d+58*k^2)^3 ≤ 27*k^8 := by
    linarith only [cap,y,z,show 0 ≤ k^6 by positivity]
  linarith only [mul_le_mul_of_nonneg_left c kp.le]

theorem small_d (l : 2048 ≤ k) (cap : 256*d^3 ≤ k^8) : d ≤ k^3 := by
  have kp : 0 < k := by linarith only [l]
  by_contra! h
  have w := pow_lt_pow_left₀ h (by positivity) (by decide : 3 ≠ 0)
  linarith only [w,cap,mul_le_mul_of_nonneg_left l (show 0 ≤ k^8 by positivity),
      show 0 ≤ k^8 by positivity]

theorem range (l : 2048 ≤ k) (d0 : 0 ≤ d) (cap : d ≤ k^3)
    (he : h=(d+58*k^2)/(3*k^3)) (xp : k ≤ x)
    (tp : 0 ≤ t) (lo : t^4 ≤ x^4) (hi : x^4 ≤ t^4+d+58*x^2) :
    t ≤ x ∧ x ≤ t+h := by
  have kp : 0 < k := by linarith only [l]
  have big := l.trans xp
  have xx : 0 < x := by linarith only [big]
  have tf : t ≤ x := Trio.power lo xx.le
  refine ⟨tf,?_⟩
  have near : 9*x ≤ 10*t := by
    apply Trio.power _ (by positivity)
    have e := pow_le_pow_left₀ kp.le xp 3
    linarith only [e,cap,hi,mul_le_mul_of_nonneg_left big (sq_nonneg x),
      mul_le_mul_of_nonneg_left big (show 0 ≤ x^3 by positivity),sq_nonneg x]
  have u : 3*x^3 ≤ x^3+x^2*t+x*t^2+t^3 := by
    have z := pow_le_pow_left₀ (show 0 ≤ 9*x by positivity) near 2
    have w := pow_le_pow_left₀ (show 0 ≤ 9*x by positivity) near 3
    linarith only [w,mul_le_mul_of_nonneg_left near (sq_nonneg x),
      mul_le_mul_of_nonneg_left z xx.le,show 0 ≤ x^3 by positivity]
  have b : (x-t)*(3*x^3) ≤ d+58*x^2 := by
    linarith only [hi,mul_le_mul_of_nonneg_left u (sub_nonneg.mpr tf)]
  rw [he,← sub_le_iff_le_add',le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_right _ (show 0 < x^3 by positivity)
  have z := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ kp.le xp 3) d0
  have e := mul_le_mul_of_nonneg_left xp (by positivity : 0 ≤ k^2*x^2)
  linarith only [z,e,mul_le_mul_of_nonneg_right b (show 0 ≤ k^3 by positivity)]

end A366724.Radical
#print axioms A366724.Radical.range
#print axioms A366724.Radical.small_h
