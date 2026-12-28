import BiasBudget
import BiasBar
namespace A366724.Narrowing
open Seven (heading)
variable {K A m k : ℕ}

structure Placed (K A m k n : ℕ) : Prop where
  bottom : A+4 ≤ k
  top : k+4 ≤ K
  left : -(140:ℤ)*k^2 ≤ 10*heading k n m
  right : 10*heading k n m ≤ 220*(k:ℤ)^2
  upper : 10*heading k n m > 121*(k:ℤ)^2 → K ≤ A+10
  lower : heading k n m < 0 → K ≤ A+12

namespace Brief
variable (p : Brief K A m)
include p

theorem bar (many : A+9 ≤ K) : ∃ k n, Placed K A m k n := by
  have k0 := p.high
  have few := p.short
  have y := Nat.pow_le_pow_left (show 978*K ≤ 1000*(A+4) by omega) 2
  have e : 95*K^2 ≤ 100*(A+4)^2 := by linarith only [y,Nat.zero_le (K^2)]
  have m1 (L H : ℕ) (ll : 51*(K-A+1) ≤ 120*(K-4-(A+4))+L+H) :
      240*m ≤ (120*(K-4-(A+4))+L+H)*(A+4)^2 := by
    have u := Nat.mul_le_mul ll e
    linarith only [p.cap,u,Nat.zero_le ((K-A+1)*K^2)]
  by_cases ten : K ≤ A+10
  · have f : 48*(K-A+1) ≤ 120*(K-4-(A+4))+140+220 := by omega
    have s : 240*m ≤ (120*(K-4-(A+4))+140+220)*(A+4)^2 := by
      have u := Nat.mul_le_mul f e
      linarith only [p.ten ten,u,Nat.zero_le ((K-A+1)*K^2)]
    obtain ⟨k,n,l,u,a,b⟩ := Bias.choose_bar (j:=A+4) (k:=K-4)
      (by omega) (by omega) (by decide) p.step s
    exact ⟨k,n,l,by omega,a,b,fun _ ↦ ten,fun _ ↦ by omega⟩
  by_cases twelve : K ≤ A+12
  · have s := m1 140 121 (by omega)
    obtain ⟨k,n,l,u,a,b⟩ := Bias.choose_bar (j:=A+4) (k:=K-4)
      (by omega) (by omega) (by decide) p.step s
    push_cast at a b
    exact ⟨k,n,l,by omega,a,by linarith only [b,sq_nonneg (k:ℤ)],
      fun h ↦ (h.not_ge b).elim,fun _ ↦ twelve⟩
  have s := m1 0 121 (by omega)
  obtain ⟨k,n,l,u,a,b⟩ := Bias.choose_bar (j:=A+4) (k:=K-4)
    (by omega) (by omega) (by decide) p.step s
  push_cast at a b
  exact ⟨k,n,l,by omega,by linarith only [a,sq_nonneg (k:ℤ)],
    by linarith only [b,sq_nonneg (k:ℤ)],fun h ↦ (h.not_ge b).elim,
    fun h ↦ by linarith only [h,a]⟩

theorem mid (bot : A+4 ≤ k) : 2400*m ≤ 51*k^3 := by
  have := p.short
  have := p.high
  have s := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 18 by omega)
  have a := Nat.mul_le_mul_right (k^2) (show 587 ≤ k by omega)
  have c := Nat.pow_le_pow_left (show 9*K ≤ 10*k by omega) 2
  linarith only [p.cap,s,c,a,Nat.zero_le (k^2)]

theorem lower (bot : A+4 ≤ k) (n : K ≤ A+12) : 24000*m ≤ 125*k^3 := by
  have := p.high
  have s := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 13 by omega)
  have p1 := Nat.pow_le_pow_left (show 98*K ≤ 100*k by omega) 2
  have p2 := Nat.mul_le_mul_right (k^2) (show 592 ≤ k by omega)
  linarith only [p.cap,s,p1,p2,Nat.zero_le (k^2)]

theorem upper (bot : A+4 ≤ k) (n : K ≤ A+10) : 24000*m ≤ 85*k^3 := by
  have := p.high
  have s := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 11 by omega)
  have p1 := Nat.pow_le_pow_left (show 99*K ≤ 100*k by omega) 2
  have p2 := Nat.mul_le_mul_right (k^2) (show 594 ≤ k by omega)
  linarith only [p.ten n,s,p1,p2,Nat.zero_le (k^2)]

theorem eight (l : K ≤ A+8) : 10*m ≤ 17*(K-1)^2 := by
  have := p.high
  have s := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 9 by omega)
  have p1 := Nat.pow_le_pow_left (show 998*K ≤ 1000*(K-1) by omega) 2
  linarith only [p.ten (by omega),s,p1,Nat.zero_le (K^2)]

end Brief
end A366724.Narrowing
#print axioms A366724.Narrowing.Brief.bar
#print axioms A366724.Narrowing.Brief.eight
