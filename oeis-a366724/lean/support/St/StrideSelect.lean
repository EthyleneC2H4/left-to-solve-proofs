import StrideWindow
namespace A366724.Step
open RowTest
variable {k j p m x : ℕ}

theorem width_sq (h : 2*j ≤ k+1) :
    4*width k j+(k+1-2*j)^2=(k+1)^2 := by
  have r : (k+1-j)+j=k+1 := Nat.sub_add_cancel (by omega)
  have t : (k+1-2*j)+2*j=k+1 := Nat.sub_add_cancel h
  have a : k+1-j=(k+1-2*j)+j := by omega
  unfold width
  rw [a]
  calc
    _ = ((k+1-2*j)+2*j)^2 := by ring
    _ = _ := by rw [t]

structure Band (k m p : ℕ) : Prop where
  high : 100 ≤ k
  low : 5 ≤ p
  bot : 4*m+k^2 ≤ p*k^2
  top : p*k^2 ≤ 4*m+32*k^2
  dense : 2*p*(k+1)^2 ≤ 9*m
  thin : 500000*p^3 ≤ k^2

namespace Band
variable (q : Band k m p)
include q

theorem step_cap : 100*p ≤ k := by
  by_contra! bad
  have z := Nat.pow_lt_pow_left bad (by decide : 2 ≠ 0)
  have t := Nat.mul_le_mul_right (p^2) q.low
  linarith only [z,t,q.thin,Nat.zero_le (p^2)]

theorem left (hit : m ≤ p*width k j) (hj : 2*j ≤ k) : k+1 ≤ 3*j := by
  by_contra! bad
  have t := width_sq (show 2*j ≤ k+1 by omega)
  have u := Nat.pow_lt_pow_left (show k+1 < 3*(k+1-2*j) by omega) (by decide : 2 ≠ 0)
  have v : 9*width k j < 2*(k+1)^2 := by linarith only [u,t]
  have r := Nat.mul_lt_mul_of_pos_left v (show 0 < p by have := q.low;omega)
  linarith only [q.dense,hit,r]

theorem right : m ≤ p*width k (k/2-7*p) := by
  let a := k/2-7*p
  have v := q.step_cap
  have pp := q.low
  have l : k+1-2*a ≤ 15*p := by unfold a;omega
  have t := Nat.mul_le_mul_left p (width_sq (show 2*a ≤ k+1 by unfold a;omega)).ge
  have b := Nat.mul_le_mul_left p (Nat.pow_le_pow_left l 2)
  change m ≤ p*width k a
  linarith only [q.bot,q.thin,t,b,Nat.zero_le (p*k),Nat.zero_le p,Nat.zero_le (p^3)]

theorem select : ∃ j, 2 ≤ j ∧ k+1 ≤ 3*j ∧ 2*(j+7*p) ≤ k ∧
    p*width k (j-1) < m ∧ m ≤ p*width k j := by
  have ex : ∃ i, m ≤ p*width k i := ⟨_,q.right⟩
  let j := Nat.find ex
  have h := q.step_cap
  have ja : j ≤ k/2-7*p := Nat.find_min' ex q.right
  have cap : 2*(j+7*p) ≤ k := by omega
  have t : m ≤ p*width k j := Nat.find_spec ex
  have x := q.left t (by omega)
  have l := q.high
  exact ⟨j,by omega,x,cap,lt_of_not_ge (Nat.find_min ex (by omega : j-1 < j)),t⟩

end Band
end A366724.Step
#print axioms A366724.Step.Band.select
