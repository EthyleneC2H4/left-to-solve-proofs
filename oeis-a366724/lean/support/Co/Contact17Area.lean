import Contact17End

namespace A366724.Jet
variable {y z : ℝ}

structure Fine (y z : ℝ) : Prop where
  zp : 0 < z
  yp : 0 < y
  cap : 10^230*z ≤ 1
  base : 1 ≤ 10^21*(y*z^5)
  narrow : 10^230*(y^3*z^17) ≤ 1

namespace Fine
variable (h : Fine y z)
include h

theorem small : z ≤ 1 := by linarith only [h.cap]

theorem linear : 10^100*(y*z^6) ≤ 1 := by
  have p := h.zp
  have q := h.yp
  have v := mul_le_mul h.cap h.narrow (by positivity) (by norm_num)
  apply le_of_pow_le_pow_left₀ (n:=3) (by decide) (by norm_num)
  linarith only [v,show (0:ℝ) ≤ y^3*z^18 by positivity]

theorem margin : Narrow (y*z^5) z := by
  have a := h.yp
  have b := h.zp
  refine ⟨b,by linarith only [h.cap,b],h.base,?_,?_⟩
  · linarith only [h.linear]
  linarith only [h.narrow,show (0:ℝ) ≤ y^3*z^17 by positivity]

theorem inverse : 10^230 ≤ y*z^2 := by
  have b := h.zp
  have c := h.yp
  have p : z^2 ≤ z := by nlinarith only [b,h.small]
  have q := mul_le_mul_of_nonneg_right h.cap (sq_nonneg z)
  have s : 10^251*z^3 ≤ 1 := by linarith only [p,h.cap,q,b]
  linarith only [h.base,mul_le_mul_of_nonneg_left s (show 0 ≤ y*z^2 by positivity)]

theorem large : 10^230 ≤ y := by
  have a : z^2 ≤ 1 := by nlinarith only [h.zp,h.small]
  linarith only [h.inverse,mul_le_mul_of_nonneg_left a h.yp.le]

theorem offset : 10^230*(1/y) ≤ z^2 := by
  rw [← mul_div_assoc, mul_one,div_le_iff₀ h.yp,mul_comm]
  exact h.inverse

theorem third : 10^230*z^3 ≤ z^2 := by
  linarith only [mul_le_mul_of_nonneg_right h.cap (sq_nonneg z)]

theorem simple : 10^230*(y*z^9) ≤ z^2 := by
  have t := h.zp
  have q := h.yp
  have e : y*z^6 ≤ 1 := by linarith only [h.linear]
  linarith only [h.third,mul_le_mul_of_nonneg_right e (show 0 ≤ z^3 by positivity)]

theorem triple : 10^230*(y^3*z^19) ≤ z^2 := by
  linarith only [mul_le_mul_of_nonneg_right h.narrow (sq_nonneg z)]

end Fine
end A366724.Jet
#print axioms A366724.Jet.Fine.margin
#print axioms A366724.Jet.Fine.offset
#print axioms A366724.Jet.Fine.triple
