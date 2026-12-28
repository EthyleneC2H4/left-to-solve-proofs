import FiberData
import FiberDivide

namespace A366724.Fiber
variable {g a b c : ℕ}

def Balanced (b g : ℕ) := b^5 < g^22 ∧ g^22 < b^6

theorem swap_power (x m n : ℕ) : (x^m)^n=(x^n)^m := by
  rw [← pow_mul,← pow_mul,Nat.mul_comm]

theorem balance (high : 10^9990 < b)
    (l : b^9 ≤ g^39*10^1200) (u : g^41 ≤ 10^1323*b^11) : Balanced b g := by
  have bp : 0 < b := lt_trans (by positivity) high
  constructor
  · by_contra! bad
    have t := Nat.pow_le_pow_left l 22
    have s := Nat.pow_le_pow_left bad 39
    rw [mul_pow,← pow_mul b,swap_power g 39 22] at t
    rw [← pow_mul b] at s
    have z : (10^1200)^22 < b^3 := by
      exact lt_trans (by decide +kernel : ((10:ℕ)^1200)^22 < (10^9990)^3)
        (Nat.pow_lt_pow_left high (by decide : 3 ≠ 0))
    have cf := Nat.mul_lt_mul_of_pos_left z (pow_pos bp (5*39))
    rw [← pow_add, show (5:ℕ)*39+3=9*22 by decide] at cf
    apply Nat.not_le_of_gt cf
    refine Nat.le_trans t ?_
    exact Nat.mul_le_mul_right _ s
  by_contra! bad
  have t := Nat.pow_le_pow_left u 22
  have s := Nat.pow_le_pow_left bad 41
  rw [mul_pow,← pow_mul b,swap_power g 41 22] at t
  rw [← pow_mul b] at s
  have z : (10^1323)^22 < b^4 := by
    exact lt_trans (by decide +kernel : ((10:ℕ)^1323)^22 < (10^9990)^4)
      (Nat.pow_lt_pow_left high (by decide : 4 ≠ 0))
  have cf := Nat.mul_lt_mul_of_pos_right z (pow_pos bp (11*22))
  rw [← pow_add, show (4:ℕ)+11*22=6*41 by decide] at cf
  exact cf.not_ge (s.trans t)

structure Candidate (b c : ℕ) : Prop where
  large : 10^9990 < b
  cone : Cone b c
  zero : Equation b c

theorem first (h : Candidate b c) : Balanced b (b.gcd (c+1)) :=
  balance h.large
    (common_lower (a:=1) h.cone h.zero low1 low1_ok)
    (common_upper (a:=1) h.cone h.zero (Or.inl rfl) high1 high1_ok)

theorem second (h : Candidate b c) : Balanced b (b.gcd (c+6)) :=
  balance h.large
    (common_lower (a:=6) h.cone h.zero low6 low6_ok)
    (common_upper (a:=6) h.cone h.zero (Or.inr rfl) high6 high6_ok)

theorem pair (h : Candidate b c) :
    let f := b.gcd (c+1)
    let g := b.gcd (c+6)
    b^5 < f^22 ∧ f^22 < b^6 ∧ b^5 < g^22 ∧ g^22 < b^6 ∧ f.gcd g ∣ 5 := by
  let f := b.gcd (c+1)
  let g := b.gcd (c+6)
  obtain ⟨a,d⟩ := first h
  obtain ⟨r,t⟩ := second h
  have x : f.gcd g ∣ c+1 := (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _)
  have y : f.gcd g ∣ c+6 := (Nat.gcd_dvd_right _ _).trans (Nat.gcd_dvd_right _ _)
  exact ⟨a,d,r,t,by rw [show (5:ℕ)=c+6-(c+1) by omega];exact Nat.dvd_sub y x⟩
end A366724.Fiber
#check @A366724.Fiber.pair
#print axioms A366724.Fiber.pair
