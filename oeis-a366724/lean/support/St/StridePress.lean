import StrideSelect
namespace A366724.Step
open RowTest
variable {k j p m x L : ℕ}

theorem gap_small (high : 100 ≤ k) (l : k+1 ≤ 3*j) (r : 2*j ≤ k) :
    k^2 ≤ 5*width k (j-1) := by
  have z := Nat.pow_le_pow_left (show 5*(k+1-2*(j-1)) ≤ 2*k by omega) 2
  have t := width_sq (show 2*(j-1) ≤ k+1 by omega)
  linarith only [z,t,Nat.zero_le k,Nat.zero_le (k^2)]

theorem enough (thin : 500000*p^3 ≤ k^2) (s : p*x^2 ≤ 33*k^2) :
    120*p^2*x ≤ k^2 := by
  by_contra! h
  have z := Nat.pow_lt_pow_left h (by decide : 2 ≠ 0)
  have t := Nat.mul_le_mul thin s
  linarith only [z,t,Nat.zero_le (p^4*x^2)]

namespace Band
variable (q : Band k m p)
include q

theorem slope (hit : m ≤ p*width k j) (lo : 2 ≤ j) (hi : 2*j ≤ k) :
    p*(k+1-2*(j-1))^2 ≤ 33*k^2 := by
  have r := q.step_cap
  have t := width_sq (show 2*j ≤ k+1 by omega)
  have w := Nat.mul_le_mul_left p t.le
  have c := Nat.mul_le_mul_left p (Nat.pow_le_pow_left
    (show k+1-2*(j-1) ≤ k+1-2*j+2 by omega) 2)
  have l := Nat.mul_le_mul_left p (show k+1-2*j ≤ k by omega)
  have sc := Nat.mul_le_mul_right k r
  have v := Nat.mul_le_mul_right p q.high
  linarith only [w,c,l,sc,v,q.top,hit,Nat.zero_le p,Nat.zero_le (p*k)]

theorem restrict (g : Grid k m false L) (full : Local.span k k ≤ L) :
    k < 6*p*(p.gcd (6*m))^2 := by
  obtain ⟨j,j0,s,t,l,r⟩ := q.select
  have pp := q.low
  have a := q.slope r j0 (by omega)
  have b := (enough q.thin a).trans (gap_small q.high s (by omega))
  exact cover g full (by omega : 3 ≤ p) j0 t l r (by linarith only [b]) (by omega)

end Band
end A366724.Step
#print axioms A366724.Step.Band.restrict
