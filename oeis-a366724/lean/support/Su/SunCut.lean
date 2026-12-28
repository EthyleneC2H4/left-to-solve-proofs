import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

namespace A366724.Sun
noncomputable section

def P (t : ℝ) := t^4*(1-t)^4*(2*t-1)^2
def Q (t : ℝ) := t^6*(1-t)^4

variable {t : ℝ}

theorem Ppos (t : ℝ) : 0 ≤ P t := by unfold P;positivity
theorem Qpos (t : ℝ) : 0 ≤ Q t := by unfold Q;positivity

theorem cap (u : 0 ≤ t) (v : t ≤ 1) : 3125*P t ≤ 1 := by
  let z := t*(1-t)
  have zp : 0 ≤ z := mul_nonneg u (sub_nonneg.mpr v)
  rw [← sub_nonneg,show 1-3125*P t=(1-5*z)^2*(1+10*z+75*z^2+500*z^3) by unfold z P;ring]
  positivity

theorem outside (u : 25*t ≤ 16 ∨ 4 ≤ 5*t) (s : 0 ≤ t) :
    3*Q (t^2) ≤ 16*P (t^2) := by
  have f : 3*(t^2)^2 ≤ 16*(2*t^2-1)^2 := by
    rcases u with e|e
    · have r : 7*t^2 ≤ 16*(1-2*t^2) := by
        nlinarith only [pow_le_pow_left₀ (by positivity) e 2]
      have k := pow_le_pow_left₀ (by positivity) r 2
      linarith only [k,pow_nonneg s 4]
    have r : 7*t^2 ≤ 16*(2*t^2-1) := by
      nlinarith only [pow_le_pow_left₀ (by norm_num) e 2]
    have k := pow_le_pow_left₀ (by positivity) r 2
    linarith only [k,pow_nonneg s 4]
  unfold P Q
  linarith only [mul_le_mul_of_nonneg_left f (show 0 ≤ (t^2)^4*(1-t^2)^4 by positivity)]

theorem center (u : 16 ≤ 25*t) (v : 5*t ≤ 4) : 7*t^4*(1+t)^2 ≤ 16*(2*t-1) := by
  have tp : 0 ≤ t := by linarith
  have a := mul_nonneg (sub_nonneg.mpr u) (sub_nonneg.mpr v)
  have b := mul_nonneg a (show 0 ≤ 7*t^4/125+602*t^3/3125+23807*t^2/78125+
    664412*t/1953125+16300592/48828125 by positivity)
  linarith only [b,v]

theorem middle (u : 16 ≤ 25*t) (v : 5*t ≤ 4) : 3*Q (t^2) ≤ 16*P t := by
  have k := pow_le_pow_left₀ (by positivity) (center u v) 2
  have z : 3*(t^4*(1+t)^2)^2 ≤ 16*(2*t-1)^2 := by
    linarith only [k,sq_nonneg (t^4*(1+t)^2)]
  unfold P Q
  linarith only [mul_le_mul_of_nonneg_left z (show 0 ≤ t^4*(1-t)^4 by positivity)]

theorem twins (u : 0 ≤ t) (n : ℕ) :
    (3:ℝ)^n * Q (t^2)^n ≤ 16^n*(P (t^2)^n+P t^n) := by
  rcases le_total (25*t) 16 with a|a
  · have g := pow_le_pow_left₀ (mul_nonneg (by norm_num) (Qpos _)) (outside (.inl a) u) n
    rw [mul_pow,mul_pow] at g
    exact g.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (pow_nonneg (Ppos _) n)) (by positivity))
  rcases le_total (5*t) 4 with b|b
  · have g := pow_le_pow_left₀ (mul_nonneg (by norm_num) (Qpos _)) (middle a b) n
    rw [mul_pow,mul_pow] at g
    exact g.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (pow_nonneg (Ppos _) n)) (by positivity))
  have g := pow_le_pow_left₀ (mul_nonneg (by norm_num) (Qpos _)) (outside (.inr b) u) n
  rw [mul_pow,mul_pow] at g
  exact g.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (pow_nonneg (Ppos _) n)) (by positivity))

end
end A366724.Sun
#print axioms A366724.Sun.cap
#print axioms A366724.Sun.twins
