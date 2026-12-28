import FoldTarget
import ScaleHit

namespace A366724.Bay.Fold
open MW Contact Secant
variable {x m : ℤ}

theorem high_limit {d : ℕ} (s : 6 ≤ m) (h : plane x m=0) (e : 6+d ≤ digits 511) :
    10^d < m := by
  by_contra! b
  have z := image h (project h s).1.ne'
  obtain ⟨P,t,v⟩ := address h s
  have y : P.num ≤ 10^digits 511 := by
    apply le_trans v.le
    apply le_trans (mul_le_mul (by decide : (254000:ℤ) ≤ 10^6) b
      (show 0 ≤ m by omega) (by decide))
    rw [← pow_add]
    exact pow_le_pow_right₀ (by decide) e
  obtain ⟨i,j,k,l,r⟩ := raised 511 (pt z) P t y
  exact excluded h s k.le l.le r

set_option maxRecDepth 7000 in
theorem big : 6+(10^308:ℕ) ≤ digits 511 := by decide +kernel

theorem tall (h : x^3-47*x*m^2-144*m^3-29*x+192=0) (s : 6 ≤ m) :
    10^(10^308:ℕ) < m := high_limit s h big

theorem gap {a m : ℕ} (h : Hit a m m) : 10^(10^308:ℕ) < m := by
  have y := Filters.beyond h
  have z := tall (actual_plane h) (by omega)
  apply Int.ofNat_lt.mp
  rw [Nat.cast_pow,Nat.cast_ofNat]
  exact z

theorem two_primes {a b c k p q i j : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) (w : k ∣ p^i*q^j) :
    10^(10^308:ℕ) < c-b := by
  have u := (two_large ha ab bc l r hp hq w).1
  let m := c-b
  have x : b=a+(m+m) := by unfold m;omega
  have e : c=a+(m+m)+m := by unfold m;omega
  apply gap (a:=a)
  refine ⟨ha,by omega,by omega,?_⟩
  change Q a+Q (a+(m+m)+m)=2*Q (a+(m+m))
  rw [← e,← x]
  linarith only [l,r]

end A366724.Bay.Fold
#check @A366724.Bay.Fold.tall
#print axioms A366724.Bay.Fold.tall
#print axioms A366724.Bay.Fold.gap
#print axioms A366724.Bay.Fold.two_primes
