import SieveJoin
import SecantTwo
namespace A366724.Secant
open A366724.Contact A366724.Moving
variable {a m d k p q i j w : ℕ}
namespace Solution
variable (e : Hit a m d)
include e

theorem imbalance : 183 ≤ d := by
  have r := Filters.beyond e
  have t := Quartic.sharp_jumps (l:=m) (a:=a) (floor7 e)
    (by change P (a+(m+d))-P a=P (a+(m+d)+m)-P (a+(m+d));linarith only [e.eq])
  by_contra! small
  have v := Nat.pow_le_pow_left (show d ≤ 182 by omega) 2
  norm_num at v
  omega

theorem remove_one (hp : p.Prime) (wp : 0 < w) (z : total a m d ∣ p^i*w) :
    1042 ≤ w := by
  have a := Filters.beyond e
  have b := date_bound e hp wp z
  omega

theorem remove_two (hp : p.Prime) (hq : q.Prime) (wp : 0 < w)
    (z : total a m d ∣ p*q*w) : 5 ≤ w := by
  have a := Filters.beyond e
  have b := semiprime e hp hq wp z
  by_contra! small
  have k := Nat.pow_le_pow_left (show 48*w ≤ 192 by omega) 2
  norm_num at k
  omega

theorem prime_times (hp : p.Prime) (hq : q.Prime)
    (z : total a m d ∣ p^i*q) :
    p ≠ q ∧ p ∣ common m d ∧ ¬ q ∣ common m d ∧ a+(m+d) < 8*q := by
  have t := Filters.beyond e
  have b := cofactor e hp hq (i:=i) (w:=1) (by decide) (by rwa [mul_one])
    (by norm_num;omega)
  simpa using b

end Solution

theorem recover {b c : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (left : Q b-Q a = 24*(k:ℤ)) (right : Q c-Q b = 24*(k:ℤ)) :
    ∃ d m : ℕ, b=a+(m+d) ∧ c=b+m ∧ Hit a m d ∧ total a m d=k := by
  obtain ⟨h,rfl⟩ := Nat.exists_eq_add_of_le ab.le
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le bc.le
  have y : Actual a h m := by
    refine ⟨ha,by omega,by omega,?_⟩
    change Q a+Q (a+h+m)=2*Q (a+h)
    linarith only [left,right]
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le y.fall.le
  refine ⟨d,m,rfl,rfl,y,?_⟩
  apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < (24:ℕ))
  rw [← relate,gap]
  change (Q (a+(m+d))-Q a).natAbs=_
  rw [left,Int.natAbs_mul,Int.natAbs_natCast]
  rfl

theorem necessary {b c : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (left : Q b-Q a = 24*(k:ℤ)) (right : Q c-Q b = 24*(k:ℤ)) :
    50000 < b-a ∧ 183 ≤ 2*b-a-c ∧
    (∀ p i w : ℕ, p.Prime → 0 < w → k ∣ p^i*w → 1042 ≤ w) ∧
    (∀ p q w : ℕ, p.Prime → q.Prime → 0 < w → k ∣ p*q*w → 5 ≤ w) := by
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc left right
  have t := Filters.beyond e
  have u := Solution.imbalance e
  exact ⟨by omega,by omega,fun _ _ _ ↦ Solution.remove_one e,fun _ _ _ ↦ Solution.remove_two e⟩

theorem no_semiprime {b c : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (left : Q b-Q a = 24*(k:ℤ)) (right : Q c-Q b = 24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) : ¬ k ∣ p*q := by
  intro t
  have f := (necessary ha ab bc left right).2.2.2 p q 1 hp hq (by decide) (by rwa [mul_one])
  omega

end A366724.Secant
#check @A366724.Secant.necessary
#check @A366724.Secant.no_semiprime
#print axioms A366724.Secant.necessary
#print axioms A366724.Secant.no_semiprime
#print axioms A366724.Secant.Solution.prime_times

