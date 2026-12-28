import RindSmall
import MyrtleCircle
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

namespace A366724.Rind
open Finset
noncomputable section

open Matrix Polynomial
open scoped Matrix
abbrev Six (R : Type) := Matrix (Fin 6) (Fin 6) R

theorem elem {f : Row} {H : ℝ} (h : amount f ≤ H) (i : Fin 6) : |(f i:ℝ)| ≤ H := by
  apply le_trans _ h
  exact single_le_sum (f:=fun j ↦ |(f j:ℝ)|) (fun _ _ ↦ abs_nonneg _) (mem_univ i)

theorem Cost.eigen {z : Basis} {x H : ℝ} (g : z 0=1) (s : Cost z x H) :
    ∃ m : Six ℤ, (∀ i j, |(m i j : ℝ)| ≤ H) ∧
      (m.charpoly.map (Int.castRingHom ℝ)).eval x=0 := by
  choose u f h using s.act
  let M : Six ℤ := Matrix.of u
  refine ⟨M,fun i j ↦ elem (h i) j,?_⟩
  rw [← charpoly_map,eval_charpoly,← exists_mulVec_eq_zero_iff]
  refine ⟨z,?_,?_⟩
  · intro e
    rw [e,Pi.zero_apply] at g
    exact zero_ne_one g
  rw [sub_mulVec,sub_eq_zero,scalar_apply]
  ext i
  rw [mulVec_diagonal]
  exact f i

theorem determinant_bound {H : ℝ} (M : Six ℂ)
    (h : ∀ i j, ‖M i j‖ ≤ H) : ‖M.det‖ ≤ 720*H^6 := by
  have u (x : ℤˣ) : ‖((x:ℤ):ℂ)‖=1 := by
    rcases Int.units_eq_one_or x with rfl|rfl <;> norm_num
  rw [Matrix.det_apply']
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=(Finset.univ : Finset (Equiv.Perm (Fin 6))).card • H^6)
  · apply sum_le_card_nsmul
    intro σ _
    rw [norm_mul,u,one_mul,norm_prod]
    have w := Finset.prod_le_prod (s:=(univ : Finset (Fin 6)))
      (f:=fun i ↦ ‖M (σ i) i‖) (g:=fun _ ↦ H) (fun _ _ ↦ norm_nonneg _) (fun i _ ↦ h _ _)
    simpa using w
  rw [nsmul_eq_mul,card_univ,Fintype.card_perm,Fintype.card_fin]
  norm_num [Nat.factorial]

theorem characteristic_bound {H : ℝ} (s : 1 ≤ H) (M : Six ℤ)
    (h : ∀ i j, |(M i j:ℝ)| ≤ H) :
    (M.charpoly.map (Int.castRingHom ℂ)).mahlerMeasure ≤ 720*(2*H)^6 := by
  have k : 1 ≤ (720:ℝ)*(2*H)^6 :=
    one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ (by linarith))
  apply Myrtle.circle k
  intro t r
  rw [← charpoly_map,eval_charpoly]
  apply determinant_bound
  intro i j
  rw [Matrix.sub_apply,Matrix.scalar_apply,Matrix.diagonal_apply,Matrix.map_apply,
    Int.coe_castRingHom]
  have e : ‖(if i=j then t else 0)‖ ≤ H := by split <;> simp [r] <;> linarith
  apply (norm_sub_le _ _).trans
  rw [Complex.norm_intCast]
  linarith only [e,h i j]

end
end A366724.Rind
#print axioms A366724.Rind.Cost.eigen
#print axioms A366724.Rind.determinant_bound
#print axioms A366724.Rind.characteristic_bound

