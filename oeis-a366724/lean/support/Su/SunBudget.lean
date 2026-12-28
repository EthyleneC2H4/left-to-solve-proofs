import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

namespace A366724.Sun
variable {n v K : ℕ}

theorem check_weight (low : 32 ≤ n) : 24*(10*n+11)*3^n < 4^n := by
  induction n,low using Nat.le_induction with
  | base => decide +kernel
  | succ n s h =>
    rw [pow_succ,pow_succ]
    have w := Nat.mul_le_mul_right (3^n) (show 3*(10*(n+1)+11) ≤ 4*(10*n+11) by omega)
    linarith only [h,w]

theorem check_rate (low : 32 ≤ n) : (64*(10*n+11))^3 ≤ 256^n := by
  induction n,low using Nat.le_induction with
  | base => decide +kernel
  | succ n s h =>
    rw [pow_succ 256]
    have t := Nat.pow_le_pow_left (show 64*(10*(n+1)+11) ≤ 2*(64*(10*n+11)) by omega) 3
    linarith only [h,t,Nat.zero_le (256^n)]

theorem budget (big : 2^v ≤ K) (low : 32 ≤ n) (s : 10*n+1 ≤ v) (t : v ≤ 10*n+10) :
    (64*(v+1)*2^(4*n))^3 ≤ K^2 ∧
    6*16^n*(144^n*(4*(v+1))) < K*3^n ∧ 2*(144^n*(4*(v+1))) < K := by
  have f : 1024^n ≤ K := by
    rw [show (1024:ℕ)=2^10 by decide,← pow_mul]
    exact (Nat.pow_le_pow_right (by decide) (by omega)).trans big
  have b : 24*(v+1)*3^n < 4^n :=
    lt_of_le_of_lt (Nat.mul_le_mul_right _
      (Nat.mul_le_mul_left 24 (by omega))) (check_weight low)
  have c : (64*(v+1))^3 ≤ 256^n :=
    (Nat.pow_le_pow_left (Nat.mul_le_mul_left 64 (by omega)) 3).trans (check_rate low)
  have w : 6*16^n*(144^n*(4*(v+1))) < K*3^n := by
    have y := Nat.mul_lt_mul_of_pos_right b (by positivity : 0 < (768:ℕ)^n)
    have z := Nat.mul_le_mul_right (3^n) f
    rw [mul_assoc,← mul_pow,← mul_pow] at y
    rw [← mul_pow] at z
    rw [show 6*16^n*(144^n*(4*(v+1)))=24*(v+1)*(16^n*144^n) by ring,← mul_pow]
    exact y.trans_le z
  refine ⟨?_,w,?_⟩
  · rw [mul_pow, pow_mul]
    have u := Nat.mul_le_mul_right ((((2:ℕ)^4)^n)^3) c
    have r : (((2:ℕ)^4)^n)^3=((2^4)^3)^n := by
      rw [← pow_mul (2^4:ℕ) n 3,← pow_mul (2^4:ℕ) 3 n,mul_comm n]
    rw [r] at u ⊢
    rw [← mul_pow] at u
    have d := Nat.pow_le_pow_left f 2
    rw [show ((1024:ℕ)^n)^2=(1024^2)^n by rw [← pow_mul,← pow_mul,mul_comm n]] at d
    exact u.trans d
  have e := Nat.mul_le_mul_right (144^n*(4*(v+1))) (Nat.pow_le_pow_left (by decide : (3:ℕ) ≤ 16) n)
  suffices 2*(144^n*(4*(v+1)))*3^n < K*3^n from Nat.lt_of_mul_lt_mul_right this
  linarith only [w,e,Nat.zero_le (16^n*(144^n*(4*(v+1))))]

end A366724.Sun
#print axioms A366724.Sun.budget

