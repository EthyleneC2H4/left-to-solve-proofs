import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace A366724.Sprig

variable {M : ℤ} {T : ℕ}

theorem round_pos (x y : ℤ) (hy : 0 < y) : ∃ z : ℤ, 2 * |x-z*y| ≤ |y| := by
  have p := Int.emod_add_mul_ediv x y
  have q := Int.emod_nonneg x hy.ne'
  have r := Int.emod_lt_of_pos x hy
  rw [abs_of_pos hy]
  by_cases h : 2*(x%y) ≤ y
  · refine ⟨x/y,?_⟩
    rw [mul_comm (x/y),show x-y*(x/y)=x%y by omega,abs_of_nonneg q]
    exact h
  refine ⟨x/y+1,?_⟩
  rw [add_mul,one_mul,mul_comm (x/y),show x-(y*(x/y)+y)=x%y-y by omega,
    abs_of_neg (by omega)]
  omega

theorem round_int (x y : ℤ) (hy : y ≠ 0) : ∃ z : ℤ, 2 * |x-z*y| ≤ |y| := by
  rcases hy.lt_or_gt with n|p
  · obtain ⟨z,w⟩ := round_pos x (-y) (by omega)
    exact ⟨-z,by simpa only [neg_mul,mul_neg,abs_neg] using w⟩
  exact round_pos x y p

def cell (m : 0 < M) (t : 0 < T) (x : ℤ) : Fin T :=
  ⟨((x%M)*(T:ℤ)/M).toNat,by
    have l : 0 < (T:ℤ) := by omega
    have e := Int.ediv_lt_of_lt_mul m (b:=(T:ℤ)) (by
      rw [mul_comm (T:ℤ)]
      exact mul_lt_mul_of_pos_right (Int.emod_lt_of_pos x m) l)
    omega⟩

theorem same_cell (m : 0 < M) (t : 0 < T) {x y : ℤ}
    (eq : cell m t x=cell m t y) :
    (T:ℤ) * |(x-y)-M*(x/M-y/M)| < M := by
  have eq' := congrArg (fun z : Fin T ↦ z.val) eq
  change ((x%M)*(T:ℤ)/M).toNat=((y%M)*(T:ℤ)/M).toNat at eq'
  have pos (v : ℤ) : 0 ≤ (v%M)*(T:ℤ)/M :=
    Int.ediv_nonneg (mul_nonneg (Int.emod_nonneg v m.ne') (by omega)) m.le
  have e : (x%M)*(T:ℤ)/M=(y%M)*(T:ℤ)/M := by have := pos x;have := pos y;omega
  have l := Int.ediv_mul_le ((x%M)*(T:ℤ)) m.ne'
  have r := Int.lt_ediv_add_one_mul_self ((x%M)*(T:ℤ)) m
  rw [e] at l r
  have p := Int.ediv_mul_le ((y%M)*(T:ℤ)) m.ne'
  have q := Int.lt_ediv_add_one_mul_self ((y%M)*(T:ℤ)) m
  rw [mul_sub,show x-y-(M*(x/M)-M*(y/M))=x%M-y%M by
    have := Int.emod_add_mul_ediv x M
    have := Int.emod_add_mul_ediv y M
    omega, mul_comm, ← abs_of_nonneg (Int.natCast_nonneg T),← abs_mul,abs_lt]
  constructor <;> linarith only [p,q,l,r]

end A366724.Sprig
#print axioms A366724.Sprig.round_int
#print axioms A366724.Sprig.same_cell
