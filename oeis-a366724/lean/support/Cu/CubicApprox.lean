import CubicEstimate
namespace A366724.Jet
open Series

namespace Sheet

noncomputable def v3 (w : Sheet) (z : ℝ) :=
  (w.high:ℝ)*(z/8)^(16+w.step)

noncomputable def v1 (w : Sheet) (z : ℝ) :=
  (w.low:ℝ)*(z/8)^(6+w.step)

noncomputable def v0 (w : Sheet) (z : ℝ) (i : Index) :=
  (w.constant i:ℝ)+w.first i*(z/8)+w.second i*(z/8)^2

noncomputable def model (w : Sheet) (s : Vec ℝ) (y z : ℝ) :=
  y^3*w.v3 z + y/2*w.v1 z - dot (ratio s) (w.v0 z)

variable {y z : ℝ} {w : Sheet} {x : ℝ} {p n : ℕ}

theorem contract (a : 0 ≤ x) (h : Fine y z) (t : 10^230*(x*z^p) ≤ 1)
    {g : ℝ} (u : |g| ≤ 10^105*z^(p+n)) : 10^100*|x*g| ≤ z^n := by
  rw [abs_mul,abs_of_nonneg a]
  rw [pow_add] at u
  have z0 := h.zp
  linarith only [mul_le_mul_of_nonneg_left u a,
    mul_le_mul_of_nonneg_right t (pow_nonneg z0.le n),
    show 0 ≤ x*z^p*z^n by positivity]

theorem high_error (h : w.Good) (b : Fine y z) :
    10^100*|y^3*(val (z/8) (leadingForm w.form)-w.v3 z)| ≤ z^(1+w.step) := by
  apply contract (pow_nonneg b.yp.le 3) b b.narrow
  have r := project b h.principal
  rw [show 17+(1+w.step)=18+w.step by omega]
  simp only [sum,power,Int.cast_neg,neg_mul,← sub_eq_add_neg] at r
  norm_num [v3] at r ⊢
  exact r

theorem low_error (h : w.Good) (b : Fine y z) :
    10^100*|y*(val (z/8) (lower w.form)-w.v1 z)| ≤ z^(1+w.step) := by
  have t : 10^230*(y*z^7) ≤ 1 := by
    have a : y*z^6 ≤ 1 := by linarith only [b.linear]
    linarith only [mul_le_mul_of_nonneg_right a b.zp.le,b.cap]
  apply contract b.yp.le b t
  have r := project b h.correction
  rw [show 7+(1+w.step)=8+w.step by omega]
  simp only [sum,power,Int.cast_neg,neg_mul,← sub_eq_add_neg] at r
  norm_num [v1] at r ⊢
  exact r

theorem shift_error (h : w.Good) (b : Fine y z) (i : Index) :
    10^100*|val (z/8) (disp w.form i)-w.v0 z i| ≤ z^(1+w.step) := by
  have f := project b (h.shift i)
  simp only [sum,val,mul_zero,add_zero] at f
  push_cast at f
  have u : |val (z/8) (disp w.form i)-w.v0 z i| ≤ 10^105*z^(1+(1+w.step)) := by
    rw [show 1+(1+w.step)=2+w.step by omega]
    unfold v0
    convert f using 2 <;> ring
  have l := contract (x:=1) (by norm_num) b (by simpa using b.cap) u
  rwa [one_mul] at l

end Sheet
end A366724.Jet
#print axioms A366724.Jet.Sheet.high_error
#print axioms A366724.Jet.Sheet.low_error
#print axioms A366724.Jet.Sheet.shift_error
