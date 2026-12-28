import KiteSupply
import KiteAux

namespace A366724.Kite
open Finset
noncomputable section

open Rind

variable {Z M q d e : ℕ}

theorem Supply.real_base (s : Supply Z M q d e) : 1 ≤ (Z:ℝ) := by exact_mod_cast s.base

theorem power_bound {i j k t n : ℕ} (l : i+j+k*t ≤ n) (z : 1 ≤ Z) :
    Z^i*Z^j*(Z^k)^t ≤ Z^n := by
  rw [← pow_add,← pow_mul,← pow_add]
  exact Nat.pow_le_pow_right z l

theorem Supply.cap_rate (s : Supply Z M q d e) : rate (32*q) (4*M) ≤ (Z:ℝ)^500 := by
  have b : 10*den*4 ≤ Z^4 := le_trans (by decide +kernel : 10*den*4 ≤ 1048576^4)
    (Nat.pow_le_pow_left s.z _)
  have y : 10*den*4*M*(32*q+1)^3 ≤ Z^500 := by
    apply (Nat.mul_le_mul (Nat.mul_le_mul b s.scale) (Nat.pow_le_pow_left s.space 3)).trans
    exact power_bound (by decide) s.base
  have u := (Nat.cast_le (α:=ℝ)).mpr y
  push_cast at u
  unfold rate
  push_cast
  linarith only [u]

set_option maxRecDepth 6000 in
theorem Supply.quota_ok (s : Supply Z M q d e) (n : ℕ) (v : n < 32*q) :
    quota ((((32*q:ℕ):ℝ)+1)^(d+e+1)) (rate (32*q) (4*M)) n ≤
      ((Z^(800*(32*q)):ℕ):ℝ) := by
  let K := 32*q
  have m : ((K:ℝ)+1) ≤ (Z:ℝ)^135 := by exact_mod_cast s.space
  have l : n.factorial ≤ (Z^135)^n :=
    (Nat.factorial_le_pow n).trans (Nat.pow_le_pow_left (by have := s.space;omega) n)
  have q₁ : 0 ≤ rate (32*q) (4*M) := rate_pos _ (by positivity)
  unfold quota
  have u := mul_le_mul (pow_le_pow_left₀ (by positivity) m (d+e+1))
    (pow_le_pow_left₀ q₁ s.cap_rate n) (by positivity) (by positivity)
  have a : (n.factorial:ℝ) ≤ ((Z:ℝ)^135)^n := by exact_mod_cast l
  have j₁ : 0 ≤ ((Z:ℝ)^135)^(d+e+1) := pow_nonneg (pow_nonneg (Nat.cast_nonneg _) _) _
  have j₂ : 0 ≤ ((Z:ℝ)^500)^n := pow_nonneg (pow_nonneg (Nat.cast_nonneg _) _) _
  apply (mul_le_mul u a (by positivity) (mul_nonneg j₁ j₂)).trans
  rw [← pow_mul,← pow_mul,← pow_mul,← pow_add,← pow_add,Nat.cast_pow]
  exact pow_le_pow_right₀ s.real_base (by have := s.spare;omega)

theorem Supply.cap_out (s : Supply Z M q d e) :
    (2:ℝ)^(d+e)*((e+1:ℝ)*((d+1:ℝ)*((Z^q:ℕ):ℝ))) ≤ (Z:ℝ)^(2*q) := by
  have m : 2^(d+e)*((e+1)*((d+1)*Z^q)) ≤ Z^(2*q) := by
    rw [← mul_assoc (e+1),mul_comm (e+1) (d+1)]
    apply (Nat.mul_le_mul (Nat.pow_le_pow_left (show 2 ≤ Z by have := s.z;omega) (d+e))
      (Nat.mul_le_mul_right _ s.other)).trans
    rw [← pow_add,← pow_add]
    exact Nat.pow_le_pow_right s.base (by have := s.spare;omega)
  exact_mod_cast m

end
end A366724.Kite
#print axioms A366724.Kite.Supply.cap_rate
#print axioms A366724.Kite.Supply.quota_ok
#print axioms A366724.Kite.Supply.cap_out

