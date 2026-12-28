import SieveLift
import Sieve48
import SecantPrime
namespace A366724.Secant
open A366724.Contact A366724.Moving
variable {a h m d k p i : ℕ}

theorem floor7 (e : Hit a m d) : 7 ≤ d := by
  have r : Quartic.inc a (m+d)=Quartic.inc (a+(m+d)) m := by
    change P (a+(m+d))-P a=P (a+(m+d)+m)-P (a+(m+d))
    linarith only [e.eq]
  have dp := e.positive
  by_contra! small
  by_cases u : d=1
  · subst d
    exact Quartic.exclude_one e.ha e.hl r
  exact Quartic.exclude_small e.ha (by omega) (by omega) e.hl r

theorem large_jump (e : Hit a m d) : 48 < m+d := by
  have r := floor7 e
  by_contra! small
  exact Filters.none Filters.small (by decide) (by omega : 0 ≤ m+d) (by omega)
    (by omega) (by omega) e

theorem no_prime_power (e : Hit a m d) (hp : p.Prime) :
    ¬total a m d ∣ p^i := by
  intro t
  have v := Solution.date_bound e hp (i:=i) (w:=1) (by decide) (by rwa [mul_one])
  have u := large_jump e
  omega

def Q (x : ℕ) := ((x:ℤ)-1)*((x:ℤ)^3+3*(x:ℤ)^2-10*x+72)

theorem exclude {b c : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (left : Q b-Q a = 24*(k:ℤ)) (right : Q c-Q b=24*(k:ℤ))
    (hp : p.Prime) (t : k ∣ p^i) : False := by
  obtain ⟨h,rfl⟩ := Nat.exists_eq_add_of_le ab.le
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le bc.le
  have y : Actual a h m := by
    refine ⟨ha,by omega,by omega,?_⟩
    change Q a+Q (a+h+m)=2*Q (a+h)
    linarith only [left,right]
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le y.fall.le
  apply no_prime_power (i:=i) y hp
  have w : 24*total a m d = 24*k := by
    rw [← relate,gap]
    change (Q (a+(m+d))-Q a).natAbs=_
    rw [left,Int.natAbs_mul,Int.natAbs_natCast]
    rfl
  rwa [Nat.eq_of_mul_eq_mul_left (by decide : (0:ℕ) < 24) w]

end A366724.Secant
#check @A366724.Secant.exclude
#print axioms A366724.Secant.large_jump
#print axioms A366724.Secant.exclude
