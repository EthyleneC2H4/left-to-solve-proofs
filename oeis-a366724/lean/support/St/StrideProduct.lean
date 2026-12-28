import OMAReductions.R_oeis_a366724_R2
namespace A366724.Step

def common (m x : ℕ) : ℕ → ℕ
  | 0 => 1
  | n+1 => common m x n * (x+n).gcd m

theorem first (m x n : ℕ) : common m x (n+1)=common m (x+1) n*x.gcd m := by
  induction n with
  | zero => simp [common]
  | succ n ih =>
    rw [common,ih,common,show x+1+n=x+(n+1) by omega]
    ring

/-- The product of common divisors in a block of n+1 consecutive integers
    divides the modulus multiplied by n factorial. -/
theorem common_dvd (m x n : ℕ) : common m x (n+1) ∣ m*n.factorial := by
  induction n generalizing x with
  | zero => simpa [common] using Nat.gcd_dvd_right x m
  | succ n ih =>
    have right : common m x (n+1+1) ∣ m*n.factorial*(x+(n+1)) := by
      rw [common]
      exact mul_dvd_mul (ih x) (Nat.gcd_dvd_left _ _)
    have left : common m x (n+1+1) ∣ m*n.factorial*x := by
      rw [first]
      exact mul_dvd_mul (ih (x+1)) (Nat.gcd_dvd_left _ _)
    rw [mul_add] at right
    rw [Nat.factorial_succ,mul_comm (n+1),← mul_assoc]
    exact (Nat.dvd_add_right left).mp right

variable {m x n A R : ℕ}

theorem lower_product
    (ineq : ∀ i, i < n → A < R*((x+i).gcd m)^2) :
    A^n ≤ R^n * (common m x n)^2 := by
  induction n with
  | zero => simp [common]
  | succ n ih =>
    have low := ih (fun i hi ↦ ineq i (by omega))
    rw [pow_succ,common,pow_succ R,mul_pow]
    exact (Nat.mul_le_mul low (ineq n (by omega)).le).trans_eq (by ring)

theorem combine (hm : 0 < m)
    (ineq : ∀ i, i ≤ n → A < R*((x+i).gcd m)^2) :
    A^(n+1) ≤ R^(n+1) * (m*n.factorial)^2 := by
  have t := lower_product (x:=x) (n:=n+1) (m:=m) (R:=R) (fun i hi ↦ ineq i (by omega))
  have g := Nat.le_of_dvd (Nat.mul_pos hm n.factorial_pos) (common_dvd m x n)
  exact t.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left g 2))

end A366724.Step
#print axioms A366724.Step.common_dvd
#print axioms A366724.Step.combine
