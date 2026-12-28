import GateEntry
import ScaleTall
namespace A366724.Bay
open Contact Secant

variable {a b c k m d p q i j : ℕ}

theorem big_jump (h : Hit a m m) : 10^2009769 < m := by
  have y := Filters.beyond h
  have z := Scope.tall (actual_plane h) (by omega)
  apply Int.ofNat_lt.mp
  rw [Nat.cast_pow,Nat.cast_ofNat]
  exact z

theorem fourth {m : ℕ} (h : 10^2009769 < m) : 10^8039076 < m^4 := by
  rw [show 8039076=2009769*4 from rfl,pow_mul]
  exact Nat.pow_lt_pow_left h (by decide)

theorem ample {n : ℕ} (f : 5 ≤ n) (h : 10^n < m) : 50000 < m :=
  lt_of_le_of_lt ((by decide : 50000 ≤ (10:ℕ)^5).trans
    (Nat.pow_le_pow_right (by decide : 0 < 10) f)) h

theorem if_two (h : Hit a m m) :
    10^2009769 < m ∧ 9*m ≤ 2*a ∧ 57*10^8039076 < total a m m := by
  have v := big_jump h
  have t := ample (n:=2009769) (by decide) v
  obtain ⟨y,z⟩ := force_scale h t
  exact ⟨v,y,lt_trans (Nat.mul_lt_mul_of_pos_left (fourth v) (by decide : 0 < 57)) z⟩

theorem two_power (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) (w : k ∣ p^i*q^j) :
    10^2009769 < c-b ∧ 57*10^8039076 < k := by
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc l r
  have t := (new_pair examined e hp hq w).1
  subst d
  rw [Nat.add_sub_cancel_left]
  exact ⟨(if_two e).1,(if_two e).2.2⟩

end A366724.Bay
#check @A366724.Bay.two_power
#print axioms A366724.Bay.if_two
#print axioms A366724.Bay.two_power
