import OrchidGate
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Analytic.Polynomial

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

def line (p : Poly) (x y : ℂ → ℂ) (z : ℂ) := aevalAeval (x z) (y z) p

variable {x y : ℂ → ℂ} {z a b : ℂ}

theorem line_add (p q : Poly) (x y : ℂ → ℂ) :
    line (p+q) x y=line p x y+line q x y := by ext1 z;simp [line]
theorem line_sub (p q : Poly) (x y : ℂ → ℂ) :
    line (p-q) x y=line p x y-line q x y := by ext1 z;simp [line]
theorem line_mul (p q : Poly) (x y : ℂ → ℂ) :
    line (p*q) x y=line p x y*line q x y := by ext1 z;simp [line]
theorem line_pow (p : Poly) (n : ℕ) (x y : ℂ → ℂ) :
    line (p^n) x y=line p x y^n := by ext1 z;simp [line]
theorem line_C (p : Polynomial ℚ) (x y : ℂ → ℂ) :
    line (C p) x y=fun z ↦ aeval (x z) p := by ext1 z;simp [line]
theorem line_Y (x y : ℂ → ℂ) : line X x y=y := by ext1 z;simp [line]
theorem line_zero (x y : ℂ → ℂ) : line 0 x y=0 := by ext1 z;simp [line]
theorem line_one (x y : ℂ → ℂ) : line 1 x y=1 := by ext1 z;simp [line]

theorem ae_analytic (p : Polynomial ℚ) (u : AnalyticAt ℂ x z) :
    AnalyticAt ℂ (fun z ↦ aeval (x z) p) z := by
  induction p using Polynomial.induction_on' with
  | add p q v w => simp only [map_add];exact v.add w
  | monomial n a =>
    simp only [← C_mul_X_pow_eq_monomial,map_mul,aeval_C,map_pow,aeval_X]
    exact analyticAt_const.mul (u.pow _)

theorem regular (p : Poly) (u : AnalyticAt ℂ x z) (v : AnalyticAt ℂ y z) :
    AnalyticAt ℂ (line p x y) z := by
  induction p using Polynomial.induction_on' with
  | add p q e h => rw [line_add];exact e.add h
  | monomial n a =>
    rw [← C_mul_X_pow_eq_monomial,line_mul,line_C,line_pow,line_Y]
    exact (ae_analytic a u).mul (v.pow _)

theorem px_Y : px X=0 := by rw [px,swap_Y,derivative_C,map_zero]
theorem py_Y : py X=1 := derivative_X

theorem line_deriv (p : Poly) (u : HasDerivAt x a z) (v : HasDerivAt y b z) :
    HasDerivAt (line p x y) (line (px p) x y z*a + line (py p) x y z*b) z := by
  induction p using Polynomial.induction_on with
  | C c =>
    rw [line_C,px_C,py_C,line_C,line_zero,Pi.zero_apply,zero_mul,add_zero]
    exact (c.hasDerivAt_aeval _).comp z u
  | add p q hp hq =>
    rw [line_add,px_add,py_add,line_add,line_add,Pi.add_apply,Pi.add_apply]
    rw [add_mul,add_mul,add_add_add_comm]
    exact hp.add hq
  | monomial n c ih =>
    rw [pow_succ,← mul_assoc,line_mul,px_mul,py_mul,px_Y,py_Y,mul_zero,mul_one,add_zero,
      line_add,line_mul (px _) X,line_mul (py _) X,line_Y,Pi.add_apply,Pi.mul_apply,Pi.mul_apply]
    rw [show ∀ A B C : ℂ, A*y z*a+(B*y z+C)*b=(A*a+B*b)*y z+C*b by
      intros;ring]
    exact ih.mul v

end
end A366724.Orchid
#print axioms A366724.Orchid.regular
#print axioms A366724.Orchid.line_deriv
