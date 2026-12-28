import CubicApprox
namespace A366724.Jet
open Series

namespace Sheet
variable {s x : Vec ℝ} {w : Sheet} {y z : ℝ}

theorem factor_error {a b t : ℝ} (q : 10^100*|a| ≤ t) (h : |b| ≤ 1000) :
    |b*a| ≤ t/10^75 := by
  rw [abs_mul]
  linarith only [mul_le_mul_of_nonneg_right h (abs_nonneg a),q,abs_nonneg a]

theorem cost_error (h : w.Good) (b : Fine y z) (i : Index) (q : |fee (s i)| ≤ 1000) :
    |ratio s i*(val (z/8) (disp w.form i)-w.v0 z i)| ≤ z^(1+w.step)/10^75 :=
  factor_error (shift_error h b i) q

set_option maxHeartbeats 1000000 in
theorem tight (h : w.Good) (step : w.step ≤ 1)
    (p : ∀ i, Point i y z (x i) (s i)) :
    10^40*|exactForm w.form x-w.model s y z| ≤ z^(1+w.step) := by
  have b := (p 0).fine
  have z1 := b.zp
  have v : z^2 ≤ z^(1+w.step) :=
    pow_le_pow_of_le_one z1.le b.small (by omega)
  have k : |exactForm w.form x-predict w.form s y z| ≤ z^(1+w.step)/10^75 := by
    apply (le_div_iff₀ (by norm_num)).mpr
    rw [mul_comm]
    exact (actual h.norm p).trans v
  have c := abs_le.mp k
  have a := high_error h b
  have d := low_error h b
  rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^100),abs_le] at a d
  have f (i : Index) := abs_le.mp (cost_error (s:=s) h b i (p i).price)
  have q : 0 ≤ z^(1+w.step) := by positivity
  unfold predict dot at c
  unfold model dot
  rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^40),abs_le]
  constructor <;> linarith only [c,a,d,f 0,f 1,f 2,f 3,q]

end Sheet
end A366724.Jet
#print axioms A366724.Jet.Sheet.tight
