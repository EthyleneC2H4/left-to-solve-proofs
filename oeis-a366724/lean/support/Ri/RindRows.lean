import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace A366724.Rind
open Finset
noncomputable section

abbrev Basis := Fin 6 → ℝ
abbrev Row := Fin 6 → ℤ

def value (z : Basis) (r : Row) := ∑ i, r i*z i
def amount (r : Row) : ℝ := ∑ i, |(r i:ℝ)|

structure Cost (z : Basis) (x H : ℝ) : Prop where
  bound : 0 ≤ H
  act : ∀ i, ∃ r : Row, x*z i=value z r ∧ amount r ≤ H

variable {z : Basis} {x y K H : ℝ}

theorem Cost.weak (h : Cost z x H) (e : H ≤ K) : Cost z x K := by
  refine ⟨h.bound.trans e,?_⟩
  intro i
  obtain ⟨r,t,p⟩ := h.act i
  exact ⟨r,t,p.trans e⟩

theorem integer (z : Basis) (n : ℤ) : Cost z n |(n:ℝ)| := by
  refine ⟨abs_nonneg _,fun i ↦ ⟨fun j ↦ if i=j then n else 0,?_,?_⟩⟩
  · simp [value,ite_mul]
  unfold amount
  rw [sum_eq_single i]
  · simp
  · intro j _ n
    simp [Ne.symm n]
  simp

theorem Cost.plus (h : Cost z x H) (g : Cost z y K) : Cost z (x+y) (H+K) := by
  refine ⟨add_nonneg h.bound g.bound,?_⟩
  intro i
  obtain ⟨r,a,b⟩ := h.act i
  obtain ⟨s,c,d⟩ := g.act i
  refine ⟨r+s,?_,le_trans ?_ (add_le_add b d)⟩
  · rw [add_mul,a,c]
    simp only [value,Pi.add_apply,Int.cast_add,add_mul,Finset.sum_add_distrib]
  unfold amount
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro j _
  rw [Pi.add_apply,Int.cast_add]
  exact abs_add_le _ _

theorem Cost.minus (h : Cost z x H) : Cost z (-x) H := by
  refine ⟨h.bound,?_⟩
  intro i
  obtain ⟨r,a,b⟩ := h.act i
  exact ⟨-r,by rw [neg_mul,a];simp [value],by simpa [amount] using b⟩

theorem Cost.diff (h : Cost z x H) (g : Cost z y K) : Cost z (x-y) (H+K) := by
  rw [sub_eq_add_neg]
  exact h.plus g.minus

theorem Cost.times (h : Cost z x H) (g : Cost z y K) : Cost z (x*y) (H*K) := by
  choose u v w using g.act
  refine ⟨mul_nonneg h.bound g.bound,?_⟩
  intro i
  obtain ⟨r,p,q⟩ := h.act i
  let s := fun k ↦ ∑ j, r j*u j k
  refine ⟨s,?_,?_⟩
  · rw [mul_comm x y,mul_assoc,p,value,value]
    simp only [s,Int.cast_sum,Int.cast_mul,sum_mul,mul_sum,mul_assoc]
    rw [Finset.sum_comm (f:=fun k j ↦ (r j:ℝ)*(u j k*z k))]
    apply sum_congr rfl
    intro j _
    rw [mul_left_comm,v,value,mul_sum]
  calc
    amount s ≤ ∑ k, ∑ j, |(r j:ℝ)| * |(u j k:ℝ)| := by
      unfold amount
      apply sum_le_sum
      intro k _
      unfold s
      simp only [Int.cast_sum,Int.cast_mul,← abs_mul]
      exact abs_sum_le_sum_abs _ _
    _ = ∑ j, |(r j:ℝ)| * amount (u j) := by
      rw [sum_comm];simp only [amount,mul_sum]
    _ ≤ ∑ j, |(r j:ℝ)| * K := sum_le_sum fun j _ ↦
      mul_le_mul_of_nonneg_left (w j) (abs_nonneg _)
    _ = amount r*K := (sum_mul _ _ _).symm
    _ ≤ H*K := mul_le_mul_of_nonneg_right q g.bound

end
end A366724.Rind
#print axioms A366724.Rind.integer
#print axioms A366724.Rind.Cost.plus
#print axioms A366724.Rind.Cost.times

