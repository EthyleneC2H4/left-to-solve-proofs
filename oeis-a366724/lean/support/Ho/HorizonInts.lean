import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Int.GCD

/-! Denominators along a sequence of rational abscissas. -/
namespace A366724.Horizon

def Deep (k : ℕ) (x : ℚ) : Prop :=
  ∃ a b : ℤ, Odd a ∧ (2:ℤ)^k ∣ b ∧ x*b=a

variable {k : ℕ} {x : ℚ}

theorem deepen (t : Deep k x) {w : ℚ}
    (e : 4*(x^3-162*x)*w=(x^2+162)^2) : Deep (k+1) w := by
  obtain ⟨a,b,ha,⟨z,hz⟩,f⟩ := t
  refine ⟨(a^2+162*b^2)^2,4*(a^3-162*a*b^2)*b,?_,?_,?_⟩
  · exact ((ha.pow).add_even ((show Even (162:ℤ) by decide).mul_right _)).pow
  · refine ⟨2*(a^3-162*a*b^2)*z,?_⟩
    rw [pow_succ (2:ℤ) k]
    linear_combination 4*(a^3-162*a*b^2)*hz
  push_cast
  rw [← f]
  linear_combination (b:ℚ)^4 * e

theorem not_root (t : Deep k x) : x^3-162*x ≠ 0 := by
  obtain ⟨a,b,ha,_,f⟩ := t
  intro eq
  have o := Int.odd_iff.mp ((ha.pow (n:=3)).sub_even ((show Even (162:ℤ) by decide).mul_right (a*b^2)))
  have h : (a:ℚ)^3-162*((a:ℚ)*b^2)=0 := by
    rw [← f]
    linear_combination (b:ℚ)^3 * eq
  rw [show a^3-162*(a*b^2)=0 by exact_mod_cast h] at o
  contradiction

theorem depth_bound (t : Deep k x) : k < x.den := by
  obtain ⟨a,b,⟨z,h⟩,g,f⟩ := t
  have co : IsCoprime (2:ℤ) a := by
    refine ⟨-z,1,?_⟩
    rw [h]
    ring
  have j : x.num * b = (x.den:ℤ)*a := by
    have eq : (x.num:ℚ)*b = (x.den:ℚ)*a := by
      rw [← f,← mul_assoc,mul_comm (x.den:ℚ)]
      have r := (div_eq_iff (show (x.den:ℚ) ≠ 0 by exact_mod_cast x.den_nz)).mp x.num_div_den
      rw [← r]
    exact_mod_cast eq
  have y : (2:ℤ)^k ∣ (x.den:ℤ) :=
    co.pow_left.dvd_of_dvd_mul_right (j ▸ dvd_mul_of_dvd_right g x.num)
  have h2 : 2^k ∣ x.den := by exact_mod_cast y
  exact (Nat.lt_two_pow_self).trans_le (Nat.le_of_dvd x.den_pos h2)

end A366724.Horizon
#print axioms A366724.Horizon.depth_bound
#print axioms A366724.Horizon.deepen
#print axioms A366724.Horizon.not_root

