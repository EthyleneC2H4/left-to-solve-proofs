import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Eval.Algebra

/-! Rational data on the leading cubic. -/
namespace A366724.Horizon

/-- Chords from the marked point to its successive multiples. -/
structure Chords where
  x : ℕ → ℚ
  r : ℕ → ℚ
  init : x 1 = 0
  start : x 2 = -19041/784
  first : r 1 = 0
  nonzero : ∀ i, 2 ≤ i → x i ≠ 0
  sum : ∀ i, 1 ≤ i → (30 + r i + r (i+1))*x (i+1)=1568
  product : ∀ i, 1 ≤ i → x i*x (i+1)= -2*r i
  plus : ∀ i, 1 ≤ i → 784*(x i+x (i+1))= -(19041+30*r i+(r i)^2)

namespace Chords
noncomputable section

variable (b : Chords) {i : ℕ}
def q (j : ℕ) := -2/b.x (j+1)
theorem initial : b.q 1=1568/19041 := by rw [q,b.start];norm_num
theorem qne (h : 1 ≤ i) : b.q i ≠ 0 :=
  div_ne_zero (by decide) (b.nonzero _ (by omega))
theorem qx (h : 1 ≤ i) : b.q i*b.x (i+1)= -2 :=
  div_mul_cancel₀ _ (b.nonzero _ (by omega))
theorem step (h : 1 ≤ i) : 784*b.q i+30+b.r i+b.r (i+1)=0 := by
  apply mul_right_cancel₀ (b.nonzero (i+1) (by omega))
  linear_combination 784*b.qx h+b.sum i h

end
end Chords
end A366724.Horizon
#print axioms A366724.Horizon.Chords.step
